# OKusky_Colonnier_1982_Table2

O'Kusky & Colonnier (1982), *Journal of Comparative Neurology* 210:278–290, DOI 10.1002/cne.902100307. PDF p. 6, printed p. 283, Table 2, surface area of area 17 in mm². Seven hemispheres from five specimens of two macaque species. The snapshot retains the printed right/left layout, species groups, mean, SD, and pooled average. The R reader outputs one measured hemisphere per row and checks the pooled average (840.70 mm²). Group SD is a summary statistic, not an error on each animal. The three printed right-hemisphere *M. mulatta* values average 853.43 mm², whereas the paper prints 853.26 mm² (and SD 98.15 versus 97.86 recalculated); the source values and printed summary are preserved without correction.

Run: `Rscript --vanilla OKusky_Colonnier_1982/OKusky_Colonnier_1982_Table2.R`. AI checked against rendered PDF p. 6 on 2026-11-24; human signoff pending. No figure-derived dataset or replot.

## Layout audit, 2026-11-28

The former snapshot added a fifth `Group` column and placed the pooled
summary on one row. The restored grid has the printed Right and Left pairs,
a break between the two macaque groups, and the pooled value on its own line.
The R reader assigns species from specimen codes and uses the active main
registry. Run `Rscript OKusky_Colonnier_1982/OKusky_Colonnier_1982_Table2.R`;
the analysis CSV SHA-256 remained `2f7b62bb426c0ec66917dd1ce030355db10a74e017b1cbbc669c45140b075fe5`.
