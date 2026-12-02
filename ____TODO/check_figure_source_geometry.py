"""Read-only source-coordinate diagnostics; never digitises or rewrites an item.

Run with Python containing numpy, Pillow and pdfplumber, with Poppler's
pdfimages on PATH. Optional
--views DIR saves temporary source overlays/contact sheets for assistant review.
Ink proximity is deliberately NOT a test of marker identity or completeness.
The CSV records that limitation rather than promoting a source audit to passed.
"""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"_helpers"))
from figure_matrix_format import legacy_text

import argparse
import csv
import hashlib
import math
import subprocess
import tempfile
from collections import deque
from pathlib import Path

import numpy as np
import pdfplumber
from PIL import Image, ImageDraw

ROOT = Path(__file__).resolve().parent.parent
OUT = ROOT / "____TODO/figure_source_geometry_checks.csv"
AUDITED_INPUTS = {ROOT/'_keys/figure_matrix_layout.json', ROOT/'_helpers/figure_matrix_format.py', ROOT/'_helpers/figure_matrix_format.R'}


def table(path):
    AUDITED_INPUTS.add(path.resolve())
    lines = [s for s in legacy_text(path).splitlines()
             if s and not s.startswith("#")]
    # Some historical snapshots precede the header with a prose CSV row.
    starts = ("Site,Category,", "Site,Month,", "Species label,", '"source_order",')
    header = next((i for i,s in enumerate(lines) if s.startswith(starts)), 0)
    return list(csv.DictReader(lines[header:]))


def source(folder, filename=None):
    if filename:
        path=ROOT/folder/filename
        AUDITED_INPUTS.add(path.resolve())
        return path
    paths = list((ROOT / folder).glob("*.pdf"))
    assert len(paths) == 1, (folder, paths)
    AUDITED_INPUTS.add(paths[0].resolve())
    return paths[0]


