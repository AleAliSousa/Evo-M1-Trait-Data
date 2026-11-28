# Kowiański_etal_1999_Table2

Source: /Users/crossmodal/Documents/References.Data/PDF/3015358599/Kowianski-1999-Comparative anatomy.pdf

PDF p.8 / printed p.51. Frozen source: `Kowiański_etal_1999_Table2_snapshot.csv`.

Published mean ± SEM. Optical disector density; total neuron number calculated as volume × numerical density. Methods p.46 explicitly says values are from FIXED brains and were NOT transformed to fresh-brain values. Hemisphere basis retained, without doubling.

Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript Kowiański_etal_1999/Kowiański_etal_1999_Table2.R`.

Layout audit (2026-11-28): compared the added local original `Kowianski-1999-Comparative anatomy.pdf`, printed p. 51. Restored the caption and the dorsal/ventral column tiers for area, density, total number and ratio. The nine species rows and all numeric cells are unchanged after `Rscript Kowiański_etal_1999/Kowiański_etal_1999_Table2.R`.
