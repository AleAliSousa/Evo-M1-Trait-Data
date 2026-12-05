# West_Slomianka_1998_Table1

West, M. J., & Slomianka, L. (1998). Total number of neurons in the layers of the human entorhinal cortex. *Hippocampus*, 8(1), 69–82. https://doi.org/10.1002/(SICI)1098-1063(1998)8:1<69::AID-HIPO7>3.0.CO;2-2

**Item full original title:** TABLE 1. Subjects Used in Study

## What this item is
Table 1 (printed p. 70, PDF p. 2) lists the five male donors whose left entorhinal cortex was counted: age, sex, brain weight (g), body weight (kg), height (cm) and cause of death. The analysis table has 5 rows, one per donor. The subject numbers match the neuron-number table (`West_Slomianka_1998_CorrigendumTable1`), so the two join.

## Files
| File | Role |
|---|---|
| `West_Slomianka_1998_Table1_snapshot.csv` | Frozen transcription; the wrapped column headings are joined into one header row |
| `West_Slomianka_1998_Table1.R` | Reader: snapshot → analysis CSV and public TSV `10.1002%2F(SICI)1098-1063(1998)8%3A1%3C69%3A%3AAID-HIPO7%3E3.0.CO;2-2_Table1.tsv` |
| `reference_tables/West_Slomianka_1998_Table1_definitions.csv` | Column definitions |
| `internal_checks/West_Slomianka_1998_Table1_internal_check.R` | Cross-item check: Table 1 against the Methods text |
| `internal_checks/West_Slomianka_1998_Table1_internal_check.csv` | Cross-item check results, one row per check |

## Table checks
**In the reader** (`table_checks`): none. The table prints no totals and nothing in it is derived, so the reader has no table check.

**Cross-item check in `internal_checks/West_Slomianka_1998_Table1_internal_check.R`** (writes `West_Slomianka_1998_Table1_internal_check.csv`): Table 1 against the Methods ("Cortical Material", pp. 69–70); 4 of 4 pass. The Methods agree with the table: five males, aged 19 to 58 years. R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Notes
- **Methods:** the brains were immersion-fixed in 4% phosphate-buffered formalin for 6–36 months. The material was collected in Denmark. None of the subjects had a history of psychiatric disorder, neurological disease or long-term illness. The paper does not say whether brain weight is fresh or fixed.
- **Not the West & Gundersen (1990) donors:** those were aged 47–85 (`West_Gundersen_1990_Table1`), so these are new individuals.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
