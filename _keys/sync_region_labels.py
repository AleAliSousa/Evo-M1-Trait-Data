#!/usr/bin/env python3
"""sync_region_labels.py [--check] -- keep the cell-morphology rows of _keys/vocabulary/region_labels.csv equal to
_keys/vocabulary/cell_morphology/cell_morphology_labels.csv (step 39, item 6).

region_labels.csv is the hand-kept key of the five Region Comparison columns of __compiled/compiled_long.csv.gz.
Its rows for the dataset "Cell type, size & morphology" are NOT typed in: they are derived, one row per row of
cell_morphology_labels.csv (region, layer, cell_type and measure copied as they stand; the layer words "not reported"
and "not applicable" are carried, not blanked), so the vocabulary file stays the one place where that dataset's
elements are kept. Every other row of region_labels.csv is left exactly as it is.

  python3 _keys/sync_region_labels.py           rewrite the block (adds, removes and corrects rows; sorted by dataset, label)
  python3 _keys/sync_region_labels.py --check   report the difference, change nothing, exit 1 if there is one

Run it after a row is added to or changed in cell_morphology_labels.csv; _checks/check_region_columns.R fails otherwise.
"""
import csv, io, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); BASE = os.path.dirname(HERE)
KEY = os.path.join(BASE, '_keys', 'vocabulary', 'region_labels.csv')
CMF = os.path.join(BASE, '_keys', 'vocabulary', 'cell_morphology', 'cell_morphology_labels.csv')
DATASET = 'Cell type, size & morphology'
HDR = ['label', 'dataset', 'region', 'layer', 'cell_type', 'measure', 'source']
S = '_keys/vocabulary/cell_morphology/cell_morphology_labels.csv'
SRC = f'region: {S}; layer: {S} (a word where the source gives none: not reported, not applicable); cell_type: {S}; measure: {S}'

def rd(p): return list(csv.DictReader(io.open(p, encoding='utf-8', newline='')))
def wr(rows):
    b = io.StringIO(); w = csv.writer(b, lineterminator='\n'); w.writerow(HDR); w.writerows([[r[h] for h in HDR] for r in rows]); return b.getvalue()

key = rd(KEY)
if io.open(KEY, encoding='utf-8', newline='').read() != wr(key): sys.exit('region_labels.csv is not in the standard layout (LF, minimal quoting): nothing written')
derived = [dict(label=r['label'], dataset=DATASET, region=r['region'], layer=r['layer'], cell_type=r['cell_type'],
                measure=r['measure'], source=SRC) for r in rd(CMF)]
if len({r['label'] for r in derived}) != len(derived): sys.exit('cell_morphology_labels.csv has a label twice')
old = {r['label']: r for r in key if r['dataset'] == DATASET}; new = {r['label']: r for r in derived}
add = sorted(set(new) - set(old)); rem = sorted(set(old) - set(new)); chg = sorted(l for l in set(old) & set(new) if old[l] != new[l])
other_labels = {r['label'] for r in key if r['dataset'] != DATASET}
if other_labels & set(new): sys.exit('a cell-morphology label is also a row of another dataset in region_labels.csv: ' + sorted(other_labels & set(new))[0])
print('cell-morphology rows: %d in the key, %d in the vocabulary; to add %d, to remove %d, to correct %d' % (len(old), len(new), len(add), len(rem), len(chg)))
if '--check' in sys.argv[1:]: sys.exit(1 if add or rem or chg else 0)
if add or rem or chg:
    rows = sorted([r for r in key if r['dataset'] != DATASET] + derived, key=lambda r: (r['dataset'], r['label']))
    tmp = KEY + '.tmp'; io.open(tmp, 'w', encoding='utf-8', newline='').write(wr(rows)); os.replace(tmp, KEY)
    print('region_labels.csv rewritten:', len(rows), 'rows')
