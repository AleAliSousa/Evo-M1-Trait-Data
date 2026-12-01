"""Compare Figure 1A total brain with Figure 1B gray plus white matter."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"_helpers"))
from figure_matrix_format import dict_reader as figure_dict_reader
import csv
from collections import defaultdict

folder = Path(__file__).resolve().parents[1]
with (folder / 'ClippertonAllen_etal_2019_Figure1.csv').open(newline='') as f:
    data = list(figure_dict_reader(f))
groups = defaultdict(dict)
for row in data:
    groups[(row['age'], row['genotype'])][row['Structure_as_published']] = float(row['Volume.mm3'])
rows = []
for (age, genotype), values in groups.items():
    total = values['Total brain']
    gray_white = values['Gray matter'] + values['White matter']
    rows.append({
        'age': age, 'genotype': genotype,
        'total_brain_mm3': round(total, 2),
        'gray_plus_white_mm3': round(gray_white, 2),
        'total_minus_gray_white_mm3': round(total - gray_white, 2),
        'residual_pct_of_total': round(100 * (total - gray_white) / total, 2),
    })

assert len(rows) == 4
out = Path(__file__).with_suffix('.csv')
with out.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
print(f'Wrote {len(rows)} within-figure comparisons to {out}')
