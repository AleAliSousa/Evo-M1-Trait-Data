# Heffner_Heffner_1985_Figure6 — figure extraction audit

Original source: `Heffner_Heffner_1985/Heffner_Heffner_1985.pdf`. Item data: `Heffner_Heffner_1985_Figure6.csv`.

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Heffner_Heffner_1985/Heffner_Heffner_1985_Figure6_replot.R`. The script reads `Heffner_Heffner_1985_Figure6.csv` directly and writes `Heffner_Heffner_1985_Figure6_replot.png` beside it. Assistant inspection against the original source (PDF page 9): 31 paired high- and low-frequency limits reproduce the log-log point cloud and numbered labels. The source regression line and animal silhouette are omitted. Reconcile each paired label and position against the source image. **Human visual signoff: pending.**

## Same-paper result check (2026-11-28)

Run `python3 Heffner_Heffner_1985/reference_tables/check_figure6_against_results.py` from the repository root; it writes `reference_tables/Heffner_Heffner_1985_Figure6_results_crosscheck.csv`. The least-weasel silhouette reads 0.0547 and 59.42 kHz, versus 0.051 and 60.5 kHz in the Results text (+7.25% and −1.79%). The low-frequency percentage is sensitive to the small absolute value. These are approximate marker coordinates, so the differences are recorded for source review rather than treated as exact-equality failures. No measurement was changed. Human signoff remains pending.

## Source audit continuation (2026-11-30; Heffner_Heffner_1985_Figure6)

Native source overlay reviewed all 31 recorded numeral/silhouette anchors, including leaders 9/41 and 13/14; code-anchored coordinates remain approximate and the same-paper least-weasel difference is retained.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_Heffner_1985/Heffner_Heffner_1985_Figure6.R`; `Rscript --vanilla Heffner_Heffner_1985/Heffner_Heffner_1985_Figure6_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure6 on 2026-12-02

Restored the base-two tick labels and open frame. A dashed guide follows the approximate endpoints of the published diagonal. Its endpoints are graphical readings. Run `Rscript --vanilla 'Heffner_Heffner_1985/Heffner_Heffner_1985_Figure6_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 9. [Reference-line readings](reference_tables/Heffner_Heffner_1985_Figure6_reference_lines.csv) give the stroke endpoints and axis ticks in full-page pixels from `pdftoppm -scale-to 1500` with the origin at the upper left. These readings describe the printed line. The item CSV supplies the observations.
