"""Compare Figure 3 layer thickness/total with its separately digitized proportions."""
from pathlib import Path
import sys
sys.path.insert(0,str(Path(__file__).resolve().parents[2]/"_helpers"))
from figure_matrix_format import dict_reader as figure_dict_reader
import csv

folder = Path(__file__).resolve().parents[1]
with (folder / 'Hutsler_etal_2005_Figure3.csv').open(newline='') as f:
    data = list(figure_dict_reader(f))
rows = []
for row in data:
    total = float(row['total_cortical_thickness_um'])
    for layer in ('supragranular_II_III', 'infragranular_V_VI'):
        implied = float(row[f'{layer}_thickness_um']) / total
        plotted = float(row[f'{layer}_proportion'])
        rows.append({
            'species_sci': row['species_sci'],
            'layer': layer,
            'absolute_over_total': round(implied, 4),
            'source_proportion': round(plotted, 4),
            'difference_percentage_points': round(100 * (implied - plotted), 2),
        })

assert len(rows) == 28
out = Path(__file__).with_suffix('.csv')
with out.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
print(f'Wrote {len(rows)} layer consistency checks to {out}')
