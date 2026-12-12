# West & Slomianka (1998)

West, M. J., & Slomianka, L. (1998). Total number of neurons in the layers of the human entorhinal cortex. *Hippocampus*, 8(1), 69–82. https://doi.org/10.1002/(SICI)1098-1063(1998)8:1<69::AID-HIPO7>3.0.CO;2-2
Corrigendum: *Hippocampus*, 8(4), 426 (1998). https://doi.org/10.1002/(SICI)1098-1063(1998)8:4<426::AID-HIPO11>3.0.CO;2-2

**Source:** the Wiley PDF of the article (held in the private source repository: `West_Slomianka_1998/West-1998-Total number of neurons in the layer.pdf`, added by the owner on 4 Dec 2026). The one-page corrigendum is not in the folder yet. Its table was transcribed from the Wiley PDF text as served online.

## Items (built 2026-12-04; primary-data candidate H07)
| Item | Source | Rows | Content |
|---|---|---|---|
| `West_Slomianka_1998_Table1` | Table 1, p. 70 | 5 | The five male donors: age, brain weight, body weight, height, cause of death |
| `West_Slomianka_1998_CorrigendumTable1` | Corrigendum Table 1, p. 426 | 39 | Corrected neuron numbers in layers II, III, V and VI of the left entorhinal cortex per donor, with totals, group means, CVs and mean CEs |

Both items are **R run 2026-12-05** (outputs byte-identical to the Python mirror). Checks: `West_Slomianka_1998_Table1` has no table checks, and its internal check passes 4 of 4; `West_Slomianka_1998_CorrigendumTable1` passes 15 of 15 in-table checks in the reader (`table_checks`) and 44 of 45 in its internal check. The one mismatch is a rounding-level difference in the stated correction factor (see the item README).

**Internal checks** (`internal_checks/`):
- `West_Slomianka_1998_Table1_internal_check.R` writes `West_Slomianka_1998_Table1_internal_check.csv` (Table 1 against the Methods).
- `West_Slomianka_1998_CorrigendumTable1_internal_check.R` writes `West_Slomianka_1998_CorrigendumTable1_internal_check.csv` (the corrigendum table against the article's superseded Table 3).

## Not built
- **Table 3** (p. 80): the uncorrected neuron numbers. The corrigendum supersedes them (they are 1.66 times too large). The table is kept only as a reference snapshot for the correction check.
- **Table 2** (p. 71): the sampling scheme (sections, sampling fractions, frame area, section thickness, disector height). It holds methods, not traits, and its disector height of 10 µm is the value the corrigendum corrects to 16.6 µm.
- **Table 4** (p. 80): comparison with other studies (Gómez-Isla et al. 1996; Heinsen et al. 1994). It is secondary, and its "Present study" row repeats the uncorrected means.
- **Figures:** photomicrographs and drawings of the laminar borders.

## Open checks
- [ ] Download the corrigendum PDF (*Hippocampus* 8:426) from Wiley into this folder, then compare `West_Slomianka_1998_CorrigendumTable1_snapshot.csv` with it (layout and values).
- [ ] Human visual check of `West_Slomianka_1998_Table1_snapshot.csv` (p. 70) and of the superseded Table 3 reference snapshot (p. 80).
- [ ] Paste `West_Slomianka_1998_registry_rows.csv` into `__ReadMe.xlsx`. The corrigendum row carries the corrigendum DOI in column C, so its Item encoded uses that DOI. The R scripts stop without the rows.
- [ ] Run both R scripts, then `_tools/file_list.R`.
- [x] Run `internal_checks/West_Slomianka_1998_Table1_internal_check.R` (R run 2026-12-05).
- [x] Run `internal_checks/West_Slomianka_1998_CorrigendumTable1_internal_check.R` (R run 2026-12-05).
- [ ] Delete the superseded `reference_tables/West_Slomianka_1998_Table1_checks.csv` (checks are no longer written to the paper folder).
- [ ] Delete the superseded `reference_tables/West_Slomianka_1998_CorrigendumTable1_checks.csv` (checks are no longer written to the paper folder).
