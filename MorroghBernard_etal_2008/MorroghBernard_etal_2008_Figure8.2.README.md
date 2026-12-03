# MorroghBernard_etal_2008_Figure8.2

**Replot check (2026-11-28):** Run `Rscript --vanilla MorroghBernard_etal_2008/MorroghBernard_etal_2008_Figure8.2_replot.R` from the repository root. It reads the item CSV and saves `MorroghBernard_etal_2008_Figure8.2_replot.png`. The assistant compared Ulu Segama August–July and Sabangau September 2003–August 2005 month order, 0–100% axes and Fruit/Flowers/Leaves/Bark/Invertebrates stack pattern with PDF p. 7 (printed p. 125). Hatching is simplified to grayscale; exact segment-boundary reconciliation and human visual signoff remain pending.

Morrogh-Bernard, H. C., Husson, S. J., Knott, C. D., Wich, S. A., van Schaik, C. P., van Noordwijk, M. A., Lackman-Ancrenaz, I., Marshall, A. J., Kanamori, T., Kuze, N., & bin Sakong, R. (2008). Orangutan activity budgets and diet: A comparison between species, populations and habitats. In S. A. Wich et al. (Eds.), Orangutans: Geographic Variation in Behavioral Ecology and Conservation (pp. 119–134). Oxford University Press. https://doi.org/10.1093/acprof:oso/9780199213276.003.0008

Source: /Users/crossmodal/Library/CloudStorage/OneDrive-AllenInstitute/Species/Evo-M1-Trait-Data/MorroghBernard_etal_2008/Morrogh-Bernard-2009-Orangutan activity budget.pdf. Locus: PDF p.7 / printed p.125. Source table snapshot: `MorroghBernard_etal_2008_Figure8.2_snapshot.csv` and `MorroghBernard_etal_2008_Figure8.2_snapshot_notes.txt`. Caption/footnotes, original table order, labels and empty cells are retained. Extraction and machine visual check: Codex, 2026-10-21; this is not an owner/RA check. Owner visual check remains pending for transcribed sources. 139 snapshot rows; grain: site × figure bar segment.

Digitization needed; preserve month/site and references. Related to diet summaries in Table 8.2.

Figure 8.2. Monthly diet percentage of total feeding time. Ulu Segama adapted from MacKinnon (1974) Figure 19; month Aug through July, year unspecified. Sabangau September 2003–August 2005. Approximate vector digitization, geometry retained in PDF points; each fill rectangle is one food fraction. Hatched fills represent bark. Zero-height/missing categories are not invented as bars. Panel-specific axes recorded in snapshot. These are not independent from Table 8.2; do not count repeated monthly bars as additional species.

Reader: `MorroghBernard_etal_2008_Figure8.2.R`. Numeric fields are derived explicitly; raw source cells remain available. Source_row links the analysis back to the snapshot. Published contextual information, if needed, is kept separately in reference_tables/MorroghBernard_etal_2008_Figure8.2_context.csv and joined by Source_row. No taxa are inferred from genus-only examples. Source-specific records must not be pooled as independent observations with reused compilations.

Build uses Item name and Item encoded from the registry. During owner registration use DATASET_REGISTRY=ManyPrimates__2022/ManyPrimates_all_items_build_registry.xlsx. Routine registry insertion remains the owner's step. Public TSV is written only under __Public/comparative-data.


Table arithmetic audit: 36 checks; 0 printed mismatches retained. Checks do not alter source cells. Full diagnostics are in the restricted ManyPrimates_20261021 QA directory.

**2026-11-28 uncertainty/internal check:** Assistant inspected the source on PDF p. 7; no error bars are plotted. Run `python3 MorroghBernard_etal_2008/reference_tables/MorroghBernard_etal_2008_Figure_stack_crosscheck.py` to check the extracted stacks. Figure 8.1 has nine site stacks totaling 720 minutes within 0.1 minute; Figure 8.2 has 36 site/month stacks totaling 100% within 0.1 percentage point. This checks stack closure, not exact component boundaries or cross-figure equality (the denominators differ). Human visual signoff remains pending.

## Source audit continuation (2026-11-30; MorroghBernard_etal_2008_Figure8.2)

All139 rectangle edge quadruples match original PDF rectangles within0.01pt; every fill/pattern agrees with the correct panel legend, including the different Invertebrates/Leaves shades. All12 UluSegama and24 Sabangau month positions checked.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla MorroghBernard_etal_2008/MorroghBernard_etal_2008_Figure8.2.R`; `Rscript --vanilla MorroghBernard_etal_2008/MorroghBernard_etal_2008_Figure8.2_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure8.2 on 2026-12-02

Moved each food-category key clear of the monthly stacks and restored the original top-to-bottom key order. Run `Rscript --vanilla 'MorroghBernard_etal_2008/MorroghBernard_etal_2008_Figure8.2_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 7.
