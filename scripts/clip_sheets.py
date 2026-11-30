"""
Clip overlapping Sanborn sheet images so neighboring sheets no longer
double-cover the same ground (Sanborn atlases print a deliberate overlap
margin along shared edges between adjacent sheets).

For every pair of sheets whose georeferenced quads overlap by more than a
small sliver, we draw a perpendicular-bisector line between the two sheets'
quad centers, split the overlap polygon along it, and erase (alpha->0, with
a soft feather) each sheet's own copy of the HALF of the overlap that is
nearer the OTHER sheet's center. Net effect: in the shared margin, only the
sheet whose own printed area is actually closest to that ground continues
to render there -- no more double coverage, no missing content either.
"""
import json, os
from collections import defaultdict
import numpy as np
from PIL import Image, ImageDraw, ImageFilter
from shapely.geometry import Polygon, LineString
from shapely.ops import split as shapely_split

OTR_DIR = "/home/claude/otr"
DATA_PATH = f"{OTR_DIR}/otr_geo_data.json"
FEATHER_PX = 6          # soft seam width in screen px equivalent (image px)
OVERLAP_FRAC_THRESHOLD = 0.02

d = json.load(open(DATA_PATH))
sheets = d['sheets']

def quad_latlon(s):
    tl, tr, bl = s['topleft'], s['topright'], s['bottomleft']
    br = [tr[0]+bl[0]-tl[0], tr[1]+bl[1]-tl[1]]
    return tl, tr, bl, br

def quad_poly(s):
    tl, tr, bl, br = quad_latlon(s)
    # shapely wants (x=lon, y=lat)
    return Polygon([(tl[1],tl[0]), (tr[1],tr[0]), (br[1],br[0]), (bl[1],bl[0])])

def latlon_to_uv_matrix(s):
    """Solve for the 2x2 matrix M s.t. [u,v] = M @ [lat-tl_lat, lon-tl_lon]."""
    tl, tr, bl = s['topleft'], s['topright'], s['bottomleft']
    # forward: [dlat,dlon] = u*(tr-tl) + v*(bl-tl)  -> columns are basis vectors
    a11, a21 = tr[0]-tl[0], tr[1]-tl[1]   # u-basis (d lat, d lon)
    a12, a22 = bl[0]-tl[0], bl[1]-tl[1]   # v-basis
    det = a11*a22 - a12*a21
    # inverse of [[a11,a12],[a21,a22]]
    inv = np.array([[a22, -a12], [-a21, a11]]) / det
    return inv, (tl[0], tl[1])

def latlon_poly_to_pixels(poly_xy, s, img_w, img_h):
    """poly_xy: list of (lon,lat) shapely-order coords -> list of (px,py)."""
    inv, (tl_lat, tl_lon) = latlon_to_uv_matrix(s)
    pts = []
    for lon, lat in poly_xy:
        d_lat, d_lon = lat - tl_lat, lon - tl_lon
        u, v = inv @ np.array([d_lat, d_lon])
        pts.append((u*img_w, v*img_h))
    return pts

polys = {code: quad_poly(s) for code, s in sheets.items()}
centers = {code: (p.centroid.x, p.centroid.y) for code, p in polys.items()}  # (lon,lat)

# image dims
img_dims = {}
for code, s in sheets.items():
    path = os.path.join(OTR_DIR, s['img'])
    with Image.open(path) as im:
        img_dims[code] = im.size  # (w,h)

codes = list(polys.keys())
erase_regions = defaultdict(list)  # code -> list of shapely polygons (in lat/lon, lon/lat order) to erase

