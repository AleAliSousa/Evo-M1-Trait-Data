# Gatome_etal_2010_a_Table1

Gatome, C. W., Slomianka, L., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). The entorhinal cortex of the Megachiroptera: A comparative study of Wahlberg's epauletted fruit bat and the straw-coloured fruit bat. *Brain Structure and Function*, 214(4), 375–393. https://doi.org/10.1007/s00429-010-0239-z

**Item full original title:** Table 1 MEA layer II neuronal phenotypes, profile areas and proportions

## What this item is
Table 1 (printed p. 387, PDF p. 13). For each of the two fruit bats it gives the morphological phenotypes of neurons in layer II of the medial entorhinal area (MEA): ovoid stellate, polygonal stellate, pyramidal, oblique pyramidal and "other". For each phenotype it lists the number measured (N), mean and SD profile area (µm²) and proportion (%), plus a printed "All cells measured" total. There were 4 adult females per species. Cells were counted in the optical-fractionator disectors on Nissl (Giemsa) GMA sections and sized with the nucleator. The analysis table has 12 rows (10 cell-type rows and 2 printed totals, marked by `row_role`).

## Files
| File | Role |
|---|---|
| `Gatome_etal_2010_a_Table1_snapshot.csv` | Frozen manual transcription in the printed layout (cell-type label printed once per species pair) |
| `Gatome_etal_2010_a_Table1.R` | Reader: snapshot → CSV, checks and public TSV `10.1007%2Fs00429-010-0239-z_Table1.tsv` |
| `reference_tables/Gatome_etal_2010_a_Table1_definitions.csv` | Column definitions |
| `reference_tables/Gatome_etal_2010_a_Table1_checks.csv` | Check results |
| `reference_tables/Gatome_etal_2010_a_species_key_proposed.csv` | Proposed species-key rows |

## Checks (Python parity, 3 Dec 2026): 16/16 core checks pass
- In both species the cell-type N values sum to the printed total (982 and 473).
- Each printed proportion equals N / total × 100 within rounding, and the proportions sum to 100 ± 0.1.
- The N-weighted mean of the type means gives the printed all-cells mean area within 1 µm² (155.45 vs 156; 168.69 vs 168).
- **Abstract (informational).** The abstract's approximate shares are ovoid ~38, polygonal ~8, pyramidal ~18, oblique ~6 and other ~29%. The mean of the two species matches 4 of the 5 (polygonal stellate is 8.9). Pooled N matches 3 of the 5. The abstract's basis is unclear, so use the table values.

## Notes
- **Source version.** The source is the Springer PDF in this folder (`Gatome-2010-The entorhinal cortex of the Megac.pdf`, added by the owner on 3 Dec 2026). The values were first transcribed from the University of Zurich open postprint (ZORA eprint 34740). They were then checked against the typeset table the same day: all 48 numbers are identical. The only difference is the header, which reads "Mean area" in the published table and "Mean Area" in the postprint. The snapshot follows the published table. The PDF text layer shows µ as "l".
- These are proportions of measured cells, not totals. Keep them as their own measure (candidate note). Table 2 has the total MEA layer II neuron numbers.
- Sequence letter **_a**: published online 4 Feb 2010, before the Neuroscience rat/mouse paper (folder `Gatome_etal_2010`, which takes _b later). A third 2010 Gatome paper (Brain Behav Evol 76:116–127) would take _c. Owner decision, 3 Dec 2026.
- **R NOT RUN** (Python parity). **Human visual check of the snapshot: pending.**
