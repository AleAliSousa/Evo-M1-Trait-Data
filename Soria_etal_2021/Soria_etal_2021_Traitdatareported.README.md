# Soria_etal_2021_Traitdatareported

Soria, C. D. et al. (2021) COMBINE: a coalesced mammal database of intrinsic and extrinsic traits. Ecology 102(6):e03344. https://doi.org/10.1002/ecy.3344.
Data: `trait_data_reported.csv` (figshare 13028255, file 27703263), observed (non-imputed) values only; copied untouched to `Soria_etal_2021_Traitdatareported_snapshot.csv`.
Expected Item name `Soria_etal_2021_Traitdatareported`; Item encoded `10.1002%2Fecy.3344_Traitdatareported`.

6,263 rows, 60 published columns plus `source`. `species` = `iucn2020_binomial`; published `species` (epithet) renamed `species_epithet`.

## Cautions
- One row per (IUCN binomial, PHYLACINE binomial) pair: an IUCN binomial can occur on several rows with identical trait values. De-duplicate on `species` before pooling, or values are double-counted.
- Habitat flags (`freshwater`, `marine`, `terrestrial_non-volant`, `terrestrial_volant`) are non-exclusive and NA for 333 species; do not treat NA as 0.
- COMBINE also publishes `trait_data_imputed.csv` and `trait_data_sources.csv`; not built here.
- Most column definitions are not transcribed (see data paper); habitat, taxonomy and foraging-stratum columns are defined in the definitions file.

Source-grid check (2026-11-28): the owner added `trait_data_reported.csv`. The frozen snapshot now has the same SHA-256 (`6c6530a4516d8963e85a3812f2d4136ead0f92409348ba2de2a31f322dc1fdd0`), all 6,263 rows, 60 columns, row order, and cell values. The former snapshot differed in 50 `family` cells. Those pre-existing analysis edits are recorded with source line, binomial, published family, and analysis family in `reference_tables/Soria_etal_2021_Traitdatareported_family_edits.csv`; the R reader applies them after reading the untouched source snapshot. Their taxonomic merits were not re-audited here. Running `Rscript --vanilla Soria_etal_2021/Soria_etal_2021_Traitdatareported.R` reproduced the prior analysis CSV byte for byte.
