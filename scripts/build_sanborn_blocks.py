"""
City blocks traced from the 1950 Sanborn sheets themselves (not modern streets).

For every georeferenced sheet image:
  1. building fills (pink/yellow/blue/grey colour) are segmented by colour
     distance from the paper tone;
  2. a morphological closing (CLOSE_M metres - wider than rear yards/alleys,
     narrower than the narrowest street) fuses each block's buildings into one
     blob while streets stay open;
  3. blob outlines are georeferenced with the sheet's three corners.
Blobs from all sheets are unioned (so blocks that straddle sheet edges join
up), each connected block is replaced by its convex hull (blocks are
essentially convex; this squares off notches where yards/vacant lots lack
buildings) unless the hull would over-fill an L/U-shaped block, and then
pushed out OUT_M to the property line.  Addresses are assigned to the block
that contains them (nearest within NEAR_M otherwise).

Writes: addresses[*].census_block (block id, name kept for the front end) and
census_blocks {id: GeoJSON Polygon}.
"""
import json, math
import cv2, numpy as np
from shapely.geometry import Polygon, Point, mapping
from shapely.ops import unary_union
from shapely.strtree import STRtree

OTR_DIR = "/home/claude/otr"
R_EARTH = 6371000.0
LON0, LAT0 = -84.512, 39.110
COSLAT = math.cos(math.radians(LAT0))
CLOSE_M = 3.5
MIN_BLOB_M2 = 120.0
OUT_M = 1.5
NEAR_M = 14.0
HULL_RATIO_MAX = 99   # hull area / blob area; above this keep the blob shape

def fwd(lon, lat):
    return (math.radians(lon - LON0) * R_EARTH * COSLAT, math.radians(lat - LAT0) * R_EARTH)
def inv(x, y):
    return (LON0 + math.degrees(x / (R_EARTH * COSLAT)), LAT0 + math.degrees(y / R_EARTH))

d = json.load(open(f"{OTR_DIR}/otr_geo_data.json"))

CLEAR = []   # (inverse-affine, W, H, mpp, clearance-in-metres raster) per sheet

def sheet_blobs(sheet):
    raw = cv2.imread(f"{OTR_DIR}/{sheet['img']}", cv2.IMREAD_UNCHANGED)
    if raw is None:
        return []
    if raw.ndim == 3 and raw.shape[2] == 4:      # trimmed scans carry alpha: paint the transparent part paper-coloured
        opaque = raw[..., 3] > 128
        im = raw[..., :3].copy()
        im[~opaque] = np.median(im[opaque], axis=0).astype(np.uint8) if opaque.any() else 200
    else:
        im = raw
    H, W = im.shape[:2]
    tl = np.array(fwd(sheet['topleft'][1], sheet['topleft'][0]))
    tr = np.array(fwd(sheet['topright'][1], sheet['topright'][0]))
    bl = np.array(fwd(sheet['bottomleft'][1], sheet['bottomleft'][0]))
    mpp = np.linalg.norm(tr - tl) / W
    lab = cv2.cvtColor(im, cv2.COLOR_BGR2LAB).astype(np.float32)
    a = lab[..., 1] - 128; b = lab[..., 2] - 128
    dist = np.hypot(a - np.median(a), b - np.median(b))
    m = ((dist > 14) * 255).astype(np.uint8)
    r = max(2, int(CLOSE_M / mpp))
    k = cv2.getStructuringElement(cv2.MORPH_ELLIPSE, (2 * r + 1, 2 * r + 1))
    c = cv2.morphologyEx(m, cv2.MORPH_CLOSE, k)
    # clearance raster: metres from each pixel to the nearest building fill
    bm = cv2.morphologyEx(m, cv2.MORPH_OPEN, np.ones((3, 3), np.uint8))
    clr = cv2.distanceTransform(255 - bm, cv2.DIST_L2, 5) * mpp
    M = np.array([tr - tl, bl - tl]).T      # px-fraction -> metres
    CLEAR.append((np.linalg.inv(M), tl, W, H, mpp, clr.astype(np.float32)))
    cnts, _ = cv2.findContours(c, cv2.RETR_EXTERNAL, cv2.CHAIN_APPROX_SIMPLE)
    out = []
    for cn in cnts:
        x, y, w, h = cv2.boundingRect(cn)
        area_m2 = cv2.contourArea(cn) * mpp * mpp
        if area_m2 < MIN_BLOB_M2:
            continue
        touches = x < 25 or y < 25 or x + w > W - 25 or y + h > H - 25
        if touches and min(w, h) * mpp < 14:
            continue            # binding tabs / frame lines on the page edge
        cn = cv2.approxPolyDP(cn, 2.0, True)[:, 0, :].astype(float)
        if len(cn) < 3:
            continue
        pts = [tuple(tl + (px / W) * (tr - tl) + (py / H) * (bl - tl)) for px, py in cn]
        p = Polygon(pts)
        if not p.is_valid:
            p = p.buffer(0)
        if p.area > MIN_BLOB_M2:
            out.append(p)
    return out

blobs = []
for code, sh in d['sheets'].items():
    bl = sheet_blobs(sh)
    blobs += bl
print(len(blobs), "blobs from", len(d['sheets']), "sheets")

