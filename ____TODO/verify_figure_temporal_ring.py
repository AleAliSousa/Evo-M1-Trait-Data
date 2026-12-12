"""Verify the additional Chugani temporal ring and the original ages, values and IDs."""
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
from pathlib import Path
import json
import subprocess
import tempfile
import zipfile

import numpy as np
from PIL import Image
from scipy import ndimage

ROOT = Path(__file__).resolve().parents[1]
PAPER = ROOT / 'Chugani_etal_1987'
ITEM = PAPER.name + '_Figure2A'
CAP = ROOT / '____TODO/reference_captures/figure_temporal_ring_before'


def read(path, delimiter=','):
    with path.open(encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f, delimiter=delimiter))


def verify():
    for row in read(CAP / 'manifest.csv'):
        for field, digest in [('before', 'sha256_before'), ('legacy', 'sha256_legacy')]:
            if row[field]:
                assert hashlib.sha256(evom1_source_file(*row[field].split('/', 1)).read_bytes()).hexdigest() == row[digest]
    snapshot = PAPER / (ITEM + '_snapshot.csv')
    output = PAPER / (ITEM + '.csv')
    for path in (snapshot, output):
        old, current = read(CAP / path.name), read(path)
        assert len(old) == 101 and len(current) == 102 and current[:-1] == old, path
    marker = read(snapshot)[-1]
    obs = read(output)[-1]
    assert marker['plot_symbol'] == obs['plot_symbol'] == 'open_circle'
    assert marker['series_as_printed'] == obs['structure_as_printed'] == 'Temporal cortex'
    assert marker['subject_slot'] == obs['subject_slot'] == obs['age_years'] == obs['age_as_printed'] == ''
    assert marker['record_id'] == obs['record_id'] == 'r0102'
    assert obs['point_id'] == 'A_x1192_y583'
    assert read(output) == read(ROOT / '__Public/comparative-data/10.1002%2Fana.410220408_Figure2A.tsv', '\t')
    pdf = evom1_source_file('Chugani_etal_1987', 'Chugani-1987-Positron emission to.pdf')
    assert hashlib.sha256(pdf.read_bytes()).hexdigest() == '7c6c52c975f8fa10100771beeb5c493453be2a5c442c4394f8294c4c1f9acbff'
    with tempfile.TemporaryDirectory() as tmp:
        stem = Path(tmp) / 'figure'
        subprocess.run(['pdfimages', '-f', '6', '-l', '6', '-png', str(pdf), str(stem)], check=True)
        gray = np.asarray(Image.open(stem.with_name('figure-000.png')).convert('L'))
    assert gray.shape == (3449, 2400)
    x0, y0 = 1169, 564
    white = gray[y0:597, x0:1206] >= 128
    labels, _ = ndimage.label(white, structure=np.ones((3, 3)))
    # Source-native white interiors are wholly bounded by ink, independent of the outer contact.
    left, right = int(labels[576-y0, 1180-x0]), int(labels[583-y0, 1192-x0])
    border = set(np.concatenate((labels[0], labels[-1], labels[:, 0], labels[:, -1])))
    assert 0 not in {left, right} and left != right and {left, right}.isdisjoint(border)
    ys, xs = np.where(labels == right)
    x, y = round(x0 + xs.mean()), round(y0 + ys.mean())
    assert len(xs) == 106 and (x, y) == (int(marker['source_x_px']), int(marker['source_y_px'])) == (1192, 583)
    assert round((x-618)/66.841, 3) == float(obs['age_years_from_abscissa']) == 8.588
    assert round((1131-y)*72/793, 2) == float(obs['lCMRGlc.umol_min_100g']) == 49.76
    # Compare separated age clusters without assigning identities to the original circles.
    feinberg = ROOT / 'Feinberg_etal_1990'
    frontal = read(feinberg / 'Feinberg_etal_1990_Figure1(c).csv')
    figure_ages = [float(r['age_years']) for r in frontal]
    cohort_ages = [float(r['age_years']) for r in read(PAPER / 'Chugani_etal_1987_Table1.csv')]
    boundaries = [(-1, 2.5), (2.5, 8.8), (8.8, 16)]
    counts = read(feinberg / 'reference_tables/Feinberg_etal_1990_Figure1c_age_coverage_2026-12-02.csv')
    for (low, high), row in zip(boundaries, counts, strict=True):
        group = [age for age in figure_ages if low < age < high]
        assert (min(group), max(group)) == tuple(float(row[k]) for k in
            ('minimum_measured_abscissa_years', 'maximum_measured_abscissa_years'))
        assert len(group) == int(row['independent_1990_circles'])
        assert sum(low < age < high for age in cohort_ages) == int(row['1987_Table1_cohort_count'])
    assert len(figure_ages) == 28 and len(cohort_ages) == 29
    lead = json.loads((PAPER / 'reference_tables/Goyal_etal_2014_TableS1_source_review.json').read_text())
    with zipfile.ZipFile(evom1_source_file('Chugani_etal_1987', 'reference_tables', lead['source_archive'])) as archive:
        for role in ('publisher_table', 'publisher_supplement_notes'):
            assert hashlib.sha256(archive.read(lead[role + '_member'])).hexdigest() == lead[role + '_sha256']
    return dict(unchanged_prior_rows=101, current_rows=102, added_patient_unassigned=1,
                distinct_white_basins=2, new_basin_native_pixels=106, human_visual_signoff='pending')


if __name__ == '__main__':
    print(verify())
