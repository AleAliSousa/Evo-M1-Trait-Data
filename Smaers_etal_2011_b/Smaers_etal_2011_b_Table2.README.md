# Smaers_etal_2011_b_Table2

Source: https://doi.org/10.1111/j.1749-6632.2011.06003.x — Table 2, printed p.186.

Table2

Frozen source: `Smaers_etal_2011_b_Table2_snapshot.csv`. The reader preserves printed labels and raw numeric strings, parses numbers without treating blanks as zero, and writes 19 analysis rows plus the public TSV.

N/FR/NF/Cereb repeat Smaers2010; CC/SC/FL are current study. Brain/Str/Hipp/Piri/Medulla are Stephan records; starred brain values from MacLeod. Keep specimen rows and blanks. Registry routes only current-study structures into the additional anatomy merge.

Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript Smaers_etal_2011_b/Smaers_etal_2011_b_Table2.R`.


Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript Smaers_etal_2011_b/Smaers_etal_2011_b_Table2.R`.

Layout audit (2026-11-28): compared the added local original `Smaers-2011-Modeling the evolution of cortico-.pdf`, printed p. 186. Restored the caption, the three data-provenance column blocks, and leaf header above the source specimen rows. The R reader still selects 19 records with unchanged analysis values.
