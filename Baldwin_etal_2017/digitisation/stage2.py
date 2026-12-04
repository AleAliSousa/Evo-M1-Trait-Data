import sys, json; sys.path.insert(0,'.')
from lib import *; from config import PANELS
from stage1 import apply
det=json.load(open('det_auto.json'))
regs={k:np.array(v) for k,v in json.load(open('regs_frozen.json')).items()}
def inv(M):
    A=np.eye(3); A[:2,:2]=M[:2].T; A[:2,2]=M[2]
    Ai=np.linalg.inv(A); return np.r_[Ai[:2,:2].T,Ai[:2,2][None]]
CASES={}
for fig,ps in PANELS.items():
    for p,c in ps.items(): CASES.setdefault((fig,c['ref']),[]).append(p)
def union(fig,ref):
    pts=[]
    for p in CASES[(fig,ref)]:
        key=f'{fig}{p}'
        for i,d in enumerate(det[key]):
            q=apply(regs[key],np.array([[d['x'],d['y']]]))[0]
            pts.append((q[0],q[1],p,i,d['kind']))
    sites=[]
    for x,y,p,i,k in pts:
        for s in sites:
            if np.hypot(s['x']-x,s['y']-y)<4.5 and p not in s['m']:
                s['m'][p]=(i,k); n=len(s['m']); s['x']+= (x-s['x'])/n; s['y']+=(y-s['y'])/n; break
        else: sites.append(dict(x=x,y=y,m={p:(i,k)}))
    return sites
if __name__=='__main__':
    out={}
    for (fig,ref),pl in CASES.items():
        S=union(fig,ref)
        out[f'{fig}{ref}']=S
        print(fig,ref,pl,'union sites',len(S))
        for p in pl:
            key=f'{fig}{p}'; a=load(fig); bb=PANELS[fig][p]['bbox']
            Mi=inv(regs[key])
            marks=[]
            for j,s in enumerate(S):
                q=apply(Mi,np.array([[s['x'],s['y']]]))[0]
                if p in s['m']:
                    i,k=s['m'][p]
                    col=(255,0,0) if k=='x' else (0,170,255)
                    marks.append(dict(x=q[0],y=q[1],id=j,col=col,kind='x' if k=='x' else 'dot',r=8 if k!='circle' else 2*det[key][i].get('r_edt',3)+3))
                else:
                    marks.append(dict(x=q[0],y=q[1],id=j,col=(255,0,255),kind='dot',r=12))
            x0,y0,x1,y1=bb; ym=(y0+y1)//2
            overlay(a,(x0,y0,x1,ym+10),marks,2,f'rv_{key}_top.png')
            overlay(a,(x0,ym-10,x1,y1),marks,2,f'rv_{key}_bot.png')
    json.dump(out,open('union.json','w'))
