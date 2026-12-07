import sys,json; sys.path.insert(0,'.')
from kent_place import *
from sets import *
from PIL import Image
D=json.load(open('/home/claude/otr/otr_geo_data.json'))
def line(street,c1,c2):
    a=m(*X(street,c1)); b=m(*X(street,c2)); return a,b
def build(n):
    c,res=fit(SETS[n]); print(n,res.max().round(1))
    im=Image.open(SC+'m_%02d.jpg'%n).convert('RGB'); w0,h0=im.size
    W=1000;H=round(1000*h0/w0)
    out=im.resize((1400,round(1400*h0/w0)));w,h=out.size
    u=(np.arange(w)+.5)/w*W; v=(np.arange(h)+.5)/h*H
    uu,vv=np.meshgrid(u,v)
    z=c[0]*(uu-1j*vv)+c[1]; E=z.real; N=z.imag
    keep=(uu>14)&(uu<W-14)&(vv>14)&(vv<H-14)
    ctr=c[0]*complex(W/2,-H/2)+c[1]
    for (st,c1,c2) in CLIP[n]:
        a,b=line(st,c1,c2); d=b-a
        cr=lambda x,y: d[0]*(y-a[1])-d[1]*(x-a[0])
        keep&=np.sign(cr(E,N))==np.sign(cr(ctr.real,ctr.imag))
    a=np.where(keep,255,0).astype('uint8')
    rgba=out.convert('RGBA'); rgba.putalpha(Image.fromarray(a))
    p='geo/kent_%03d.webp'%n
    rgba.save('/home/claude/otr/'+p,quality=78)
    tl,tr,bl=corners(c,W,H)
    D['sheets']['k%03d'%n]={'img':p,'topleft':tl,'topright':tr,'bottomleft':bl}
for n in SETS: build(n)
# sheet 101: clip at Vine, keep east
import PIL
s=D['sheets']['full_101']; im=Image.open('/home/claude/otr/sheet101.jpg').convert('RGBA'); w,h=im.size
def M(p): return np.array([(p[1]-lon0)*kx,(p[0]-lat0)*ky])
tl,tr,bl=M(s['topleft']),M(s['topright']),M(s['bottomleft'])
uu=np.linspace(0,1,w)[None,:,None]; vv=np.linspace(0,1,h)[:,None,None]
P=tl+uu*(tr-tl)+vv*(bl-tl)
a,b=line('Vine St','W Court St','W 9th St'); d=b-a
cr=d[0]*(P[...,1]-a[1])-d[1]*(P[...,0]-a[0])
ctr=(tl+tr+bl+ (tr+bl-tl))/4
sg=np.sign(d[0]*(ctr[1]-a[1])-d[1]*(ctr[0]-a[0]))
im.putalpha(Image.fromarray(np.where(np.sign(cr)==sg,255,0).astype('uint8')))
im.save('/home/claude/otr/geo/sheet101_clip.png'); 
json.dump(D,open('/home/claude/otr/otr_geo_data.json','w'))
