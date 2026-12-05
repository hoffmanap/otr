import csv, json, os
from collections import defaultdict
import sys

sys.path.insert(0, os.path.dirname(__file__))
from geo_lib import summarize, YEARS, affine_latlon, invert_affine

OTR_DIR = "/home/claude/otr"

addr_rows = list(csv.DictReader(open(f"{OTR_DIR}/data/otr_addresses_17sheets.csv")))
ipums_rows = list(csv.DictReader(open(f"{OTR_DIR}/data/otr_ipums_all_years_17sheets.csv")))

by_addr_year = defaultdict(list)
for r in ipums_rows:
    key = (r['sheet'], r['block_id'], r['address'], r['year'])
    by_addr_year[key].append(r)

manifest = {e["sheet"]: e for e in json.load(open(f"{OTR_DIR}/data/cincinnati_1950_manifest.json"))}

# full-sheet pixel dims + georeferenced-piece code, per anchor sheet filename.
# Dims for 148/149/150/151 confirmed via PIL on the user's attached full scans.
old_sheets = {
    "vol025_sheet101.jpg": {"w":1637,"h":1949,"code":"101"},
    "vol025_sheet102.jpg": {"w":1634,"h":1949,"code":"102a"},
    "vol025_sheet103.jpg": {"w":1637,"h":1949,"code":"103a"},
    "vol025_sheet135.jpg": {"w":1652,"h":1949,"code":"135a"},
    "vol025_sheet136.jpg": {"w":1637,"h":1949,"code":"136a"},
    "vol025_sheet137.jpg": {"w":1652,"h":1949,"code":"137a"},
    "vol025_sheet141.jpg": {"w":1652,"h":1949,"code":"141a"},
    "vol025_sheet143.jpg": {"w":1652,"h":1949,"code":"143a"},
    "vol025_sheet145.jpg": {"w":1652,"h":1949,"code":"145a"},
    "vol025_sheet146.jpg": {"w":1641,"h":1949,"code":"146a"},
    "vol025_sheet147.jpg": {"w":1652,"h":1949,"code":"147a"},
    "vol025_sheet148.jpg": {"w":1641,"h":1949,"code":"148a"},
    "vol025_sheet149.jpg": {"w":1652,"h":1949,"code":"149a"},
    "vol025_sheet150.jpg": {"w":1641,"h":1949,"code":"150a"},
    "vol025_sheet151.jpg": {"w":1652,"h":1949,"code":"151a"},
    "vol025_sheet152.jpg": {"w":1641,"h":1949,"code":"152a"},
    "vol025_sheet153.jpg": {"w":1652,"h":1949,"code":"153a"},
}

# full-sheet-px -> piece-local-px affine matrices (recovered via ORB feature
# matching, RANSAC, this session: 148=1249/1296 inliers, 149=1092/1178,
# 150=1123/1181, 151=916/1065 - all near-pure uniform scale, no rotation,
# and verified by confirming every one of that sheet's real address anchors
# remaps inside the piece PNG's own bounds).
FULL_TO_PIECE_PX = {
    "vol025_sheet102.jpg": [[1.4356275680693806, 9.232909612842442e-05, 491.0218592636508],
                            [-9.232909612842442e-05, 1.4356275680693806, 155.83920075592837]],
    "vol025_sheet103.jpg": [[1.4279275104029436, -0.00018404918506584545, 433.2172451178396],
                             [0.00018404918506584545, 1.4279275104029436, 245.13729780896122]],
    "vol025_sheet135.jpg": [[1.2352470241611107, -0.00010939004087052401, 180.63988693987704],
                             [0.00010939004087052401, 1.2352470241611107, 314.9480510686093]],
    "vol025_sheet136.jpg": [[1.2485196193660428, -0.0002509383822426993, 230.2777018511881],
                             [0.0002509383822426993, 1.2485196193660428, 330.8418268465381]],
    "vol025_sheet137.jpg": [[1.3754488244077985, 0.0001840731341552536, 120.85570603895313],
                             [-0.0001840731341552536, 1.3754488244077985, 249.376784422992]],
    "vol025_sheet141.jpg": [[1.3646097490158309, 0.00013507561683052222, 35.77212028731465],
                             [-0.00013507561683052222, 1.3646097490158309, 202.2020352289591]],
    "vol025_sheet143.jpg": [[1.6768161641230668, -0.00013436973511161032, 180.6000274177207],
                             [0.00013436973511161032, 1.6768161641230668, 53.609670669417895]],
    "vol025_sheet145.jpg": [[1.184876611635137, 0.00024962586425446325, 448.1393576033936],
                             [-0.00024962586425446325, 1.184876611635137, 384.92287467394374]],
    "vol025_sheet146.jpg": [[1.2030963739685374, 1.7166151015278717e-05, 487.49584491127274],
                             [-1.7166151015278717e-05, 1.2030963739685374, 361.74814290831193]],
    "vol025_sheet147.jpg": [[1.4988358069131444, 0.0001171225049782533, 436.40562339237397],
                             [-0.0001171225049782533, 1.4988358069131444, 128.147004213882]],
    # These four are stored as piece->full (consistent with the other entries
    # above), i.e. the INVERSE of the raw ORB full->piece matrix that
    # cv2.estimateAffinePartial2D(src=full_pts, dst=piece_pts) returns.
    "vol025_sheet148.jpg": [[1.1419151018568385, -0.00011014531792038905, 487.2520669024838],
                             [0.00011014531792038905, 1.1419151018568385, 388.85047329753127]],
    "vol025_sheet149.jpg": [[1.3403007168772967, 4.853434271728446e-05, 32.60257789020815],
                             [-4.853434271728446e-05, 1.3403007168772967, 271.7947632261972]],
    "vol025_sheet150.jpg": [[1.3439966719411103, 0.00042524740012316086, 308.00916019520145],
                             [-0.00042524740012316086, 1.3439966719411103, 232.9861353267098]],
    "vol025_sheet151.jpg": [[1.3088102370682633, 0.0002437445695652624, 151.8881716191393],
                             [-0.0002437445695652624, 1.3088102370682633, 264.625111017527]],
    # 152/153 recovered the same way this session (1039/1085 and 1344/1457
    # RANSAC inliers respectively), and verified by confirming every one of
    # each sheet's real address anchors (281/281, 271/271) remaps inside its
    # own piece PNG bounds.
    "vol025_sheet152.jpg": [[1.3047499337720356, 0.00019166764220786238, 429.1460228101767],
                             [-0.00019166764220786238, 1.3047499337720356, 271.92316304755474]],
    "vol025_sheet153.jpg": [[1.4461244386791066, 0.00041682836917024125, 234.18656970072036],
                             [-0.00041682836917024125, 1.4461244386791066, 218.06209482824553]],
}
FULL_TO_PIECE_PX_INV = {k: invert_affine(v) for k,v in FULL_TO_PIECE_PX.items()}