n_pairs = 0
for i in range(len(codes)):
    for j in range(i+1, len(codes)):
        a, b = codes[i], codes[j]
        pa, pb = polys[a], polys[b]
        if not pa.intersects(pb):
            continue
        inter = pa.intersection(pb)
        if inter.is_empty or inter.area <= 0:
            continue
        frac = inter.area / min(pa.area, pb.area)
        if frac <= OVERLAP_FRAC_THRESHOLD:
            continue
        n_pairs += 1
        ca, cb = centers[a], centers[b]
        # perpendicular bisector of segment ca-cb: passes through midpoint,
        # direction perpendicular to (cb-ca); extend well beyond the overlap
        # polygon's bounds so it fully bisects it.
        mx, my = (ca[0]+cb[0])/2, (ca[1]+cb[1])/2
        dx, dy = cb[0]-ca[0], cb[1]-ca[1]
        perp = (-dy, dx)
        norm = (perp[0]**2+perp[1]**2)**0.5
        if norm == 0:
            continue
        perp = (perp[0]/norm, perp[1]/norm)
        minx, miny, maxx, maxy = inter.bounds
        diag = ((maxx-minx)**2 + (maxy-miny)**2)**0.5 * 3 + 1e-6
        p1 = (mx - perp[0]*diag, my - perp[1]*diag)
        p2 = (mx + perp[0]*diag, my + perp[1]*diag)
        bisector = LineString([p1, p2])
        try:
            pieces = list(shapely_split(inter, bisector).geoms)
        except Exception:
            continue
        if len(pieces) < 2:
            continue
        for piece in pieces:
            if piece.is_empty or piece.area <= 0:
                continue
            pc = piece.centroid
            da = (pc.x-ca[0])**2 + (pc.y-ca[1])**2
            db = (pc.x-cb[0])**2 + (pc.y-cb[1])**2
            # this piece is nearer A's center -> A keeps it, erase from B
            if da < db:
                erase_regions[b].append(piece)
            else:
                erase_regions[a].append(piece)

print(f"{n_pairs} overlapping sheet pairs above {OVERLAP_FRAC_THRESHOLD*100:.0f}% threshold; "
      f"{len(erase_regions)} sheets need clipping")

OUT_DIR = f"{OTR_DIR}/geo"
changed = []
data_changed = False
for code, regions in erase_regions.items():
    s = sheets[code]
    w, h = img_dims[code]
    path = os.path.join(OTR_DIR, s['img'])
    if path.lower().endswith((".jpg", ".jpeg")):
        # jpg can't hold alpha -- clipping this sheet means giving it a
        # transparent PNG copy instead of overwriting the original scan
        new_rel = "geo/" + os.path.splitext(os.path.basename(s['img']))[0] + "_clipped.png"
        path_out = os.path.join(OTR_DIR, new_rel)
        s['img'] = new_rel
        data_changed = True
    else:
        path_out = path
    im = Image.open(path).convert("RGBA")
    alpha = im.getchannel("A")
    mask = Image.new("L", (w, h), 0)  # 0 = keep, 255 = erase region (pre-feather)
    draw = ImageDraw.Draw(mask)
    for region in regions:
        geoms = region.geoms if region.geom_type.startswith("Multi") else [region]
        for g in geoms:
            coords = list(g.exterior.coords)
            px_pts = latlon_poly_to_pixels(coords, s, w, h)
            if len(px_pts) >= 3:
                draw.polygon(px_pts, fill=255)
    if mask.getbbox() is None:
        continue
    mask = mask.filter(ImageFilter.GaussianBlur(FEATHER_PX))
    mask_arr = np.asarray(mask, dtype=np.float32) / 255.0
    alpha_arr = np.asarray(alpha, dtype=np.float32)
    new_alpha_arr = np.clip(alpha_arr * (1.0 - mask_arr), 0, 255).astype(np.uint8)
    im.putalpha(Image.fromarray(new_alpha_arr, mode="L"))
    im.save(path_out)
    changed.append(code)

print(f"rewrote {len(changed)} sheet images:", sorted(changed))

if data_changed:
    with open(DATA_PATH, "w") as f:
        json.dump(d, f)
    print("updated otr_geo_data.json img path(s) for jpg->png clipped sheets")
