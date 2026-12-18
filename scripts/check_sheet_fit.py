"""Auto-check how well each sheet's address points sit on the modern TIGER street centrelines OF THEIR OWN STREET.
Each point is matched to the road with the same (normalised) name; points sit at lot fronts, so on a correct placement
every point is about the same distance from its street.  A sheet is shifted (dE,dN metres, grid search) to minimise the
robust spread of those distances.  usage: check_sheet_fit.py [sheet-substring ...]"""
import json,math,re,sys,numpy as np
from collections import defaultdict
LAT0=39.12; kx=111320*math.cos(math.radians(LAT0)); ky=110540
SUF={'st','street','ave','avenue','aly','alley','pl','place','ct','ln','dr','rd','way','ter','blvd','sq'}
ALIAS={'bremen':'republic','breman':'republic','conroy':'klotter','plum':'central pkwy'}
def core(name):
    t=re.sub(r"[.,]",'',name).lower().split()
    if t and t[0] in('e','w','n','s','east','west','north','south'): t=t[1:]
    pk=bool(t) and t[-1] in('pkwy','parkway','parkways')
    if t and (t[-1] in SUF or pk): t=t[:-1]
    c=' '.join(t).replace('mc millan','mcmicken').replace('mc ','mc')
    c=ALIAS.get(c,c)
    return 'central pkwy' if (pk and c=='central') else c
def load():
    D=json.load(open('/home/claude/otr/otr_geo_data.json'))
    R=json.load(open('/home/claude/otr/data/tiger_roads_otr_raw.geojson'))
    roads=defaultdict(list)
    for f in R['features']:
        if f['geometry']['type']!='LineString': continue
        c=np.array(f['geometry']['coordinates']); xy=np.c_[(c[:,0]+84.52)*kx,(c[:,1]-LAT0)*ky]
        roads[core(str(f['properties'].get('NAME')))].append(xy)
    return D,roads
def fit(pts_streets,roads,grid=((6,48),(2,6))):
    # pts_streets: list of (x,y,street_core); returns (spread0,med0,best(spread,dx,dy,med),n)
    groups=defaultdict(list)
    for x,y,c in pts_streets:
        if c in roads: groups[c].append((x,y))
    if sum(len(v) for v in groups.values())<25: return None
    seg={c:(np.vstack([np.c_[a[:-1],a[1:]] for a in roads[c]])) for c in groups}
    P={c:np.array(v) for c,v in groups.items()}
    def score(t):
        ds=[]
        for c,p in P.items():
            s=seg[c]; A=s[:,:2]; B=s[:,2:]; AB=B-A; L2=(AB**2).sum(1)+1e-9
            q=(p+t)[:,None,:]; tt=np.clip(((q-A)*AB).sum(2)/L2,0,1); r=A+tt[...,None]*AB
            ds.append(np.sqrt(((q-r)**2).sum(2)).min(1))
        d=np.concatenate(ds); m=np.median(d); return np.median(np.abs(d-m)),m
    s0,m0=score(np.zeros(2)); best=(s0,0,0,m0)
    cx=cy=0
    for step,rng in grid:
        if step!=grid[0][0]: cx,cy=best[1],best[2]
        for dx in range(cx-rng,cx+rng+1,step):
            for dy in range(cy-rng,cy+rng+1,step):
                s,m=score(np.array([dx,dy],float))
                if s<best[0]-1e-6: best=(s,dx,dy,m)
    return s0,m0,best,sum(len(v) for v in P.values())
if __name__=='__main__':
    D,roads=load(); by=defaultdict(list)
    for a in D['addresses']:
        if a.get('latlon'): by[a['sheet']].append(((a['latlon'][1]+84.52)*kx,(a['latlon'][0]-LAT0)*ky,core(a['street'].split(' / ')[0])))
    for sh,pts in sorted(by.items()):
        if len(sys.argv)>1 and not any(k in sh for k in sys.argv[1:]): continue
        pts=pts[::max(1,len(pts)//220)]
        r=fit(pts,roads)
        if r: print('%-24s n=%3d spread now %.1f (median %.1f) -> E%+d N%+d spread %.1f'%(sh,r[3],r[0],r[1],r[2][1],r[2][2],r[2][0]),flush=True)