from PIL import Image as _PILImage
_piece_px_dims = {}
def piece_dims(code, img_rel_path):
    if code not in _piece_px_dims:
        with _PILImage.open(f"{OTR_DIR}/{img_rel_path}") as im:
            _piece_px_dims[code] = im.size
    return _piece_px_dims[code]

out_addresses = []
n_dropped_uncovered = 0
for a in addr_rows:
    sheet_info = old_sheets[a['sheet']]
    code = sheet_info['code']
    corners = manifest[code]
    x, y = float(a['x']), float(a['y'])
    if a['sheet'] in FULL_TO_PIECE_PX_INV:
        Mi = FULL_TO_PIECE_PX_INV[a['sheet']]
        px = Mi[0][0]*x + Mi[0][1]*y + Mi[0][2]
        py = Mi[1][0]*x + Mi[1][1]*y + Mi[1][2]
        pw, ph = piece_dims(code, f"geo/vol_{code}.png")
        if not (0 <= px <= pw and 0 <= py <= ph):
            n_dropped_uncovered += 1
            continue
        u, v = px / pw, py / ph
    else:
        u = x / sheet_info['w']
        v = y / sheet_info['h']
    entry = {
        'sheet': a['sheet'], 'block_id': a['block_id'], 'street': a['street'],
        'address': a['address'], 'latlon': affine_latlon(u, v, corners),
    }
    census_by_year = {}
    for year in YEARS:
        key = (a['sheet'], a['block_id'], a['address'], year)
        recs = by_addr_year.get(key, [])
        if recs:
            census_by_year[year] = summarize(recs)
    if census_by_year:
        entry['census_by_year'] = census_by_year
    out_addresses.append(entry)
if n_dropped_uncovered:
    print(f"dropped {n_dropped_uncovered} addresses outside the georeferenced split-piece crop")

# Reuse the existing published sheets dict (all 74 already-placed sheet
# images, including the 8 image-only sheets placed earlier this session and
# the 148a-151a pieces) rather than rebuilding it from scratch.
existing = json.load(open(f"{OTR_DIR}/otr_geo_data.json"))
sheets_out = existing['sheets']

out = {"years": YEARS, "sheets": sheets_out, "addresses": out_addresses}
json.dump(out, open(f"{OTR_DIR}/otr_geo_data.json", "w"))
n_with_census = sum(1 for a in out_addresses if 'census_by_year' in a)
print(f"{len(out_addresses)} addresses, {n_with_census} with census data, {len(sheets_out)} sheets")

# Re-tag every address with its containing real Census block (for the
# "Block faces (choropleth)" map mode) and refresh the set of block
# polygons actually in use. Must run after the addresses above are
# (re)written, since it reads otr_geo_data.json back in and adds to it.
import subprocess
subprocess.run(["python3", f"{OTR_DIR}/scripts/build_sanborn_blocks.py"], check=True)
