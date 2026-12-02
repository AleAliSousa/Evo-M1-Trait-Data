# Sarko et al. 2011 — Results text

Source: Sarko, D. K., Leitch, D. B., Girard, I., Sikes, R. S., & Catania, K. C. (2011). Organization of somatosensory cortex in the northern grasshopper mouse (*Onychomys leucogaster*), a predatory rodent. *Journal of Comparative Neurology, 519*(1), 64–74. https://doi.org/10.1002/cne.22504

`Sarko_etal_2011_ResultsText_snapshot.csv` is a constructed frozen snapshot of the six cortical-area summaries reported on p. 68: total neocortex, V1, and the posteromedial barrel subfield (PMBSF) of S1 for juveniles and adults. The source reports means with `±` values but does not identify those values as SD or SEM, so the cleaned file uses `reported_plusminus_area_mm2` and explicitly leaves the statistic unresolved. The source's approximate percentages are retained only where printed.

The juvenile PMBSF value is printed as 0.90 mm², approximately 5% of a 36.70 mm² neocortex. That arithmetic gives 2.45%, not 5%. The builder preserves the printed 5% in `approx_pct_neocortex`, supplies the arithmetic result in `recomputed_pct_neocortex`, and flags the row. Both age groups are also marked as small samples (juvenile n=2; adult n=4).

## Text audit, 2026-12-01

The reader now joins each region to its own age group's total neocortex area. The former lookup used the juvenile V1 value (4.26 mm²) as the denominator for all three adult rows. With the adult denominator of 58.31 mm², the recalculated values are 100% for total neocortex, 14.53% for V1 and 5.11% for PMBSF. The juvenile 2.45% calculation and the paper's approximate 5% remain separately identified. Ran `Rscript --vanilla Sarko_etal_2011/Sarko_etal_2011_ResultsText.R` and compared the six CSV and public TSV records. Only the three adult derived cells changed.
