# Heffner_Heffner_1985_Figure3 — figure extraction audit

Original source: `Heffner_Heffner_1985/Heffner_Heffner_1985.pdf`. Item data: `Heffner_Heffner_1985_Figure3.csv`.

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Heffner_Heffner_1985/Heffner_Heffner_1985_Figure3_replot.R`. The script reads `Heffner_Heffner_1985_Figure3.csv` directly and writes `Heffner_Heffner_1985_Figure3_replot.png` beside it. Assistant inspection against the original source (PDF page 5): The A, B, mean and background-noise series follow the source U-shaped audiogram on its log-frequency axis. Printed test frequencies are used where positive; background-noise rows use their digitized frequency column, including rows whose printed-frequency placeholder is zero. The source letter glyphs and connecting mean line are simplified to colored points. Individual letter/mean/noise coordinates and source glyph overlaps need direct reconciliation. **Human visual signoff: pending.**

## Additional assistant check

Internal curve screen (2026-11-28): `python3 ____TODO/check_figure_internal_arithmetic.py` compares the independently digitized mean glyph with the arithmetic mean of A/B at 14 frequencies. The largest difference is 2.7 dB at 64 kHz; inspect those source glyph centers before changing any value. This does not replace human signoff.

## Source audit continuation (2026-11-30; Heffner_Heffner_1985_Figure3)

Native source overlay reviewed all 59 A/B/mean/background-noise positions. At 64 kHz, the mean line ends below the shared A,B glyph: the 2.7-dB diagnostic compares different graphical anchors and does not establish a snapshot error. Printed curve is preserved.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_Heffner_1985/Heffner_Heffner_1985_Figure3.R`; `Rscript --vanilla Heffner_Heffner_1985/Heffner_Heffner_1985_Figure3_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure3 on 2026-12-02

Restored letter glyphs for the two animals, the connected mean audiogram, low-frequency noise dots and octave ticks. Run `Rscript --vanilla 'Heffner_Heffner_1985/Heffner_Heffner_1985_Figure3_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 5.
