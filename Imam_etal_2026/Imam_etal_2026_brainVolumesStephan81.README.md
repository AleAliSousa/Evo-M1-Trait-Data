# Imam_etal_2026_brainVolumesStephan81

Imam, N., Kielo, M., Trude, B. M., & Finlay, B. L. (2026). Dual computational systems in the development and evolution of mammalian brains. *Sci Adv*, *12*(17), eaec6112. https://doi.org/10.1126/sciadv.aec6112

Data: Zenodo deposit "Code for: Dual computational systems in the development and evolution of mammalian brains", https://doi.org/10.5281/zenodo.18158106 (version 1.0, published 6 Jan 2026, CC BY 4.0). Its one file, `dual_systems_code.zip`, holds `brainVolumes.xlsx`.

**Data role: secondary.** Every value is re-reported from an earlier publication. Use the original item for analyses, and do not pool the two as independent observations. The value of this item is that it records what Imam et al. (2026) analysed (their Figs. 1-2).

## What this item is
Brain-part volumes of 76 species, as compiled by Imam et al. from Stephan, Frahm & Baron (1981), "New and revised data on volumes of brain structures in insectivores and primates", *Folia Primatologica* 35:1-29. Sheet `stephan81`: group rows Insectivores (row 2), Prosimians (row 31) and Simians (row 53); species in rows 3-80; 14 columns: Code Number, Species, Total brain, Medulla oblongata, Mesencephalon, Diencephalon, Striatum, Bulbus olfactorius, Bulbus olfactorius accessorius, Lobus piriformis, Hippocampus, Schizocortex, Septum, Neocortex (no cerebellum). Source note in row 83.

## Frozen source and reader
`brainVolumes.xlsx` (41,555 bytes, sha256 `f725c6954d6ad1a5904b50ad8e44a267d39f7520dd36ba0d3db3044e4be3c565`; last saved by Nabil Imam on 5 Jan 2026), the untouched workbook from the deposit, kept in this folder under its own name (build HOWTO §0a, form b). The owner added it to the folder. It has five sheets; each is one item, and each reader reads only its own sheet.

Script: `Imam_etal_2026_brainVolumesStephan81.R` reads sheet `stephan81` positionally (`readxl`, `col_types = "list"`). It stops if the header, the data rows or the source note differ from the frozen layout. A formula cell gives the value Excel saved with the workbook.

Outputs:
- the analysis CSV `Imam_etal_2026_brainVolumesStephan81.csv` (76 rows x 20 columns, one row per printed row, printed order);
- the public TSV `__Public/comparative-data/10.5281%2Fzenodo.18158106_brainVolumesStephan81.tsv` (Item encoded from the registry: `__ReadMe.xlsx`, or `__ReadMeAddON.xlsx` while the row waits there).

Definitions: `reference_tables/Imam_etal_2026_brainVolumesStephan81_definitions.csv` (10-column schema; Structure names from `_keys/anatomy_reference.csv`).

**R NOT RUN (Python parity).** There is no R in the build sandbox. The CSV and TSV of 8 Dec 2026 were written by a Python mirror of the script (same reads, cleaning, flags, checks and `write.csv` / `write.table` formatting). Run the R script once to confirm the files and to run `validate_dataset_item()`. The public TSV name comes from `__ReadMe.xlsx`, or from `__ReadMeAddON.xlsx` while the row waits there.

**Columns.** `source_row`, `group_as_printed`, `code_number`, `species_as_published`, the 12 volume columns (`Total_brain`, `Medulla_oblongata`, `Mesencephalon`, `Diencephalon`, `Striatum`, `Bulbus_olfactorius`, `Bulbus_olfactorius_accessorius`, `Lobus_piriformis`, `Hippocampus`, `Schizocortex`, `Septum`, `Neocortex`); then `value_flags`, `original_source` (`Stephan_etal_1981`), `observation_level`, `source_locator`.

**Cleaning.** Text is trimmed, U+00A0 and runs of white space become one space; nothing else changes. Labels and numbers are kept as printed.

**Units.** Not printed in the workbook. The values are mm³: the article plots them as "ln(structure volume mm3)" (Fig. 1A), and the original sources print mm³. No conversion.

## Table checks
The reader runs 153 checks: 150 pass, 3 mismatch. Results stay in `table_checks` (not written to the CSV/TSV); values are kept as printed.
- **Parts below the whole (76; 75 pass, 1 mismatch):** the 11 printed parts stay below Total brain except for *Urogale everetti* (row 34), whose Total brain is printed 3.997 against parts summing to 3,483.2.
- **Remainder screen (76; 74 pass, 2 mismatch):** this is not a printed relation. Total brain minus the 11 parts, which holds the cerebellum, is 8.5-18.1% of Total brain in 74 rows. The two exceptions are *Urogale everetti* (negative) and *Callimico goeldii* (row 58: Total brain 105,510, 11.4 times its parts).
- **One row per Code Number (1, pass).**

Cross-item internal check: `internal_checks/Imam_etal_2026_brainVolumes_internal_check.R` reads all five sheets and tests them against the article (29 checks, 23 pass, 6 mismatch). The 182 rows, the 10 taxonomic groups, the 102 species with an amygdala column, the omission of *Geogale aurita* and the source of each sheet all agree with the text. Fig. 1A, 1B and 2B-C statistics reproduce: neocortex slope 1.40 (95% CI 1.37-1.43, r = 0.99) and hippocampus slope 0.83 (0.81-0.85, r = 0.99). The olfactory system reproduces (slope 0.66, CI 0.63-0.69, r = 0.95; residual correlations -0.63 with the neocortex and 0.46 with the hippocampus) only when the reep07 rows contribute their Paleocortex alone. With the Methods definition (reep07 Paleocortex + Amygdala) the values are 0.69, 0.66-0.72, 0.96, -0.64 and 0.45 (the 6 mismatches).

Restricted cross-check (`restricted_checks/_cross_table/Imam_etal_2026_brainVolumes_vs_original_sources/`, run 8 Dec 2026 on byte copies of the public CSVs): against Stephan_etal_1981 Tables I-VI, 908 of 912 values are equal; the 4 that differ are *Tupaia glis* Total brain 2990 (Stephan et al. 1981: 2999), *Urogale everetti* 3.997 (3997), *Callimico goeldii* 105510 (10510) and *Cercopithecus mitis* Mesencephalon 1345 (1354). The Imam et al. analyses use none of the Total brain values.

## Observations (reported, not corrected)
- Both slips are flagged in `value_flags` and kept as printed. Stephan et al. (1981) print 3997 (*Urogale everetti*) and 10510 (*Callimico goeldii*); see the cross-check above.
- Bulbus olfactorius accessorius is printed 0 for all catarrhine primates (as in Stephan et al. 1981).
- Some labels are abbreviated ('Hemicentetes semispin.', 'Daubentonia madagasc.', 'Cercopithecus talap.'), and some carry slips: 'I.' for 'l.' in 'Avahi I. laniger' and 'Avahi I. occidentalis', an accent and a trailing space in 'Saimirí sciureus ', and the truncated 'Cercopithecus ascan'. The cross-check matched all 76 to Stephan et al. (1981).

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 8 Dec 2026; R NOT RUN - run `Rscript Imam_etal_2026_brainVolumesStephan81.R` to confirm.
