#!/usr/bin/env python3
"""Validate the reviewed Figure 3 whole-glyph source map; build only if absent.

The 2026-11-30 source audit replaced the old size-only path heuristic. The PDF
contains square markers in its rectangles, and diamonds/stars have multiple
paths. Arrowheads and white masking paths are not observations. Reviewed source
object membership and stable marker IDs live in reference_tables/*_source_marker_audit.csv.
Existing frozen snapshots are never overwritten. No cross-paper values choose
coordinates or identities. Ordinary item builds use the R reader, not this tool.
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
import csv
import hashlib
import math
from pathlib import Path
import statistics
import pdfplumber

HERE=Path(__file__).resolve().parent
ITEM=HERE.name+"_Figure3"
PDF=evom1_source_file('Heffner_etal_2020', 'Heffner-2020-Hearing and sound localization in.pdf')
MAP=HERE/"reference_tables"/(ITEM+"_source_marker_audit.csv")
SNAP=HERE/(ITEM+"_snapshot.csv")
X_TICKS=[40,50,60,70,80,90,100,200,300,400,500,600,700,800,900,1000,2000,3000,4000]
Y_TICKS=[200,150,120,100,90,80,70,60,50,40,30,20,10,9,8,7,6,5]


def fit(coords, values):
    logs=[math.log10(v) for v in values]
    mx,my=statistics.mean(coords),statistics.mean(logs)
    a=sum((x-mx)*(y-my) for x,y in zip(coords,logs))/sum((x-mx)**2 for x in coords)
    return a,my-a*mx


def main():
    mapping=list(csv.DictReader(MAP.open()))
    digest=hashlib.sha256(PDF.read_bytes()).hexdigest()
    assert len(mapping)==77 and {r['source_pdf_sha256'] for r in mapping}=={digest}
    with pdfplumber.open(PDF) as doc:
        p=doc.pages[5]
        xt=sorted(l['x0'] for l in p.lines if abs(l['x1']-l['x0'])<.5 and l['bottom']-l['top']<8)
        yt=sorted({round(l['top'],2) for l in p.lines if abs(l['bottom']-l['top'])<.5 and l['x1']-l['x0']<8 and 230<l['x0']<240})
        assert len(xt)==len(X_TICKS) and len(yt)==len(Y_TICKS)
        ax,bx=fit(xt,X_TICKS);ay,by=fit(yt,Y_TICKS)
        rows=[];used=set()
        for spec in mapping:
            indices=[int(i) for i in spec['source_object_indices'].split(';')]
            for i in indices:
                key=(spec['source_object_type'],i)
                assert key not in used, key
                used.add(key)
            cs=[getattr(p,spec['source_object_type'])[i] for i in indices]
            x0=min(c['x0'] for c in cs);x1=max(c['x1'] for c in cs)
            y0=min(c['top'] for c in cs);y1=max(c['bottom'] for c in cs)
            x,y=(x0+x1)/2,(y0+y1)/2
            color=spec['source_marker_fill']
            rows.append(dict(marker_id=spec['marker_id'],page_x=round(x,3),page_y=round(y,3),
                functional_interaural_distance_us=f'{10**(ax*x+bx):.6g}',
                high_freq_hearing_limit_60dB_kHz=f'{10**(ay*y+by):.6g}',
                filled=str(color!='white').upper(),stroked=str(any(c.get('stroke') for c in cs)).upper(),grey_fill=str(color=='grey').upper(),
                n_path_points=sum(len(c.get('pts',[])) for c in cs),width_pt=round(x1-x0,2),height_pt=round(y1-y0,2),
                source_marker_shape=spec['source_marker_shape'],source_marker_fill=color))
    rows.sort(key=lambda r:float(r['functional_interaural_distance_us']))
    if SNAP.exists():
        frozen={r['marker_id']:r for r in csv.DictReader(SNAP.open())}
        assert set(frozen)=={r['marker_id'] for r in rows}
        for r in rows:
            s=frozen[r['marker_id']]
            assert math.hypot(float(s['page_x'])-r['page_x'],float(s['page_y'])-r['page_y'])<.05
            for k in ['functional_interaural_distance_us','high_freq_hearing_limit_60dB_kHz']:
                assert abs(float(s[k])/float(r[k])-1)<.001
            assert (s['source_marker_shape'],s['source_marker_fill'])==(r['source_marker_shape'],r['source_marker_fill'])
        print('77 reviewed whole glyphs verified against source; frozen snapshot unchanged.')
        return
    with SNAP.open('w',newline='') as f:
        w=csv.DictWriter(f,fieldnames=list(rows[0]));w.writeheader();w.writerows(rows)
    print('Created',SNAP)


if __name__=='__main__':
    main()
