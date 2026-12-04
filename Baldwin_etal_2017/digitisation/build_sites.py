import sys, json, csv, os; sys.path.insert(0,'.')
from lib import *; from config import PANELS
from stage1 import apply
from stage2 import inv, CASES
det=json.load(open('det_auto.json'))
regs={k:np.array(v) for k,v in json.load(open('regs_frozen.json')).items()}
edits=list(csv.DictReader(open('manual_edits.csv'))) if os.path.exists('manual_edits.csv') else []
def build():
    sites={}; deferred=[]
    for fig,ps in PANELS.items():
        for p,c in ps.items():
            key=f'{fig}{p}'; a=load(fig)
            L=[dict(x=d['x'],y=d['y'],kind=d['kind'],how='auto',r=8 if d['kind'] in('dot','x') else 2*d.get('r_edt',3)+3, r_edt=d.get('r_edt')) for d in det[key]]
            for e in edits:
                if e['fig']!=str(fig) or e['panel']!=p: continue
                x,y=float(e['x']),float(e['y'])
                if e['action']=='remove':
                    dd=[np.hypot(s['x']-x,s['y']-y) for s in L]; j=int(np.argmin(dd))
                    assert dd[j]<6, (e,dd[j]); L.pop(j)
                elif e['action']=='add' and e.get('snap')=='2':
                    deferred.append((key,e)); continue
                elif e['action']=='add':
                    k=e['kind']
                    if e.get('snap','1')=='1' and k in('dot','x'):
                        sx,sy,sc=snap(a,x,y,k); 
                        if np.hypot(sx-x,sy-y)<=4: x,y=sx,sy
                    dd=[np.hypot(s['x']-x,s['y']-y) for s in L]
                    assert not dd or min(dd)>=4, ('duplicate add',e,min(dd))
                    L.append(dict(x=x,y=y,kind=k,how='manual_added',note=e['note'],r=8))
                elif e['action']=='kind':  # relabel nearest
                    dd=[np.hypot(s['x']-x,s['y']-y) for s in L]; j=int(np.argmin(dd)); assert dd[j]<6,(e,dd[j])
                    L[j]['kind']=e['kind']; L[j]['how']='manual_adjusted'; L[j]['note']=e['note']
                elif e['action']=='move':
                    dd=[np.hypot(s['x']-x,s['y']-y) for s in L]; j=int(np.argmin(dd)); assert dd[j]<8,(e,dd[j])
                    L[j]['x'],L[j]['y']=float(e['x2']),float(e['y2']); L[j]['how']='manual_adjusted'; L[j]['note']=e['note']
            L.sort(key=lambda s:(round(s['y']/6),s['x']))
            for i,s in enumerate(L): s['id']=i+1
            sites[key]=L
    # ghosts
    for (fig,ref),pl in CASES.items():
        allp=[]
        for p in pl:
            key=f'{fig}{p}'
            for s in sites[key]:
                q=apply(regs[key],np.array([[s['x'],s['y']]]))[0]; allp.append((q,p))
        for p in pl:
            key=f'{fig}{p}'; Mi=inv(regs[key])
            mine=np.array([apply(regs[key],np.array([[s['x'],s['y']]]))[0] for s in sites[key] if s['kind']!='ghost'])
            gh=[]
            for q,pp in allp:
                if pp==p: continue
                if len(mine) and np.hypot(*(mine-q).T).min()<5: continue
                if any(np.hypot(g[0]-q[0],g[1]-q[1])<5 for g in gh): continue
                gh.append(q)
            for q in gh:
                z=apply(Mi,np.array([q]))[0]
                sites[key].append(dict(x=z[0],y=z[1],kind='ghost',how='ghost',id='g',r=13))
    for key,e in deferred:
        x,y=float(e['x']),float(e['y'])
        G=[g for g in sites[key] if g['kind']=='ghost']
        dd=[np.hypot(g['x']-x,g['y']-y) for g in G]; j=int(np.argmin(dd)); assert dd[j]<7,('no ghost',e,dd[j])
        G[j].update(kind=e['kind'],how='manual_added',note=e['note'],r=8)
    for key,L in sites.items():
        real=[s for s in L if s['kind']!='ghost']; gh=[s for s in L if s['kind']=='ghost']
        real.sort(key=lambda s:(round(s['y']/6),s['x']))
        for i,s in enumerate(real): s['id']=i+1
        sites[key]=real+gh
    return sites
if __name__=='__main__':
    s=build(); json.dump(s,open('sites_cur.json','w'))
    for k,v in s.items():
        n={}
        for t in v: n[t['kind']]=n.get(t['kind'],0)+1
        print(k,n)
