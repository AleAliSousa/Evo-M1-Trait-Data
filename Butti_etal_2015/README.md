# Butti et al. (2015)

Butti, C., Janeway, C. M., Townshend, C., Wicinski, B. A., Reidenberg, J. S., Ridgway, S. H., Sherwood, C. C., Hof, P. R., & Jacobs, B. (2015). The neocortex of cetartiodactyls: I. A comparative Golgi analysis of neuronal morphology in the bottlenose dolphin, the minke whale, and the humpback whale. *Brain Structure and Function*, 220(6), 3339–3368. DOI: 10.1007/s00429-014-0860-3. The owner added the PDF on 3 Dec 2026.

## Items (built 2026-12-03; primary-data candidate D03)
| Item | Source | Rows | Content |
|---|---|---|---|
| `Butti_etal_2015_Table1` | Table 1, pp. 3348–3349 | 360 | Golgi neuron morphology by species × region × neuron type (n, Vol, TDL, MSL, DSC, DSN, DSD, soma size, soma depth) |

**R run 2026-12-05** (outputs byte-identical to the Python mirror).

## Internal checks (`internal_checks/`)
| File | Compares |
|---|---|
| `internal_checks/Butti_etal_2015_Table1_internal_check.R` / `.csv` | Table 1 n sums vs the neurons traced per region and species (Methods) and the 210 neurons (Abstract, Methods) (12 checks: 4 pass, 8 mismatch) |

## Relation to NeuroMorpho
`Ascoli_etal_2007_database` holds 209 tracings from this paper, one per neuron. Table 1 summarises 192 of them and leaves out 18 aspiny interneurons (see the item README). Use NeuroMorpho for neuron-level work, and count each neuron once.

## Not built
Figures (Sholl analyses, species comparisons) and the ANCOVA results.

## Open checks
- [ ] Human visual check of the snapshot against PDF pp. 10–11. The table is printed landscape.
- [ ] Decide how to treat the duplicated dolphin visual aspiny "Multipolar" row and the two oversized dispersions.
- [ ] Run the reader in R, then run `_tools/file_list.R`.
- [ ] Register in `__ReadMe.xlsx` (`Butti_etal_2015_registry_rows.csv`; Item encoded = `10.1007%2Fs00429-014-0860-3_Table1`).
- [ ] Add the species-key rows in `reference_tables/Butti_etal_2015_species_key_proposed.csv`.
- [x] Run `internal_checks/Butti_etal_2015_Table1_internal_check.R` (R run 2026-12-05)
- [ ] Delete the superseded `reference_tables/Butti_etal_2015_Table1_checks.csv` (checks are no longer written to the paper folder)
