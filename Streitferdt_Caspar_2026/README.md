# Streitferdt & Caspar 2026 (Ecology and Evolution 16:e74783): paper folder notes

Streitferdt, C. S., & Caspar, K. R. (2026). Photoprotective demands predict external eye pigmentation in terrestrial mammals. *Ecology and Evolution*, *16*, e74783. https://doi.org/10.1002/ece3.74783 Data: https://doi.org/10.17605/OSF.IO/VMPYC (OSF).

Peri-iridal ("white of the eye") brightness measured on photographs of 62 terrestrial non-primate mammals, with eye size, range latitude and activity. `README.txt` in this folder is the **deposit's own** data description; these notes are the repository's.

## What is here
| File | What it is |
|---|---|
| `Streitferdt-2026-Photoprotective Demands Predi.pdf` | the article (owner's download) |
| `README.txt` | the deposit's data description (Kai R. Caspar) |
| `hjc3x-datacite.json`, `nfu85-datacite.json`, `hr3c7-datacite.json` | DataCite records of the three deposit files (OSF ids of dataset_mammal_peri-iridal_coloration.csv, point_area.csv and tanning.csv) |
| `dataset_mammal_peri-iridal_coloration.csv` | frozen input of `Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration` (960 photographs, 62 species) |
| `point_area.csv` | frozen input of `Streitferdt_Caspar_2026_PointArea` (method comparison, 90 photographs) |
| `tanning.csv` | frozen input of `Streitferdt_Caspar_2026_Tanning` (lions and elephants inside and outside their range, 60 photographs) |
| `Streitferdt_Caspar_2026_*.R / .csv / .README.md` | the three items: reader, analysis CSV, notes |
| `reference_tables/` | definitions (3); the eye-size, latitude and activity references of the main file (72 keys); proposed species-key rows (25) |
| `internal_checks/` | each item against the article, README.txt and the main file |

Built 8 Dec 2026 by the AI assistant (Copilot); R NOT RUN (Python parity). The registry rows are staged in `__ReadMeAddON.xlsx` (rows 7-9). The deposit's analysis code (`Code_peri-iridal_pigmentation.R`) and tree file (`tree_data.nex`, 1000 VertLife trees) are not in the folder and are not needed for the items.

## Main findings
- The data reproduce the article's numbers: 62 species, n = 930, native-range status 428/189/313, the Wilcoxon tests (W = 166 and 131.5), Table A3 and Fig. A1 (adjusted R² 0.92).
- There are four small inconsistencies, kept as printed. *Giraffa camelopardalis* has 16 photographs and *Canis lupus* 14, against "15 per species". Two eye sizes print with fewer decimals on one row each. The Table A3 t for lion is printed 1.60 but is 1.57. README.txt's "unique" ids repeat across species.
- `tanning.csv` repeats rows of the main file, and the `point` column of `point_area.csv` repeats its brightness values: do not pool these with the main item.

## Open checks (owner)
- [ ] Run the three readers and the three internal checks on the Mac, then `_tools/file_list.R`. The readers take the Item encoded from `__ReadMe.xlsx`, or from `__ReadMeAddON.xlsx` while the rows wait there. `file_list.R` reports the TSVs as orphans until the rows are in `__ReadMe.xlsx`.
- [ ] **Folder name:** the folder was created as `Streitferd_etal_2026`. The publication name is `Streitferdt_Caspar_2026` (two authors; `_tools/check_naming.py` requires the folder to match). A rename was requested in this build; if it did not go through, rename the folder before committing.
- [ ] **Registry:** rows 7-9 of `__ReadMeAddON.xlsx`. Column C holds the OSF DOI (data deposit, as for Dryad items), so the TSVs are named `10.17605%2FOSF.IO%2FVMPYC_<Item>.tsv`. Move the rows to `__ReadMe.xlsx` when ready.
- [ ] **Licence:** the DataCite records give none; check the OSF project page before the public TSVs are pushed.
- [ ] **Species key:** adopt `reference_tables/Streitferdt_Caspar_2026_species_key_proposed.csv` into `_keys/General/species_key.csv`. Choose between *Equus quagga* and *E. burchelli* (the Stephan key uses *E. burchelli*); the key maps "elephant" to *Elephas maximus* for another source, but here it is *Loxodonta africana*.
- [ ] **Caspar et al. 2023:** 45 photographs are noted "Caspar et al. (2023)"; that paper (scleral appearance in mammals) is not in the repository. Caspar et al. 2018 and 2022 are.
