# Hutsler et al. 2005 — Figure 6

**Replot check (2026-11-28):** Run `Rscript --vanilla Hutsler_etal_2005/Hutsler_etal_2005_Figure6_replot.R` from the repository root. It reads the nine-row item CSV and saves `Hutsler_etal_2005_Figure6_replot.png`. The assistant checked the primate/carnivore/rodent groups, motor/premotor/sensory bars and 0–1600 µm versus 0–60% panel axes against PDF p. 7 (printed p. 77). All 18 visible upper whisker caps were read from the embedded 591 × 788 source JPEG into snapshot pixel columns, converted to endpoints in the item CSV, and drawn in both replot panels. Figure 6 does not define the whisker statistic; the adjacent prose reports SEM for a different order-level summary, so these endpoints retain an unspecified type. No lower whiskers are shown in the source. The ±10 µm / ±0.005 digitization bounds are separate from plotted biological uncertainty. The caption inconsistency below remains documented. Human visual signoff is pending.

Nine order × region bars digitized from the embedded 591 × 788 JPEG: primate, carnivore and rodent ×
motor, premotor and sensory cortex. Values are order means across the 13-species regional subset;
mouse is excluded.

Panel A's axis is absolute thickness (µm), panel B's axis is proportional thickness, and both panels'
bar heights reconcile as supragranular II/III. The printed caption is internally inconsistent, so the
interpretation and warning are explicit columns. Digitization bounds are ±10 µm and ±0.005; source upper whisker endpoints are separate columns. The smallest caps overlap bar edges or grid lines and remain approximate at the source bitmap resolution.

These are the paper's closest M1-compatible data, but they are **not species-level M1 values**.

## Source audit continuation (2026-11-30; Hutsler_etal_2005_Figure6)

Native-source overlays inspected all18 bar tops and18 upper-whisker endpoints, both scales, source hatch/grey/white identities and group order. Tiny caps remain approximate; no whisker statistic is assigned beyond the source.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

24 documented legacy `NA` missing tokens are displayed as empty analysis cells. The original missing representations remain explicitly reversible; real zeros and source-snapshot missing symbols are retained.

Commands: `Rscript --vanilla Hutsler_etal_2005/Hutsler_etal_2005_Figure6.R`; `Rscript --vanilla Hutsler_etal_2005/Hutsler_etal_2005_Figure6_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure6 on 2026-12-02

Restored the source panel boxes, horizontal reading guides and region key. Run `Rscript --vanilla 'Hutsler_etal_2005/Hutsler_etal_2005_Figure6_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 7.
