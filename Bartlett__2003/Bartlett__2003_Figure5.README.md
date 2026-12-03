# Bartlett__2003_Figure5

Figure5, printed p.247; PDF p.9.

Digitized stacked bars: play is the upper segment height, not the total bar height. Monthly activity-budget percentages; approximate to 0.1 percentage point, conservative reading tolerance ±0.2. These are seasonal measurements, not 12 independent species or a new annual mean. Axis calibration and pixel positions in reference_tables/Figure5_digitization.json.

Frozen source: `Bartlett__2003_Figure5_snapshot.csv`. This constructed snapshot records the stated endpoint, not a transcription of every curve. Source inspected by assistant; human sign-off not claimed.

Rebuild: `Rscript Bartlett__2003/Bartlett__2003_Figure5.R`.

## Quick figure replot (pilot, 2026-11-20)

From the repository root:

```sh
Rscript --vanilla Bartlett__2003/Bartlett__2003_Figure5_replot.R
```

The standalone base-R script reads `Bartlett__2003_Figure5.csv` and saves
`Bartlett__2003_Figure5_replot.png` beside it. It orders the 12 rows by
`source_month_order`, then stacks `Groom_time.pct` below `Play_time.pct` on the
source's linear 0–20% activity axis. Play remains a segment height; it is not
treated as the total. February–January order and the two grey fills are retained.
Month labels are expanded for clarity and background gridlines are omitted.
No error bars are shown in the source, and the digitisation tolerance is not
plotted as biological uncertainty.

Codex ran the script in clean R sessions with `Rscript --vanilla` and `source()`
and visually compared the PNG with Figure 5 on printed p.247 / PDF p.9. All 12
stacks show the source's seasonal pattern, including the May maximum and
November minimum, with grooming at the bottom. No new discrepancy was identified
in this shape check. This is AI review, not human visual signoff.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Bartlett__2003/Bartlett__2003_Figure5.R`; `Rscript --vanilla Bartlett__2003/Bartlett__2003_Figure5_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure5 on 2026-12-02

Restored the boxed 0–20% field, horizontal guides at 5% intervals and the February–January initials. Run `Rscript --vanilla 'Bartlett__2003/Bartlett__2003_Figure5_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 9.
