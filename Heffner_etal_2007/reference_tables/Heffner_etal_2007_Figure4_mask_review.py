"""Read-only verification of the reviewed Figure4 native mask and editable traces.
Run with Python containing numpy, Pillow and scikit-image. Does not extract,
segment, write measurements or overwrite snapshots. Uses the deposited mask.
"""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"_helpers"))
from figure_matrix_format import legacy_text
import csv,io
import xml.etree.ElementTree as ET
import numpy as np
from PIL import Image
from skimage.draw import polygon
from collections import deque

HERE=Path(__file__).resolve().parent;ITEM='Heffner_etal_2007_Figure4'

def components(a):
    seen=set();n=0
    for y,x in zip(*np.where(a)):
        if (y,x) in seen: continue
        n+=1;seen.add((y,x));q=deque([(y,x)])
        while q:
            yy,xx=q.popleft()
            for dy in [-1,0,1]:
                for dx in [-1,0,1]:
                    p=(yy+dy,xx+dx)
                    if 0<=p[0]<a.shape[0] and 0<=p[1]<a.shape[1] and p not in seen and a[p]:seen.add(p);q.append(p)
    return n

def main():
    mask=np.array(Image.open(HERE/(ITEM+'_zone_mask.png')))
    assert mask.shape==(444,906) and set(np.unique(mask))=={0,2,3,4,5}
    rows=list(csv.DictReader(HERE.joinpath(ITEM+'_contour_vertices.csv').open()))
    paths={p.attrib['id']:p.attrib['d'] for p in ET.parse(HERE/(ITEM+'_editable_contours.svg')).getroot() if 'id' in p.attrib}
    metrics=list(csv.DictReader(HERE.joinpath(ITEM+'_mask_metric_audit.csv').open()))
    snap=list(csv.DictReader(l for l in legacy_text(HERE.parent.joinpath(ITEM+'_snapshot.csv')).splitlines() if not l.startswith('#')))
    for panel,c0,c1,r in zip(['Ph','Cp'],[0,460],[460,906],snap):
        z=mask[:,c0:c1];scale=int(r['scale_bar_px'])
        for field,truth in [('outline',z>0),('ge25',np.isin(z,[2,3,4])),('ge50',np.isin(z,[3,4])),('ge75',z==4),('optic_disc',z==5)]:
            actual=np.zeros(mask.shape,bool)
            rs=[q for q in rows if q['panel']==panel and q['zone']==field]
            for comp in {q['component'] for q in rs}:
                vs=sorted([q for q in rs if q['component']==comp],key=lambda q:int(q['vertex_order']))
                yy,xx=polygon([float(q['source_y_px']) for q in vs],[float(q['source_x_px']) for q in vs],shape=mask.shape)
                actual[yy,xx]^=True
            assert np.array_equal(actual[:,c0:c1],truth),(panel,field,'trace/mask disagreement')
            encoded='|'.join(';'.join(q['source_x_px']+','+q['source_y_px'] for q in sorted([q for q in rs if q['component']==comp],key=lambda q:int(q['vertex_order']))) for comp in sorted({q['component'] for q in rs},key=int))
            assert encoded==r['trace_'+field+'_xy_px']
            expected=' '.join('M '+' L '.join(pt.replace(',',' ') for pt in loop.split(';'))+' Z' for loop in encoded.split('|'))
            assert paths[panel+'_'+field]==expected,(panel,field,'SVG trace disagreement')
            if field in ['outline','ge25','ge50','ge75']:
                col={'outline':'retina_outline_area_mm2','ge25':'area_ge25pct_mm2','ge50':'area_ge50pct_mm2','ge75':'area_ge75pct_mm2'}[field]
                assert abs(truth.sum()/scale**2-float(r[col]))<=.000501
                metric=next(m for m in metrics if m['panel']==panel and m['field']==col)
                pad=np.pad(truth,1);cross=[pad[1:-1,1:-1],pad[:-2,1:-1],pad[2:,1:-1],pad[1:-1,:-2],pad[1:-1,2:]]
                assert int(metric['mask_pixel_count'])==int(truth.sum())
                assert abs(float(metric['one_px_eroded_area_mm2'])-np.logical_and.reduce(cross).sum()/scale**2)<1e-10
                assert abs(float(metric['one_px_dilated_area_mm2'])-np.logical_or.reduce(cross).sum()/scale**2)<1e-10
        assert components(z==4)==int(r['n_fbv75_components'])
        assert int(r['px_ge25_only'])+int(r['px_ge50_only'])+int(r['px_ge75'])+int(r['px_optic_disc_excluded'])==int(r['px_retina'])
        print(panel, 'all5 masks/traces agree; ≥75% components',components(z==4),'area',r['area_ge75pct_mm2'],'mm2')
    print('Assistant mask checks only; human signoff pending.')

if __name__=='__main__': main()
