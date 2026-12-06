"""
Trim full-page scans so adjacent sheets meet cleanly instead of overlapping:
  * the dark binding/page background and black frame line around the paper are
    made transparent (flood-filled in from the image border);
  * anything already covered by a neighbouring sheet is made transparent too,
    so the neighbour shows through and no sheet paints over another.
Writes <name>.webp (with alpha) next to the originals and points the sheet at it.
Usage: python3 trim_sheets.py CODE:original_scan[:key] ...
"""
import json, math, sys
import cv2, numpy as np
OTR = "/home/claude/otr"
R = 6371000.0; LON0, LAT0 = -84.512, 39.110; CL = math.cos(math.radians(LAT0))
fwd = lambda lat, lon: np.array([math.radians(lon-LON0)*R*CL, math.radians(lat-LAT0)*R])
d = json.load(open(f"{OTR}/otr_geo_data.json"))
man = {e['sheet']: e for e in json.load(open(f"{OTR}/data/cincinnati_1950_manifest.json"))}

def corners(s):
    tl, tr, bl = fwd(*s['topleft']), fwd(*s['topright']), fwd(*s['bottomleft'])
    return tl, tr, bl, tr + bl - tl

for spec in sys.argv[1:]:
    key, src = spec.split(':')[:2]
    out = f"sheet{key.strip('a')}.webp" if not key.startswith('full_') else f"sheet{key[5:]}.webp"
    sh = d['sheets'][key]
    mc = man[key.replace('full_', '')]
    sh.update(topleft=mc['topleft'], topright=mc['topright'], bottomleft=mc['bottomleft'])   # original corners for the full scan
    im = cv2.imread(f"{OTR}/{src}")
    H, W = im.shape[:2]
    scale = min(1.0, 1900 / max(W, H))
    if scale < 1: im = cv2.resize(im, None, fx=scale, fy=scale, interpolation=cv2.INTER_AREA); H, W = im.shape[:2]
    gray = cv2.cvtColor(im, cv2.COLOR_BGR2GRAY)
    # 1. dark page background / frame, connected to the border
    dark = (gray < 105).astype(np.uint8)
    dark = cv2.dilate(dark, np.ones((5, 5), np.uint8))
    ff = np.zeros((H + 2, W + 2), np.uint8)
    bg = np.zeros((H, W), np.uint8)
    for sx, sy in [(0, 0), (W-1, 0), (0, H-1), (W-1, H-1), (0, H//2), (W-1, H//2), (W//2, 0), (W//2, H-1)]:
        if dark[sy, sx]:
            tmp = dark.copy(); cv2.floodFill(tmp, ff.copy(), (sx, sy), 2)
            bg |= (tmp == 2).astype(np.uint8)
    bg = cv2.dilate(bg, np.ones((9, 9), np.uint8))
    # 2. area already covered by other sheets
    tl, tr, bl, br = corners(sh)
    M = np.array([tr - tl, bl - tl]).T; Minv = np.linalg.inv(M)
    cov = np.zeros((H, W), np.uint8)
    for k, o in d['sheets'].items():
        if k == key: continue
        oim = cv2.imread(f"{OTR}/{o['img']}", cv2.IMREAD_UNCHANGED)
        if oim is None: continue
        oh, ow = oim.shape[:2]
        oa = oim[..., 3] if oim.ndim == 3 and oim.shape[2] == 4 else np.full((oh, ow), 255, np.uint8)
        otl, otr_, obl, _ = corners(o)
        # neighbour pixel -> metres -> this sheet's pixel
        A = np.array([(otr_ - otl) / ow, (obl - otl) / oh]).T          # px -> m offset
        Bm = np.diag([W, H]) @ Minv                                      # m offset -> this px
        lin = Bm @ A
        off = Bm @ (otl - tl)
        warp = np.hstack([lin, off[:, None]]).astype(np.float32)
        w = cv2.warpAffine((oa > 128).astype(np.uint8), warp, (W, H), flags=cv2.INTER_NEAREST)
        cov |= w
    cov = cv2.erode(cov, np.ones((7, 7), np.uint8))
    alpha = np.where((bg | cov) > 0, 0, 255).astype(np.uint8)
    alpha = cv2.GaussianBlur(alpha, (5, 5), 0)
    rgba = cv2.cvtColor(im, cv2.COLOR_BGR2BGRA); rgba[..., 3] = alpha
    cv2.imwrite(f"{OTR}/{out}", rgba, [cv2.IMWRITE_WEBP_QUALITY, 88])
    sh['img'] = out
    print(key, out, f"transparent: bg {bg.mean():.2f} covered {cov.mean():.2f}")
json.dump(d, open(f"{OTR}/otr_geo_data.json", "w"))
