# Kochiyama_etal_2018_Figure3A

Source: Kochiyama et al. (2018), PDF p. 4, Figure 3a. The active snapshot contains approximate bar readings for 13 regions, with NT, EH and MH in printed order; MH = 1 by normalization. The item reader writes `Kochiyama_etal_2018_Figure3A.csv` and its public TSV.

Run `Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3A_replot.R` from the repository root. It reads the item CSV and writes `Kochiyama_etal_2018_Figure3A_replot.png`. The assistant checked the 13 panels, group order, source relative-volume scale and larger Oc SM range against PDF p. 4 on 2026-11-28. The initial replot omitted SD whiskers; the follow-up below adds their extracted upper endpoints. Human visual signoff is pending.

## Vector-source SD and internal check (2026-11-28; assistant check)

The original PDF keeps the Figure 3 bars and whiskers as vectors. The 39 plotted
upper whisker caps were read from those vector paths and calibrated against
each panel's axis. The snapshot and item CSV now carry `NT/EH/MH_upper_1SD_rel`
columns. These are plotted upper cap positions in MH-relative units; the
figure draws only the upper whiskers, although the caption calls the values
means ± SD. The replot draws the extracted upper stems and caps and continues
to omit significance brackets. The source bar means differ from the existing
Figure 3A snapshot by less than 0.015 relative units, so no mean was changed.
The 51 Figure 3A/3B vector readings are saved in
`reference_tables/Kochiyama_etal_2018_Figure3_vector_barcheck.csv`.

Ran from the repository root:

```sh
Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3A.R
Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3A_replot.R
python3 Kochiyama_etal_2018/Kochiyama_etal_2018_internal_check.py
```

The new replot was compared with the source's 13 panels, bar order, vertical
ranges and visible whiskers. The 13 MH relative upper-whisker lengths agree
with the caption's printed MH SD/mean ratios to within 0.0005 relative units.
This is an internal relationship check, not human visual signoff.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

The public TSV was aligned with the unchanged local analysis values. Its earlier differences (number formatting, missing tokens, quote escaping or missing existing uncertainty columns) are logged in `____TODO/figure_format_public_parity_repairs.csv`; pre-format files are preserved in the audit captures.

Commands: `Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3A.R`; `Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3A_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
Figure 3(a): relative volumes (region volume / mean MH volume) read from the bar graphs. MH=1.0 by construction. Values are figure-digitized estimates (+/-0.02).
```

## Replot comparison for Figure3A on 2026-12-02

Matched panel tick orientation and exact cropped volume scales, preserving each panel’s own 1.0 reference and extracted upper SD endpoints. Run `Rscript --vanilla 'Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3A_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 4.
