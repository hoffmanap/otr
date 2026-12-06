"""Thin the traced block outlines: single outer ring, ~1 m Douglas-Peucker
tolerance, so blocks have a handful of editable corners instead of hundreds."""
import json, math
from shapely.geometry import shape, mapping, MultiPolygon
from shapely.ops import transform
OTR = "/home/claude/otr"
LON0, LAT0 = -84.512, 39.110
k = math.cos(math.radians(LAT0))
fwd = lambda x, y, z=None: ((x-LON0)*111320*k, (y-LAT0)*110540)
inv = lambda x, y, z=None: (LON0 + x/(111320*k), LAT0 + y/110540)
TOL = 1.0
d = json.load(open(f"{OTR}/otr_geo_data.json"))
before = after = 0
for bid, g in d['census_blocks'].items():
    p = shape(g)
    if isinstance(p, MultiPolygon): p = max(p.geoms, key=lambda q: q.area)
    before += len(p.exterior.coords)
    q = transform(fwd, p)
    q = q.__class__(q.exterior).simplify(TOL, preserve_topology=True)
    if q.is_empty or q.area < 20: q = transform(fwd, p).__class__(transform(fwd, p).exterior)
    q = transform(inv, q)
    after += len(q.exterior.coords)
    d['census_blocks'][bid] = {'type': 'Polygon', 'coordinates': [[[round(x, 7), round(y, 7)] for x, y in q.exterior.coords]]}
json.dump(d, open(f"{OTR}/otr_geo_data.json", "w"))
print("vertices", before, "->", after, "across", len(d['census_blocks']), "blocks")
