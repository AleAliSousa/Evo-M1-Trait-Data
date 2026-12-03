# Jacobs_etal_1990_Figure1

Absolute and relative hippocampal size by sex in meadow and pine voles

## Source → Snapshot

Jacobs, L. F., Gaulin, S. J. C., Sherry, D. F., & Hoffman, G. E. (1990). Evolution of spatial cognition: Sex-specific patterns of spatial behavior predict hippocampal size. Proceedings of the National Academy of Sciences, 87, 6349–6352. https://doi.org/10.1073/pnas.87.16.6349

Frozen source PDFs accompany this item. Constructed figure snapshot with calibration and coordinates. Extracted by Codex on 2026-10-26; AI comparison against the source completed; human RA verification pending.

## Replot check (2026-11-28)

Run `Rscript --vanilla Jacobs_etal_1990/Jacobs_etal_1990_Figure1_replot.R` from the repository root. It reads the four-row item CSV and saves `Jacobs_etal_1990_Figure1_replot.png`. The assistant checked the Meadow/Pine × absolute/relative panels, Male/Female order, printed y scales and extracted SE caps against PDF p. 3. The source's relative-axis label is retained as printed without interpreting its ×100 notation. Human visual signoff remains pending.

## Data readable

The R reader reads the frozen snapshot, performs documented transformations, and writes 4 rows to CSV and DOI-coded TSV.

## Interpretation and provenance

Four species-sex groups, ten adult wild-caught animals each (40 animals total). Panels A/C provide absolute hippocampal means ± SE; B/D reuse those animals for relative measurements. Tissue was perfused with Perfix, frozen at 40 micrometres, with every fourth section measured. Hippocampus means dentate gyrus plus Ammon's horn; volumes were integrated as truncated cones. Laterality is not explicit, so no doubling is applied. Brain volume was mass-derived but is not reconstructed from rounded figure ratios.

Constructed snapshot: manual point and SE-cap selections by Codex on 2026-10-26 from PDF page3 at 200 dpi, crop (165,75,460,470) points, image 820×1098 pixels. Pixel origin top-left; linear axes calibrated separately for panels A–D. R calculates means and half cap-to-cap SE, then rounds absolute values to 0.1 mm3 and relative values to 0.0001. Analyst-assigned reading uncertainty is approximately ±0.1 mm3; this is distinct from sampling SE. The paper's relative-axis label includes ×100 while ticks are 0.04–0.06 and Methods describes a ratio. Those relative values remain uninterpreted metadata. Absolute volumes are catalogued as DigitizedSize.mm3 to keep approximation status visible.

## Table checks

No published arithmetic relation recomputable from these cells; not assessed.

## Online database

Registered by item name in `__ReadMe.xlsx`; public TSV: `10.1073%2Fpnas.87.16.6349_Figure1.tsv`. All columns have item-scoped definitions. Source database/catalog intake only; aggregate merge pipelines are unchanged.

<!-- errata:begin -->
## Errata

Generated from `reference_tables/Jacobs_etal_1990_errata.csv` by `_tools/dataset_builder/render_errata.R` -- edit the CSV, not this block. See `_tools/dataset_builder/ERRATA_CONVENTION.md`.

| id | variable | where printed | printed | repo value before | issue | proposed | status | evidence | note |
|---|---|---|---|---|---|---|---|---|---|
| Jacobs_etal_1990-E001 | relative_axis_mean_estimate | Figure1 panels B/D, y-axis label and Methods | Hippocampal Volume / Brain Volume ×100; ticks 0.04–0.06 |  | publication_ambiguity |  | proposed | Methods describes ratio; literal ×100 label is inconsistent with ratio interpretation of plotted scale. | Keep original plotted scale and flag SE likewise; no percentage conversion or reconstruction of brain volume. |

1 recorded, 1 open (proposed), 0 confirmed, 0 withdrawn.
<!-- errata:end -->

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Jacobs_etal_1990/Jacobs_etal_1990_Figure1.R`; `Rscript --vanilla Jacobs_etal_1990/Jacobs_etal_1990_Figure1_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
"Constructed snapshot: Figure 1. Manually selected points and SE caps; 200 dpi crop, PDF page 3; linear y axes.",,,,,,,,,,,
```

## Metadata consistency audit (2026-12-01)

Reclassified the trailing snapshot caption as context. All four species-by-measure panels, male/female order and SE bars remain present.

Scientific values, units, source row order and existing identity/quality caveats are unchanged. The metadata index in `_keys/figure_metadata.json` records the analysis row unit and evidence locations; item-field dictionaries describe every analysis column.

Commands from the repository root: `Rscript --vanilla Jacobs_etal_1990/Jacobs_etal_1990_Figure1.R`; `Rscript --vanilla Jacobs_etal_1990/Jacobs_etal_1990_Figure1_replot.R`. The saved replot PNG is byte-identical to the pre-metadata version. Assistant inspection against the preserved source confirmed the same panels, series, axis scales, relative shape and available uncertainty. This is a metadata/shape check; human scientific/visual signoff remains pending.

## Replot comparison for Figure1 on 2026-12-02

Matched the tall boxed panels, A–D letters, source tick ranges and male–female series. Run `Rscript --vanilla 'Jacobs_etal_1990/Jacobs_etal_1990_Figure1_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 3.
