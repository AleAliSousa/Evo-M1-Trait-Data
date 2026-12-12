# Piguet et al. (2018)

Piguet, O., Chareyron, L. J., Banta Lavenex, P., Amaral, D. G., & Lavenex, P. (2018). Stereological analysis of the rhesus monkey entorhinal cortex. *Journal of Comparative Neurology*, 526(13), 2115–2132. https://doi.org/10.1002/cne.24496 (author manuscript: PMC7304525).

**Source:** the Wiley PDF (held in the private source repository: `Piguet_etal_2018/Piguet-2018-Stereological analysis of the rhes.pdf`, added by the owner on 4 Dec 2026). Table 2 is on printed p. 2124 (PDF p. 10).

## Items (built 2026-12-04; primary-data candidate H06)
| Item | Source | Rows | Content |
|---|---|---|---|
| `Piguet_etal_2018_Table2` | Table 2, p. 2124 | 115 | Rhesus monkey entorhinal cortex, 4 animals: layer volume, neuron number and neuron soma volume (mean, SD, %) by layer for the 7 subdivisions, with printed totals |

The item is **R run 2026-12-05** (outputs byte-identical to the Python mirror). Checks: 116 of 116 in-table checks pass in the reader (`table_checks`); the internal check passes 60 of 62. The two mismatches are Results-text ratios (see the item README).

**Internal checks** (`internal_checks/`): `Piguet_etal_2018_Table2_internal_check.R` writes `Piguet_etal_2018_Table2_internal_check.csv` (Table 2 against the Results text and the monkey values of Tables 3–4).

## Not built
- **Table 1.** Stereological sampling parameters per subdivision and layer (sections, scan grid, counting frame, section thickness, neurons counted, CE). It holds methods, not traits. Its label column has slips: Eo appears twice (the second block is Ec) and Ecl is printed "Eol".
- **Table 3.** Rat (Mulders et al. 1997; Merrill et al. 2001) and human (Gómez-Isla et al. 1996; West & Slomianka 1998 + corrigendum) layer neuron numbers. These are secondary. The monkey row repeats Table 2 and is used as a check. The human row (West & Slomianka, corrected: II 658,000, III 3,656,000, V+VI 3,784,000, total 8,098,000) is a cross-check for the West_Slomianka_1998 build.
- **Table 4.** Rat, monkey and human totals with species ratios: secondary.
- **Figures 1–5.** Photomicrographs and plots of Table 2.

## Open checks
- [ ] Human visual check of `Piguet_etal_2018_Table2_snapshot.csv` against p. 2124, especially Elr layer II soma size ("1.915") and the Elc layer II neuron SD (593).
- [ ] Paste `Piguet_etal_2018_registry_rows.csv` into `__ReadMe.xlsx`. Item encoded = `10.1002%2Fcne.24496_Table2`. The R script stops without it.
- [ ] Run `Piguet_etal_2018_Table2.R`, then `_tools/file_list.R`.
- [ ] Decide whether the Elc layer II SD of 593 should stay as printed (it may be 5,930).
- [x] Run `internal_checks/Piguet_etal_2018_Table2_internal_check.R` (R run 2026-12-05).
- [ ] Delete the superseded `reference_tables/Piguet_etal_2018_Table2_checks.csv` (checks are no longer written to the paper folder).
