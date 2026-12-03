# MorroghBernard_etal_2008_Figure8.1

**Replot check (2026-11-28):** Run `Rscript --vanilla MorroghBernard_etal_2008/MorroghBernard_etal_2008_Figure8.1_replot.R` from the repository root. It reads the item CSV and saves `MorroghBernard_etal_2008_Figure8.1_replot.png`. The assistant compared all nine site stacks, 720-minute axis and Feed/Rest/Travel/Other ordering with PDF p. 5 (printed p. 123). Source symbols identifying Sumatran and logged sites and the regular/irregular fruit-supply brackets are omitted. Individual segment-boundary reconciliation and human signoff remain pending.

Morrogh-Bernard, H. C., Husson, S. J., Knott, C. D., Wich, S. A., van Schaik, C. P., van Noordwijk, M. A., Lackman-Ancrenaz, I., Marshall, A. J., Kanamori, T., Kuze, N., & bin Sakong, R. (2008). Orangutan activity budgets and diet: A comparison between species, populations and habitats. In S. A. Wich et al. (Eds.), Orangutans: Geographic Variation in Behavioral Ecology and Conservation (pp. 119–134). Oxford University Press. https://doi.org/10.1093/acprof:oso/9780199213276.003.0008

Source: /Users/crossmodal/Library/CloudStorage/OneDrive-AllenInstitute/Species/Evo-M1-Trait-Data/MorroghBernard_etal_2008/Morrogh-Bernard-2009-Orangutan activity budget.pdf. Locus: PDF p.5 / printed p.123. Source table snapshot: `MorroghBernard_etal_2008_Figure8.1_snapshot.csv` and `MorroghBernard_etal_2008_Figure8.1_snapshot_notes.txt`. Caption/footnotes, original table order, labels and empty cells are retained. Extraction and machine visual check: Codex, 2026-10-21; this is not an owner/RA check. Owner visual check remains pending for transcribed sources. 35 snapshot rows; grain: site × figure bar segment.

Digitization needed; values are minutes of a standardized 12-hour day, distinct from measured active period. Overlaps age-sex budgets.

Figure 8.1. Activity budgets from nine sites; minutes of a 12-hour day. Vector rectangle coordinates in PDF points from page top; y=95.950 is 720 min and y=291.020 is zero. Black feed, dark gray rest, white travel, light gray other. Values are approximate digitizations, not printed measurements. Regular-food sites first five, irregular-food sites last four. Logged-site markers: Sabangau and Kinabatangan. Sumatran markers: Ketambe and Suaq Balimbing. Ulu Segama has no distinct Other bar. Box 8.1 standardization includes the inactive part of the 12-hour period in rest.

Reader: `MorroghBernard_etal_2008_Figure8.1.R`. Numeric fields are derived explicitly; raw source cells remain available. Source_row links the analysis back to the snapshot. Published contextual information, if needed, is kept separately in reference_tables/MorroghBernard_etal_2008_Figure8.1_context.csv and joined by Source_row. No taxa are inferred from genus-only examples. Source-specific records must not be pooled as independent observations with reused compilations.

Build uses Item name and Item encoded from the registry. During owner registration use DATASET_REGISTRY=ManyPrimates__2022/ManyPrimates_all_items_build_registry.xlsx. Routine registry insertion remains the owner's step. Public TSV is written only under __Public/comparative-data.


Table arithmetic audit: 9 checks; 0 printed mismatches retained. Checks do not alter source cells. Full diagnostics are in the restricted ManyPrimates_20261021 QA directory.

**2026-11-28 uncertainty/internal check:** Assistant inspected the source on PDF p. 5; no error bars are plotted. Run `python3 MorroghBernard_etal_2008/reference_tables/MorroghBernard_etal_2008_Figure_stack_crosscheck.py` to check the extracted stacks. Figure 8.1 has nine site stacks totaling 720 minutes within 0.1 minute; Figure 8.2 has 36 site/month stacks totaling 100% within 0.1 percentage point. This checks stack closure, not exact component boundaries or cross-figure equality (the denominators differ). Human visual signoff remains pending.

## Source audit continuation (2026-11-30; MorroghBernard_etal_2008_Figure8.1)

All35 extracted rectangle edge quadruples match original PDF rectangles within0.01pt; every fill agrees with the source legend. Nine source site labels/order, 720-minute axis and logged/Sumatran symbols inspected.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla MorroghBernard_etal_2008/MorroghBernard_etal_2008_Figure8.1.R`; `Rscript --vanilla MorroghBernard_etal_2008/MorroghBernard_etal_2008_Figure8.1_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure8.1 on 2026-12-02

Restored the site spacing between the two food-supply groups and moved the legend clear of the stacked bars. Run `Rscript --vanilla 'MorroghBernard_etal_2008/MorroghBernard_etal_2008_Figure8.1_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 5.
