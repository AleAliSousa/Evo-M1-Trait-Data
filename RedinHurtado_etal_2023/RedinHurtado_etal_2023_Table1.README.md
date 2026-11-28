# RedinHurtado_etal_2023_Table1

Source: https://doi.org/10.1371/journal.pone.0292175 — PDF pp.8–9.

Taste preference thresholds for food-associated carbohydrates in primates (mM)

Frozen source: `RedinHurtado_etal_2023_Table1_snapshot.csv`. The reader preserves printed labels and raw numeric strings, parses numbers without treating blanks as zero, and writes 42 analysis rows plus the public TSV.


Human values are detection thresholds; animal values are preference thresholds. Source references are compilation provenance, not independent replicates.

Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript RedinHurtado_etal_2023/RedinHurtado_etal_2023_Table1.R`.

Layout audit (2026-11-28): compared Table 1 on PDF pp. 8–9 of the original in the restricted source library. The seven columns, taxonomic sections, species order, and blank cells matched; restored the printed continued-table header before the final Homo sapiens row. The R reader skips that header and still produces 42 rows. The source PDF stays in the restricted library. This assistant check is separate from human visual signoff.


Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript RedinHurtado_etal_2023/RedinHurtado_etal_2023_Table1.R`.
