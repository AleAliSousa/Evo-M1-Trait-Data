"""Compare the shared high-frequency coordinate in Koay Figures 6 and 7."""
from pathlib import Path
import csv

folder = Path(__file__).resolve().parents[1]
out = Path(__file__).with_suffix('.csv')


def keyed(n):
    with (folder / f'Koay_etal_1998_a_Figure{n}.csv').open(newline='') as f:
        return {r['figure_id']: r for r in csv.DictReader(f)}


f6, f7 = keyed(6), keyed(7)
rows = []
for key in sorted(f6.keys() & f7.keys()):
    try:
        y6 = float(f6[key]['high_freq_hearing_limit_60dB_kHz'])
        x7 = float(f7[key]['high_freq_hearing_limit_60dB_kHz'])
    except (TypeError, ValueError):
        continue
    rows.append({
        'figure_id': key,
        'species_as_published': f6[key]['Species_Koay1998'],
        'figure6_high_limit_kHz': round(y6, 3),
        'figure7_high_limit_kHz': round(x7, 3),
        'figure7_minus_figure6_kHz': round(x7 - y6, 3),
        'relative_difference_pct': round(100 * (x7 / y6 - 1), 2),
    })

assert len(rows) == 57
with out.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
print(f'Wrote {len(rows)} shared-point comparisons to {out}')
