"""usage: add_sheet.py SHEET VOL PIECE[,PIECE2]  -- anchors in data/otr_anchors_new_sheetSHEET.csv
number lots -> drop street-crossing fills -> GRF/IPUMS merge (+occ1950) -> SIFT full->piece -> place + summarize."""
import csv,cv2,json,subprocess,sys,numpy as np
from collections import defaultdict
from PIL import Image
Image.MAX_IMAGE_PIXELS=None
OTR='/home/claude/otr'; S='/tmp/claude-0/-home-claude/c86972de-12b7-563c-9738-b8020d1cd326/scratchpad'
sys.path.insert(0,OTR+'/scripts')
from geo_lib import summarize, YEARS, affine_latlon
from drop_crossings import flagged
n,vol,pieces=sys.argv[1],sys.argv[2],sys.argv[3].split(',')
A=f'{OTR}/data/otr_anchors_new_sheet{n}.csv'; AD=f'{OTR}/data/otr_addresses_{n}.csv'
sh=f'vol0{vol}_sheet{n}.jpg'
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
im=cv2.imread(f'{S}/full/vol0{vol}_sheet{n}_fullres.jpg',cv2.IMREAD_GRAYSCALE); h,wd=im.shape; full=cv2.resize(im,(1648,round(h*1648/wd)))
M={}; dims={}
for code in pieces:
    pil=Image.open(OTR+'/'+json.load(open(f'{OTR}/otr_geo_data.json'))['sheets'][code]['img']).convert('RGBA'); a=np.array(pil); dims[code]=pil.size
    p=cv2.cvtColor(a[...,:3],cv2.COLOR_RGB2GRAY); mk=(a[...,3]>0).astype('uint8')*255
    sift=cv2.SIFT_create(6000); k1,d1=sift.detectAndCompute(full,None); k2,d2=sift.detectAndCompute(p,mk)
    m=cv2.BFMatcher().knnMatch(d1,d2,k=2); good=[x for x,y in m if x.distance<0.75*y.distance]
    src=np.float32([k1[g.queryIdx].pt for g in good]); dst=np.float32([k2[g.trainIdx].pt for g in good])
    Mx,inl=cv2.estimateAffinePartial2D(src,dst,ransacReprojThreshold=4,maxIters=5000); M[code]=Mx
    print(code,'inliers',int(inl.sum()),'of',len(good),'scale',Mx[0][0])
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
