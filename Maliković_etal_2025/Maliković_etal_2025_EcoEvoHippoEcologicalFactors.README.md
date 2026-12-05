# Maliković et al. 2025: ecological factors of the 65 analysed species (Dryad workbook)

Maliković, J., Cantalapiedra, J. L., Vinciguerra, L., Schönbächler, K., Destro, A. L. F., Rodger, J., Jörimann, M., Las, L., Hörpel, S. G., Wolfer, D. P., Slomianka, L., & Amrein, I. (2025). Traces of phylogeny and ecology in hippocampal neuron numbers. *PNAS Nexus*, *4*(9), pgaf261. https://doi.org/10.1093/pnasnexus/pgaf261

Data: Dryad, https://doi.org/10.5061/dryad.kd51c5bht (CC0). The folder's `README.md` is the Dryad README.

**Registry:** `__ReadMe.xlsx` Sheet1, Item number **EcoEvoHippo Ecological Factors** (column C holds the Dryad DOI) → Item name **`Maliković_etal_2025_EcoEvoHippoEcologicalFactors`**, Item encoded **`10.5061%2Fdryad.kd51c5bht_EcoEvoHippoEcologicalFactors`**.

## Frozen source (born-digital, no derived snapshot)
`EcoEvoHippo_Ecological_Factors.xlsx` is the untouched Dryad file (36,576 bytes, sha256 `2b6f74b713186dfd3679e6a98fb21285313f4704c7ddae27e66921a455302083`), saved in this folder by the owner on 4 Dec 2026 and kept under its original name (build HOWTO §0a, form b). The reader never writes it. Sheets:
- `data`: the values used for the analysis, 65 species x 9 columns (Species, Order, Family, DietBreadth, HabitatBreadth, HomeRange, HomeRange_plus_estimate, SocialGrpSize, TrophicLevel).
- `data_annotated`: the same values plus column J `Reference` (reference numbers), and cell colours that mark what the authors changed.
- `read_me_references`: the PanTHERIA field behind each column and its unit (rows 6-12), the colour legend (A15:A17 coloured, B15:B17 their meaning) and 53 numbered references (rows 20-72).

## What the data are
The five ecological factors the paper tested against hippocampal neuron numbers: diet breadth (number of diet categories, max 8), habitat breadth (number of habitat layers, max 4), home range (km²), social group size (individuals) and trophic level (1 herbivore, 2 omnivore, 3 carnivore). The authors took them from PanTHERIA (Jones et al. 2009), "extensively vetted and, when necessary, adjusted" them, supplemented missing values from the numbered references and estimated 8 missing home ranges from related evidence (e.g. bat flight distance); the human group size and home range are estimates by construction (Methods). The paper ran every test on the 56 species with found values ("56 data": `HomeRange` printed) and on all 65 with the estimates added ("65 data": `HomeRange_plus_estimate`).

