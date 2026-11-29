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
