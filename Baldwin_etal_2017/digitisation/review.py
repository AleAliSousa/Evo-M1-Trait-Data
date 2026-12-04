import sys, json; sys.path.insert(0,'.')
from lib import *; from config import PANELS
from stage1 import apply

# usage: review.py fig panel x0 y0 x1 y1 scale out  (uses current sites file)
fig=int(sys.argv[1]); p=sys.argv[2]; x0,y0,x1,y1=map(int,sys.argv[3:7]); sc=int(sys.argv[7]); out=sys.argv[8]
sites=json.load(open('sites_cur.json')) if len(sys.argv)<10 else json.load(open(sys.argv[9]))
a=load(fig); marks=[]
for s in sites.get(f'{fig}{p}',[]):
    col={'dot':(255,255,255),'x':(255,0,0),'circle':(255,0,0),'open':(0,200,0),'ghost':(255,0,255),'tile_only':(255,140,0)}.get(s['kind'],(0,0,0))
    if s.get('how','auto')=='manual_added' and s['kind'] in ('dot','x'): col=(255,140,0)
    marks.append(dict(x=s['x'],y=s['y'],id=s['id'],col=col,kind='x' if s['kind']=='x' else 'dot',r=s.get('r',8)))
overlay_grid(a,(x0,y0,x1,y1),marks,sc,out)
