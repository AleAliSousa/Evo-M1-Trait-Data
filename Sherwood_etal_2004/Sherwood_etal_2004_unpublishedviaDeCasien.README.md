# Sherwood et al. 2004 unpublished individuals via DeCasien & Higham 2019

## Source layout audit (2026-11-28)
The snapshot is now an exact copy of `DeCasien_Higham_2019/41559_2019_969_MOESM3_ESM.xlsx`, preserving its 400 × 38 brain-region grid and other source sheets. The prior snapshot contained only two selected, renamed rows. `reference_tables/Sherwood_etal_2004_unpublishedviaDeCasien_row_map.csv` identifies the two curated Excel rows; the R reader selects them and produces the same two-row analysis CSV and public TSV.

Run `Rscript Sherwood_etal_2004/Sherwood_etal_2004_unpublishedviaDeCasien.R` from the repository root. This layout audit does not establish that the two rows are independent from the published Table I cases; that provenance assessment is documented in the R script.
