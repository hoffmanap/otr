"""
Replace the block-face ribbon-buffer approximation with real city-block
polygons, pulled from the Census Bureau's TIGERweb 2020 Census Blocks
layer (https://tigerweb.geo.census.gov/arcgis/rest/services/TIGERweb/
Tracts_Blocks/MapServer/2), which in a dense urban grid like OTR are
bounded by the actual streets/alleys - i.e. real city blocks, not an
address-frontage buffer.

For every address already geocoded in otr_geo_data.json, finds the
Census block polygon containing it (shapely point-in-polygon against
data/census_blocks_otr_raw.geojson, a saved query result for the OTR
bounding box), tags the address with that block's GEOID, and writes out
only the subset of block polygons that actually contain >=1 of our
addresses (keeps the payload small - 494 fetched blocks down to ~140
that matter here).

TIGER block polygons run to the street CENTERLINE on every side (that's
how Census blocks are delineated), so rendered as-is they visibly overlap
the roadway/alley instead of hugging the building-footprint line the
Sanborn sheets show. To fix that, every used block polygon is shrunk
inward by SHRINK_M meters (a local equirectangular projection centered on
each polygon, shapely negative buffer, then back to lon/lat) before being
stored - approximating a pull-back from the street centerline to the
curb/property line where the block face actually sits.

Output: adds two things to otr_geo_data.json
  - every address dict gets a 'census_block': <GEOID> field
  - a new top-level 'census_blocks': {GEOID: GeoJSON Polygon/MultiPolygon
    geometry}, one entry per block that contains >=1 address, already
    shrunk off the street centerlines
"""
import json, math
from shapely.geometry import shape, Point, mapping, MultiPolygon
from shapely.ops import transform as shp_transform

OTR_DIR = "/home/claude/otr"
R_EARTH = 6371000.0
# Half a typical two-lane-plus-parking city street (curb to centerline),
# OTR's rowhouse blocks included - pulls the TIGER centerline-to-centerline
# polygon back to roughly the property/building-footprint line.
SHRINK_M = 9.0
# A handful of real TIGER "blocks" here aren't rowhouse blocks at all - a
# few matched addresses sit right at the edge of one of the huge, many-
# vertex blocks that TIGER draws around the Central Parkway/highway
# frontage. A default *round* buffer join turns every little zigzag in
# those into its own small arc, which reads as a chain of circles rather
# than a city block. mitre keeps real corners sharp instead of rounding
# them off; the small mitre_limit keeps a mitre join from spiking out on a
# very acute angle (falls back toward a bevel there).
JOIN_STYLE_MITRE = 2
MITRE_LIMIT = 2.0

def local_proj(lon0, lat0):
    coslat = math.cos(math.radians(lat0))
    def fwd(lon, lat, z=None):
        x = math.radians(lon - lon0) * R_EARTH * coslat
        y = math.radians(lat - lat0) * R_EARTH
        return (x, y)
    def inv(x, y, z=None):
        lon = lon0 + math.degrees(x / (R_EARTH * coslat))
        lat = lat0 + math.degrees(y / R_EARTH)
        return (lon, lat)
    return fwd, inv

def largest_part(geom):
    """A block that's genuinely split (by a highway, a river) can come
    back as a MultiPolygon after buffering; keep only the dominant piece
    so one block never renders as several disconnected blobs."""
    if isinstance(geom, MultiPolygon) and len(geom.geoms) > 1:
        return max(geom.geoms, key=lambda g: g.area)
    return geom

def shrink_polygon(geom):
    """Negative-buffer geom (lon/lat shapely geometry) by SHRINK_M meters,
    falling back to a smaller shrink (or the original) if it collapses a
    narrow block to nothing."""
    c = geom.centroid
    fwd, inv = local_proj(c.x, c.y)
    # Light simplify first: drops sub-meter jaggedness in the source TIGER
    # geometry that's noise, not real block-face detail, without touching
    # its actual corners/curves.
    projected = shp_transform(fwd, geom).simplify(1.5, preserve_topology=True)
    for dist in (SHRINK_M, SHRINK_M/2, 0):
        shrunk = projected.buffer(-dist, join_style=JOIN_STYLE_MITRE, mitre_limit=MITRE_LIMIT) if dist else projected
        if not shrunk.is_empty and shrunk.area > 0:
            return shp_transform(inv, largest_part(shrunk))
    return geom

d = json.load(open(f"{OTR_DIR}/otr_geo_data.json"))
addrs = d['addresses']

blocks_geo = json.load(open(f"{OTR_DIR}/data/census_blocks_otr_raw.geojson"))
blocks = [(f['properties']['GEOID'], shape(f['geometry'])) for f in blocks_geo['features']]

matched = 0
unmatched = 0
used_geoms = {}
for a in addrs:
    lat, lon = a['latlon']
    pt = Point(lon, lat)
    found = None
    for geoid, geom in blocks:
        if geom.intersects(pt):
            found = (geoid, geom)
            break
    if found:
        geoid, geom = found
        a['census_block'] = geoid
        used_geoms[geoid] = geom
        matched += 1
    else:
        unmatched += 1

print(f"{matched} addresses matched to a census block, {unmatched} unmatched")
print(f"{len(used_geoms)} distinct census blocks contain >=1 address")

used_geoids = {geoid: mapping(shrink_polygon(geom)) for geoid, geom in used_geoms.items()}

d['census_blocks'] = used_geoids

json.dump(d, open(f"{OTR_DIR}/otr_geo_data.json", "w"))
print("wrote otr_geo_data.json with census_block tags + census_blocks polygons")
