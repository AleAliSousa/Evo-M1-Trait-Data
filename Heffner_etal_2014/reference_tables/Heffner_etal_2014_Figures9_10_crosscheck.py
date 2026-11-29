"""Compare localization thresholds repeated in Figures 9 and 10."""
from pathlib import Path
import csv

folder = Path(__file__).resolve().parents[1]
out = Path(__file__).with_suffix('.csv')


def keyed(item):
    with (folder / f'Heffner_etal_2014_{item}.csv').open(newline='') as f:
        return {r['species_as_published'].lower(): r for r in csv.DictReader(f)}


f9, f10 = keyed('Figure9'), keyed('Figures10-11')
rows = []
for species in sorted(f9.keys() & f10.keys()):
    a = float(f9[species]['localization_threshold_deg'])
    b = float(f10[species]['sound_localization_threshold_deg'])
    rows.append({
        'species_as_published': species,
        'figure9_threshold_deg': round(a, 3),
        'figure10_threshold_deg': round(b, 3),
        'figure10_minus_figure9_deg': round(b - a, 3),
        'relative_difference_pct': round(100 * (b / a - 1), 2),
    })

assert len(rows) == 21
with out.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
print(f'Wrote {len(rows)} shared-threshold comparisons to {out}')
