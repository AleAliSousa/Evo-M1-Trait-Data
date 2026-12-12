# Jang 2026 — Supplementary Table S3: neurons by source publication, cortical region, depth and objective

Jang, Y.-J. (2026). *Dendritic caliber scales with brain mass across mammals.* Brain Structure and Function 232, 3. doi:[10.1007/s00429-026-03243-0](https://doi.org/10.1007/s00429-026-03243-0)

## What this item is
Supplementary Table S3: for each species, the analysed reconstructions of the **primary dataset** (60× oil-immersion
objective; 1,733 neurons, 25 species) by source publication, cortical region and cortical depth, and of the **dataset without
the 60× criterion** (the paper's secondary check; 3,041 neurons, 26 species) by objective and source publication. The elephant
appears only in the second dataset (68 neurons, 40× dry); the second dataset also adds 1,240 human neurons imaged at 40× dry.
Sampling metadata behind Table S1, not trait values.

## Source and frozen input
- `429_2026_3243_MOESM1_ESM.pdf`, PDF pages 3–4 (the table continues on page 4 under "Supplementary Table S3 (continued)"):
  born-digital PDF with a clean text layer. The owner placed the article PDF (`Jang-2026-Dendritic caliber scales with brain.pdf`) and the two supplementary files (`429_2026_3243_MOESM1_ESM.pdf`, `429_2026_3243_MOESM2_ESM.xlsx`) in this paper's folder on 3 Dec 2026 (now held in the private source repository: `Jang__2026/`); the journal lists them under Supplementary Information on the article page (DOI link above).
- Snapshot `Jang__2026_SupplementaryTableS3_snapshot.csv`, written by `Jang__2026_SupplementaryTableS3_snapshot.R`. It keeps
  the printed layout: caption; on each page the two header tiers ("Primary dataset" and "Dataset without the 60× oil-immersion
  criterion" over the first of their sub-columns, blank padding to the right) and one row per printed species row; the
  continuation heading at the page break. Wrapped cell text is joined with a space; values are as printed ("not included",
  "–", "60× oil 220; 40× dry 1240").

## Who read the values, and how they were checked
- The snapshot script reads every cell from the PDF word layer (`pdftools::pdf_data`); the caption, headings and row labels
  are literals checked against the page text. Words are assigned to the nine columns by x-position, and a new printed row
  starts at each line with a value in the second Neurons column (which never wraps), so multi-line cells stay in their row.
- **R NOT RUN.** On 3 Dec 2026 Microsoft Copilot (AI assistant) produced the committed files with a Python copy of the R scripts (same rules, same output format; the PDF words come from poppler, the library pdftools uses). Run the scripts once in R to confirm the output is unchanged. The extraction gave the same snapshot with exact, truncated and rounded word positions.
- The AI assistant compared the snapshot with renders of PDF pages 3 and 4. Human visual check pending.

## Reader
`Jang__2026_SupplementaryTableS3.R` → `Jang__2026_SupplementaryTableS3.csv` (26 rows) and the public TSV
`10.1007%2Fs00429-026-03243-0_SupplementaryTableS3.tsv`. Every printed cell is kept as text (`*_as_published`); the counts in
the region, depth and objective cells are added as columns (`n_frontal` … `n_40x_dry`; a label not printed in a cell is 0,
and the elephant's dash cells stay empty). Definitions: `reference_tables/Jang__2026_SupplementaryTableS3_definitions.csv`;
publication keys: `reference_tables/Jang__2026_SupplementaryTableS3_references.csv`.

## Table checks
Every "(n)" cell should sum to its Neurons cell, and the caption prints both totals. Python run (R execution pending):
**131 pass, 3 not evaluable** (the elephant's primary cells are printed as dashes), 0 mismatches.
- For each of the 26 rows: source-publication, cortical-region and cortical-depth counts sum to the primary Neurons;
  objective and source-publication counts sum to the Neurons without the 60× criterion.
- Totals: 1,733 primary neurons in 25 species and 3,041 neurons in 26 species, as the caption states.
- Cross-item: the per-neuron brain-region strings of Table S2 reproduce every region and depth count of the primary dataset
  ("layer 2-3", used for the 200 human neurons of Warling et al. 2021, counted as superficial)
  (`internal_checks/Jang__2026_SupplementaryTableS2_internal_check.csv`).

## Data role and use
Sampling metadata (`info`): use it to see which cortex and depth each species mean in Table S1 rests on. "Frontal",
"prefrontal", "occipital", "temporal" and "somatosensory" are the paper's lobe labels from NeuroMorpho.Org, not areas (Table S2
gives the full region strings, e.g. "frontal primary motor").

Pipeline: Source ✅ → Snapshot ✅ → Data readable ✅ → Public TSV ✅ (all R NOT RUN) → Human visual check ☐
