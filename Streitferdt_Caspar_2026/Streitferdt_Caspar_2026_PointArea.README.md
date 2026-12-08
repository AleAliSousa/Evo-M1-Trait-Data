# Streitferdt_Caspar_2026_PointArea

Streitferdt, C. S., & Caspar, K. R. (2026). Photoprotective demands predict external eye pigmentation in terrestrial mammals. *Ecology and Evolution*, *16*, e74783. https://doi.org/10.1002/ece3.74783

Data: OSF project "Photoprotective demands predict external eye pigmentation in terrestrial mammals", https://doi.org/10.17605/OSF.IO/VMPYC (Kai R. Caspar; files created 18 Nov 2026). The deposit's `README.txt` and the DataCite records of the three files (`hjc3x`, `nfu85`, `hr3c7` -datacite.json) are in this folder. The licence is not stated in the DataCite records (owner check on OSF).

**Data role: both.** The `area` values are new (primary). The `point` values are the same numbers as `peri_iridal_brightness` of these six species in `Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration` (secondary within the paper; do not pool).

## What this item is
Method comparison (Methods 2.2; Fig. A1): 90 photographs, 15 each of *Cynictis penicillata*, *Didelphis virginiana*, *Hemigalus derbyanus*, *Macropus giganteus*, *Tapirus terrestris* and *Tragulus kanchil*. Each was measured by the study's plot-profile method (`point`) and as the mean of the largest clean peri-iridal area (`area`).

## Frozen source and reader
`point_area.csv` (3,061 bytes, sha256 `df4ff1e28560576fcc95b3c7c97802735eee2382b339be3cab33da41280a790b`), the untouched deposit file (https://osf.io/nfu85), kept in this folder under its own name (build HOWTO §0a, form b). The owner downloaded it on 8 Dec 2026.

Semicolon-separated ASCII, 4 columns, 91 lines. Script: `Streitferdt_Caspar_2026_PointArea.R` reads every field as text and stops if the header or the row count differ.

Outputs: the analysis CSV `Streitferdt_Caspar_2026_PointArea.csv` (90 rows x 8 columns: `source_line`, `species_as_published`, `id`, `point`, `area`, `value_flags`, `observation_level`, `source_locator`); the public TSV `__Public/comparative-data/10.17605%2FOSF.IO%2FVMPYC_PointArea.tsv`. Definitions: `reference_tables/Streitferdt_Caspar_2026_PointArea_definitions.csv`.

**R NOT RUN (Python parity).** There is no R in the build sandbox. The CSV and TSV of 8 Dec 2026 were written by a Python mirror of the script (same reads, cleaning, flags, checks and `write.csv` / `write.table` formatting). Run the R script once to confirm the files and to run `validate_dataset_item()`. The public TSV name comes from `__ReadMe.xlsx`, or from `__ReadMeAddON.xlsx` while the row waits there.

## Table checks
The reader runs 3 checks: 3 pass (15 rows for each of the 6 species; ids 1-15 within each species; all values within 0-255). `area` is printed with 0-3 decimals.

Cross-item internal check (`internal_checks/Streitferdt_Caspar_2026_PointArea_internal_check.R`; 11 pass): n = 90 and the six species named in Methods 2.2 agree. The adjusted R² of area on point is 0.9195, which matches the printed 0.92 (Fig. A1). For each species, the 15 `point` values equal its 15 brightness values in the main dataset, compared as sets, since the files share no photograph key. README.txt's 4 variables and 90 rows agree.

## Observations (reported, not corrected)
- README.txt describes `area` under a duplicated label ("area: point: grey-scale brightness value ..."); the text that follows defines the area mean correctly.
- `id` is a number within the species (1-15), not the photograph id of the main dataset, so the two files can be linked only by value.

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 8 Dec 2026; R NOT RUN - run `Rscript Streitferdt_Caspar_2026_PointArea.R` to confirm.
