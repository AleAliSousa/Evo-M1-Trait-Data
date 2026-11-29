"""Check that the digitized Figure 8.1 and 8.2 stacks close to their source axes."""
from pathlib import Path
import csv
from collections import defaultdict

folder = Path(__file__).resolve().parents[1]
out = Path(__file__).with_suffix('.csv')
rows = []
for figure, keys, target in [('8.1', ('Site',), 720), ('8.2', ('Site', 'Month_index'), 100)]:
    with (folder / f'MorroghBernard_etal_2008_Figure{figure}.csv').open(newline='') as f:
        data = list(csv.DictReader(f))
    sums = defaultdict(float)
    for row in data:
        sums[tuple(row[k] for k in keys)] += float(row['Digitized_value'])
    for key, value in sorted(sums.items()):
        rows.append({
            'figure': figure,
            'group': ' / '.join(key),
            'stack_total': round(value, 1),
            'axis_total': target,
            'residual': round(value - target, 1),
            'units': 'minutes in a 12-hour day' if figure == '8.1' else 'percent of feeding time',
        })

assert len(rows) == 45
assert all(abs(row['residual']) <= 0.1 for row in rows)
with out.open('w', newline='') as f:
    writer = csv.DictWriter(f, fieldnames=rows[0].keys())
    writer.writeheader()
    writer.writerows(rows)
print(f'Wrote {len(rows)} stack checks to {out}')
