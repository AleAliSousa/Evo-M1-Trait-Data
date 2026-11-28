# Smaers_etal_2013_Table1

Source: https://doi.org/10.1111/nyas.12047 — Table 1, printed p.61.

Table1

Frozen source: `Smaers_etal_2013_Table1_snapshot.csv`. The reader preserves printed labels and raw numeric strings, parses numbers without treating blanks as zero, and writes 25 analysis rows plus the public TSV.

Volumes mL → mm3. PCH measured for this study; FM/PF from previous work. Left/right kept separate. Table contains 25 rows although Methods states 29 individuals; no missing individuals invented.

Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript Smaers_etal_2013/Smaers_etal_2013_Table1.R`.


Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript Smaers_etal_2013/Smaers_etal_2013_Table1.R`.

Layout audit (2026-11-28): compared the added local original `Smaers-2013-Laterality and the evolution of th.pdf`, printed p. 61. Restored caption, left/right hemisphere header tiers, source-wrapped common-name continuation lines and footnote. The R reader joins those lines after reading the snapshot. It produces 25 records; 19 species labels now include their formerly omitted printed continuations, while all numeric cells are unchanged.
