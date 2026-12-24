"""Kent State 1934 variant of add_sheet.py: usage add_kent.py NNN (piece kNNN is the whole sheet, no SIFT).
usage: add_sheet.py SHEET VOL PIECE[,PIECE2]  -- anchors in data/otr_anchors_new_sheetSHEET.csv
number lots -> drop street-crossing fills -> GRF/IPUMS merge (+occ1950) -> SIFT full->piece -> place + summarize."""
import csv,cv2,json,subprocess,sys,numpy as np
from collections import defaultdict
from PIL import Image
Image.MAX_IMAGE_PIXELS=None
OTR='/home/claude/otr'; S='/tmp/claude-0/-home-claude/c86972de-12b7-563c-9738-b8020d1cd326/scratchpad'
sys.path.insert(0,OTR+'/scripts')
from geo_lib import summarize, YEARS, affine_latlon
from drop_crossings import flagged
n=sys.argv[1]; vol=None; pieces=['k'+n]
FULLW,FULLH=6639,7735  # scan size used in the anchor tool (anchors rescaled to 1648 wide)
A=f'{OTR}/data/otr_anchors_new_sheet{n}.csv'; AD=f'{OTR}/data/otr_addresses_{n}.csv'
sh=f'kent1934_sheet{n}.jpg'
subprocess.run(['python3',OTR+'/scripts/number_lots.py',A,AD],check=True)
fl,anch=flagged([A])
rows=list(csv.DictReader(open(AD)))
keep=[r for r in rows if not any((r['sheet'],r['block_id'])==fk and lo<int(r['address'])<hi and int(r['address']) not in anch[fk] for fk,lo,hi in fl)]
print('fill rows',len(rows),'->',len(keep),'after dropping',len(fl),'crossings')
with open(AD,'w',newline='') as fh:
    w=csv.DictWriter(fh,fieldnames=rows[0].keys()); w.writeheader(); w.writerows(keep)
G=f'{S}/grf/CincinnatiOH'
out9=f'{OTR}/data/otr_ipums_all_years_{n}_raw.csv'
subprocess.run(['python3',OTR+'/scripts/merge_ipums.py',AD,G,f'{S}/ipums_raw/usa_combined_1900_1940.dat',OTR+'/data/usa_00009.do',out9],check=True,capture_output=True)
subprocess.run(['python3',OTR+'/scripts/merge_ipums.py',AD,G,f'{S}/ipums_raw/usa_00011.dat',OTR+'/data/usa_00011.do',f'/tmp/ip11_{n}.csv'],check=True,capture_output=True)
ip11={(r['year'],r['histid'],r['pernum']):r for r in csv.DictReader(open(f'/tmp/ip11_{n}.csv'))}
pr=list(csv.DictReader(open(out9)))
for r in pr:
    q=ip11.get((r['year'],r['histid'],r['pernum']),{})
    for c in ('occ1950','ind1950','occscore'): r[c]=q.get(c,'')
OUT=f'{OTR}/data/otr_ipums_all_years_{n}.csv'
with open(OUT,'w',newline='') as fh:
    w=csv.DictWriter(fh,fieldnames=list(pr[0].keys())); w.writeheader(); w.writerows(pr)
print('person rows',len(pr))
dims={'k'+n:(1648,round(FULLH*1648/FULLW))}
M={'k'+n:np.array([[1,0,0],[0,1,0]],float)}
D=json.load(open(f'{OTR}/otr_geo_data.json'))
D['addresses']=[a for a in D['addresses'] if a['sheet']!=sh]
by=defaultdict(list)
for r in pr: by[(r['sheet'],r['block_id'],r['address'],r['year'])].append(r)
added=out=0
for a in keep:
    x,y=float(a['x']),float(a['y']); hit=None
    for code in pieces:
        m=M[code]; px=m[0][0]*x+m[0][1]*y+m[0][2]; py=m[1][0]*x+m[1][1]*y+m[1][2]; W,H=dims[code]
        if 0<=px<=W and 0<=py<=H: hit=(code,px/W,py/H); break
    if not hit: out+=1; continue
    c,u,v=hit
    e={'sheet':sh,'block_id':a['block_id'],'street':a['street'].replace('|',' / '),'address':a['address'],'latlon':[round(t,7) for t in affine_latlon(u,v,D['sheets'][c])]}
    cy={yr:summarize(by[(sh,a['block_id'],a['address'],yr)]) for yr in YEARS if by.get((sh,a['block_id'],a['address'],yr))}
    if cy: e['census_by_year']=cy
    D['addresses'].append(e); added+=1
print('added',added,'outside piece',out,'matched',sum(1 for a in D['addresses'] if a['sheet']==sh and a.get('census_by_year')),'total',len(D['addresses']))
json.dump(D,open(f'{OTR}/otr_geo_data.json','w'),separators=(',',':'))
