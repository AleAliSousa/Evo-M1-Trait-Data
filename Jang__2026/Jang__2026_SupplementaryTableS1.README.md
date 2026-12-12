# Jang 2026 — Supplementary Table S1: dendritic caliber, passive-cable outputs and brain mass by species

Jang, Y.-J. (2026). *Dendritic caliber scales with brain mass across mammals.* Brain Structure and Function 232, 3. doi:[10.1007/s00429-026-03243-0](https://doi.org/10.1007/s00429-026-03243-0)

## What this item is
Supplementary Table S1 ("Species cohort and per-species values"): one row per species (25 species, 9 orders) with brain mass
and its source publication, the number of neurons analysed (n), and the within-species mean ± SD of dendritic caliber (µm),
of the distance at which a somatic voltage falls to 50% in a passive cable model (µm), and of the electrotonic extent within
200 µm of the soma. A last row gives the across-species mean ± SD and the total n (1,733 neurons). The neurons are rapid Golgi
reconstructions of neocortical pyramidal neurons from the Jacobs laboratory archive on NeuroMorpho.Org, all imaged with a
60× oil-immersion objective.

## Source and frozen input
- `429_2026_3243_MOESM1_ESM.pdf` (Electronic Supplementary Material 1), PDF page 2: born-digital PDF (exported from Word)
  with a clean text layer. The supplementary pages carry no printed page numbers. The owner placed the article PDF (`Jang-2026-Dendritic caliber scales with brain.pdf`) and the two supplementary files (`429_2026_3243_MOESM1_ESM.pdf`, `429_2026_3243_MOESM2_ESM.xlsx`) in this paper's folder on 3 Dec 2026 (now held in the private source repository: `Jang__2026/`); the journal lists them under Supplementary Information on the article page (DOI link above).
- Snapshot `Jang__2026_SupplementaryTableS1_snapshot.csv`, written by `Jang__2026_SupplementaryTableS1_snapshot.R`: the
  caption, the header (wrapped headings joined), the 26 printed rows (25 species + "All species") and the Note, with every
  value as printed ("1.19 ± 0.20", "1,733", "-").

## Who read the values, and how they were checked
- The snapshot script reads every data cell from the PDF word layer (`pdftools::pdf_data`); no table value is typed in it.
  Only the caption, headings, row labels and Note are literals, and each is checked against the page text. Words are
  assigned to columns by x-position; a new printed row starts at each line with a value in the `n` column, so the lion's
  second brain-mass source ("Nguyen et al. 2020", printed on a second line) joins its row.
- **R NOT RUN.** On 3 Dec 2026 Microsoft Copilot (AI assistant) produced the committed files with a Python copy of the R scripts (same rules, same output format; the PDF words come from poppler, the library pdftools uses). Run the scripts once in R to confirm the output is unchanged. The extraction gave the same snapshot with exact, truncated and rounded word positions.
- The AI assistant compared the snapshot with a render of PDF page 2, row by row. That is not the human visual check, which
  is still pending (`Human visual check of snapshot` in `__ReadMe.xlsx`).

## Reader
`Jang__2026_SupplementaryTableS1.R` → `Jang__2026_SupplementaryTableS1.csv` (25 rows) and the public TSV
`10.1007%2Fs00429-026-03243-0_SupplementaryTableS1.tsv`. It splits each mean ± SD cell into `_mean` and `_sd`, converts brain
mass to project units (mg = g × 1000; the printed g kept as text), carries the Note's manatee and human sentences onto those
rows (`brain_mass_note`) and drops the All species row after checking it. Columns are defined in
`reference_tables/Jang__2026_SupplementaryTableS1_definitions.csv`; the brain-mass sources are resolved to the supplement's
reference list in `reference_tables/Jang__2026_SupplementaryTableS1_references.csv`.

## Table checks
The All species row and the caption print relations the table can check. Result of the Python run (R execution pending):
**9 of 9 pass**.
- n: the 25 species values sum to the printed total, 1,733 (exact).
- 25 species rows ("for 25 species" in the caption); 9 distinct orders ("9 orders").
- Across-species mean and SD (n − 1) of the printed species means for caliber, 50% attenuation distance and electrotonic
  extent, against the All species row: compared in whole units of the last printed decimal, tolerance 1 unit (half a unit
  from rounding the species means, half from rounding the summary). All six round to the printed values.
- Cross-item: Table S2 lists exactly n neurons for every species
  (`internal_checks/Jang__2026_SupplementaryTableS2_internal_check.csv`). The Results text (main text p. 3) quotes the same
  figures: caliber 1.55 ± 0.32 µm, 0.85 µm (golden lion tamarin) to 2.18 µm (humpback whale); brain mass 3.0 g (rat) to
  3,603 g (humpback whale).

## Data role and use
- `both`. **Caliber** is the author's own measurement of archived reconstructions (primary). The **50% attenuation distance**
  and **electrotonic extent** are outputs of passive models with the same membrane parameters for every species; the paper
  treats them as a consistency check of cable theory, not as independent evidence. **Brain mass** is compiled from the
  publications in the Brain source column (secondary); the manatee value comes from a different publication (Jacobs et
  al. 2014; whether it is the same animal is not stated) and the human value from one of six individuals (Note).
- Rows pool neurons across animals, cortical regions and depths, and the sampling differs between species (Table S3: 14 of
  the 25 species are frontal cortex only). Absolute calibers are specific to this archive's preparation and imaging; the
  paper warns that branch diameter is among the least reproducible measures across laboratories.

## Species
Printed common names and binomials are kept. Proposed rows for `_keys/General/species_key.csv` (unified schema) are in
`reference_tables/Jang__2026_species_key_proposed.csv`; they are not yet in the key.

## For the owner
1. Brain masses credited to Jacobs et al. 2018 differ from those in the repo item `Jacobs_etal_2018_Table3` for all 5
   species both list (e.g. Chacma baboon 148 g here, 214.4 g there; Table 3 covers its stereology animals). Trace the source
   of these values in Jacobs et al. 2018 before merging brain mass.
2. The main text says a 50% attenuation distance was defined for 1,717 of the 1,733 neurons; the table does not say how the
   other 16 enter the species means.
3. Species key: approve the proposed rows. The key maps the printed `Equus quagga` (plains zebra) to `Equus burchelli` and
   `Macropus rufogriseus` to `Notamacropus rufogriseus`, as for earlier papers.

Pipeline: Source ✅ → Snapshot ✅ → Data readable ✅ → Public TSV ✅ (all R NOT RUN) → Human visual check ☐
