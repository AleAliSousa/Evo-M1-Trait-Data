import os
import numpy as np
from PIL import Image, ImageDraw, ImageFont
from scipy import ndimage as ndi
IMG={}
def load(fig):
    if fig not in IMG:
        IMG[fig]=np.asarray(Image.open(os.path.join(os.path.dirname(os.path.abspath(__file__)),f'fig{fig}_native.png')).convert('RGB')).astype(float)
    return IMG[fig]

def ncc(W, T):
    from scipy.signal import fftconvolve
    T=T-T.mean(); T/=np.sqrt((T**2).sum())
    h,w=T.shape
    num=fftconvolve(W, T[::-1,::-1], mode='same')
    ones=np.ones_like(T)
    mu=ndi.uniform_filter(W,size=T.shape)
    mu2=ndi.uniform_filter(W**2,size=T.shape)
    sd=np.sqrt(np.maximum(mu2-mu**2,1e-6)*T.size)
    return num/sd

def disk(r):
    yy,xx=np.mgrid[-r:r+1,-r:r+1]; return yy,xx

def dot_template():
    yy,xx=disk(5); rr=np.hypot(yy,xx)
    return np.where(rr<=2.6,255.0,60.0)

def x_template(h=4,r=5):
    yy,xx=disk(r)
    d1=np.abs(yy-xx)/np.sqrt(2); d2=np.abs(yy+xx)/np.sqrt(2)
    on=((d1<=0.9)|(d2<=0.9))&(np.abs(yy)<=h)&(np.abs(xx)<=h)
    return np.where(on,160.0,230.0)

def detect_dots(a, bbox, thr=0.55, min_core=205, min_contrast=45):
    x0,y0,x1,y1=bbox
    sub=a[y0:y1,x0:x1]; W=sub.min(2); S=sub.max(2)-sub.min(2)
    sc=ncc(W,dot_template())
    core=ndi.uniform_filter(W,3)
    yy,xx=disk(6); rr=np.hypot(yy,xx); ring=((rr>=4)&(rr<=6)).astype(float); ring/=ring.sum()
    ringm=ndi.convolve(W,ring,mode='nearest')
    Score=sc.copy()
    cand=(sc>thr)&(core>=min_core)&(core-ringm>=min_contrast)
    mx=ndi.maximum_filter(np.where(cand,sc,-9),size=7)
    pk=np.argwhere(cand&(sc==mx))
    out=[]
    for y,x in pk:
        # refine centroid: weighted by W above 200 in 7x7
        ys,xs=slice(max(y-3,0),min(y+4,W.shape[0])),slice(max(x-3,0),min(x+4,W.shape[1]))
        w=np.clip(W[ys,xs]-190,0,None)+1e-6
        gy,gx=np.mgrid[ys,xs]
        cy=(w*gy).sum()/w.sum(); cx=(w*gx).sum()/w.sum()
        out.append(dict(x=cx+x0,y=cy+y0,score=float(sc[y,x]),core=float(core[y,x]),ring=float(ringm[y,x])))
    return out

def detect_xs(a, bbox, thr=0.5):
    x0,y0,x1,y1=bbox
    sub=a[y0:y1,x0:x1]; W=sub.min(2); S=sub.max(2)-sub.min(2)
    sc=np.maximum(ncc(W,x_template(4,5)),ncc(W,x_template(3,4)))
    mn=ndi.minimum_filter(W,size=5)
    bg=ndi.maximum_filter(W,size=11)
    Sm=ndi.maximum_filter(S,size=7)
    cand=(sc>thr)&(mn>=120)&(mn<=200)&(bg>=205)&(Sm<45)
    mx=ndi.maximum_filter(np.where(cand,sc,-9),size=9)
    pk=np.argwhere(cand&(sc==mx))
    return [dict(x=float(x+x0),y=float(y+y0),score=float(sc[y,x]),mn=float(mn[y,x])) for y,x in pk]

