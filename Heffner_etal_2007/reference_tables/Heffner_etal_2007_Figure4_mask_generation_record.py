"""Construction record for the reviewed retinal mask. Never writes item tables.
Requires scipy/scikit-image; output is explicitly separate from frozen sources.
"""
# step 42: publisher sources are read through ONE helper (_helpers/sources_root.py); see _REPO_BOUNDARY.md
import sys as _sys42
from pathlib import Path as _Path42
for _d42 in _Path42(__file__).resolve().parents:
    if (_d42 / "_helpers" / "sources_root.py").is_file():
        _sys42.path.insert(0, str(_d42 / "_helpers"))
        break
try:
    from sources_root import evom1_source_file
except ImportError:   # a lone folder without the repository: the file must sit beside this script
    def evom1_source_file(paper, name, *more, must_exist=True):
        p = _Path42(__file__).resolve().parent.joinpath(name, *more)
        if p.exists() or not must_exist:
            return p
        raise SystemExit("PRIVATE SOURCE NOT MOUNTED: %s/%s" % (paper, name))
from pathlib import Path
import numpy as np
from PIL import Image,ImageDraw
from scipy import ndimage as ndi
from skimage import measure
import csv
# Historical construction record; outputs go to a caller-specified temporary folder.
import argparse
parser=argparse.ArgumentParser();parser.add_argument('--output',type=Path,required=True);args=parser.parse_args()
p=args.output;p.mkdir(parents=True,exist_ok=True);src=evom1_source_file('Heffner_etal_2007', 'reference_tables/Heffner_etal_2007_Figure4_source.png');a=np.array(Image.open(src).convert('L'));result=np.zeros(a.shape,np.uint8);rows=[]
for name,c0,c1,scale,seeds,odseed in [('Ph',0,460,75,[(290,250),(299,291)],(218,238)),('Cp',460,906,124,[(714,157)],(675,238))]:
 z=a[90:436,c0:c1];lab,n=ndi.label(z<248,np.ones((3,3)));sizes=np.bincount(lab.ravel());sizes[0]=0;retina=ndi.binary_fill_holes(lab==sizes.argmax())
 labels=np.zeros(z.shape,np.uint8)
 # Both source retinae are entirely shaded >=25%; isolated white edge pixels
 # and the white 75% lettering are not unshaded tissue. Optic discs excluded below.
 for code,low,high in [(2,220,245),(3,170,205)]:
  # Keep only substantial shade interiors: antialiased lettering and the
  # outer black stroke are not independent patches of retinal density.
  seed=(z>=low)&(z<=high)&ndi.binary_erosion(retina,iterations=2)
  cc,n=ndi.label(seed,np.ones((3,3)));sizes=np.bincount(cc.ravel());keep=np.where(sizes>=500)[0];keep=keep[keep!=0]
  labels[np.isin(cc,keep)]=code
 black,n=ndi.label(z<60,np.ones((3,3)))
 for x,y in seeds:
  assert black[y-90,x-c0]>0,(name,x,y)
  comp=ndi.binary_fill_holes(black==black[y-90,x-c0]);labels[comp&retina]=4
 known=labels>0;_,indices=ndi.distance_transform_edt(~known,return_indices=True);labels=labels[tuple(indices)];labels[~retina]=0
 # Optic disc = white interior plus one-pixel black boundary. Preserves the outer-envelope denominator.
 white,n=ndi.label(z>=249,np.ones((3,3)));x,y=odseed;disc=ndi.binary_dilation(white==white[y-90,x-c0],iterations=1)&retina
 assert 30<disc.sum()<120,(name,disc.sum())
 labels[disc]=5;result[90:436,c0:c1]=labels
 masks={'outline':retina,'ge25':np.isin(labels,[2,3,4]),'ge50':np.isin(labels,[3,4]),'ge75':labels==4,'optic_disc':labels==5}
 print(name,'outline',retina.sum(),'classes',np.bincount(labels.ravel()),'75components',ndi.label(labels==4,np.ones((3,3)))[1])
 for zone,m in masks.items():
  for k,cont in enumerate(measure.find_contours(np.pad(m,1),.5)):
   for order,(y,x) in enumerate(cont):rows.append([name,zone,k,order,x-1+c0,y-1+90])
Image.fromarray(result).save(p/'retinal_label_mask.png')
colors=np.array([[255,255,255],[255,255,255],[225,238,255],[100,160,225],[10,30,100],[240,80,80]],np.uint8)
overlay=(.45*np.stack([a]*3,axis=2)+.55*colors[result]).astype(np.uint8);Image.fromarray(overlay).save(p/'retinal_mask_overlay.png')
with (p/'retinal_contours.csv').open('w',newline='') as f:w=csv.writer(f);w.writerow(['panel','zone','component','vertex_order','source_x_px','source_y_px']);w.writerows(rows)
