"""
City blocks derived from the actual street network instead of Census blocks.

Census TIGER blocks run centerline-to-centerline and get merged/split by
non-street boundaries, which made the choropleth shapes look misshapen. Here:

  1. TIGERweb road centerlines (interstates/primary S1100, secondary S1200,
     local S1400; alleys, ramps, walkways excluded) are noded and polygonized
     into faces - the true street-bounded blocks.
  2. Every road is buffered by its own half right-of-way (wider for arterials,
     narrower for local streets, flat caps + mitre joins so corners stay square)
     and removed from the faces, so block edges sit on the building/property
     line rather than the street centerline.
  3. Each address is assigned to the block polygon containing it (nearest block
     within NEAR_M if it falls in the street buffer); only blocks with >=1
     address are stored.

Writes into otr_geo_data.json:
  addresses[*].census_block  -> block id (name kept so the front end is unchanged)
  census_blocks              -> {id: GeoJSON Polygon}
"""
import json, math
from shapely.geometry import shape, Point, LineString, mapping, MultiPolygon, Polygon
from shapely.ops import unary_union, polygonize, transform as shp_transform
from shapely.strtree import STRtree

OTR_DIR = "/home/claude/otr"
R_EARTH = 6371000.0
LON0, LAT0 = -84.512, 39.110
COSLAT = math.cos(math.radians(LAT0))

# half right-of-way (centerline -> property line), metres
HALF_ROW = {'S1100': 16.0, 'S1200': 11.0, 'S1400': 8.0, 'S1630': 9.0}
NEAR_M = 14.0
MIN_AREA = 150.0   # m^2, drops slivers

def fwd(lon, lat, z=None):
    return (math.radians(lon - LON0) * R_EARTH * COSLAT, math.radians(lat - LAT0) * R_EARTH)
def inv(x, y, z=None):
    return (LON0 + math.degrees(x / (R_EARTH * COSLAT)), LAT0 + math.degrees(y / R_EARTH))

roads = json.load(open(f"{OTR_DIR}/data/tiger_roads_otr_raw.geojson"))
lines, seen = [], set()
by_class = {k: [] for k in HALF_ROW}
for f in roads['features']:
    mt = f['properties']['MTFCC']
    if mt not in HALF_ROW:
        continue
    g = shp_transform(fwd, shape(f['geometry']))
    key = (mt, round(g.length, 1), round(g.centroid.x, 0), round(g.centroid.y, 0))
    if key in seen:
        continue
    seen.add(key)
    lines.append(g)
    by_class[mt].append(g)

noded = unary_union(lines)
faces = [p for p in polygonize(noded) if p.area > MIN_AREA]
print(len(faces), "street-bounded faces")

buffers = []
for mt, gs in by_class.items():
    if gs:
        buffers.append(unary_union(gs).buffer(HALF_ROW[mt], cap_style=2, join_style=2, mitre_limit=3.0))
road_zone = unary_union(buffers)

blocks = []
for fc in faces:
    rem = fc.difference(road_zone)
    parts = [rem] if isinstance(rem, Polygon) else list(getattr(rem, 'geoms', []))
    for p in parts:
        if isinstance(p, Polygon) and p.area > MIN_AREA:
            blocks.append(p.simplify(0.4, preserve_topology=True))
print(len(blocks), "block polygons after setback")

tree = STRtree(blocks)
d = json.load(open(f"{OTR_DIR}/otr_geo_data.json"))
used = {}
matched = near = unmatched = 0
for a in d['addresses']:
    lat, lon = a['latlon']
    x, y = fwd(lon, lat)
    pt = Point(x, y)
    idx = None
    for i in tree.query(pt):
        if blocks[i].covers(pt):
            idx = int(i); break
    if idx is not None:
        matched += 1
    else:
        i = int(tree.nearest(pt))
        if blocks[i].distance(pt) <= NEAR_M:
            idx = i; near += 1
    if idx is None:
        unmatched += 1
        a.pop('census_block', None)
        continue
    bid = f"sb{idx}"
    a['census_block'] = bid
    used[bid] = blocks[idx]
print(f"{matched} inside, {near} snapped, {unmatched} unmatched; {len(used)} blocks used")

d['census_blocks'] = {bid: mapping(shp_transform(inv, g)) for bid, g in used.items()}
json.dump(d, open(f"{OTR_DIR}/otr_geo_data.json", "w"))
print("wrote otr_geo_data.json")
