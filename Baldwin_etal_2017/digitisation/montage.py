import sys, json; sys.path.insert(0,'.')
from lib import *
from PIL import Image, ImageDraw
def montage(items, out, half=16, sc=6, ncol=4):
    tiles=[]
    for lab,fig,x,y in items:
        a=load(fig); x0,y0=int(round(x))-half,int(round(y))-half
        c=Image.fromarray(a[y0:y0+2*half,x0:x0+2*half].astype(np.uint8)).resize((2*half*sc,2*half*sc),Image.NEAREST)
        d=ImageDraw.Draw(c); X=(x-x0+0.5)*sc; Y=(y-y0+0.5)*sc
        d.line([(X-8,Y),(X-3,Y)],fill=(255,0,255),width=2); d.line([(X+3,Y),(X+8,Y)],fill=(255,0,255),width=2)
        d.rectangle([0,0,2*half*sc,14],fill=(255,255,255)); d.text((2,1),lab,fill=(0,0,0))
        tiles.append(c)
    n=len(tiles); nr=(n+ncol-1)//ncol; T=2*half*sc
    M=Image.new('RGB',(ncol*(T+4),nr*(T+4)),(0,0,0))
    for i,t in enumerate(tiles): M.paste(t,((i%ncol)*(T+4),(i//ncol)*(T+4)))
    M.save(out)
if __name__=='__main__':
    sites=json.load(open('sites_cur.json'))
    keys=sys.argv[2:]; items=[]
    for k in keys:
        for t in sites[k]:
            if t['kind']=='ghost': items.append((f'{k} {t["x"]:.0f},{t["y"]:.0f}',int(k[:-1]),t['x'],t['y']))
    print(len(items)); montage(items,sys.argv[1])
