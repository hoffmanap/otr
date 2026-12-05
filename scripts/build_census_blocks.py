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

Output: adds two things to otr_geo_data.json
  - every address dict gets a 'census_block': <GEOID> field
  - a new top-level 'census_blocks': {GEOID: GeoJSON Polygon geometry}
    dict, one entry per block that contains >=1 address
"""
import json
from shapely.geometry import shape, Point, mapping

OTR_DIR = "/home/claude/otr"

d = json.load(open(f"{OTR_DIR}/otr_geo_data.json"))
addrs = d['addresses']

blocks_geo = json.load(open(f"{OTR_DIR}/data/census_blocks_otr_raw.geojson"))
blocks = [(f['properties']['GEOID'], shape(f['geometry']), f['geometry']) for f in blocks_geo['features']]

matched = 0
unmatched = 0
used_geoids = {}
for a in addrs:
    lat, lon = a['latlon']
    pt = Point(lon, lat)
    found = None
    for geoid, geom, raw_geom in blocks:
        if geom.intersects(pt):
            found = (geoid, raw_geom)
            break
    if found:
        geoid, raw_geom = found
        a['census_block'] = geoid
        used_geoids[geoid] = raw_geom
        matched += 1
    else:
        unmatched += 1

print(f"{matched} addresses matched to a census block, {unmatched} unmatched")
print(f"{len(used_geoids)} distinct census blocks contain >=1 address")

d['census_blocks'] = used_geoids

json.dump(d, open(f"{OTR_DIR}/otr_geo_data.json", "w"))
print("wrote otr_geo_data.json with census_block tags + census_blocks polygons")