def native(pdf, page, size):
    # Poppler also supports scan filters whose optional pypdf decoder is absent.
    with tempfile.TemporaryDirectory() as temp:
        prefix = str(Path(temp) / "source")
        subprocess.run(["pdfimages", "-f", str(page), "-l", str(page),
                        "-png", str(pdf), prefix], check=True,
                       stdout=subprocess.DEVNULL, stderr=subprocess.PIPE)
        candidates = [Image.open(p).copy() for p in Path(temp).glob("*.png")
                      if Image.open(p).size == size]
    assert len(candidates) == 1, (pdf, page, size)
    return candidates[0].convert("RGB")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--views", type=Path)
    args = parser.parse_args()
    if args.views:
        args.views.mkdir(parents=True, exist_ok=True)
    checks = []
    inputs = {}

    def record(item, observation, component, delta, unit, status, basis):
        checks.append(dict(item=item, observation=observation, component=component,
                           distance=round(float(delta), 6), unit=unit,
                           result=status, basis=basis))

    def read(item):
        row = next(x for x in ledger if x["item"] == item)
        p = ROOT / row["snapshot"]
        inputs[str(p.relative_to(ROOT))] = hashlib.sha256(p.read_bytes()).hexdigest()
        return table(p)

    def raster(item, pdf, page, size, xfield, yfield, crop=None, select=None,
               render_width=None, resolution=None):
        rows = read(item)
        if select:
            rows = [r for r in rows if select(r)]
        if render_width or resolution:
            with pdfplumber.open(pdf) as doc:
                im=doc.pages[page-1].to_image(**({"width":render_width} if render_width else {"resolution":resolution})).original
        else:
            im = native(pdf, page, size)
        if crop:
            im = im.crop(crop)
        a = np.asarray(im.convert("L"))
        annotated = im.copy()
        draw = ImageDraw.Draw(annotated)
        tiles = []
        for i, row in enumerate(rows, 1):
            if not row.get(xfield) or not row.get(yfield):
                continue
            x, y = float(row[xfield]), float(row[yfield])
            ix, iy = round(x), round(y)
            assert 0 <= ix < im.width and 0 <= iy < im.height, (item, i, x, y)
            x0, y0 = max(0, ix-16), max(0, iy-16)
            yy, xx = np.where(a[y0:iy+17, x0:ix+17] < 180)
            dist = min(np.hypot(xx+x0-x, yy+y0-y), default=math.inf)
            # A two-digit numeral's bbox centre can intentionally lie in its gap.
            tolerance=24 if row.get("point_drawn_as")=="numeral" else 14
            record(item, i, "frozen coordinate to nearest source ink", dist, "native px",
                   "ink support only" if dist <= tolerance else "inspect coordinate",
                   "An open marker can have a white centre; nearby ink does not prove identity, calibration or completeness.")
            draw.ellipse((x-9, y-9, x+9, y+9), outline="red", width=1)
            draw.text((x+10, y-10), str(i), fill="red")
            tile = Image.new("RGB", (132, 115), "white")
            patch = im.crop((ix-24, iy-24, ix+25, iy+25)).resize((98,98))
            tile.paste(patch, (0,17))
            td = ImageDraw.Draw(tile)
            label = row.get("animal_letter", row.get("plot_symbol", row.get("marker_type", "")))
            td.text((2,1), f"{i} {label}"[:24], fill="black")
            td.line((45,66,53,66), fill="red")
            td.line((49,62,49,70), fill="red")
            tiles.append(tile)
        if args.views:
            if annotated.width > 1800:
                annotated.thumbnail((1800,2400))
            annotated.save(args.views / f"{item}_overlay.png")
            for start in range(0,len(tiles),80):
                batch = tiles[start:start+80]
                contact = Image.new("RGB", (1056,115*math.ceil(len(batch)/8)), "white")
                for j, tile in enumerate(batch):
                    contact.paste(tile, ((j%8)*132,(j//8)*115))
                contact.save(args.views / f"{item}_page{page}_points_{start+1}.png")

    ledger = table(ROOT / "____TODO/figure_snapshot_audit_ledger.csv")
    # Frozen source coordinates, not fresh detections or new measurements.
    for item, page, size, xf, yf, crop in [
        ("Heffner_Heffner_2018_Figure3",5,(1144,812),"px_x","px_y",None),
        ("Heffner_etal_1994_c_Figure7",8,(1700,2200),"px_col","px_row",(200,1230,1460,1720)),
        ("Heffner_etal_2003_Figure4",5,(945,617),"px_x","px_y",None),
        ("Heffner_etal_2003_Figure5",7,(945,755),"px_x","px_y",None),
        ("Heffner_etal_2014_Figure3",6,(1015,682),"px_x","px_y",None),
        ("Huttenlocher__1979_Figure3",5,(1950,3000),"px_x","px_y",None),
        ("Huttenlocher__1979_Figure4",6,(1950,3000),"px_x","px_y",None),
        ("Huttenlocher__1979_Figure5",9,(1950,3000),"px_x","px_y",None),
        ("Huttenlocher__1979_Figure6",9,(1950,3000),"px_x","px_y",None),
        ("Koay_etal_2002_Figure3",6,(1975,1318),"x_px_native","y_px_native",None),
        ("Shultz_Dunbar_2010_Figure1",7,(2700,2247),"x_pixel","y_pixel",None),
        ("Wenstrup__1984_Figure8",10,(2490,3270),"x_px_native","y_px_native",None),
        ("Heffner_Heffner_1985_Figure3",5,(1206,1750),"x_px","y_px",None),
        ("Heffner_Heffner_1985_Figure6",9,(1206,1750),"point_x_px","point_y_px",None),
        ("Feinberg_etal_1990_Figure1(c)",4,(1890,2850),"px_x","px_y",None),
        ("Koay_etal_1998_b_Figure9",10,(2949,2425),"x_px_native","y_px_native",None),
    ]:
        folder = item.rsplit("_",1)[0]
        if folder.startswith("Huttenlocher"):
            folder = "Huttenlocher__1979"
        raster(item, source(folder), page, size, xf, yf, crop)

    for item,page,panels in [("Chugani_etal_1987_Figure2A",6,["A"]),
                             ("Chugani_etal_1987_Figure2B-D",6,["B","C"]),
                             ("Chugani_etal_1987_Figure2B-D",7,["D"])]:
        raster(item,source("Chugani_etal_1987"),page,(2400,3449),"px_x","px_y",
               select=lambda r:r["panel"] in panels)
    raster("Koay_etal_1998_a_Figure7",source("Koay_etal_1998_a"),11,None,
           "x_px_300dpi","y_px_300dpi",resolution=300)
    raster("Norlén_etal_2019_Figure1",source("Norlén_etal_2019"),4,None,
           "source_pixel_x","source_pixel_y",render_width=1489)

    # Independent PDF primitive comparisons. These do not import the extractors.
    folder = "MorroghBernard_etal_2008"
    with pdfplumber.open(source(folder)) as pdf:
        for fig, page in [("8.1",5),("8.2",7)]:
            item = folder+"_Figure"+fig
            rects = pdf.pages[page-1].rects
            for i,r in enumerate(read(item),1):
                target = np.array([float(r[k]) for k in ("x0","x1","y_top","y_bottom")])
                delta = min(max(abs(target-np.array([c["x0"],c["x1"],c["top"],c["bottom"]]))) for c in rects)
                record(item,i,"frozen rectangle versus original PDF rectangle",delta,"PDF pt",
                       "matched" if delta < .01 else "inspect coordinate",
                       "All four edges compared; category/legend/site/month identity requires source-image review.")
                c = min(rects,key=lambda c:max(abs(target-np.array([c["x0"],c["x1"],c["top"],c["bottom"]]))))
                expected = ({"Other":.8,"Travel":1.,"Rest":.4,"Feed":0.}[r["Category"]]
                            if fig=="8.1" else
                            ({"Invertebrates":.8,"Leaves":.6,"Fruit":.2,"Bark":"P5"}[r["Category"]]
                             if r["Site"]=="Ulu Segama" else
                             {"Invertebrates":("P6","P8"),"Leaves":.8,"Flowers":.6,"Fruit":.2,"Bark":("P5","P7")}[r["Category"]]))
                actual=c.get("non_stroking_color")
                ok = actual in expected if isinstance(expected,tuple) else actual==expected
                record(item,i,"source fill/pattern versus source legend category",0 if ok else 1,"category mismatch",
                       "matched" if ok else "inspect category",
                       f"Source legend reviewed on PDF p. {page}; fill {actual}; expected {expected}. Pattern identifiers are PDF-local, not universal colours.")
    item = "Heffner_etal_2013_Figure2"
    with pdfplumber.open(source("Heffner_etal_2013")) as pdf:
        p = pdf.pages[3]
        pts = [(x,y) for c in p.curves if c["top"]>520 and c["x1"]<300 for x,y in c["pts"]]
        for i,r in enumerate(read(item),1):
            x,y = float(r["x (pt, PDF page 4)"]),float(r["y (pt, PDF page 4)"])
            delta = min(math.hypot(x-a,y-b) for a,b in pts)
            record(item,i,"frozen vertex versus PDF path vertex",delta,"PDF pt",
                   "matched" if delta < .015 else "inspect coordinate",
                   "PDF path anchors only; series and axis labels checked separately.")
    item = "Heffner_etal_2020_Figure3"
    with pdfplumber.open(source("Heffner_etal_2020")) as pdf:
        page=pdf.pages[5]
        glyphmap=table(ROOT/"Heffner_etal_2020/reference_tables/Heffner_etal_2020_Figure3_source_marker_audit.csv")
        mapping={r["marker_id"]:r for r in glyphmap}
        for i,r in enumerate(read(item),1):
            x,y = float(r["page_x"]),float(r["page_y"])
            spec=mapping[r["marker_id"]]
            cs=[getattr(page,spec["source_object_type"])[int(i)] for i in spec["source_object_indices"].split(";")]
            sx=(min(c["x0"] for c in cs)+max(c["x1"] for c in cs))/2
            sy=(min(c["top"] for c in cs)+max(c["bottom"] for c in cs))/2
            delta=math.hypot(x-sx,y-sy)
            record(item,r["marker_id"],"whole source glyph bbox centre versus frozen centre",delta,"PDF pt",
                   "matched" if delta < .05 else "inspect coordinate",
                   "Reviewed whole-glyph path map; includes square rectangles and assembled diamonds. Existing rounded centres retained within .05 pt. Species label ambiguity remains separate.")

    # Independent local line-edge checks on the two small Sheridan bar charts.
    for fig, page, size, xs in [(1,2,(631,586),[204,359,514]),(2,3,(526,486),[167,293,419])]:
        item=f"Sheridan_etal_2012_Figure{fig}"
        im=native(source("Sheridan_etal_2012"),page,size)
        a=np.asarray(im.convert("L"))
        for r,x in zip(read(item),xs):
            for key in ["bar_top_pixel","sem_upper_cap_pixel","sem_lower_cap_pixel"]:
                y=int(r[key]); region=a[y-4:y+5,x-12:x+13].mean(1)
                if key=="bar_top_pixel":
                    # Find the strongest white-to-bar transition beside the whisker.
                    profile=a[y-5:y+6,x+5:x+15].mean(1)
                    measured=y-5+int(np.argmin(np.diff(profile)))+.5
                else:
                    measured=y-4+float(np.argmin(region))
                delta=abs(measured-y)
                record(item,r["source_order"],key,delta,"native px",
                       "edge within reading tolerance" if delta<=2 else "inspect endpoint",
                       "Source row neighbourhood compared independently; CAU/FCG/NIG order and tick labels reviewed on source image.")
    # The read-only diagnostic exposes the isolated P011 source-reading error.
    # This is a regression guard on the SOURCE mark, not a hardcoded measurement.
    item="Shultz_Dunbar_2010_Figure1"
    im=native(source("Shultz_Dunbar_2010"),7,(2700,2247))
    a=np.asarray(im.convert("L"))
    yy,xx=np.where(a[1200:1250,1060:1110]<100)
    bbox_y=(yy.min()+yy.max())/2+1200
    p011=next(r for r in read(item) if r["point_id"]=="P011")
    record(item,"P011","isolated plus bbox centre versus frozen y",abs(bbox_y-float(p011["y_pixel"])),"native px",
           "matched" if abs(bbox_y-float(p011["y_pixel"]))<=1 else "inspect coordinate",
           "Independent source window x1060:1110/y1200:1250 contains only the plus; bbox y1209:1238.")

    def ink_point(item,observation,component,a,x,y,basis):
        ix,iy=round(x),round(y)
        x0,y0=max(0,ix-5),max(0,iy-5)
        yy,xx=np.where(a[y0:iy+6,x0:ix+6]<180)
        dist=min(np.hypot(xx+x0-x,yy+y0-y),default=math.inf)
        record(item,observation,component,dist,"native px",
               "ink support only" if dist<=5 else "inspect endpoint",basis)

    for fig,page,size in [("Fig4A",7,(1071,1341)),("Fig5A",8,(1067,1336))]:
        item="Barks_etal_2014_"+fig
        a=np.asarray(native(source("Barks_etal_2014"),page,size).convert("L"))
        ref=ROOT/"Barks_etal_2014/reference_tables"/(item+"_source_barcheck.csv")
        snap={r['Species']:r for r in read(item)}
        for i,r in enumerate(table(ref),1):
            # Link every preserved pixel record back to its exact snapshot cell.
            assert float(snap[r['species']][r['bar']])==float(r['applied_mean_cm3'])
            upper=r['bar'].replace('_cm3','_plus1SD_upper_cm3')
            assert float(snap[r['species']][upper])==float(r['applied_upper_cm3'])
            for xf,yf,component in [('bar_x_px','bar_top_y_px','bar top'),('upper_cap_x_px','upper_cap_y_px','upper +1 SD cap')]:
                ink_point(item,i,component,a,float(r[xf]),float(r[yf]),
                          'Native source coordinate and species/bar/snapshot-cell crosswalk checked; tiny bars remain approximate.')
    item="Braitenberg_Schüz_1998_Figure62"
    a=np.asarray(native(source("Braitenberg_Schüz_1998"),131,(553,389)).convert("L"))
    for r in read(item):
        if not r['bar_top_y_px']:
            continue
        y=float(r['bar_top_y_px'])
        x=(float(r['edge_left_px'])+float(r['edge_right_px']))/2+.0124*(y-341.5)
        ink_point(item,r['bin_order'],'shear-adjusted bar-top source support',a,x,y,
                  'Inverse source shear applied to frozen bar interior; tail/baseline separation still limited by the raster.')
    item="Wu_etal_2000_Figure21"
    p=ROOT/"Wu_etal_2000/reference_tables/Wu_etal_2000_Figure21_source.png"
    AUDITED_INPUTS.add(p)
    a=np.asarray(Image.open(p).convert('L'))
    for r in read(item):
        for k in ['bar_top_y_px','upper_sem_y_px']:
            if r[k]:ink_point(item,r['source_order'],k,a,float(r['x_px']),float(r[k]),
                             'All 20 bar tops and 17 readable upper SEM endpoints checked; three M1 endpoints absent, not zero.')

    for fig,page in [(31,24),(32,26)]:
        item=f'Hevner_etal_1995_Figure{fig}'
        with pdfplumber.open(source('Hevner_etal_1995')) as pdf:
            a=np.asarray(pdf.pages[page-1].to_image(resolution=600).original.convert('L'))
        for i,r in enumerate(read(item),1):
            if not r.get('cap_center_px') or r.get('cap_center_px')=='NA':continue
            if fig==31:
                x=(float(r['bar_x0_px'])+float(r['bar_x1_px']))/2-1
                positions=[('bar_top_px',x,float(r['bar_top_px'])-1),('cap_center_px',x,float(r['cap_center_px'])-1)]
            else:
                y=(float(r['bar_y0_px'])+float(r['bar_y1_px']))/2-1
                positions=[('bar_end_px',float(r['bar_end_px'])-1,y),('cap_center_px',float(r['cap_center_px'])-1,y)]
            for component,x,y in positions:
                ink_point(item,i,component,a,x,y,'Independent 600-dpi source render; frozen R pixels are 1-based. Source labels/order/SEM reviewed separately.')

    # Reviewed paired and one-sided Ballesteros caps in the publisher asset.
    item='BallesterosYáñez_etal_2006_Figure3A'
    folder=ROOT/'BallesterosYáñez_etal_2006'
    caps=table(folder/'reference_tables'/(item+'_uncertainty_readings.csv'))
    built=table(folder/(item+'.csv'))
    asset=folder/'reference_tables/BallesterosYanez_2006_Figure3_publisher_source.jpg'
    AUDITED_INPUTS.add(asset.resolve())
    a=np.array(Image.open(asset).convert('L'))
    assert a.shape==(1683,969)
    assert len(caps)==12
    for c in caps:
        area=c['series_as_snapshot'].rsplit('_',1)[0].replace('V2L_TeA','V2L/TeA')
        dim=c['series_as_snapshot'].rsplit('_',1)[1][0]+'-D'
        r=next(r for r in built if r['area_as_published']==area and r['analysis_dimension']==dim
               and int(r['distance_from_soma_um'])==int(c['distance_um']))
        for side in ['lower','upper']:
            if not c[side+'_cap_y_px']: continue
            y=float(c[side+'_cap_y_px'])
            value=round((float(c['axis_zero_y_px'])-y)/(float(c['axis_zero_y_px'])-float(c['axis_30_y_px']))*float(c['axis_upper_value']),1)
            assert value==float(r['source_uncertainty_'+side+'_endpoint_approx'])
            assert r['uncertainty_type_as_published']=='unspecified'
            ink_point(item,c['distance_um']+'um',side+' cap',a,float(c['publisher_image_x_px']),y,
                      'Individually reviewed cap-stroke center in larger publisher source; calibration agrees with frozen reference. Ink proximity alone does not identify a cap.')

    # Original connector strokes and exposed marker vertices disambiguate these series.
    readings = table(folder/'reference_tables/Figure3A_native_stroke_readings.csv')
    assert len(readings)==13 and sum(r['measurement']=='mean' for r in readings)==12
    for stroke in readings:
        series, radius = stroke['series_as_snapshot'], int(stroke['distance_um'])
        cap = stroke['measurement'] == 'lower_endpoint'
        area, dimension = series.rsplit('_', 1)
        observation = next(r for r in built if r['area_as_published'] == area.replace('V2L_TeA','V2L/TeA')
                           and r['analysis_dimension'] == dimension[0]+'-D' and int(r['distance_from_soma_um']) == radius)
        column = 'source_uncertainty_lower_endpoint_approx' if cap else 'sholl_intersections_mean_approx'
        value = round((419.5-float(stroke['source_y_px']))*30/(419.5-62.5), 1)
        assert value == float(stroke['intersections_approx']) == float(observation[column]), (series,radius)
        record(item, f'{series}, {radius} um', stroke['measurement']+' calibrated from native stroke',
               0, 'intersections', 'matched', stroke['source_evidence'])

    # Reviewed original Kaskan vector objects replace the coarse raster capture.
    item='Kaskan_etal_2005_Figure3'
    frozen={r['source_marker_id']:r for r in read(item)}
    ref=ROOT/'Kaskan_etal_2005/reference_tables'
    markers=table(ref/(item+'_source_marker_audit.csv'))
    axes=table(ref/(item+'_axis_source_audit.csv'))
    pdfpath=source('Kaskan_etal_2005','Kaskan-2005-Peripheral variability and central.pdf')
    assert len(markers)==len(frozen)==56
    with pdfplumber.open(pdfpath) as pdf:
        p=pdf.pages[4]
        for m in markers:
            assert m['source_pdf_sha256']==hashlib.sha256(pdfpath.read_bytes()).hexdigest()
            ids=[int(v) for v in m['source_object_indices'].split(';')]
            objs=[getattr(p,m['source_object_type'])[i] for i in ids]
            if m['source_object_type']=='lines':
                x,y=objs[0]['x0'],objs[1]['top']
            else:
                o=objs[0];x=(o['x0']+o['x1'])/2;y=(o['top']+o['bottom'])/2
            r=frozen[m['source_marker_id']]
            delta=math.hypot(x-float(r['page_x']),y-float(r['page_y']))
            assert delta<.00001,(item,m['source_marker_id'],delta)
            for axis,field,value in [('x','x_log_total_neocortex',x),('y','y_log_value',y)]:
                ticks=[t for t in axes if t['panel']==m['panel'] and t['axis']==axis]
                for t in ticks:
                    actual=p.lines[int(t['pdf_line_index_zero_based'])]['x0' if axis=='x' else 'top']
                    assert abs(actual-float(t['source_pdf_coordinate_pt']))<.00001
                slope,intercept=np.polyfit([float(t['source_pdf_coordinate_pt']) for t in ticks],
                                          [float(t['axis_value_log10']) for t in ticks],1)
                assert abs(float(r[field])-(slope*value+intercept))<=.000051
            record(item,m['source_marker_id'],'whole glyph and axis calibration',delta,'PDF pt',
                   'matched','Reviewed source object; square fill/stroke counted once; no regression fitted.')

    # Full reviewed retinal masks repair the formerly omitted component and label holes.
    item='Heffner_etal_2007_Figure4'
    frozen=read(item)
    ref=ROOT/'Heffner_etal_2007/reference_tables'
    path=ref/(item+'_zone_mask.png');AUDITED_INPUTS.add(path.resolve())
    mask=np.array(Image.open(path))
    assert mask.shape==(444,906)
    vertices=table(ref/(item+'_contour_vertices.csv'))
    for panel,c0,c1,r in zip(['Ph','Cp'],[0,460],[460,906],frozen):
        z=mask[:,c0:c1];scale=int(r['scale_bar_px'])
        for field,truth in [('retina_outline_area_mm2',z>0),('area_ge25pct_mm2',np.isin(z,[2,3,4])),
                            ('area_ge50pct_mm2',np.isin(z,[3,4])),('area_ge75pct_mm2',z==4)]:
            delta=abs(truth.sum()/scale**2-float(r[field]));assert delta<=.000501
            record(item,panel,field,delta,'mm2','matched','Reviewed complete native mask; separate read-only mask review checks editable trace round-trip.')
        assert int(r['px_ge25_only'])+int(r['px_ge50_only'])+int(r['px_ge75'])+int(r['px_optic_disc_excluded'])==int(r['px_retina'])
        for zone in ['outline','ge25','ge50','ge75','optic_disc']:
            vv=[v for v in vertices if v['panel']==panel and v['zone']==zone]
            encoded='|'.join(';'.join(v['source_x_px']+','+v['source_y_px'] for v in sorted([v for v in vv if v['component']==comp],key=lambda v:int(v['vertex_order']))) for comp in sorted({v['component'] for v in vv},key=int))
            assert encoded==r['trace_'+zone+'_xy_px']
        assert int(r['n_fbv75_components'])==(2 if panel=='Ph' else 1)
    assert mask[291,299]==4
    record(item,'Ph','formerly omitted inferior component',0,'native px','resolved source omission',
           'Both source75pct components are included. Full zone masks also restore lettering holes and allocate contour-edge pixels; old black-pixel counts are historical.')

    # Figure2 explicitly directs the reader to Table2 for the adult means/SEMs.
    t2=ROOT/'Chugani_etal_1987/Chugani_etal_1987_Table2_snapshot.csv'
    AUDITED_INPUTS.add(t2.resolve())
    values={r[0]:r[-1].split(' ± ') for r in csv.reader(t2.open()) if r and ' ± ' in r[-1]}
    for item in ['Chugani_etal_1987_Figure2A','Chugani_etal_1987_Figure2B-D']:
        for r in read(item):
            if r['subject_slot']!='Adult': continue
            mean,sem=values[r['series_as_printed']]
            assert float(mean)==float(r['adult_mean_Table2_umol_min_100g'])
            assert float(sem)==float(r['adult_sem_Table2_umol_min_100g'])
            record(item,r['series_as_printed'],'caption-linked Table2 adult SEM',0,'source units',
                   'matched','Printed Table2 mean/SEM retained separately; digitized means unchanged.')

    # Native-coordinate repairs reviewed in the remaining-eleven pass.
    # These validate frozen coordinate conversions, not anatomical identity by automation.
    def tick_fit(path,axis,logarithmic=True,panel=None):
        ts=[r for r in table(path) if r['axis']==axis and (panel is None or r['panel']==panel)]
        values=[float(r['printed_value']) for r in ts]
        return np.polyfit([float(r['native_pixel']) for r in ts],np.log10(values) if logarithmic else values,1)
    item='Heffner_etal_2003_Figure5';ref=ROOT/'Heffner_etal_2003/reference_tables'
    specs=table(ref/(item+'_recovered_circle_source_audit.csv'));snap={r['marker_id']:r for r in read(item)}
    cx=tick_fit(ref/(item+'_native_tick_calibration.csv'),'x');cy=tick_fit(ref/(item+'_native_tick_calibration.csv'),'y')
    assert len(specs)==8 and len(snap)==70
    for s in specs:
        r=snap[s['marker_id']]
        assert abs(float(r['functional_interaural_distance_us'])-10**np.polyval(cx,float(s['source_x_px'])))<=.0051
        assert abs(float(r['highest_audible_frequency_60dB_kHz'])-10**np.polyval(cy,float(s['source_y_px'])))<=.0051
        record(item,s['marker_id'],'native ring reading conversion',0,'source units','matched','Independent manual ring-arc source review and frozen tick calibration; not inferred from target sample size.')
    item='Carlo_Stevens_2013_Figure2';ref=ROOT/'Carlo_Stevens_2013/reference_tables'
    specs=table(ref/(item+'_native_center_audit.csv'));snap={r['point_id']:r for r in read(item)}
    for s in specs:
        r=snap[s['point_id']];cy=tick_fit(ref/(item+'_native_tick_calibration.csv'),'y',False,s['panel'])
        col=next(k for k in r if k.startswith(s['panel']+':'))
        delta=abs(float(r[col])-np.polyval(cy,float(s['native_y_px'])))
        assert delta<=.51,(item,s,delta)
        record(item,s['point_id']+s['panel'],'independent arc/vertex centre',delta,'thousand cells','matched','Visible source geometry; original thickness retained within stated precision; no biological refit.')
    for fig in [6,7]:
        item=f'Koay_etal_1998_a_Figure{fig}';ref=ROOT/'Koay_etal_1998_a/reference_tables'
        specs=table(ref/(item+'_native_center_audit.csv'));snap={r['figure_id']:r for r in read(item)}
        cx=tick_fit(ref/(item+'_native_tick_calibration.csv'),'x');cy=tick_fit(ref/(item+'_native_tick_calibration.csv'),'y')
        for s in specs:
            r=snap[s['figure_id']]
            cols=['functional_interaural_distance_us','high_freq_hearing_limit_kHz'] if fig==6 else ['high_frequency_hearing_limit_kHz_as_read','low_frequency_hearing_limit_kHz_as_read']
            for axis,coef,col in zip(['x','y'],[cx,cy],cols):
                delta=abs(float(r[col])-10**np.polyval(coef,float(s['native_'+axis+'_px'])))
                assert delta<=(.000051 if fig==6 or axis=='y' else .0051)
            record(item,s['figure_id'],'independent native centre conversion',0,'source units','matched','Printed tick calibration and separately reviewed labelled circle lobe; shared glyphs not split speculatively.')
    item='Wu_etal_2000_Figure21';ref=ROOT/'Wu_etal_2000/reference_tables'
    specs=table(ref/(item+'_M1_source_endpoint_audit.csv'));pixels=table(ref/(item+'_pixel_readings.csv'))
    asset=ref/(item+'_native_source.png');AUDITED_INPUTS.add(asset.resolve());a=np.array(Image.open(asset).convert('L'))
    for s in specs:
        x,y=int(s['native_stem_x_px']),int(s['native_tip_y_px']);r=next(r for r in pixels if r['source_order']==s['source_order'])
        assert (a[y,x-1:x+2]<128).any() and not (a[y-1,x-1:x+2]<128).any()
        assert float(r['upper_sem_y_px'])==y+23
        record(item,s['series'],'native uncapped M1 stem tip',0,'native px','matched','Terminal native ink; approximate one-pixel precision; no missing horizontal cap assumed.')

    with OUT.open("w",newline="",encoding="utf-8") as f:
        writer=csv.DictWriter(f,fieldnames=list(checks[0]));writer.writeheader();writer.writerows(checks)
    for path, before in inputs.items():
        assert hashlib.sha256((ROOT/path).read_bytes()).hexdigest()==before, path
    manifest=ROOT/'____TODO/figure_source_geometry_inputs.csv'
    with manifest.open('w',newline='',encoding='utf-8') as f:
        writer=csv.writer(f);writer.writerow(['path','sha256'])
        for p in sorted(AUDITED_INPUTS):
            writer.writerow([str(p.relative_to(ROOT)),hashlib.sha256(p.read_bytes()).hexdigest()])
    from collections import Counter
    print(len(checks),"source diagnostics in",OUT.relative_to(ROOT))
    print(Counter(r["result"] for r in checks))


if __name__ == "__main__":
    main()
