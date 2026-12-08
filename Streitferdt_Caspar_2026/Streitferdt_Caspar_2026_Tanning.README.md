# Streitferdt_Caspar_2026_Tanning

Streitferdt, C. S., & Caspar, K. R. (2026). Photoprotective demands predict external eye pigmentation in terrestrial mammals. *Ecology and Evolution*, *16*, e74783. https://doi.org/10.1002/ece3.74783

Data: OSF project "Photoprotective demands predict external eye pigmentation in terrestrial mammals", https://doi.org/10.17605/OSF.IO/VMPYC (Kai R. Caspar; files created 18 Nov 2026). The deposit's `README.txt` and the DataCite records of the three files (`hjc3x`, `nfu85`, `hr3c7` -datacite.json) are in this folder. The licence is not stated in the DataCite records (owner check on OSF).

**Data role: secondary (within the paper).** README.txt calls the file an excerpt of `dataset_mammal_peri-iridal_coloration.csv`, and every value repeats a row of `Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration`. Keep it for the intraspecific test, and do not pool it with that item.

## What this item is
The intraspecific "tanning" comparison (Methods 2.1 and 2.4; Fig. 4; Table A3): peri-iridal brightness of 15 lions and 15 African savanna elephants photographed inside their native range and 15 of each outside it (European and North American zoos).

## Frozen source and reader
`tanning.csv` (1,341 bytes, sha256 `cd27661c8a78f32a0f178d0ddfe8e90778b23d7621cec882a42d114b0a3345ce`), the untouched deposit file (https://osf.io/hr3c7), kept in this folder under its own name (build HOWTO §0a, form b). The owner downloaded it on 8 Dec 2026.

Semicolon-separated ASCII, 3 columns (`species`, `range`, `brightness`), 61 lines. Species are printed as English names ('lion', 'elephant'); the reader adds the binomials the article gives (`species_named_in_article`). Script: `Streitferdt_Caspar_2026_Tanning.R`.

Outputs: the analysis CSV `Streitferdt_Caspar_2026_Tanning.csv` (60 rows x 8 columns: `source_line`, `species_as_published`, `species_named_in_article`, `range`, `brightness`, `value_flags`, `observation_level`, `source_locator`); the public TSV `__Public/comparative-data/10.17605%2FOSF.IO%2FVMPYC_Tanning.tsv`. Definitions: `reference_tables/Streitferdt_Caspar_2026_Tanning_definitions.csv`.

**R NOT RUN (Python parity).** There is no R in the build sandbox. The CSV and TSV of 8 Dec 2026 were written by a Python mirror of the script (same reads, cleaning, flags, checks and `write.csv` / `write.table` formatting). Run the R script once to confirm the files and to run `validate_dataset_item()`. The public TSV name comes from `__ReadMe.xlsx`, or from `__ReadMeAddON.xlsx` while the row waits there.

## Table checks
The reader runs 5 checks: 5 pass (15 rows for each species and range; all values within 0-255).

Cross-item internal check (`internal_checks/Streitferdt_Caspar_2026_Tanning_internal_check.R`; 21 pass, 1 mismatch):
- **Excerpt (4, pass):** the 15 values of each species and range equal the dataset rows with native_lat._range "yes" (native) or "no" (non-native), compared as sets.
- **Wilcoxon tests (4, pass):** lions W = 166, p = 0.026 (printed 0.03); elephants W = 131.5, p = 0.443 (printed 0.44). W is for the outside-range group against the inside-range group. Lions have no ties, so p is exact; elephants have one tie, so p uses the normal approximation with continuity correction.
- **Table A3 (12; 11 pass, 1 mismatch):** sqrt(brightness) ~ status + species reproduces every estimate, standard error and p (Intercept 7.49, 0.53, 14.22, < 0.001; Status (native) -1.34, 0.61, -2.20, 0.032; Species (lion) 0.95, 0.61, p = 0.122). The one exception is the lion t value: printed 1.60, recomputed 1.57. The printed estimate and SE also give 0.95 / 0.61 = 1.56, so 1.60 looks like a slip in the table.
- README.txt: 3 variables, 60 rows (pass).

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 8 Dec 2026; R NOT RUN - run `Rscript Streitferdt_Caspar_2026_Tanning.R` to confirm.
