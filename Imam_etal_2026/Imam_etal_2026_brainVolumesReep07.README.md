# Imam_etal_2026_brainVolumesReep07

Imam, N., Kielo, M., Trude, B. M., & Finlay, B. L. (2026). Dual computational systems in the development and evolution of mammalian brains. *Sci Adv*, *12*(17), eaec6112. https://doi.org/10.1126/sciadv.aec6112

Data: Zenodo deposit "Code for: Dual computational systems in the development and evolution of mammalian brains", https://doi.org/10.5281/zenodo.18158106 (version 1.0, published 6 Jan 2026, CC BY 4.0). Its one file, `dual_systems_code.zip`, holds `brainVolumes.xlsx`.

**Data role: secondary.** Every value is re-reported from an earlier publication. Use the original item for analyses, and do not pool the two as independent observations. The value of this item is that it records what Imam et al. (2026) analysed (their Figs. 1-2).

## What this item is
Brain-part volumes of 29 specimens, one per species (carnivores, pinnipeds, ungulates, xenarthrans and the Florida manatee), as compiled by Imam et al. from Reep, Finlay & Darlington (2007), "The limbic system in mammalian brain evolution", *Brain, Behavior and Evolution* 70:57-70. Sheet `reep07`: specimens in rows 2-30. Column C prints '<common name> <specimen number> (<binomial>)'. Columns A and B carry order and family labels; 'Order Carnivora' sits in A1, beside the header. Columns D-N hold 11 volumes: Medulla, Cerebellum, Mesencephalon, Diencephalon, Striatum, Septum, Amygdala, Paleocortex, Hippocampus, Schizocortex, Isocortex. There is no olfactory bulb column. Source note in row 33.

## Frozen source and reader
`brainVolumes.xlsx` (41,555 bytes, sha256 `f725c6954d6ad1a5904b50ad8e44a267d39f7520dd36ba0d3db3044e4be3c565`; last saved by Nabil Imam on 5 Jan 2026), the untouched workbook from the deposit, kept in this folder under its own name (build HOWTO §0a, form b). The owner added it to the folder. It has five sheets; each is one item, and each reader reads only its own sheet.

Script: `Imam_etal_2026_brainVolumesReep07.R` reads sheet `reep07` positionally (`readxl`, `col_types = "list"`). It stops if the header, the data rows or the source note differ from the frozen layout. A formula cell gives the value Excel saved with the workbook.

Outputs:
- the analysis CSV `Imam_etal_2026_brainVolumesReep07.csv` (29 rows x 22 columns, one row per printed row, printed order);
- the public TSV `__Public/comparative-data/10.5281%2Fzenodo.18158106_brainVolumesReep07.tsv` (Item encoded from the registry: `__ReadMe.xlsx`, or `__ReadMeAddON.xlsx` while the row waits there).

Definitions: `reference_tables/Imam_etal_2026_brainVolumesReep07_definitions.csv` (10-column schema; Structure names from `_keys/anatomy_reference.csv`).

**R NOT RUN (Python parity).** There is no R in the build sandbox. The CSV and TSV of 8 Dec 2026 were written by a Python mirror of the script (same reads, cleaning, flags, checks and `write.csv` / `write.table` formatting). Run the R script once to confirm the files and to run `validate_dataset_item()`. The public TSV name comes from `__ReadMe.xlsx`, or from `__ReadMeAddON.xlsx` while the row waits there.

**Columns.** `source_row`, `order_as_printed`, `family_as_printed`, `label_as_published` (column C whole), `common_name`, `specimen_number`, `species_as_published` (the binomial in parentheses), the 11 printed volume columns; then `value_flags`, `original_source` (`Reep_etal_2007`), `observation_level`, `source_locator`.

**Cleaning.** Text is trimmed, U+00A0 and runs of white space become one space; nothing else changes. Labels and numbers are kept as printed.

**Units.** Not printed in the workbook. The values are mm³: the article plots them as "ln(structure volume mm3)" (Fig. 1A), and the original sources print mm³. No conversion.

## Table checks
The reader runs 30 checks: 28 pass, 2 mismatch. Results stay in `table_checks` (not written to the CSV/TSV); values are kept as printed.
- **Label parts (1, pass):** all 29 labels split into common name, specimen number and binomial.
- **Per-specimen constant (29; 27 pass, 2 mismatch):** this pattern comes from the sheet itself and is not printed. Within each specimen all 11 volumes are whole multiples of one constant: 0.48 for 25 specimens, and 0.42, 0.44, 0.58 and 0.54 for the California sea lion, Steller sea lion, harbor seal and manatee. The volumes are therefore counts times a per-specimen factor. Two values break the pattern: olingo 62-113 Isocortex 9031 and African lion 62-79 Paleocortex 3082.55.

Cross-item internal check: `internal_checks/Imam_etal_2026_brainVolumes_internal_check.R` reads all five sheets and tests them against the article (29 checks, 23 pass, 6 mismatch). The 182 rows, the 10 taxonomic groups, the 102 species with an amygdala column, the omission of *Geogale aurita* and the source of each sheet all agree with the text. Fig. 1A, 1B and 2B-C statistics reproduce: neocortex slope 1.40 (95% CI 1.37-1.43, r = 0.99) and hippocampus slope 0.83 (0.81-0.85, r = 0.99). The olfactory system reproduces (slope 0.66, CI 0.63-0.69, r = 0.95; residual correlations -0.63 with the neocortex and 0.46 with the hippocampus) only when the reep07 rows contribute their Paleocortex alone. With the Methods definition (reep07 Paleocortex + Amygdala) the values are 0.69, 0.66-0.72, 0.96, -0.64 and 0.45 (the 6 mismatches).

Restricted cross-check (`restricted_checks/_cross_table/Imam_etal_2026_brainVolumes_vs_original_sources/`, run 8 Dec 2026 on byte copies of the public CSVs): against Reep_etal_2007_Table1 (matched by specimen number), 317 of 319 values are equal; the two that differ are the off-pattern values: olingo Isocortex 9031 (Reep_etal_2007_Table1: 9030.72) and African lion Paleocortex 3082.55 (3082.56).

## Observations (reported, not corrected)
- Both off-pattern values are flagged in `value_flags` and kept as printed; the cross-check above shows the values in Reep_etal_2007_Table1.
- Binomials as printed: *Fennecus zerda*, *Felis concolor*, *Equus burchelli*, *Choloepus didactylis* (current names in the species keys).

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 8 Dec 2026; R NOT RUN - run `Rscript Imam_etal_2026_brainVolumesReep07.R` to confirm.
