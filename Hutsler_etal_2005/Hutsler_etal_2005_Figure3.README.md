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
