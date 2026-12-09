import csv,json,sys,numpy as np
from collections import defaultdict
sys.path.insert(0,'/home/claude/otr/scripts')
from number_lots import number_block
from geo_lib import summarize, YEARS
OTR='/home/claude/otr'; SH='vol025_sheet151.jpg'; BLK='walnut_14th_n'
D=json.load(open(f'{OTR}/otr_geo_data.json'))
rows=[r for r in csv.DictReader(open(f'{OTR}/data/otr_anchors_17sheets.csv')) if r['sheet']==SH and r['block_id']==BLK]
anch=[{'address':int(r['address']),'x':float(r['x']),'y':float(r['y']),'street':r['street']} for r in rows]
new=number_block(SH,BLK,anch)
# fit px->latlon from other sheet-151 faces (address csv x,y <-> data latlon)
pos={(a['block_id'],str(a['address'])):a['latlon'] for a in D['addresses'] if a['sheet']==SH and a['block_id']!=BLK}
P=[];L=[]
for r in csv.DictReader(open(f'{OTR}/data/otr_addresses_17sheets.csv')):
    if r['sheet']==SH and r['block_id']!=BLK and (r['block_id'],r['address']) in pos:
        P.append([float(r['x']),float(r['y']),1]); L.append(pos[(r['block_id'],r['address'])])
P=np.array(P);L=np.array(L); coef,*_=np.linalg.lstsq(P,L,rcond=None)
res=np.abs(P@coef-L).max(axis=0)*111000; print('fit n',len(P),'max err m',res)
by=defaultdict(list)
for r in csv.DictReader(open(f'{OTR}/data/otr_ipums_all_years_17sheets.csv')): 
    if r['sheet']==SH and r['block_id']==BLK: by[(r['address'],r['year'])].append(r)
old=[a for a in D['addresses'] if a['sheet']==SH and a['block_id']==BLK]
D['addresses']=[a for a in D['addresses'] if not(a['sheet']==SH and a['block_id']==BLK)]
nm=0
for a in new:
    ll=(np.array([a['x'],a['y'],1])@coef).tolist()
    e={'sheet':SH,'block_id':BLK,'street':a['street'],'address':str(a['address']),'latlon':ll}
    cy={yr:summarize(by[(str(a['address']),yr)]) for yr in YEARS if by.get((str(a['address']),yr))}
    if cy: e['census_by_year']=cy; nm+=1
    D['addresses'].append(e)
print('old',len(old),'matched',sum(1 for a in old if a.get('census_by_year')),'new',len(new),'matched',nm)
json.dump(D,open(f'{OTR}/otr_geo_data.json','w'))