COL={'auto':(0,200,255),'manual_added':(255,0,255),'manual_adjusted':(255,140,0),'x':(255,0,0),'unclear':(0,0,0)}
def overlay(a, bbox, sites, scale, out, label=True):
    x0,y0,x1,y1=bbox
    im=Image.fromarray(a[y0:y1,x0:x1].astype(np.uint8)).resize(((x1-x0)*scale,(y1-y0)*scale),Image.NEAREST)
    d=ImageDraw.Draw(im)
    for s in sites:
        X=(s['x']-x0+0.5)*scale; Y=(s['y']-y0+0.5)*scale
        c=s.get('col',(0,200,255)); r=s.get('r',5)*scale/2+2
        if s.get('kind')=='x':
            d.rectangle([X-r,Y-r,X+r,Y+r],outline=c,width=2)
        else:
            d.ellipse([X-r,Y-r,X+r,Y+r],outline=c,width=2)
        if label: d.text((X+r+1,Y-r-4),str(s.get('id','')),fill=c)
    im.save(out)

def overlay_grid(a, bbox, sites, scale, out, grid=20):
    x0,y0,x1,y1=bbox
    im=Image.fromarray(a[y0:y1,x0:x1].astype(np.uint8)).resize(((x1-x0)*scale,(y1-y0)*scale),Image.NEAREST)
    d=ImageDraw.Draw(im)
    for x in range((x0//grid+1)*grid,x1,grid):
        X=(x-x0)*scale; d.line([(X,0),(X,im.size[1])],fill=(120,120,120) if x%100 else (0,0,0),width=1)
        d.text((X+2,1),str(x),fill=(0,0,0))
    for y in range((y0//grid+1)*grid,y1,grid):
        Y=(y-y0)*scale; d.line([(0,Y),(im.size[0],Y)],fill=(120,120,120) if y%100 else (0,0,0),width=1)
        d.text((1,Y+1),str(y),fill=(0,0,0))
    for s in sites:
        X=(s['x']-x0+0.5)*scale; Y=(s['y']-y0+0.5)*scale
        c=s.get('col',(0,200,255)); r=s.get('r',5)*scale/2+2
        if s.get('kind')=='x':
            d.rectangle([X-r-1,Y-r-1,X+r+1,Y+r+1],outline=(255,255,255),width=1)
            d.rectangle([X-r,Y-r,X+r,Y+r],outline=c,width=1)
        else:
            d.ellipse([X-r-1,Y-r-1,X+r+1,Y+r+1],outline=(0,0,0),width=1)
            d.ellipse([X-r,Y-r,X+r,Y+r],outline=c,width=2)
        tx,ty=X+r,Y-r-8
        for ox,oy in ((-1,0),(1,0),(0,-1),(0,1)): d.text((tx+ox,ty+oy),str(s.get('id','')),fill=(255,255,255))
        d.text((tx,ty),str(s.get('id','')),fill=(0,0,0))
    im.save(out)

def snap(a, x, y, kind, rad=4):
    x0,y0=int(x)-12,int(y)-12
    sub=a[y0:y0+25,x0:x0+25]; W=sub.min(2)
    if kind=='x':
        sc=np.maximum(ncc(W,x_template(4,5)),ncc(W,x_template(3,4)))
    else:
        sc=ncc(W,dot_template())
    yy,xx=np.mgrid[0:25,0:25]
    m=np.hypot(yy-12-(y-int(y)),xx-12-(x-int(x)))<=rad
    s=np.where(m,sc,-9); j=np.unravel_index(s.argmax(),s.shape)
    if kind!='x':
        ys,xs=slice(j[0]-3,j[0]+4),slice(j[1]-3,j[1]+4)
        w=np.clip(W[ys,xs]-190,0,None)+1e-6; gy,gx=np.mgrid[ys,xs]
        return float((w*gx).sum()/w.sum()+x0), float((w*gy).sum()/w.sum()+y0), float(sc[j])
    return float(j[1]+x0), float(j[0]+y0), float(sc[j])

def ring_template(r=3.6,w=1.1,R=7):
    yy,xx=disk(R); rr=np.hypot(yy,xx)
    return np.where(np.abs(rr-r)<=w,40.0,250.0)
def detect_open(a,bbox,thr=0.6):
    x0,y0,x1,y1=bbox; W=a[y0:y1,x0:x1].min(2)
    sc=np.maximum.reduce([ncc(W,ring_template(r,1.1,R)) for r,R in ((3.0,7),(3.6,7),(4.2,7),(4.8,8),(5.4,8))])
    cen=ndi.uniform_filter(W,3)
    cand=(sc>thr)&(cen>200)
    mx=ndi.maximum_filter(np.where(cand,sc,-9),size=7)
    return [dict(x=float(x+x0),y=float(y+y0),score=float(sc[y,x])) for y,x in np.argwhere(cand&(sc==mx))]
