# Herculano-Houzel et al. 2013, Figure 2 top left

The panel shows one point per mouse cortical area. The analysis uses the
published mean neuron count in one hemisphere and the volume in mm³
calculated by dividing that mean by the published neuronal density. Table 1
reports four mice. Treat the 18 points as area summaries from the same study.

The frozen inputs are the upper area block in [Table 1](HerculanoHouzel_etal_2013_Table1-a_snapshot.xlsx),
sheet `Table1`, cells A2:J20 (PDF p. 3), and the [area key](reference_tables/Figure2TopLeft_area_key.csv).
The key links the labels and circle or diamond marks in Figure 2 (PDF p. 5)
to their table rows, in the established order of the item. The
[definitions](reference_tables/HerculanoHouzel_etal_2013_Figure2TopLeft_definitions.csv)
describe the three analysis fields. The legacy digitization remains available
in `HerculanoHouzel_etal_2013_Figure2TopLeft_legacy_digitized.tsv`.

Run these commands from the repository root.

```sh
Rscript --vanilla HerculanoHouzel_etal_2013/HerculanoHouzel_etal_2013_Figure2TopLeft.R
Rscript --vanilla HerculanoHouzel_etal_2013/HerculanoHouzel_etal_2013_Figure2TopLeft_replot.R
```

The reader reproduced the existing local CSV and public TSV byte for byte
from the current source layout on 2026-12-02. The [replot](HerculanoHouzel_etal_2013_Figure2TopLeft_replot.png)
uses the CSV and area key. Its 18 labelled points, including the V1, V2L and
V2M points below the main trend, were checked against the published panel.
Both axes are linear. The authors' fitted line and dotted 95% confidence
limits were not extracted. The panel has no pointwise error bars.
Human visual signoff remains pending.

## Replot comparison for Figure2TopLeft on 2026-12-02

Restored the central regression from the source stroke over the 18 area means. The two curved 95% confidence limits have no extracted vertices and are omitted. Run `Rscript --vanilla 'HerculanoHouzel_etal_2013/HerculanoHouzel_etal_2013_Figure2TopLeft_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 5. [Reference-line readings](reference_tables/HerculanoHouzel_etal_2013_Figure2TopLeft_reference_lines.csv) give the stroke endpoints and axis ticks in full-page pixels from `pdftoppm -scale-to 1500` with the origin at the upper left. These readings describe the printed line. The item CSV supplies the observations.
