# Gatome et al. (2010c)

Gatome, C. W., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). Hippocampal neurogenesis and cortical cellular plasticity in Wahlberg's epauletted fruit bat: A qualitative and quantitative study. *Brain, Behavior and Evolution*, 76(2), 116–127. DOI: 10.1159/000320210.

**Sequence letter _c.** The owner created this folder and added the Karger PDF on 3 Dec 2026. `Gatome_etal_2010_a` is the Brain Struct Funct entorhinal paper. The built `Gatome_etal_2010` folder (Neuroscience, rat/mouse MEC) takes _b later. Not from the primary-data candidate list.

## Items (built 2026-12-03)
| Item | Source | Rows | Content |
|---|---|---|---|
| `Gatome_etal_2010_c_Table1` | Table 1, p. 118 | 4 | Animal groups: sex/n, body and brain weight, sections |
| `Gatome_etal_2010_c_Table2` | Table 2, p. 119 | 12 | Dentate gyrus cell numbers (PCNA, BrdU, DCX, PSA-NCAM, pyknotic, granule cells), young vs adult |

Both items are **R run 2026-12-05**: their outputs were written by a Python parity of the R scripts.

## Internal checks (`internal_checks/`)
| File | Compares |
|---|---|
| `internal_checks/Gatome_etal_2010_c_Table1_internal_check.R` / `.csv` | Table 1 group n vs the Methods (17 animals) and the Table 2 snapshot n (5 checks: 5 pass) |
| `internal_checks/Gatome_etal_2010_c_Table2_internal_check.R` / `.csv` | Table 2 mean ± SD cells vs the PDF text layer, page 4 (pdftools; 12 checks: 12 pass) |

## Not built
- Qualitative staining-intensity scores (0–4) for the olfactory bulb, SVZ, temporal migratory stream and piriform cortex. These are in the text and figures; check whether a table prints them before building.
- Figures.

## Open checks
- [ ] Human visual check of both snapshots. Table 2 was transcribed from the rendered page because the text layer garbles ±.
- [ ] Run both readers in R, then run `_tools/file_list.R`.
- [ ] Register the items in `__ReadMe.xlsx` (`Gatome_etal_2010_c_registry_rows.csv`; Item encoded = `10.1159%2F000320210_<Item number>`).
- [ ] Add the species-key row in `reference_tables/Gatome_etal_2010_c_species_key_proposed.csv`.
- [x] Run `internal_checks/Gatome_etal_2010_c_Table1_internal_check.R` (R run 2026-12-05)
- [x] Run `internal_checks/Gatome_etal_2010_c_Table2_internal_check.R` (R run 2026-12-05)
- [ ] Delete the superseded `reference_tables/Gatome_etal_2010_c_Table1_checks.csv` (checks are no longer written to the paper folder)
- [ ] Delete the superseded `reference_tables/Gatome_etal_2010_c_Table2_checks.csv` (checks are no longer written to the paper folder)
