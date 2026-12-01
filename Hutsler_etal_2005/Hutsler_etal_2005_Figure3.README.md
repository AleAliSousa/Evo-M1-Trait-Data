# Hutsler et al. 2005 — Figure 3

Species-level primary somatosensory cortical and laminar thicknesses digitized from the embedded
646 × 834 JPEG. The snapshot stores reviewed pixel boundaries and axis calibration; the `.R` script
converts them to µm and 0–1 proportions.

Absolute values are rounded to 10 µm with a conservative ±25 µm boundary uncertainty. Proportions
are rounded to 0.001 with ±0.010 uncertainty. Capybara's layer-IV segment is indistinguishable from
the plot boundary; the final table does not expose layer IV separately.

The resulting order means do not reproduce the narrative or Figure 6 summaries. These rows are
therefore provisional figure-derived data and must remain separate from exact reported summaries.

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Hutsler_etal_2005/Hutsler_etal_2005_Figure3_replot.R`. The script reads `Hutsler_etal_2005_Figure3.csv` directly and writes `Hutsler_etal_2005_Figure3_replot.png` beside it. Assistant inspection against the original source (PDF page 5): The 14 source-order total-thickness bars and extracted II/III and V/VI proportions follow the primate/carnivore/rodent pattern. The full five-layer stacks cannot be rebuilt from the current item table; layers I and IV are not separately captured. Review total bar tops and extracted laminar boundaries; full source-stack audit remains open. **Human visual signoff: pending.**

**2026-11-28 within-figure layer check:** Run `python3 Hutsler_etal_2005/reference_tables/Hutsler_etal_2005_Figure3_layer_crosscheck.py`. For 28 species×layer pairs, the digitized absolute layer thickness divided by digitized total thickness differs from the separately digitized proportion by a median absolute 0.49 percentage point and a maximum 2.24 points (mouse II/III). These are not forced to equality: the source panels have separate boundaries and the item uses approximate 10–25 µm readings. The larger mouse/capybara/rat differences remain open for source-boundary review. Human signoff remains pending.

## Source audit continuation (2026-11-30; Hutsler_etal_2005_Figure3)

Native-source overlays inspected all14 absolute bars and56 A boundaries plus42 B boundaries in their different printed taxon orders. Mouse/capybara/rat boundaries follow the original raster; cross-panel ratio differences are not grounds to replace independent panel readings.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.
