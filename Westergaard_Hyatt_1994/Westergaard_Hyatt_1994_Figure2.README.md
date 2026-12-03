# Westergaard & Hyatt 1994 — Figure 2

Westergaard and Hyatt (1994), *Human Evolution* 9:273–279, doi:10.1007/BF02435514. The local source PDF is `Westergaard-1994-The responses of bonobos (Pan.pdf`; Figure 2 is on printed p.276/PDF p.4. Figure 2 plots the **mirror-on minus mirror-off relative-duration score** for six behaviors in nine bonobos, in percentage points. These are behavior contrasts, not mark-test outcomes.

The visible bar ends were read from a 170-dpi source-page render. `Westergaard_Hyatt_1994_Figure2_snapshot.csv` records source order, behavior labels, pixel positions, axis anchors, and significance stars. `Rscript --vanilla Westergaard_Hyatt_1994/Westergaard_Hyatt_1994_Figure2.R` writes six ordered rows, five numeric contrasts, and a missing value for Touch Body: no bar height is discernible, so zero was not invented. Results text independently gives 4.6, 28.6, and -27.3 percentage-point differences for Contingent Action, Inactive Looking, and Inactive Not Looking; the approximate plot readings are 4.6, 28.7, and -27.3. No error bars are printed. Mouth and Face values are graph readings only.

Run `Rscript --vanilla Westergaard_Hyatt_1994/Westergaard_Hyatt_1994_Figure2_replot.R` to read the extracted CSV and save `Westergaard_Hyatt_1994_Figure2_replot.png`. The replot preserves six behaviors, source order, positive and negative axis values, units, and significance marks. Touch Body is labelled `NA`; printed fill patterns are simplified to gray. The replot was inspected against the source page on 2026-11-26. This is an AI extraction and check, not human visual signoff. Keep these values separate from the archived one-row text result and from mark-test traits.

## Additional assistant check

Cross-panel identity screen (2026-11-28): `python3 ____TODO/check_figure_internal_arithmetic.py` confirms all six behavior labels/order and n=9 match Figure 1. Frequency and duration effects are distinct outcomes, so their bar heights need not match. Human visual signoff remains pending.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Westergaard_Hyatt_1994/Westergaard_Hyatt_1994_Figure2.R`; `Rscript --vanilla Westergaard_Hyatt_1994/Westergaard_Hyatt_1994_Figure2_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure2 on 2026-12-02

Restored distinct source-style fills and hatching, adjoining behaviour bars, a boxed plotting area and zero baseline. Run `Rscript --vanilla 'Westergaard_Hyatt_1994/Westergaard_Hyatt_1994_Figure2_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 4.