- **Observation level:** species.
- **Data role: secondary** (PanTHERIA and the literature; the estimates are the authors' own). Use it as a vetted layer beside the PanTHERIA item, not as new primary data.
- **The colours are data.** Each value has a `*_status` column read from its cell colour and named from the workbook's own legend: `supplemented_from_references` ("Missing data in PanTHERIA supplemented from references"), `estimated_from_distance_data` ("Missing home range (km2) data estimated if distance data were available from references"), `corrected_from_references` ("Correction of data in PanTHERIA based on references"), `unmarked` (no colour; the legend gives it no meaning), blank (no value). Over the five factors (home range counted once, in `HomeRange_plus_estimate`): 154 values unmarked, 135 supplemented, 27 corrected, 9 estimated.

## Build
`Maliković_etal_2025_EcoEvoHippoEcologicalFactors.R` (run: `Rscript Maliković_etal_2025/Maliković_etal_2025_EcoEvoHippoEcologicalFactors.R`) needs the R package **tidyxl** for the colours (`install.packages("tidyxl")`; readxl cannot read fills). It takes the values from sheet `data`, the colours and references from `data_annotated` (checked equal, value by value) and writes:
- `Maliković_etal_2025_EcoEvoHippoEcologicalFactors.csv`: 65 rows x 24 columns.
- the public TSV `__Public/comparative-data/10.5061%2Fdryad.kd51c5bht_EcoEvoHippoEcologicalFactors.tsv`.

Definitions: `reference_tables/Maliković_etal_2025_EcoEvoHippoEcologicalFactors_definitions.csv` (24 columns + 7 `Method:` rows). References: `reference_tables/Maliković_etal_2025_EcoEvoHippoEcologicalFactors_references.csv` (the 53 numbered works, verbatim, with the species that cite each; join `ref_keys` on `ref_key`).

**R run 2026-12-05 (outputs byte-identical to the Python mirror).** The CSV and TSV of 4 Dec 2026 were written by a Python mirror of the script (openpyxl for the colours). Run the R script once to confirm.

**Cleaning.** Printed column names and values kept (units in the definitions); `TrophicLevel_label` spells out the category; `in_56_species_set` marks the 56 species; column `Reference` is kept as printed (`reference_as_printed`) and split into `ref_keys` ("1; 2; 3; 4") and `reference_note` (text printed in parentheses, e.g. "data canis_lupus", "aka Tatera brantsii", "home range of C. russola").

**Species.** `species_as_published` keeps the printed labels (the same 65 labels as the analysed rows of the neuron-number item); accepted names are proposed in `reference_tables/Maliković_etal_2025_species_key_proposed.csv`.

## Table checks
Reader and internal check edited 2026-12-05 (the checks against the article text moved from the reader to the end of the internal check; the reader's CSV/TSV unchanged; the internal-check CSV gains 5 rows, written by a Python mirror; R NOT RUN).

**(1) In the reader** (`table_checks`, not written to a file): section 3 runs 73 checks: 72 pass, 1 mismatch. All exact (tolerance 0); values are kept as printed.
- `data` and `data_annotated` hold the same values in all 9 columns (9 checks).
- The 9 blank home ranges are exactly the 9 values coloured as estimates in `HomeRange_plus_estimate`; no other column carries the estimate colour (2 checks).
- Value domains: DietBreadth 1-8, HabitatBreadth 1-4, TrophicLevel 1-3, no blank outside HomeRange; every printed reference number is in the list 1-53, and all 53 are cited (6 checks).
- **HomeRange_plus_estimate = HomeRange where HomeRange is printed (56 checks, 55 pass):** *Glis glis* prints 0.029775 km² in HomeRange and 0.29775 in HomeRange_plus_estimate (10 times larger; both cells coloured as corrected). The 56-species and the 65-species analyses therefore used different home ranges for this species. Kept as printed.

**(2) Cross-item check in `internal_checks/Maliković_etal_2025_EcoEvoHippoEcologicalFactors_internal_check.R` (writes `Maliković_etal_2025_EcoEvoHippoEcologicalFactors_internal_check.csv`; build HOWTO §7b):** 138 checks, all pass.
- The 65 species of this workbook are exactly the analysed species of the neuron-number workbook, with the same order and family (133 of 133).
- **Against the article text (5 checks, all pass; moved from the reader and appended after the 133 rows, which are unchanged):** 65 species, 11 orders (Abstract); HomeRange printed for 56 species (the "56 data", Results); blank home ranges for 8 species besides humans ("could not be found for eight species", Methods; humans are the ninth); DietBreadth printed 1-7, as the Fig. 5 legend says. Exact (tolerance 0); the printed values are typed in the script as constants with their locus.

R run 2026-12-05 (outputs byte-identical to the Python mirror).

Cross-publication check in the restricted repo, `restricted_checks/_cross_table/Maliković_etal_2025_EcoEvoHippoEcologicalFactors_vs_Jones_etal_2009/` (run 4 Dec 2026): of 325 values, 313 behave as their colour says against PanTHERIA. 5 unmarked values differ from PanTHERIA (home ranges of *Apodemus flavicollis*, *A. sylvaticus*, *Canis aureus* and the house mouse; habitat breadth of *Meles meles*), and 7 values marked as supplemented equal PanTHERIA (the dog rows carry wolf values, as the workbook notes; 3 values of *Myotis daubentonii*).

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 4 Dec 2026; R run 2026-12-05 (outputs byte-identical) to confirm.
