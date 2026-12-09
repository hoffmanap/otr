"""Add anchored addresses for LOC vol025 sheets 154 and 157 to otr_geo_data.json.
Anchors are in 1648-px-wide scan coordinates; full->piece affines come from SIFT+RANSAC (see match.json)."""
import csv, json, sys
from collections import defaultdict
sys.path.insert(0,'/home/claude/otr/scripts')
from geo_lib import summarize, YEARS, affine_latlon
from PIL import Image
OTR='/home/claude/otr'
M=json.load(open('/tmp/claude-0/-home-claude/c86972de-12b7-563c-9738-b8020d1cd326/scratchpad/match.json'))
PIECES={'vol025_sheet154.jpg':['154a'],'vol025_sheet157.jpg':['157a','157b']}
D=json.load(open(f'{OTR}/otr_geo_data.json'))
D['addresses']=[a for a in D['addresses'] if a['sheet'] not in PIECES]
dims={k:Image.open(f'{OTR}/geo/vol_{k}.png').size for k in M}
by=defaultdict(list)
for r in csv.DictReader(open(f'{OTR}/data/otr_ipums_all_years_154_157.csv')): by[(r['sheet'],r['block_id'],r['address'],r['year'])].append(r)
n=0;drop=0
for a in csv.DictReader(open(f'{OTR}/data/otr_addresses_154_157.csv')):
    x,y=float(a['x']),float(a['y']); hit=None
    for code in PIECES[a['sheet']]:
        m=M[code]; px=m[0][0]*x+m[0][1]*y+m[0][2]; py=m[1][0]*x+m[1][1]*y+m[1][3-1]
        w,h=dims[code]
        if 0<=px<=w and 0<=py<=h: hit=(code,px/w,py/h); break
    if not hit: drop+=1; continue
    code,u,v=hit
    e={'sheet':a['sheet'],'block_id':a['block_id'],'street':a['street'],'address':a['address'],'latlon':affine_latlon(u,v,D['sheets'][code])}
    cy={}
    for yr in YEARS:
        recs=by.get((a['sheet'],a['block_id'],a['address'],yr),[])
        if recs: cy[yr]=summarize(recs)
    if cy: e['census_by_year']=cy
    D['addresses'].append(e); n+=1
print('added',n,'dropped outside piece',drop,'total',len(D['addresses']))
json.dump(D,open(f'{OTR}/otr_geo_data.json','w'))
