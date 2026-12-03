# Burkart_etal_2014_Figure1

Proactive prosociality and allomaternal care in 15 primate species

## Source → Snapshot

Burkart, J. M., Allon, O., Amici, F., Fichtel, C., Finkenwirth, C., Heschl, A., Huber, J., Isler, K., Kosonen, Z. K., Martins, E., Meulman, E. J., Richiger, R., Rueth, K., Spillmann, B., Wiesendanger, S., & van Schaik, C. P. (2014). The evolutionary origin of human hyper-cooperation. Nature Communications, 5, 4747. https://doi.org/10.1038/ncomms5747

Frozen source PDFs accompany this item. Constructed figure snapshot with calibration and coordinates. Extracted by Codex on 2026-10-26; AI comparison against the source completed; human RA verification pending.

## Replot check (2026-11-28)

Run `Rscript --vanilla Burkart_etal_2014/Burkart_etal_2014_Figure1_replot.R` from the repository root. The script reads the 15-species item CSV directly and saves `Burkart_etal_2014_Figure1_replot.png`. The assistant compared the linear 0–4 care axis, 0–100% prosociality axis, species positions and broad shape with PDF p. 3. The published regression lines are omitted; crowded labels overlap in the replot. Independent point-coordinate review and human visual signoff remain pending.

## Data readable

The R reader reads the frozen snapshot, performs documented transformations, and writes 15 rows to CSV and DOI-coded TSV.

## Interpretation and provenance

Fifteen species summaries represent 24 tested groups, including three human kindergarten groups (ages 4:5–7:1 years), not adult-human observations. The behavioral outcome is the percent of trials with transfers in the final two test sessions of phase IV by individuals passing control criterion 1. Species summaries overlap TableS7/roster observations. The allomaternal-care x-axis is a derived literature score described in Supplementary Table2, NOT a primary behavioral observation. Points were manually selected on a 400-dpi PDF-page-3 crop (325,250,549,410 points). Pixel calibration and selected coordinates are frozen in the snapshot; original crop is in reference_tables. Linear axes. Prosociality rounded to whole percentage points, allocare to 0.01; approximate reading uncertainty ±1 percentage point (not sampling error). Closely touching marker identities follow figure labels and x-axis ordering; original coordinates remain reviewable.

## Table checks

No published arithmetic relation recomputable from these cells; not assessed.

## Online database

Registered by item name in `__ReadMe.xlsx`; public TSV: `10.1038%2Fncomms5747_Figure1.tsv`. All columns have item-scoped definitions. Source database/catalog intake only; aggregate merge pipelines are unchanged.

## Source audit continuation (2026-11-30; Burkart_etal_2014_Figure1)

Reviewed the original PDF p.3 labels/leader positions for all 15 species and frozen 400-dpi point crop, including the touching Pithecia/siamang and human/Leontopithecus pairs; linear axes, source score scope and human kindergarten age scope retained.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Burkart_etal_2014/Burkart_etal_2014_Figure1.R`; `Rscript --vanilla Burkart_etal_2014/Burkart_etal_2014_Figure1_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
"Constructed snapshot: Figure 1. Manually selected marker centres, 400 dpi crop of PDF page 3, bbox (325,250,549,410) pt. Linear axes.",,,,,,,,,,,
```

## Metadata consistency audit (2026-12-01)

Reclassified the trailing snapshot caption as context. The replot omits source regression lines; close labels can overlap.

Scientific values, units, source row order and existing identity/quality caveats are unchanged. The metadata index in `_keys/figure_metadata.json` records the analysis row unit and evidence locations; item-field dictionaries describe every analysis column.

Commands from the repository root: `Rscript --vanilla Burkart_etal_2014/Burkart_etal_2014_Figure1.R`; `Rscript --vanilla Burkart_etal_2014/Burkart_etal_2014_Figure1_replot.R`. The saved replot PNG is byte-identical to the pre-metadata version. Assistant inspection against the preserved source confirmed the same panels, series, axis scales, relative shape and available uncertainty. This is a metadata/shape check; human scientific/visual signoff remains pending.

## Replot comparison for Figure1 on 2026-12-02

Restored the solid nonhuman and dotted human-inclusive regression strokes, exact axis bounds, italic species names and leaders for close neighbours. Both strokes are approximate readings from the artwork. Run `Rscript --vanilla 'Burkart_etal_2014/Burkart_etal_2014_Figure1_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 3. [Reference-line readings](reference_tables/Burkart_etal_2014_Figure1_reference_lines.csv) give the stroke endpoints and axis ticks in full-page pixels from `pdftoppm -scale-to 1500` with the origin at the upper left. These readings describe the printed line. The item CSV supplies the observations.
