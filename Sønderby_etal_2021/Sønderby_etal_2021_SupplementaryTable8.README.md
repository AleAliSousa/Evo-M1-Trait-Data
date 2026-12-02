# Sønderby_etal_2021_SupplementaryTable8

Sønderby, I. E., et al. (2021). 1q21.1 distal copy number variants are associated with cerebral and cognitive alterations in humans. Translational Psychiatry, 11, 170. [Article](https://doi.org/10.1038/s41398-021-01213-0)

## Frozen representation

The publisher supplied the complete workbook `41398_2021_1213_MOESM2_ESM.xlsx`.
The copy inside `reference_tables/publisher_workbook_original.zip` matches the
download recorded on 2026-11-22, SHA-256
`3cc97c9bb25c75ff4f2892fbde9565d48c3f25fa88552ccd1bdfdd52c99c707f`.
This item uses worksheet **Table S8**. The archive retains the original sheets,
cell values, headings, layout and formatting. [Publisher workbook](https://static-content.springer.com/esm/art%3A10.1038%2Fs41398-021-01213-0/MediaObjects/41398_2021_1213_MOESM2_ESM.xlsx)

The adjacent `Sønderby_etal_2021_SupplementaryTable8_snapshot.xlsx` is the historical item-named
copy. Its workbook, worksheet, shared-string and style parts match the publisher
file. Office custom metadata and package relationships give the loose copy a
different whole-file checksum. The reader uses the archived workbook and checks
its digest against `reference_tables/download_provenance.csv`. For a portable
copy without the archive, the reader accepts the item-named workbook only when
its digest matches the publisher download.

## Analysis CSV/TSV

The reader produces **2,510 observations** for global and regional cortical measures. Each row is a
published standardized group difference (Cohen’s d) for one outcome, model and cohort subset.
`source_sheet`, `source_row` and `source_column` locate the worksheet entry.
The analysis fields identify the outcome, model, adjustment, sample sizes and
effect. The printed CI halfwidth is retained and the lower and upper bounds
are calculated from the rounded effect and halfwidth. Source measurement units
and all sensitivity blocks are retained. Definitions are in `reference_tables/Sønderby_etal_2021_SupplementaryTable8_definitions.csv`.

The study normalizes covariate residuals before estimating effects. Printed
contrast headings and numerical signs are retained. Cohorts overlap across
contrasts and sensitivity subsets. The item contains human group results,
and the observation level should be retained in downstream analysis.
The two metric panels retain their repeated global rows. Regional comparisons
exclude these duplicated global results.

### Comparison with other ENIGMA effect tables

The generic ENIGMA field `d_icv` has study-specific covariates. In Sønderby,
`plusICV` indicates adjustment for intracranial volume except when ICV itself
is the outcome. Walton cortical baseline models adjust for age and age squared
with scanner indicators where needed. Its wGlo models also adjust for mean
cortical thickness or total cortical surface area. Sun case-control thickness
models include age squared, age, sex and site. Surface-area models include age,
sex, site and ICV. Sun psychosis contrasts include age, sex and site, with ICV
for surface area. Sun gives contrast-level sample sizes of 386/315 or 60/60;
ROI-level sample sizes are unspecified. ENIGMA Toolbox exports of the same
results share the primary paper’s cohort.

## Rebuild and checks

From the repository root, run

```sh
LC_ALL=en_US.UTF-8 Rscript --vanilla Sønderby_etal_2021/Sønderby_etal_2021_SupplementaryTable8.R
```

The reader writes `Sønderby_etal_2021_SupplementaryTable8.csv` and the DOI-coded public TSV.
The live registry uses the prefix `Sønderby__2021`. The reader’s DOI-based
fallback produces the registered public filename. [Registry naming audit](../_checks/registry_tsv_only_aliases_2026-11-26.md)

On 2026-12-02 a clean-session build with the archive, provenance record and
current registry reproduced the local CSV and public TSV byte-for-byte.
These effect tables have no printed additive totals for a sum check.
Selected numeric source checks are recorded in
`reference_tables/ingestion_validation.csv`.
