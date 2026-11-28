# Simmen_Hladik_1998_Table1

Source: https://doi.org/10.1159/000021575 — Table 1, printed p.130.

Table1

Frozen source: `Simmen_Hladik_1998_Table1_snapshot.csv`. The reader preserves printed labels and raw numeric strings, parses numbers without treating blanks as zero, and writes 38 analysis rows plus the public TSV.

Quinine source values are in 0.1 mM. ± describes the published threshold interval; it is not assumed to be SD or SEM. Repeated blank species rows inherit the preceding species only in the reader. Body masses are ancillary secondary data.

Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript Simmen_Hladik_1998/Simmen_Hladik_1998_Table1.R`.


Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript Simmen_Hladik_1998/Simmen_Hladik_1998_Table1.R`.

Layout audit (2026-11-28): compared the added local original `Simmen-1998-Sweet and bitter taste discriminat.pdf`, printed p. 130. Restored the caption, printed column header, nine family section rows and the weight footnote. The R reader skips section rows and still produces 38 unchanged analysis records.
