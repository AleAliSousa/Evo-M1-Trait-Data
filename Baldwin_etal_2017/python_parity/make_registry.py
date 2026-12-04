import csv, json, os, pandas as pd
B='/mnt/workspace/working/bald/build'
hdr=next(csv.reader(open('/mnt/workspace/working/hm80/build/Heffner_Masterton_1980_registry_rows.csv',encoding='utf-8')))
LEG=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'legend_texts.json')))
TITLE={6:LEG['6'].split('. (')[0]+'.',7:LEG['7'].split('. (')[0]+'.',11:LEG['11'].split(' Other')[0],12:LEG['12'].split(' Other')[0]}
CIT="Baldwin, M. K. L., Cooke, D. F., & Krubitzer, L. (2017). Intracortical microstimulation maps of motor, somatosensory, and posterior parietal cortex in tree shrews (Tupaia belangeri) reveal complex movement representations. Cerebral Cortex, 27(2), 1439–1456. https://doi.org/10.1093/cercor/bhv329"
NB={6:"Primary-data candidate I01. Case 14–88: 43 sites × panels C (50 ms), D (500 ms), E (50:500 ratio) = 129 snapshot rows. Dots 24 (C) / 31 + 1 dot-less tile (D) match Table 2/3 responsive counts; 43 sites vs 42 tested (one extra X). Table 3 complexity 20/8/14/2 all match. 20 sites hand-added.",
    7:"Primary-data candidate I01. Case 14–89: 86 sites × panels B (50 ms), C (500 ms), D (50:500), E (500:800) = 344 rows. Dots 40 / 58 match Table 2/3; 86 sites vs 84 tested (2 extra Xs, one a probable X under a line). Table 3 complexity 26/12/18/4 all match. Fig 7 inset legend swaps Elbow/Wrist vs Fig 6B. 43 sites hand-added.",
    11:"Primary-data candidate I01. Cases 14–39 (A, C) and 14–124 (B, D): 50 + 36 sites, movement and threshold maps = 172 rows. All site counts match Table 2/3 (14–124: 26 dots = area-cell sum and Table 3; printed Table 2 total 25). Threshold circles as legend-class intervals only. 10 sites hand-added, 1 set by eye.",
    12:"Primary-data candidate I01. Cases 14–36 (A, C) and 14–93 (B, D): 48 + 48 sites, movement and threshold maps = 192 rows. All site counts match Table 2/3; 14–93 shows 20 striped tiles vs 19 complex movements in Table 3. Threshold circles as legend-class intervals only. 18 sites hand-added, 1 false detection removed."}
TRAIT={6:'ICMS-evoked movement category per penetration site (50 and 500 ms trains); ST:LT current-threshold ratio class',
       7:'ICMS-evoked movement category per penetration site (50 and 500 ms trains); 50:500 and 500:800 current-threshold ratio classes',
       11:'LT-ICMS-evoked movement category per penetration site; current-threshold class (legend circle size interval)',
       12:'LT-ICMS-evoked movement category per penetration site; current-threshold class (legend circle size interval)'}
MEAS={6:'site coordinates (mm, px); movement category (legend colour class); ratio class',7:'site coordinates (mm, px); movement category (legend colour class); ratio class',
      11:'site coordinates (mm, px); movement category (legend colour class); threshold interval (µA, legend reference sizes)',12:'site coordinates (mm, px); movement category (legend colour class); threshold interval (µA, legend reference sizes)'}
rows=[]
for f in (6,7,11,12):
    d={h:'' for h in hdr}
    d.update({hdr[0]:CIT,'Item number':f'Figure {f}','Item full original title':TITLE[f],
              hdr[6]:'figure; raster (embedded JPEG, ~175 ppi, PDF p.%d); colour-coded Voronoi tiles with white dots / grey X%s; hybrid trace (template detection + manual additions)'%({6:7,7:8,11:11,12:12}[f], '; black threshold circles sized by current' if f in (11,12) else '; ratio-class colour tiles'),
              hdr[7]:'pdf','N.B.':NB[f],
              'Progress stage':'Built 2026-12-03 (Python parity; R NOT RUN): constructed snapshot, R reader, replot, analysis CSV, public TSV, definitions, calibration, digitisation check, legend colours, count checks, README.',
              hdr[10]:'2026-12-03','Snashot locked':'manual; frozen',hdr[13]:'csv',hdr[14]:'https://pmc.ncbi.nlm.nih.gov/articles/PMC6075024/pdf/bhv329.pdf',
              'Flags pre-addressed':'R NOT RUN: CSV/TSV/replot written by a Python parity of the R scripts (2026-12-03). Figure counts reported against Table 2/3, never balanced; unclear colours/markers flagged, not guessed; thresholds as legend-class intervals only.',
              'Flags possible':{6:'Off-legend dark purple mapped to Vibrissa (flagged); 43 vs 42 sites',7:'Inset legend Elbow/Wrist swap; 86 vs 84 sites; 5 ST-X sites with numeric 7D ratios',11:'Off-legend dark purple mapped to Vibrissa; 6 overlapping threshold circles',12:'Fig 12 legend lacks Vibrissa; 20 vs 19 complex tiles (14–93)'}[f],
              'Topic':'motor cortex map (ICMS)','Taxon':'Tupaia belangeri','Main Trait(s)':TRAIT[f],
              'Material type (e.g. histological, MRI)':'electrophysiological (ICMS)','Method':'intracortical microstimulation, figure digitisation',
              'Measure type':MEAS[f],'Team':'Krubitzer','Data role (primary/secondary/both)':'primary',
              'recommendation':'Digitised from figure; categories are legend colour classes; human visual check first on unclear rows and manual additions.',
              'Human visual check of snapshot':'Pending'})
    rows.append(d)
with open(os.path.join(B,'Baldwin_etal_2017_figures_registry_rows.csv'),'w',newline='',encoding='utf-8') as fh:
    w=csv.DictWriter(fh,fieldnames=hdr,quoting=csv.QUOTE_MINIMAL); w.writeheader(); [w.writerow(r) for r in rows]
print(hdr[6],'|',hdr[10],'|',hdr[13],'|',hdr[14])
