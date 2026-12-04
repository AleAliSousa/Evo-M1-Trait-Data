import sys
from PIL import Image, ImageDraw
# usage: zoom.py img x0 y0 x1 y1 scale out [grid]
img=Image.open(sys.argv[1]).convert('RGB')
x0,y0,x1,y1=map(int,sys.argv[2:6]); s=int(sys.argv[6]); out=sys.argv[7]
c=img.crop((x0,y0,x1,y1)).resize(((x1-x0)*s,(y1-y0)*s),Image.NEAREST)
if len(sys.argv)>8:
    g=int(sys.argv[8]); d=ImageDraw.Draw(c)
    for x in range((x0//g+1)*g,x1,g):
        d.line([( (x-x0)*s,0),((x-x0)*s,c.size[1])],fill=(0,0,0) if x%100 else (255,0,0),width=1)
        d.text(((x-x0)*s+2,2),str(x),fill=(0,0,0))
    for y in range((y0//g+1)*g,y1,g):
        d.line([(0,(y-y0)*s),(c.size[0],(y-y0)*s)],fill=(0,0,0) if y%100 else (255,0,0),width=1)
        d.text((2,(y-y0)*s+2),str(y),fill=(0,0,0))
c.save(out)
