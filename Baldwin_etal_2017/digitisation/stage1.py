import sys, json; sys.path.insert(0,'.')
from lib import *; from config import PANELS, OFFS
def threshold_circles(a,bbox):
    x0,y0,x1,y1=bbox; sub=a[y0:y1,x0:x1]; W=sub.min(2)
    dark=W<110
    edt=ndi.distance_transform_edt(dark)
    mx=ndi.maximum_filter(edt,size=5)
    pk=np.argwhere((edt==mx)&(edt>=2.0))
    out=[]
    for y,x in pk:
        r=edt[y,x]
        yy,xx=np.mgrid[0:W.shape[0],0:W.shape[1]]
        out.append(dict(x=float(x+x0),y=float(y+y0),r_edt=float(r)))
    # merge peaks within 3 px (plateaus)
    m=[]
    for o in sorted(out,key=lambda o:-o['r_edt']):
        if all(np.hypot(o['x']-q['x'],o['y']-q['y'])>max(3,q['r_edt']) for q in m): m.append(o)
    return m
def detect_panel(fig,p):
    c=PANELS[fig][p]; a=load(fig)
    X=[dict(x=d['x'],y=d['y'],kind='x',score=d['score']) for d in detect_xs(a,c['bbox']) if d['score']>=0.55]
    if c['kind']=='threshold':
        D=[]
    else:
        D=[dict(x=d['x'],y=d['y'],kind='dot',score=d['score']) for d in detect_dots(a,c['bbox'],thr=0.5) if d['score']>0.7 and d['ring']<150]
    return D+X
def fit_affine(src,dst):
    A=np.c_[src,np.ones(len(src))]
    M,res,_,_=np.linalg.lstsq(A,dst,rcond=None)
    return M
def apply(M,pts): return np.c_[pts,np.ones(len(pts))]@M
if __name__=='__main__':
    det={}
    for fig,ps in PANELS.items():
        for p in ps: det[f'{fig}{p}']=detect_panel(fig,p)
    # registration: map each panel to its ref panel frame
    regs={}
    for fig,ps in PANELS.items():
        for p,c in ps.items():
            ref=c['ref']; key=f'{fig}{p}'
            if ref==p or c['kind']=='threshold': regs[key]=np.array([[1,0],[0,1],[0,0]],float); continue
            dx,dy=OFFS[fig][p]
            P=np.array([[d['x'],d['y']] for d in det[key]]); R=np.array([[d['x'],d['y']] for d in det[f'{fig}{ref}']])
            M=np.array([[1,0],[0,1],[-dx,-dy]],float)
            for it in range(3):
                Pm=apply(M,P); pairs=[]
                for i,q in enumerate(Pm):
                    dd=np.hypot(*(R-q).T); j=dd.argmin()
                    if dd[j]<(6 if it==0 else 3): pairs.append((i,j))
                src=P[[i for i,j in pairs]]; dst=R[[j for i,j in pairs]]
                M=fit_affine(src,dst)
            res=np.hypot(*(apply(M,src)-dst).T)
            print(key,'->',f'{fig}{ref}','pairs',len(pairs),'resid med %.2f max %.2f'%(np.median(res),res.max()),'M',M.round(4).tolist())
            regs[key]=M
    json.dump({k:[dict(d) for d in v] for k,v in det.items()},open('det_auto.json','w'),indent=0)
    # registrations frozen in regs_frozen.json (fitted 2026-12-03 from matched sites, residuals in stage1.log)
