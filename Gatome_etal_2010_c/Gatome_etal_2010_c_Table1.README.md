# Gatome_etal_2010_c_Table1

Gatome, C. W., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). Hippocampal neurogenesis and cortical cellular plasticity in Wahlberg's epauletted fruit bat: A qualitative and quantitative study. *Brain, Behavior and Evolution*, 76(2), 116–127. https://doi.org/10.1159/000320210

**Item full original title:** Table 1. Animal and section characteristics

## What this item is
Table 1, printed p. 118 (PDF p. 3). The 17 wild-caught *Epomophorus wahlbergi* in four printed groups. Each group gives its sex/n, mean body and brain weight (SD), and the number of cryosections and plastic (GMA) sections per animal.
- **Age groups.** Young and adult were assigned by epiphyseal closure, body weight, forearm length and sexual maturity (Methods p. 117).
- **Footnote ¹.** Those brains were used for all four markers and for the granule-cell and pyknotic-cell estimates.
- **Footnote ².** Those brains were used for PCNA and BrdU only.

The analysis table has 4 rows.

## Files
| File | Role |
|---|---|
| `Gatome_etal_2010_c_Table1_snapshot.csv` | Frozen transcription in the printed layout, superscripts and footnotes kept |
| `Gatome_etal_2010_c_Table1.R` | Reader: snapshot → CSV and public TSV `10.1159%2F000320210_Table1.tsv` |
| `internal_checks/Gatome_etal_2010_c_Table1_internal_check.R` | Cross-item check: group n vs the Methods and the Table 2 snapshot |
| `internal_checks/Gatome_etal_2010_c_Table1_internal_check.csv` | Its result, one row per check |
| `reference_tables/Gatome_etal_2010_c_Table1_definitions.csv` | Column definitions |
| `reference_tables/Gatome_etal_2010_c_species_key_proposed.csv` | Proposed species-key row |

## Table checks
**In the reader:** none. The table prints no total or other relation that its own cells can check, so the reader has no `table_checks`.

**Cross-item check in `internal_checks/Gatome_etal_2010_c_Table1_internal_check.R` (writes `Gatome_etal_2010_c_Table1_internal_check.csv`):** 5 checks, 5 pass, 0 mismatch. It reads this snapshot and `Gatome_etal_2010_c_Table2_snapshot.csv`.
- The groups sum to 17 animals, as in the Methods (printed p. 117).
- The groups match the Table 2 n: 8 young and 9 adults for PCNA, and 7 + 7 in the footnote-¹ set used for DCX, granule cells and pyknotic cells.
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Notes
- Adult² prints the two animals' cryosection counts ("12, 11"). Young² is a single animal, so it has no SD.
- These bats were captured in Nairobi. The 2010a entorhinal paper (`Gatome_etal_2010_a`) also used Wahlberg's epauletted fruit bats from Nairobi (4 adult females). Neither paper says whether the animals overlap.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
