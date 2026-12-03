# Kochiyama_etal_2018_ExtendedDataFigure4 — figure extraction audit

Original source: `Kochiyama_etal_2018/41598_2018_24331_MOESM1_ESM.pdf`. Item data: `Kochiyama_etal_2018_ExtendedDataFigure4.csv`.

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_ExtendedDataFigure4_replot.R`. The script reads `Kochiyama_etal_2018_ExtendedDataFigure4.csv` directly and writes `Kochiyama_etal_2018_ExtendedDataFigure4_replot.png` beside it. Assistant inspection against the original source (PDF page 5): All 13 source-order relative-volume panels and NT/EH/MH bars follow the supplementary figure. The initial replot omitted SD whiskers; the follow-up below adds them. **Human visual signoff: pending.**

## Upper SD extraction and cross-item check (2026-11-28; assistant check)

Supplementary PDF p. 5 embeds the plot as two 220-ppi raster strips. The
assistant joined their pixel coordinate systems for reading, calibrated the
13 panel axes, and read all 39 upper whisker caps. The original image shows
only upper stems and caps; the caption identifies the variation as standard
deviation. The snapshot and item CSV now include `NT/EH/MH_upper_1SD_rel`.
The `Oc SM` source panel uses 0.9–1.2, corrected in the replot. Cap readings
are rounded to 0.01 relative units because of source resolution. Means are
unchanged. Pixel coordinates and axis calibrations are in
`reference_tables/Kochiyama_etal_2018_ExtendedDataFigure4_source_barcheck.csv`.

Ran from the repository root:

```sh
Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_ExtendedDataFigure4.R
Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_ExtendedDataFigure4_replot.R
python3 Kochiyama_etal_2018/Kochiyama_etal_2018_internal_check.py
```

The new replot was checked against the original axes, source group order,
bar-height pattern and upper whiskers. Its 39 means differ from Figure 3A by
at most 0.02 relative units; upper SD length is larger in 36 of 39 bars, as
expected from the different individual-brain reconstruction. The three
exceptions are Fr O NT, Te I EH and Ce P NT. This is an internal pattern
check, not an equality rule or human visual signoff. A human comparison of
the small raster caps remains pending.

## Source audit continuation (2026-11-30; Kochiyama_etal_2018_ExtendedDataFigure4)

Reassembled the original two1297×440 raster strips at their printed origins; checked13 region titles,39 means/upper SD caps, NT/EH/MH order and each panel axis, including0.9 lower bound forOc SM and1.1 upper bounds forCe V/A. Existing source_barcheck evidence retained.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_ExtendedDataFigure4.R`; `Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_ExtendedDataFigure4_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
Extended Data Figure 4: relative volumes among NT/EH/MH assuming within-NT/EH variation equals MH's (4x1185 individual-brain reconstruction). MH=1.0. Means close to Figure 3; SDs much larger. Figure-digitized estimates (+/-0.02).
```

## Replot comparison for ExtendedDataFigure4 on 2026-12-02

Matched panel tick orientation and exact cropped volume scales, preserving each panel’s own 1.0 reference and extracted upper SD endpoints. Run `Rscript --vanilla 'Kochiyama_etal_2018/Kochiyama_etal_2018_ExtendedDataFigure4_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 5.
