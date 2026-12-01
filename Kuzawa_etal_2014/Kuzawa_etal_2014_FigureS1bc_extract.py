"""Reproduce only the independent visible-glyph reference table from frozen native images.
No 1987 data, reader, merge, fit or registry is touched. Adult reference-line
measurements are a separate manually read table. Existing CSV must agree exactly.
Requires numpy, Pillow and scipy. Run from any directory with python3.
"""
from pathlib import Path
import csv,io,sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"_helpers"))
from figure_matrix_format import canonical_bytes
import numpy as np
from PIL import Image
from scipy.ndimage import label,find_objects,binary_closing,binary_fill_holes
O=Path(__file__).resolve().parent
def write(p,rows):
 out=io.StringIO(newline="");w=csv.DictWriter(out,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
 expected=canonical_bytes(p,out.getvalue().encode())
 if p.exists():
  assert p.read_bytes()==expected,"Frozen reference differs; review rather than overwrite"
 else:p.write_bytes(expected)
rows=[]
for n,panel,region,yzero in [(1,'b','Cerebellum',654),(2,'c','Brainstem',625)]:
 a=np.array(Image.open(O/f'S1-00{n}.png').convert('RGB')).astype(int)
 black=(a.max(2)-a.min(2)<45)&(a.max(2)<180)
 black[:180,:]=False;black[:,:143]=False;black[:,1010:]=False;black[610:,:]=False
 black=binary_closing(black,iterations=1);holes=binary_fill_holes(black)&~black
 labs,count=label(holes); centres=[]
 for i,s in enumerate(find_objects(labs),1):
  if s is None:continue
  yy,xx=np.where(labs[s]==i)
  if 3<=len(yy)<=70:centres.append((float(xx.mean()+s[1].start),float(yy.mean()+s[0].start)))
 for k,(x,y) in enumerate(sorted(centres),1):
  rows.append(dict(point_id=f'S1{panel}_{k:02d}',panel=panel,region_as_printed=region,source_order=k,px_x=round(x,2),px_y=round(y,2),age_years_from_abscissa=round((x-153)/55.94,3),glucose_uptake_umol_100g_min=round((yzero-y)/11.3,2),observation='visible child open-circle glyph; no patient identity',human_visual_signoff='pending'))
assert len(rows)==47
write(O/'Kuzawa_etal_2014_FigureS1bc.csv',rows)

print("47 visible reference glyphs reproduced; frozen CSV unchanged")
