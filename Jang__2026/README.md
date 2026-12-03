# Jang 2026 — dendritic caliber scales with brain mass across mammals

Jang, Y.-J. *Dendritic caliber scales with brain mass across mammals.* Brain Structure and Function (2027) 232:3,
published online 2026. doi:[10.1007/s00429-026-03243-0](https://doi.org/10.1007/s00429-026-03243-0)

Rapid Golgi reconstructions of neocortical pyramidal neurons from the Jacobs laboratory archive on NeuroMorpho.Org
(1,733 neurons, 25 species, seven publications, all imaged with a 60× oil-immersion objective), re-measured for dendritic
caliber and run through passive cable models. Built 3 Dec 2026 by Microsoft Copilot (AI assistant); **R NOT RUN** (see
each item README for how the values were read and checked).

## Source files

| File | Contents |
|---|---|
| `Jang-2026-Dendritic caliber scales with brain.pdf` | the article |
| `429_2026_3243_MOESM1_ESM.pdf` | Supplementary Material 1: Tables S1, S3 and S4, Fig. S1, references |
| `429_2026_3243_MOESM2_ESM.xlsx` | Supplementary Material 2: Table S2 |

## Items built

| Item | Contents | Checks (Python run) |
|---|---|---|
| `Jang__2026_SupplementaryTableS1` | 25 species: caliber, 50% attenuation distance, electrotonic extent (mean and SD), brain mass and its source | 9/9 pass |
| `Jang__2026_SupplementaryTableS3` | neurons per species by source publication, cortical region, depth and objective | 131 pass, 3 not evaluable (elephant dashes) |
| `Jang__2026_SupplementaryMaterialReferences` | the 12 references, with `ref_key` to join the citations printed in S1 and S3 | cross-item 24/24 pass |
| `Jang__2026_SupplementaryTableS2` | the 1,733 neurons: NeuroMorpho.Org name, region, cell type | 2/2 pass; cross-item 136 pass, 1 not evaluable (elephant) |

Not built: Table S4 and Fig. S1 (sensitivity analyses of the primate offset), the main-text figures (they plot the
Table S1 values, example model profiles and cross-archive ratios), and the per-neuron measurement table the author posted
on GitHub (https://github.com/jyj3010/dendritic-caliber-allometry) and Zenodo (https://doi.org/10.5281/zenodo.24401105).

## Open checks for the owner

- [ ] **Brain mass credited to Jacobs et al. 2018 (Table S1).** It differs from the repo item `Jacobs_etal_2018_Table3`
      for all 5 species both list (Table S1 vs Table 3): banded mongoose 11 vs 10.5 g, lion tamarin 12 vs 12.8 g,
      caracal 58 vs 55.3 g, baboon 148 vs 214.4 g, African wild dog 162.5 vs 141.5 g. Trace which part of Jacobs et al.
      2018 these values come from before merging brain mass. Details: `Jang__2026_SupplementaryTableS1.README.md` and
      `reference_tables/Jang__2026_SupplementaryTableS1_references.csv`.
- [ ] **Manatee and human brain mass (Table S1 Note).** Manatee: the value of the Florida manatee in Jacobs et al. 2014
      (a cerebellar study); the publications do not say whether it is the same animal. Human: reported for 1 of the 6
      individuals. Decide whether to use them as species values (column `brain_mass_note`).
- [ ] **50% attenuation distance.** Defined for 1,717 of the 1,733 neurons (main text p. 3; Table S4 section H: 16 neurons
      did not reach 50% attenuation). Table S1 does not say how those 16 enter the species means.
- [ ] **Cell types in Table S2.** The Methods exclude the gigantopyramidal/Betz class, but Table S2 lists 6 'Betz-like
      pyramidal' and 4 'Spiny Crab-like' cells (giraffe) and 8 'Spiny Nonpyramidal sternzelle' cells (humpback whale).
      Kept as published; the Table S1 species means include them.
- [ ] **Species key.** Approve `reference_tables/Jang__2026_species_key_proposed.csv` (26 rows, collection General) and
      add the rows to `_keys/General/species_key.csv`. Two rows copy older mappings: `Equus quagga` → `Equus burchelli`
      (no NCBI taxid) and `Macropus rufogriseus` → `Notamacropus rufogriseus`.
- [ ] **Citation.** The article prints Brain Struct Funct (2027) 232:3 (published online 2026); the registry citation
      reads (2026), 232(1). Left unchanged, because the item names are built from the year.

## Still to do

- [ ] Run the R scripts once: the three snapshot scripts (they should report "unchanged (frozen)"), the four item
      readers and the two scripts in `internal_checks/`. Then run `_tools/file_list.R` so the registry's public-TSV
      column fills.
- [ ] Human visual check of the S1, S3 and references snapshots (`Human visual check of snapshot` in `__ReadMe.xlsx`,
      DDMMYYYY_initials).
