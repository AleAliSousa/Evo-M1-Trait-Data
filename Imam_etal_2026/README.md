# Imam et al. 2026 (Sci Adv 12:eaec6112): paper folder notes

Imam, N., Kielo, M., Trude, B. M., & Finlay, B. L. (2026). Dual computational systems in the development and evolution of mammalian brains. *Sci Adv*, *12*(17), eaec6112. https://doi.org/10.1126/sciadv.aec6112 — data: Zenodo, "Code for: Dual computational systems in the development and evolution of mammalian brains", https://doi.org/10.5281/zenodo.18158106 (version 1.0, 6 Jan 2026, CC BY 4.0; one file, `dual_systems_code.zip`, 101.5 MB, which holds `brainVolumes.xlsx`).

The article analyses brain-part volumes of "182 mammalian species across 10 taxonomic groups" compiled from five earlier sources. It does not measure new brains, so all five items here are **secondary**. They record what the article analysed. The volumes themselves belong to the original items.

## What is here
| File | What it is |
|---|---|
| `Imam-2026-Dual computational systems in the de.pdf` | the article (owner's download, 8 Dec 2026) |
| `brainVolumes.xlsx` | the untouched workbook from the Zenodo deposit: frozen input of the five items (one sheet each) |
| `Imam_etal_2026_brainVolumesStephan91Insectivora.*` | sheet `stephan91insectivora`: 26 insectivores, from Stephan, Baron & Frahm 1991 |
| `Imam_etal_2026_brainVolumesStephan81.*` | sheet `stephan81`: 76 insectivores and primates, from Stephan, Frahm & Baron 1981 |
| `Imam_etal_2026_brainVolumesReep07.*` | sheet `reep07`: 29 carnivores, pinnipeds, ungulates, xenarthrans and the manatee, from Reep, Finlay & Darlington 2007 |
| `Imam_etal_2026_brainVolumesFinlay2011.*` | sheet `finlay2011`: 4 mouse strains, from Finlay, Hinz & Darlington 2011 |
| `Imam_etal_2026_brainVolumesBaron96.*` | sheet `baron96`: 47 fruit bats, from Baron, Stephan & Frahm 1996 |
| `reference_tables/` | definitions (one per item); proposed species-key rows (23) |
| `internal_checks/` | the five sheets against the article text and Figs. 1-2 (29 checks, 23 pass) |

Each item has an R reader (`.R`), an analysis CSV and a README. Built 8 Dec 2026 by the AI assistant (Copilot); R NOT RUN (Python parity). The registry rows are staged in `__ReadMeAddON.xlsx` (rows 2-6).

## Main findings
- The five sheets are copies of the original tables: 2,148 of 2,206 values agree with the items already built here (Stephan_etal_1981, Stephan_etal_1991, Reep_etal_2007_Table1, Baron_etal_1996). See `restricted_checks/_cross_table/Imam_etal_2026_brainVolumes_vs_original_sources/` in the restricted repo.
- Transcription slips: *Tupaia glis* Total brain 2990 (Stephan et al. 1981: 2999); *Urogale everetti* 3.997 (3997); *Callimico goeldii* 105510 (10510); *Cercopithecus mitis* Mesencephalon 1345 (1354); *Parascalops breweri* Schizocortex 33.82 (33.83); olingo Isocortex 9031 (9030.72); African lion Paleocortex 3082.55 (3082.56). The article's analyses use none of the Total brain values.
- Sheet `stephan91insectivora` leaves the cerebellum blank and replaces the printed telencephalon with the sum of its eight parts (25 of 26 values differ from Stephan et al. 1991 by -0.4% to +1.5%).
- Fig. 1-2 statistics reproduce from the workbook: neocortex slope 1.40 (1.37-1.43), hippocampus 0.83 (0.81-0.85). The olfactory-system statistics (0.66, 0.63-0.69, r = 0.95; residual r = -0.63 and 0.46) reproduce only if the 29 reep07 species contribute their paleocortex alone, without the amygdala the Methods include.
- The 182 "species" are 182 rows: 4 are mouse strains, and two tenrecs appear twice (stephan91insectivora and stephan81).

## Open checks (owner)
- [ ] Run the five readers and `internal_checks/Imam_etal_2026_brainVolumes_internal_check.R` on the Mac, then `_tools/file_list.R`. The readers take the Item encoded from `__ReadMe.xlsx`, or from `__ReadMeAddON.xlsx` while the rows wait there. `file_list.R` reports the five TSVs as orphans until the rows are in `__ReadMe.xlsx`.
- [ ] **Registry:** rows 2-6 of `__ReadMeAddON.xlsx`. Row 2 was your placeholder: its Item number changed from "brainVolumes.xlsx" to "brainVolumes Stephan91Insectivora", because one item per sheet follows the Grabowski Data File S1 precedent. Column C holds the Zenodo DOI, so the TSVs are named `10.5281%2Fzenodo.18158106_brainVolumes<Sheet>.tsv`, as was done for the Dryad deposits. Move the rows to `__ReadMe.xlsx` when ready.
- [ ] **Disposition:** these items are secondary and are not merged. Decide whether to record them in `_SOURCE_DISPOSITION_REGISTER.md` (e.g. EXCLUDED FROM MERGE; originals preferred).
- [ ] **Olfactory system:** if it matters, read the authors' code in `dual_systems_code.zip` (101.5 MB, not in the folder) for their exact definition.
- [ ] **Species key:** adopt `reference_tables/Imam_etal_2026_species_key_proposed.csv`: 15 rows for `_keys/Stephan/species_key.csv` and 8 bat rows for `_keys/General/species_key.csv`. Choose for *T. micrura* (*Euroscaptor micrura*) and for *Dobsonia moluccensis magna* / *anderseni* (species in current taxonomy). The other 159 labels are already in the keys.
- [ ] **Finlay et al. 2011** is not built here, so the four mouse-strain rows have no original to compare with.
