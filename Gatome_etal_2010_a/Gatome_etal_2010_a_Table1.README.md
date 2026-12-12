# Gatome_etal_2010_a_Table1

Gatome, C. W., Slomianka, L., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). The entorhinal cortex of the Megachiroptera: A comparative study of Wahlberg's epauletted fruit bat and the straw-coloured fruit bat. *Brain Structure and Function*, 214(4), 375–393. https://doi.org/10.1007/s00429-010-0239-z

**Item full original title:** Table 1 MEA layer II neuronal phenotypes, profile areas and proportions

## What this item is
Table 1 (printed p. 387, PDF p. 13). For each of the two fruit bats it gives the morphological phenotypes of neurons in layer II of the medial entorhinal area (MEA): ovoid stellate, polygonal stellate, pyramidal, oblique pyramidal and "other". For each phenotype it lists the number measured (N), mean and SD profile area (µm²) and proportion (%), plus a printed "All cells measured" total. There were 4 adult females per species. Cells were counted in the optical-fractionator disectors on Nissl (Giemsa) GMA sections and sized with the nucleator. The analysis table has 12 rows (10 cell-type rows and 2 printed totals, marked by `row_role`).

## Files
| File | Role |
|---|---|
| `Gatome_etal_2010_a_Table1_snapshot.csv` | Frozen manual transcription in the printed layout (cell-type label printed once per species pair) |
| `Gatome_etal_2010_a_Table1.R` | Reader: snapshot → CSV, table checks (`table_checks`) and public TSV `10.1007%2Fs00429-010-0239-z_Table1.tsv` |
| `internal_checks/Gatome_etal_2010_a_Table1_internal_check.R` | Cross-item check: Table 1 proportions vs the Abstract's approximate shares |
| `internal_checks/Gatome_etal_2010_a_Table1_internal_check.csv` | Its result, one row per check |
| `reference_tables/Gatome_etal_2010_a_Table1_definitions.csv` | Column definitions |
| `reference_tables/Gatome_etal_2010_a_species_key_proposed.csv` | Proposed species-key rows |

## Table checks
**In the reader** (`table_checks`, not written to a file): 16 checks, 16 pass, 0 mismatch (Python parity, 3 Dec 2026; R execution pending).
- In both species the cell-type N values sum to the printed total (982 and 473); tolerance 0.
- Each printed proportion equals N / total × 100 within rounding (tolerance 0.06 points), and the proportions sum to 100 ± 0.1 (tolerance 0.2).
- The N-weighted mean of the type means gives the printed all-cells mean area within 1 µm² (155.45 vs 156; 168.69 vs 168).

**Cross-item check in `internal_checks/Gatome_etal_2010_a_Table1_internal_check.R` (writes `Gatome_etal_2010_a_Table1_internal_check.csv`):** 10 checks, 6 pass, 4 mismatch, all informational.
- **Abstract (informational).** The abstract's approximate shares (printed p. 375) are ovoid ~38, polygonal ~8, pyramidal ~18, oblique ~6 and other ~29%. Each is compared, within 0.5 points, with the mean of the two species' proportions and with the proportion of the pooled N.
- The mean of the two species matches 4 of the 5. Mismatch: polygonal stellate 8.9 vs ~8.
- Pooled N matches 2 of the 5. Mismatches: ovoid stellate 37.46 vs ~38, polygonal stellate 7.49 vs ~8, other 31.07 vs ~29.
- The abstract's basis is unclear, so use the table values.
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Notes
- **Source version.** The source is the Springer PDF (held in the private source repository: `Gatome_etal_2010_a/Gatome-2010-The entorhinal cortex of the Megac.pdf`, added by the owner on 3 Dec 2026). The values were first transcribed from the University of Zurich open postprint (ZORA eprint 34740). They were then checked against the typeset table the same day: all 48 numbers are identical. The only difference is the header, which reads "Mean area" in the published table and "Mean Area" in the postprint. The snapshot follows the published table. The PDF text layer shows µ as "l".
- These are proportions of measured cells, not totals. Keep them as their own measure (candidate note). Table 2 has the total MEA layer II neuron numbers.
- Sequence letter **_a**: published online 4 Feb 2010, before the Neuroscience rat/mouse paper (folder `Gatome_etal_2010`, which takes _b later). A third 2010 Gatome paper (Brain Behav Evol 76:116–127) would take _c. Owner decision, 3 Dec 2026.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