merged = unary_union([b.buffer(1.0) for b in blobs]).buffer(-1.0)
comps = list(merged.geoms) if hasattr(merged, 'geoms') else [merged]

def street_open_1950(line, step=3.0, min_clear=3.0):
    """A modern local street counts as a 1950 street only if the Sanborn sheets
    show open ground (no building fill) on both sides of its centerline - this
    drops alleys / paths and streets that were built over or didn't exist."""
    n = max(2, int(line.length / step))
    vals = []
    for i in range(1, n):
        q = line.interpolate(i / n, normalized=True)
        pxy = np.array([q.x, q.y])
        for Minv, tl, W, H, mpp, clr in CLEAR:
            u, v = Minv @ (pxy - tl)
            x, y = u * W, v * H
            if 40 < x < W - 40 and 40 < y < H - 40:
                vals.append(float(clr[int(y), int(x)])); break
    if len(vals) < 3:
        return True            # no Sanborn coverage here: trust the street grid
    return float(np.median(vals)) >= min_clear

# ---- modern street-bounded faces (clean rectangles) used only as a template ----
from shapely.geometry import Polygon as _P
from shapely.ops import polygonize, transform as _tr
roads = json.load(open(f"{OTR_DIR}/data/tiger_roads_otr_raw.geojson"))
HALF_ROW = {'S1100': 16.0, 'S1200': 11.0, 'S1400': 8.0, 'S1630': 9.0}
from shapely.geometry import shape as _shape
lines, byc, seen = [], {k: [] for k in HALF_ROW}, set()
for f in roads['features']:
    mt = f['properties']['MTFCC']
    if mt not in HALF_ROW: continue
    g = _tr(lambda x, y, z=None: fwd(x, y), _shape(f['geometry']))
    key = (mt, round(g.length, 1), round(g.centroid.x), round(g.centroid.y))
    if key in seen: continue
    seen.add(key)
    if mt == 'S1400' and not street_open_1950(g):
        continue
    lines.append(g); byc[mt].append(g)
faces = [q for q in polygonize(unary_union(lines)) if q.area > 150]
zone = unary_union([unary_union(g).buffer(HALF_ROW[k], cap_style=2, join_style=2, mitre_limit=3.0) for k, g in byc.items() if g])
modern = []
for fc in faces:
    rem = fc.difference(zone)
    for q in ([rem] if isinstance(rem, _P) else list(getattr(rem, 'geoms', []))):
        if isinstance(q, _P) and q.area > 150:
            modern.append(q.simplify(0.4, preserve_topology=True))
mtree = STRtree(modern)
print(len(modern), "modern faces (template)")

# ---- combine: 1950 evidence decides which faces are blocks and how far they extend ----
allblob = unary_union(comps)
blocks = []
n_faces = n_resid = 0
for i, F in enumerate(modern):
    ev = allblob.intersection(F.buffer(3.0))
    if ev.area < MIN_BLOB_M2:
        continue
    piece = F if ev.area > 0.40 * F.area else F.intersection(ev.convex_hull.buffer(8.0))
    if piece.is_empty or piece.area < MIN_BLOB_M2:
        continue
    if not isinstance(piece, _P):
        piece = max(piece.geoms, key=lambda g: g.area)
    piece = piece.buffer(9.0, join_style=2, mitre_limit=2.0).buffer(-9.0, join_style=2, mitre_limit=2.0)  # fill dead-end alley slots
    if not isinstance(piece, _P):
        piece = max(piece.geoms, key=lambda g: g.area)
    blocks.append(piece); n_faces += 1
# 1950 built-up ground that no modern face covers (cleared / rebuilt areas):
faces_zone = unary_union([m.buffer(3.0) for m in modern])
for q in comps:
    if q.area < 400:
        continue
    outside = q.difference(faces_zone)
    if outside.area < 0.5 * q.area:
        continue
    hull = q.convex_hull
    shape = hull if hull.area / q.area <= 1.5 else q.simplify(1.0)
    blocks.append(shape.buffer(OUT_M, join_style=2, mitre_limit=2.0)); n_resid += 1
print(len(blocks), f"blocks: {n_faces} from 1950-validated street faces, {n_resid} 1950-only")

tree = STRtree(blocks)
used = {}
inside = snapped = unmatched = 0
for a in d['addresses']:
    lat, lon = a['latlon']
    pt = Point(*fwd(lon, lat))
    cands = [int(i) for i in tree.query(pt) if blocks[int(i)].covers(pt)]
    if cands:
        idx = min(cands, key=lambda i: blocks[i].area); inside += 1
    else:
        i = int(tree.nearest(pt))
        if blocks[i].distance(pt) <= NEAR_M:
            idx = i; snapped += 1
        else:
            a.pop('census_block', None); unmatched += 1
            continue
    bid = f"sb{idx}"
    a['census_block'] = bid
    used[bid] = blocks[idx]
print(f"{inside} inside, {snapped} snapped, {unmatched} unmatched; {len(used)} blocks used")

d['census_blocks'] = {bid: mapping(Polygon([inv(*c) for c in g.exterior.coords]))
                      for bid, g in used.items()}
json.dump(d, open(f"{OTR_DIR}/otr_geo_data.json", "w"))
print("wrote otr_geo_data.json")
