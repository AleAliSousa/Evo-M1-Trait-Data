# Gatome et al. (2010a)

Gatome, C. W., Slomianka, L., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). The entorhinal cortex of the Megachiroptera: A comparative study of Wahlberg's epauletted fruit bat and the straw-coloured fruit bat. *Brain Structure and Function*, 214(4), 375–393. DOI: 10.1007/s00429-010-0239-z. Published online 4 Feb 2010.

**Sequence letter _a** (owner decision, 3 Dec 2026). The Neuroscience rat/mouse MEC paper in folder `Gatome_etal_2010` takes _b later. The third 2010 Gatome paper (Brain Behav Evol 76:116–127, fruit-bat hippocampal neurogenesis) is in `Gatome_etal_2010_c`.

**Source:** the Springer PDF (held in the private source repository: `Gatome_etal_2010_a/Gatome-2010-The entorhinal cortex of the Megac.pdf`, added by the owner on 3 Dec 2026). Tables 1–2 are on printed p. 387. The University of Zurich open postprint (https://www.zora.uzh.ch/id/eprint/34740/15/Gatome1ZORA.pdf) was used first, and its table values are identical.

## Items (built 2026-12-03; primary-data candidate H03)
| Item | Source | Rows | Content |
|---|---|---|---|
| `Gatome_etal_2010_a_Table1` | Table 1, p. 387 | 12 | MEA layer II phenotypes: N, mean/SD profile area, proportion, per species (+ printed totals) |
| `Gatome_etal_2010_a_Table2` | Table 2, p. 387 | 8 | MEA layer II total neuron number and CE per animal |

The candidate list proposed the item name `Gatome_etal_2010_a_MEClayerIIproportions`. These items use the printed table numbers instead, following the repo convention. Both are **R run 2026-12-05** (outputs byte-identical to the Python mirror).

## Internal checks (`internal_checks/`)
| File | Compares |
|---|---|
| `internal_checks/Gatome_etal_2010_a_Table1_internal_check.R` / `.csv` | Table 1 proportions vs the Abstract's approximate shares (10 checks: 6 pass, 4 mismatch, informational) |
| `internal_checks/Gatome_etal_2010_a_Table2_internal_check.R` / `.csv` | Table 2 per-animal values vs the Results-text means, SDs and CEs (6 checks: 6 pass) |

## Not built
- **Table 3.** Qualitative cytoarchitecture comparison with primates and rodents.
- **Table 4.** Encephalisation, neocortex, hippocampus and schizocortex indices. These are secondary, from Baron et al. 1996b and Stephan et al.
- **Figs. 1–9.** Qualitative.

## Open checks
- [x] Springer PDF added (3 Dec 2026). The snapshots were re-checked against it: all values are identical, and Table 2 was re-laid out to match the published table.
- [ ] Human visual check of both snapshots.
- [ ] Run both readers in R, then run `_tools/file_list.R`.
- [ ] Register the items in `__ReadMe.xlsx` (`Gatome_etal_2010_a_registry_rows.csv`; Item encoded = `10.1007%2Fs00429-010-0239-z_<Item number>`).
- [ ] Add the species-key rows in `reference_tables/Gatome_etal_2010_a_species_key_proposed.csv`.
- [x] Run `internal_checks/Gatome_etal_2010_a_Table1_internal_check.R` (R run 2026-12-05)
- [x] Run `internal_checks/Gatome_etal_2010_a_Table2_internal_check.R` (R run 2026-12-05)
- [ ] Delete the superseded `reference_tables/Gatome_etal_2010_a_Table1_checks.csv` (checks are no longer written to the paper folder)
- [ ] Delete the superseded `reference_tables/Gatome_etal_2010_a_Table2_checks.csv` (checks are no longer written to the paper folder)
