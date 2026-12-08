# Imam_etal_2026_brainVolumesStephan91Insectivora

Imam, N., Kielo, M., Trude, B. M., & Finlay, B. L. (2026). Dual computational systems in the development and evolution of mammalian brains. *Sci Adv*, *12*(17), eaec6112. https://doi.org/10.1126/sciadv.aec6112

Data: Zenodo deposit "Code for: Dual computational systems in the development and evolution of mammalian brains", https://doi.org/10.5281/zenodo.18158106 (version 1.0, published 6 Jan 2026, CC BY 4.0). Its one file, `dual_systems_code.zip`, holds `brainVolumes.xlsx`.

**Data role: secondary.** Every value is re-reported from an earlier publication. Use the original item for analyses, and do not pool the two as independent observations. The value of this item is that it records what Imam et al. (2026) analysed (their Figs. 1-2).

## What this item is
Brain-part volumes of 26 insectivore species (shrews, moles, tenrecs, gymnures), as compiled by Imam et al. from Stephan, Baron & Frahm (1991), *Insectivora: With a Stereotaxic Atlas of the Hedgehog Brain* (the sheet cites the 2012 Springer reissue). Sheet `stephan91insectivora`: species in rows 3-28 (row 2 holds only the label 'Species'); 14 columns: Medulla oblongata, Mesencephalon, Cerebellum, Diencephalon, Telencephalon, Bulbus Olfactorius, Paleocortex, Striatum, Septum, Amygdala, Hippocampus, Schizocortex, Neocortex, Total Brain. Below the table: the source note (row 31) and 'Note: see the other tabs in this spreadsheet' (row 33).

## Frozen source and reader
`brainVolumes.xlsx` (41,555 bytes, sha256 `f725c6954d6ad1a5904b50ad8e44a267d39f7520dd36ba0d3db3044e4be3c565`; last saved by Nabil Imam on 5 Jan 2026), the untouched workbook from the deposit, kept in this folder under its own name (build HOWTO §0a, form b). The owner added it to the folder. It has five sheets; each is one item, and each reader reads only its own sheet.

Script: `Imam_etal_2026_brainVolumesStephan91Insectivora.R` reads sheet `stephan91insectivora` positionally (`readxl`, `col_types = "list"`). It stops if the header, the data rows or the source note differ from the frozen layout. A formula cell gives the value Excel saved with the workbook.

Outputs:
- the analysis CSV `Imam_etal_2026_brainVolumesStephan91Insectivora.csv` (26 rows x 20 columns, one row per printed row, printed order);
- the public TSV `__Public/comparative-data/10.5281%2Fzenodo.18158106_brainVolumesStephan91Insectivora.tsv` (Item encoded from the registry: `__ReadMe.xlsx`, or `__ReadMeAddON.xlsx` while the row waits there).

Definitions: `reference_tables/Imam_etal_2026_brainVolumesStephan91Insectivora_definitions.csv` (10-column schema; Structure names from `_keys/anatomy_reference.csv`).

**R NOT RUN (Python parity).** There is no R in the build sandbox. The CSV and TSV of 8 Dec 2026 were written by a Python mirror of the script (same reads, cleaning, flags, checks and `write.csv` / `write.table` formatting). Run the R script once to confirm the files and to run `validate_dataset_item()`. The public TSV name comes from `__ReadMe.xlsx`, or from `__ReadMeAddON.xlsx` while the row waits there.

**Columns.** `source_row`, `species_as_published`, the 14 printed columns (spaces -> `_`): `Medulla_oblongata`, `Mesencephalon`, `Cerebellum`, `Diencephalon`, `Telencephalon`, `Bulbus_Olfactorius`, `Paleocortex`, `Striatum`, `Septum`, `Amygdala`, `Hippocampus`, `Schizocortex`, `Neocortex`, `Total_Brain`; then `value_flags`, `original_source` (`Stephan_etal_1991`), `observation_level`, `source_locator`.

**Cleaning.** Text is trimmed, U+00A0 and runs of white space become one space; nothing else changes. Labels and numbers are kept as printed.

**Units.** Not printed in the workbook. The values are mm³: the article plots them as "ln(structure volume mm3)" (Fig. 1A), and the original sources print mm³. No conversion.

## Table checks
The reader runs 52 checks: 52 pass. Results stay in `table_checks` (not written to the CSV/TSV); values are kept as printed.
- **Telencephalon formula (26, all pass):** column F is stored as `=SUM(G:N)`; its cached value equals the sum of the eight telencephalic parts in every row (compared in units of 0.01).
- **Parts below the whole (26, all pass):** Medulla oblongata + Mesencephalon + Diencephalon + Telencephalon stays below Total Brain; the remainder, which holds the cerebellum because the Cerebellum column is blank, is 9.2-15.9% of Total Brain.

Cross-item internal check: `internal_checks/Imam_etal_2026_brainVolumes_internal_check.R` reads all five sheets and tests them against the article (29 checks, 23 pass, 6 mismatch). The 182 rows, the 10 taxonomic groups, the 102 species with an amygdala column, the omission of *Geogale aurita* and the source of each sheet all agree with the text. Fig. 1A, 1B and 2B-C statistics reproduce: neocortex slope 1.40 (95% CI 1.37-1.43, r = 0.99) and hippocampus slope 0.83 (0.81-0.85, r = 0.99). The olfactory system reproduces (slope 0.66, CI 0.63-0.69, r = 0.95; residual correlations -0.63 with the neocortex and 0.46 with the hippocampus) only when the reep07 rows contribute their Paleocortex alone. With the Methods definition (reep07 Paleocortex + Amygdala) the values are 0.69, 0.66-0.72, 0.96, -0.64 and 0.45 (the 6 mismatches).

Restricted cross-check (`restricted_checks/_cross_table/Imam_etal_2026_brainVolumes_vs_original_sources/`, run 8 Dec 2026 on byte copies of the public CSVs): against Stephan_etal_1991 Tables 8, 10 and 43, 312 of 364 values are equal. Total Brain equals the net brain volume (Table 8) in all 26 rows. Besides the 25 recomputed telencephalon values, one value differs: *Parascalops breweri* Schizocortex 33.82 (Table 43: 33.83). The 26 blank Cerebellum cells are printed in Table 10.

## Observations (reported, not corrected)
- **Cerebellum is blank in all 26 rows,** although it is a printed header. Stephan et al. (1991) Table 10 prints the cerebellum of all 26 species.
- **Telencephalon is recomputed.** The sheet's telencephalon is the sum of its eight parts, not the value Stephan et al. (1991) printed; the two differ in 25 of 26 rows (ratio 0.996-1.015; e.g. *Microgale dobsoni* 324.62 vs 325).
- 13 of the 26 labels are abbreviated as in the 1991 tables (e.g. 'M. talazaci', 'Echinosorex gymnur.', 'C.jacksoni'); 'M. ruwenzorii' is *Micropotamogale*, not *Microgale*.
- *Microgale dobsoni* and 'M. talazaci' are the same species as 'Nesogale dobsoni' and 'Nesogale talazaci' in the stephan81 sheet; the two sheets give different values (Stephan 1991 vs 1981). The article counts them twice among its 182 species.

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 8 Dec 2026; R NOT RUN - run `Rscript Imam_etal_2026_brainVolumesStephan91Insectivora.R` to confirm.
