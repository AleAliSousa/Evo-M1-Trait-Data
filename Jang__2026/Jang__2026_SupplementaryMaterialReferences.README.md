# Jang 2026 — Supplementary Material: References

Jang, Y.-J. (2026). *Dendritic caliber scales with brain mass across mammals.* Brain Structure and Function 232, 3. doi:[10.1007/s00429-026-03243-0](https://doi.org/10.1007/s00429-026-03243-0)

## What this item is
The reference list of the supplementary material (12 entries): the publications cited in Tables S1 and S3 as brain-mass
sources and as sources of the neuron reconstructions. Kept as a lookup so the short citations printed in those tables
("Jacobs et al. 2018") can be resolved to full references.

## Source and frozen input
- `429_2026_3243_MOESM1_ESM.pdf`, PDF page 9 (heading "References"): born-digital PDF with a clean text layer. The owner placed the article PDF (`Jang-2026-Dendritic caliber scales with brain.pdf`) and the two supplementary files (`429_2026_3243_MOESM1_ESM.pdf`, `429_2026_3243_MOESM2_ESM.xlsx`) in this paper's folder on 3 Dec 2026 (now held in the private source repository: `Jang__2026/`); the journal lists them under Supplementary Information on the article page (DOI link above).
- Snapshot `Jang__2026_SupplementaryMaterialReferences_snapshot.csv`, written by
  `Jang__2026_SupplementaryMaterialReferences_snapshot.R`: the heading row, then one row per printed entry in printed order,
  the entry's lines joined with a space.

## Who read the values, and how they were checked
- The snapshot script reads the entries from the PDF word layer; a new entry starts after a vertical gap of at least
  19.5 pt (lines inside an entry are about 17.2 pt apart, entries about 21.2 pt). It stops unless there are 12 entries, each
  with a year, and each found verbatim in the page text.
- **R NOT RUN.** On 3 Dec 2026 Microsoft Copilot (AI assistant) produced the committed files with a Python copy of the R scripts (same rules, same output format; the PDF words come from poppler, the library pdftools uses). Run the scripts once in R to confirm the output is unchanged.
- The AI assistant compared the snapshot with the page text. Human visual check pending.

## Reader
`Jang__2026_SupplementaryMaterialReferences.R` → `Jang__2026_SupplementaryMaterialReferences.csv` (12 rows) and the public TSV
`10.1007%2Fs00429-026-03243-0_SupplementaryMaterialReferences.tsv`: authors, year, title, journal, volume, pages and DOI
split out (the full entry kept in `citation_as_published`), plus `ref_key`, the short form the tables print. Jacobs et al.
1997 is printed without a DOI. Definitions: `reference_tables/Jang__2026_SupplementaryMaterialReferences_definitions.csv`.

## Checks
Cross-item (`internal_checks/Jang__2026_SupplementaryMaterialReferences_internal_check.csv`): every source cited in Table S1
(Brain source column and Note) and Table S3 (both Source publication columns) has exactly one entry here, and every entry is
cited by one of them. Python run: **24 of 24 pass**.

## Data role and use
`info`, role `references`: bind these citations to Tables S1 and S3; they are not observations. Seven of the twelve works
have folders in this repo (see the `note` column of the two `*_references.csv` files).

Pipeline: Source ✅ → Snapshot ✅ → Data readable ✅ → Public TSV ✅ (all R NOT RUN) → Human visual check ☐
