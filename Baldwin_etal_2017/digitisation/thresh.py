import sys; sys.path.insert(0,'.')
from lib import *
ANG=np.deg2rad(np.arange(0,360,5)); RS=np.arange(0,22,0.25)
CT,ST=np.cos(ANG)[:,None],np.sin(ANG)[:,None]
def radial(dark,x,y):
    xx=np.rint(x+RS[None,:]*CT).astype(int); yy=np.rint(y+RS[None,:]*ST).astype(int)
    ok=(xx>=0)&(yy>=0)&(xx<dark.shape[1])&(yy<dark.shape[0])
    v=np.zeros(xx.shape,bool); v[ok]=dark[yy[ok],xx[ok]]
    # first False along each ray
    first=np.where((~v).any(1),(~v).argmax(1),len(RS))
    return RS[np.minimum(first,len(RS)-1)]*(first<len(RS))+(first>=len(RS))*RS[-1]
def fit_disc(a,x,y,search=2.0,q=30,dark=None):
    if dark is None: dark=a.min(2)<128
    best=None
    for dy in np.arange(-search,search+0.01,0.5):
        for dx in np.arange(-search,search+0.01,0.5):
            rs=radial(dark,x+dx,y+dy); v=np.percentile(rs,q)
            if best is None or v>best[0]+1e-9: best=(v,x+dx,y+dy,rs)
    v,cx,cy,rs=best
    r_est=float(np.median(np.sort(rs)[:len(rs)//2+6]))+0.5 if v>0 else 0.0
    return dict(cx=float(cx),cy=float(cy),r_q30=float(v),d=2*r_est,frac_dark_dirs=float((rs>0).mean()))
LADDER={11:dict(x=58.2,ys=[460.2,486,510,533.6,553.9,572.7,591.5,608.5,624.7,639.6,654.7,668.0,680.3,693.1,704.3,714.6,723.6,732.5,740.8,750.8]),
        12:dict(x=60.3,ys=[511.0,541.0,567.3,592.6,615.0,636.1,656.9,675.8,693.9,710.4,727.2,741.8,755.6,769.9,782.1,793.6,803.7,813.8,823.0,833.6])}
LABELLED={1:25,4:100,8:200,12:300,16:400,20:500}
def ladder(fig):
    a=load(fig); L=LADDER[fig]; out=[]
    for i,y in enumerate(L['ys']):
        f=fit_disc(a,L['x'],y,search=2); f['rung']=i+1; f['label_uA']=LABELLED.get(i+1); out.append(f)
    return out
def classify(d,lad,tol):
    D=np.array([l['d'] for l in lad]); rung=int(np.argmin(np.abs(D-d)))+1
    refs=[(l['label_uA'],l['d']) for l in lad if l['label_uA']]
    near=min(refs,key=lambda r:abs(r[1]-d))
    if abs(near[1]-d)<=tol: lo=hi=near[0]; txt=f'~{near[0]} (matches reference size within {tol:.1f} px)'
    elif d>refs[0][1]: lo,hi=None,refs[0][0]; txt=f'<= {refs[0][0]} (larger than largest reference)'
    elif d<refs[-1][1]: lo,hi=refs[-1][0],None; txt=f'>= {refs[-1][0]} (smaller than smallest reference)'
    else:
        for (u1,d1),(u2,d2) in zip(refs[:-1],refs[1:]):
            if d1>=d>=d2: lo,hi=u1,u2; break
        txt=f'{lo}-{hi}'
    return dict(rung=rung,rung_d=float(D[rung-1]),nearest_ref_uA=near[0],nearest_ref_d=near[1],int_lo=lo,int_hi=hi,interval=txt)
if __name__=='__main__':
    for fig in (11,12):
        for l in ladder(fig): print(fig,l['rung'],l['label_uA'],round(l['d'],2),round(l['cy'],1))

def fit_circle_pts(P):
    A=np.c_[2*P[:,0],2*P[:,1],np.ones(len(P))]; b=(P**2).sum(1)
    (cx,cy,c),*_=np.linalg.lstsq(A,b,rcond=None); r=np.sqrt(max(c+cx**2+cy**2,0)); return cx,cy,r
def fit_circle(a,x,y,dark=None,min_keep=0.35):
    if dark is None: dark=a.min(2)<128
    cx,cy=x,y; info=None
    for it in range(3):
        rs=radial(dark,cx,cy)
        if np.percentile(rs,50)==0: return dict(cx=x,cy=y,d=0.0,r=0.0,n_used=0,n_rays=len(rs),max_res=np.nan)
        P=np.c_[cx+rs*np.cos(ANG),cy+rs*np.sin(ANG)]
        keep=np.ones(len(P),bool); keep[rs==0]=False
        keep&= rs<=np.percentile(rs[rs>0],50)*1.6
        while True:
            ccx,ccy,r=fit_circle_pts(P[keep])
            res=np.hypot(P[:,0]-ccx,P[:,1]-ccy)-r
            rr=np.where(keep,res,-np.inf); j=int(np.argmax(rr))
            if rr[j]<=1.0 or keep.sum()<=max(6,min_keep*len(P)): break
            keep[j]=False
        if np.hypot(ccx-cx,ccy-cy)<0.3: cx,cy=ccx,ccy; break
        cx,cy=ccx,ccy
    return dict(cx=float(ccx),cy=float(ccy),r=float(r),d=float(2*r+1.0),n_used=int(keep.sum()),n_rays=len(P),max_res=float(np.abs(res[keep]).max()))

def fit_anchored(a,x,y,dark=None,seed_q=35):
    if dark is None: dark=a.min(2)<128
    rs=radial(dark,x,y)
    if (rs>0).mean()<0.5: return dict(cx=x,cy=y,r=0.0,d=0.0,n_used=0,shift=0.0,max_res=np.nan)
    X=np.c_[np.ones(len(ANG)),np.cos(ANG),np.sin(ANG)]
    sel=(rs>0)&(rs<=np.percentile(rs[rs>0],seed_q))
    for it in range(6):
        coef,*_=np.linalg.lstsq(X[sel],rs[sel],rcond=None)
        pred=X@coef; res=rs-pred
        new=(rs>0)&(res<=1.0)&(res>=-1.5)
        if (new==sel).all(): break
        sel=new
    r,ex,ey=coef
    return dict(cx=float(x+ex),cy=float(y+ey),r=float(r),d=float(2*r+1.0),n_used=int(sel.sum()),shift=float(np.hypot(ex,ey)),max_res=float(np.abs(res[sel]).max()))
