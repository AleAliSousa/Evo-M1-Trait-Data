# Jang 2026 — Supplementary Table S2: the 1,733 reconstructions analysed

Jang, Y.-J. (2026). *Dendritic caliber scales with brain mass across mammals.* Brain Structure and Function 232, 3. doi:[10.1007/s00429-026-03243-0](https://doi.org/10.1007/s00429-026-03243-0)

## What this item is
Supplementary Table S2 ("Complete list of 1,733 neocortical pyramidal neuron reconstructions analyzed in this study"): one
row per neuron with its NeuroMorpho.Org name, common name, species, archive (Jacobs for every row), brain-region string and
cell-type string. Identifiers and metadata only: the per-neuron measurements are not in this file (the paper places its
per-neuron measurement table and code at https://github.com/jyj3010/dendritic-caliber-allometry, archived at
https://doi.org/10.5281/zenodo.24401105; not downloaded).

## Source and frozen input (digital-native)
- `429_2026_3243_MOESM2_ESM.xlsx` (Electronic Supplementary Material 2), sheet "Table S2". The owner placed the article PDF (`Jang-2026-Dendritic caliber scales with brain.pdf`) and the two supplementary files (`429_2026_3243_MOESM1_ESM.pdf`, `429_2026_3243_MOESM2_ESM.xlsx`) in this paper's folder on 3 Dec 2026 (now held in the private source repository: `Jang__2026/`); the journal lists them under Supplementary Information on the article page (DOI link above).
- Snapshot `Jang__2026_SupplementaryTableS2_snapshot.xlsx`: the download copied and renamed, bytes untouched (same SHA-256),
  never opened and re-saved. No PDF-to-snapshot visual check applies (`Not applicable: tabulated and digital already`).

## Reader
`Jang__2026_SupplementaryTableS2.R` → `Jang__2026_SupplementaryTableS2.csv` (1,733 rows) and the public TSV
`10.1007%2Fs00429-026-03243-0_SupplementaryTableS2.tsv`. It reads the sheet as text, finds the header row by its printed
headings, keeps the printed cells and adds three fields parsed from the brain-region string: `neocortical_region`,
`depth_label` and `hemisphere`. Definitions: `reference_tables/Jang__2026_SupplementaryTableS2_definitions.csv`.
**R NOT RUN.** On 3 Dec 2026 Microsoft Copilot (AI assistant) produced the committed files with a Python copy of the R scripts (same rules, same output format; the PDF words come from poppler, the library pdftools uses). Run the scripts once in R to confirm the output is unchanged.

## Checks
- In the table: the sheet title states 1,733 reconstructions, all from the Jacobs archive: 1,733 rows, all with Archive =
  Jacobs (**2 of 2 pass**); neuron names are unique (the reader stops otherwise).
- Cross-item (`internal_checks/Jang__2026_SupplementaryTableS2_internal_check.csv`): per species, the rows here equal the n of
  Table S1 and the primary Neurons of Table S3, and the region and depth counts equal those of Table S3. Python run:
  **136 pass, 1 not evaluable** (the elephant, not in the primary dataset), 0 mismatches.

## Data role and use
Metadata (`info`): the neuron list behind Table S1. Useful for M1 work: 821 neurons in 21 species have
brain-region strings naming primary motor cortex ("neocortex frontal primary motor …"). 395 strings name the right
and 40 the left hemisphere; the rest name none.

## For the owner
The Methods include pyramidal cells and exclude the gigantopyramidal/Betz class, but the cell-type strings include
4 'Spiny Crab-like principal cell' (Giraffe), 6 'Betz-like pyramidal principal cell' (Giraffe), 8 'Spiny Nonpyramidal sternzelle principal cell' (Humpback whale). These rows are kept as published; the
paper's species means include them.

Pipeline: Source ✅ → Snapshot (digital copy) ✅ → Data readable ✅ → Public TSV ✅ (R NOT RUN)
