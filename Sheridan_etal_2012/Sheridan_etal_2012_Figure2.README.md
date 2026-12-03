# Sheridan et al. 2012 Figure 2

Source: `Sheridan-2012-Variation in neural development.pdf`, Figure 2 on PDF
page 3. The caption describes group means in cubic centimeters and error bars
of ±1 SEM. The snapshot records approximate bar-top and error-cap pixels from
the embedded image, in CAU, FCG, NIG order, with its 350 and 450 cc axis
calibration. Run `Rscript Sheridan_etal_2012/Sheridan_etal_2012_Figure2.R`
to regenerate the three-row analysis CSV, then
`Rscript Sheridan_etal_2012/Sheridan_etal_2012_Figure2_replot.R` to save
`Sheridan_etal_2012_Figure2_replot.png` beside it. The replot reads the CSV
directly and preserves bar order, approximate heights, SEM caps, and axis scale.

The source image and replot were inspected on 2026-11-26. The bars reproduce
the figure's approximate shape; significance brackets and printed adjusted
regression annotations are omitted from the replot and remain in the source
figure/Table 1. Pixel placement is approximate, so these are not author-tabulated
means. No human visual signoff is claimed. Clinical arms must remain distinct.
Main-registry registration and public TSV remain pending; see the proposed
registry-row workbook of the same item name.

## Additional assistant check

Internal endpoint screen (2026-11-28): `python3 ____TODO/check_figure_internal_arithmetic.py` confirms all three means are bracketed by extracted ±SEM caps (maximum cap asymmetry 0.37 cc). Independent source pixel calibration and human signoff remain pending.

## Source audit continuation (2026-11-30; Sheridan_etal_2012_Figure2)

All three mean edges and six SEM caps independently matched source-image edge neighborhoods within2px. Read350/450cc ticks and CAU/FCG/NIG labels directly; significance/regression annotations remain outside extraction.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Sheridan_etal_2012/Sheridan_etal_2012_Figure2.R`; `Rscript --vanilla Sheridan_etal_2012/Sheridan_etal_2012_Figure2_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Metadata consistency audit (2026-12-01)

Aligned the error-bar metadata field to errorbar_type; its literal ±1 SEM meaning is unchanged. Source significance brackets and model coefficients remain omitted from the replot.

Scientific values, units, source row order and existing identity/quality caveats are unchanged. The metadata index in `_keys/figure_metadata.json` records the analysis row unit and evidence locations; item-field dictionaries describe every analysis column.

Commands from the repository root: `Rscript --vanilla Sheridan_etal_2012/Sheridan_etal_2012_Figure2.R`; `Rscript --vanilla Sheridan_etal_2012/Sheridan_etal_2012_Figure2_replot.R`. The saved replot PNG is byte-identical to the pre-metadata version. Assistant inspection against the preserved source confirmed the same panels, series, axis scales, relative shape and available uncertainty. This is a metadata/shape check; human scientific/visual signoff remains pending.

## Replot comparison for Figure2 on 2026-12-02

Restored the grey panel field and both printed group-comparison brackets. Whiskers still use the extracted SEM endpoints. Run `Rscript --vanilla 'Sheridan_etal_2012/Sheridan_etal_2012_Figure2_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 3.
