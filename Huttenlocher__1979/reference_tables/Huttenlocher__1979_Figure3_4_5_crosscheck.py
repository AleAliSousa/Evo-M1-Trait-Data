"""Compare plotted Figure 5 ratios with nearby Figure 3/4 source points.

Figure 5 is described as derived from the present study's densities. This is
an approximate consistency check, not a reconstruction of its raw specimens.
"""
from pathlib import Path
import csv

folder = Path(__file__).resolve().parents[1]
out = Path(__file__).with_suffix('.csv')


def read(n):
    with (folder / f'Huttenlocher__1979_Figure{n}.csv').open(newline='') as f:
        return list(csv.DictReader(f))


f3 = [r for r in read(3) if r['age_years']]
f4 = [r for r in read(4) if r['plot_symbol'] == 'open_circle' and r['age_years']]
f5 = [r for r in read(5) if r['age_years']]
rows = []
for r5 in f5:
    age = float(r5['age_years'])
    limit = 0.1 if age > 1 else 0.05
    r3 = min(f3, key=lambda r: abs(float(r['age_years']) - age))
    r4 = min(f4, key=lambda r: abs(float(r['age_years']) - age))
    gap3 = abs(float(r3['age_years']) - age)
    gap4 = abs(float(r4['age_years']) - age)
    if gap3 > limit or gap4 > limit:
        continue
    ratio = float(r3['Synaptic_density.synapses_mm3']) / float(r4['Neuronal_density.neurons_mm3'])
    observed = float(r5['Synapses_per_neuron.count'])
    rows.append({
        'figure5_age_years': r5['age_years'],
        'figure3_age_years': r3['age_years'],
        'figure4_age_years': r4['age_years'],
        'age_match_max_gap_years': round(max(gap3, gap4), 3),
        'figure3_synapses_per_mm3': r3['Synaptic_density.synapses_mm3'],
        'figure4_neurons_per_mm3': r4['Neuronal_density.neurons_mm3'],
        'ratio_from_figures3_4': round(ratio),
        'figure5_synapses_per_neuron': round(observed),
        'ratio_minus_figure5_pct': round((ratio / observed - 1) * 100, 1),
    })

assert len(rows) == 7
with out.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
print(f'Wrote {len(rows)} age-matched comparisons to {out}')
