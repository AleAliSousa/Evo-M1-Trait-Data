# Sherwood et al. (2007a)

Sherwood, C. C., Raghanti, M. A., Stimpson, C. D., Bonar, C. J., de Sousa, A. A., Preuss, T. M., & Hof, P. R. (2007). Scaling of inhibitory interneurons in areas V1 and V2 of anthropoid primates as revealed by calcium-binding protein immunohistochemistry. *Brain, Behavior and Evolution*, 69(3), 176–195. DOI: 10.1159/000096986. Published online 13 Nov 2006.

**Sequence letter _a** (owner decision, 3 Dec 2026): this paper was published first. The J Comp Neurol handedness paper in folder `Sherwood_etal_2007` takes _b later.

## Items (built 2026-12-03; primary-data candidate C04)
| Item | Source | Rows | Content |
|---|---|---|---|
| `Sherwood_etal_2007_a_Table2` | Table 2, pp. 184–185 | 216 | Genus-mean layer II/III densities in V1 and V2: total neurons, CB (ovoid, multipolar), CR, PV; N; brain weight |
| `Sherwood_etal_2007_a_Table5` | Table 5, p. 189 | 48 | CR and PV soma volumes in V1 and V2, one individual per species |

Both items are **R run 2026-12-05**: their CSVs, checks and public TSVs were written by a Python parity of the R scripts.

## Internal checks (`internal_checks/`)
| File | Compares |
|---|---|
| `internal_checks/Sherwood_etal_2007_a_Table2_internal_check.R` / `.csv` | Table 2 N and genera vs the Methods; Table 3 r and RMA slopes recomputed from the Table 2 genus means (26 checks: 20 pass, 6 mismatch, all in the CB ovoid/multipolar rows of Table 3) |
| `internal_checks/Sherwood_etal_2007_a_Table5_internal_check.R` / `.csv` | Table 5 rows and groups vs the Methods; paired t-tests vs the Results (5 checks: 5 pass) |

## Not built
- **Table 1.** Sample: species, sex, age and fixation for 27 individuals. Build it if individual-level metadata are needed.
- **Table 3.** Regression slopes. See the Table 2 README for the recomputation, which suggests swapped CB ovoid/multipolar slopes.
- **Table 4.** Group mean percentages (n = 9 per group). These are summaries of individuals whose values are not printed.
- **Figs. 6–9.** These plot the same genus means and percentages.

## Open checks
- [x] PDF added by the owner (3 Dec 2026). Snapshots re-checked against its text layer: Table 2 (36 row blocks) and Table 5 (12 rows) match.
- [ ] Human visual check of both snapshots against PDF pp. 9–10 and 14.
- [ ] Run both readers in R, then run `_tools/file_list.R`.
- [ ] Register the items in `__ReadMe.xlsx` (rows in `Sherwood_etal_2007_a_registry_rows.csv`; Item encoded = `10.1159%2F000096986_<Item number>`).
- [ ] Add the species-key rows in `reference_tables/Sherwood_etal_2007_a_species_key_proposed.csv`.
- [ ] Specimen overlap with other Sherwood/Hof interneuron datasets: check before pooling.
- [x] Run `internal_checks/Sherwood_etal_2007_a_Table2_internal_check.R` (R run 2026-12-05)
- [x] Run `internal_checks/Sherwood_etal_2007_a_Table5_internal_check.R` (R run 2026-12-05)
- [ ] Delete the superseded `reference_tables/Sherwood_etal_2007_a_Table2_checks.csv` (checks are no longer written to the paper folder)
- [ ] Delete the superseded `reference_tables/Sherwood_etal_2007_a_Table5_checks.csv` (checks are no longer written to the paper folder)
