# Imam_etal_2026_brainVolumesFinlay2011

Imam, N., Kielo, M., Trude, B. M., & Finlay, B. L. (2026). Dual computational systems in the development and evolution of mammalian brains. *Sci Adv*, *12*(17), eaec6112. https://doi.org/10.1126/sciadv.aec6112

Data: Zenodo deposit "Code for: Dual computational systems in the development and evolution of mammalian brains", https://doi.org/10.5281/zenodo.18158106 (version 1.0, published 6 Jan 2026, CC BY 4.0). Its one file, `dual_systems_code.zip`, holds `brainVolumes.xlsx`.

**Data role: secondary.** Every value is re-reported from an earlier publication. Use the original item for analyses, and do not pool the two as independent observations. The value of this item is that it records what Imam et al. (2026) analysed (their Figs. 1-2).

## What this item is
Brain-part volumes of four mouse strains (CAST/Ei, CASA/RK, Molf/Ei, SWR/J), as compiled by Imam et al. from Finlay, Hinz & Darlington (2011), "Mapping behavioural evolution onto brain evolution", *Phil Trans R Soc B* 366:2111-2123. Sheet `finlay2011`: strains in rows 2-5, 12 volume columns under abbreviated headers (mes, di, cer, med, tel, sept, schiz, striatum, obulb, hippo, neo, paleo). Source note in row 8. The article Methods name the species: 'Mus musculus from (16)'.

## Frozen source and reader
`brainVolumes.xlsx` (41,555 bytes, sha256 `f725c6954d6ad1a5904b50ad8e44a267d39f7520dd36ba0d3db3044e4be3c565`; last saved by Nabil Imam on 5 Jan 2026), the untouched workbook from the deposit, kept in this folder under its own name (build HOWTO §0a, form b). The owner added it to the folder. It has five sheets; each is one item, and each reader reads only its own sheet.

Script: `Imam_etal_2026_brainVolumesFinlay2011.R` reads sheet `finlay2011` positionally (`readxl`, `col_types = "list"`). It stops if the header, the data rows or the source note differ from the frozen layout. A formula cell gives the value Excel saved with the workbook.

Outputs:
- the analysis CSV `Imam_etal_2026_brainVolumesFinlay2011.csv` (4 rows x 19 columns, one row per printed row, printed order);
- the public TSV `__Public/comparative-data/10.5281%2Fzenodo.18158106_brainVolumesFinlay2011.tsv` (Item encoded from the registry: `__ReadMe.xlsx`, or `__ReadMeAddON.xlsx` while the row waits there).

Definitions: `reference_tables/Imam_etal_2026_brainVolumesFinlay2011_definitions.csv` (10-column schema; Structure names from `_keys/anatomy_reference.csv`).

**R NOT RUN (Python parity).** There is no R in the build sandbox. The CSV and TSV of 8 Dec 2026 were written by a Python mirror of the script (same reads, cleaning, flags, checks and `write.csv` / `write.table` formatting). Run the R script once to confirm the files and to run `validate_dataset_item()`. The public TSV name comes from `__ReadMe.xlsx`, or from `__ReadMeAddON.xlsx` while the row waits there.

**Columns.** `source_row`, `mouse_strain`, `species_named_in_article` (*Mus musculus*), the 12 printed volume columns under their printed names; then `value_flags`, `original_source` (`Finlay_etal_2011`), `observation_level`, `source_locator`.

**Cleaning.** Text is trimmed, U+00A0 and runs of white space become one space; nothing else changes. Labels and numbers are kept as printed.

**Units.** Not printed in the workbook. The values are mm³: the article plots them as "ln(structure volume mm3)" (Fig. 1A), and the original sources print mm³. No conversion.

## Table checks
The reader runs 4 checks: 4 pass. Results stay in `table_checks` (not written to the CSV/TSV); values are kept as printed.
- **tel = sept + schiz + striatum + obulb + hippo + neo + paleo (4, all pass):** exact to the printed 0.01 in every strain (allowance: half a unit per summed cell).

Cross-item internal check: `internal_checks/Imam_etal_2026_brainVolumes_internal_check.R` reads all five sheets and tests them against the article (29 checks, 23 pass, 6 mismatch). The 182 rows, the 10 taxonomic groups, the 102 species with an amygdala column, the omission of *Geogale aurita* and the source of each sheet all agree with the text. Fig. 1A, 1B and 2B-C statistics reproduce: neocortex slope 1.40 (95% CI 1.37-1.43, r = 0.99) and hippocampus slope 0.83 (0.81-0.85, r = 0.99). The olfactory system reproduces (slope 0.66, CI 0.63-0.69, r = 0.95; residual correlations -0.63 with the neocortex and 0.46 with the hippocampus) only when the reep07 rows contribute their Paleocortex alone. With the Methods definition (reep07 Paleocortex + Amygdala) the values are 0.69, 0.66-0.72, 0.96, -0.64 and 0.45 (the 6 mismatches).

Restricted cross-check: not possible; the original publication is not built in this repository.

## Observations (reported, not corrected)
- Finlay, Hinz & Darlington (2011) is not built in this repository, so these four rows could not be compared with their source; where the 2011 paper took the strain volumes from is not recorded here (owner check).

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 8 Dec 2026; R NOT RUN - run `Rscript Imam_etal_2026_brainVolumesFinlay2011.R` to confirm.
