"""Remove interpolated (non-anchor) addresses that bridge a street crossing: consecutive anchors whose address
numbers jump >=20 while sitting <5 numbers/px apart-ish (>0.2 numbers per px) -- the hundred-block jump at an intersection."""
import csv,math,json,collections,sys
OTR='/home/claude/otr'
def flagged(files):
    g=collections.defaultdict(set)
    for f in files:
        for r in csv.DictReader(open(f)):
            try: g[(r['sheet'],r['block_id'])].add((int(r['address']),float(r['x']),float(r['y'])))
            except: pass
    out=[]
    for k,v in g.items():
        v=sorted(v); segs=[]
        for a,b in zip(v,v[1:]):
            gap=b[0]-a[0]; px=math.hypot(b[1]-a[1],b[2]-a[2]); segs.append((gap,gap/max(px,1),a[0],b[0]))
        med=sorted(x[1] for x in segs)[len(segs)//2] if segs else 0
        for gap,ratio,lo,hi in segs:
            # hundred-block jump: dense numbers per px, or clearly denser than the face's own median (>=40 numbers)
            if (gap>=20 and ratio>0.2) or (gap>=40 and ratio>0.1 and len(segs)>=2 and ratio>1.8*med): out.append((k,lo,hi))
    return out,{k:{x[0] for x in v} for k,v in g.items()}
if __name__=='__main__':
    files=sys.argv[1:]
    fl,anchors=flagged(files)
    D=json.load(open(f'{OTR}/otr_geo_data.json'))
    drop=set(); matched=0
    idx=collections.defaultdict(list)
    for i,a in enumerate(D['addresses']): idx[(a['sheet'],a['block_id'])].append(i)
    for k,lo,hi in fl:
        for i in idx.get(k,[]):
            a=D['addresses'][i]
            try: n=int(a['address'])
            except: continue
            if lo<n<hi and n not in anchors[k]:
                drop.add(i); matched+= 1 if a.get('census_by_year') else 0
    print('segments',len(fl),'dropping',len(drop),'of which census-matched',matched)
    D['addresses']=[a for i,a in enumerate(D['addresses']) if i not in drop]
    json.dump(D,open(f'{OTR}/otr_geo_data.json','w'),separators=(',',':')); print('total now',len(D['addresses']))
