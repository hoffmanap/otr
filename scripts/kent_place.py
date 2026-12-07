import json, numpy as np, sys
from PIL import Image
from shapely.geometry import shape
from shapely.ops import unary_union
SC='/tmp/claude-0/-home-claude/c86972de-12b7-563c-9738-b8020d1cd326/scratchpad/kent/'
lat0,lon0=39.1055,-84.517
kx=111320*np.cos(np.radians(lat0)); ky=110574
r=json.load(open('/home/claude/otr/data/tiger_roads_otr_raw.geojson'))
G={}
for f in r['features']:
    n=f['properties']['NAME']
    if n: G.setdefault(n,[]).append(shape(f['geometry']))
U={k:unary_union(v) for k,v in G.items()}
def X(a,b):
    i=U[a].intersection(U[b])
    ps=list(i.geoms) if hasattr(i,'geoms') else [i]
    ps=[p for p in ps if not p.is_empty and p.geom_type=='Point']
    return (ps[0].y,ps[0].x) if ps else None
def m(lat,lon): return np.array([(lon-lon0)*kx,(lat-lat0)*ky])
def fit(pts):  # pts: ((px,py),(a,b)) streets
    z=[];w=[]
    for (px,py),(a,b) in pts:
        ll=X(a,b)
        if ll is None: print('missing',a,b); continue
        z.append(complex(px,-py)); w.append(complex(*m(*ll)))
    z=np.array(z);w=np.array(w);A=np.vstack([z,np.ones(len(z))]).T
    c=np.linalg.lstsq(A,w,rcond=None)[0]
    res=np.abs(A@c-w); return c,res
def corners(c,W,H):
    def ll(x,y):
        q=c[0]*complex(x,-y)+c[1]; return [lat0+q.imag/ky, lon0+q.real/kx]
    return ll(0,0),ll(W,0),ll(0,H)
