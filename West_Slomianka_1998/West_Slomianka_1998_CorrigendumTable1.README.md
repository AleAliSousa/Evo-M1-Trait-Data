# West_Slomianka_1998_CorrigendumTable1

West, M. J., & Slomianka, L. (1998). Total number of neurons in the layers of the human entorhinal cortex. *Hippocampus*, 8(1), 69–82. https://doi.org/10.1002/(SICI)1098-1063(1998)8:1<69::AID-HIPO7>3.0.CO;2-2
Corrigendum: *Hippocampus*, 8(4), 426 (1998). https://doi.org/10.1002/(SICI)1098-1063(1998)8:4<426::AID-HIPO11>3.0.CO;2-2

**Item full original title:** TABLE 1. Total Number of Neurons in Layers of Human Entorhinal Cortex (in Millions)

## What this item is
This is the corrected neuron-number table from the corrigendum. It gives optical-fractionator estimates for layers II, III, V and VI of the left entorhinal cortex in each of the five male donors, with each donor's total, the group mean, the CV (group) and the mean CE.

The corrigendum explains that a focus correction (Galbraith 1955) was omitted. The true disector height was 16.6 µm, not 10 µm, so every estimate in the article's Table 3 is "1.66 times" too large. CVs and CEs are unchanged. **These corrected values supersede the article's Table 3, which is not built as an item.**

The analysis table is long, one row per printed value, 39 rows:
- 20 donor-by-layer values and 5 donor totals;
- 5 group means;
- 5 CVs and 4 mean CEs.

Neuron numbers are converted from millions to neurons. `value_as_printed` keeps the printed millions, and `row_type` separates data, subtotals and summaries.

## Files
| File | Role |
|---|---|
| `West_Slomianka_1998_CorrigendumTable1_snapshot.csv` | Frozen transcription of the corrigendum table |
| `reference_tables/West_Slomianka_1998_Table3_superseded_snapshot.csv` | The article's Table 3 (printed p. 80) as printed. It is read only by the internal check of the correction and is never published |
| `West_Slomianka_1998_CorrigendumTable1.R` | Reader: snapshot → analysis CSV and public TSV `10.1002%2F(SICI)1098-1063(1998)8%3A4%3C426%3A%3AAID-HIPO11%3E3.0.CO;2-2_CorrigendumTable1.tsv`; in-table checks in `table_checks` (not written to a file) |
| `reference_tables/West_Slomianka_1998_CorrigendumTable1_definitions.csv` | Column definitions |
| `internal_checks/West_Slomianka_1998_CorrigendumTable1_internal_check.R` | Cross-item check: the corrigendum table against the article's superseded Table 3 |
| `internal_checks/West_Slomianka_1998_CorrigendumTable1_internal_check.csv` | Cross-item check results, one row per check |

## Table checks
**In the reader** (`table_checks`, not written to a file; Python parity, 4 Dec 2026; R run 2026-12-05): 15 of 15 pass.
- Each donor's four layers add up to the printed total, within rounding (half a unit of the last printed digit per summed value).
- The group means equal the mean of the five donors (tolerance 0.01).
- The CVs equal SD (n − 1) / mean (tolerance 0.006).

**Cross-item check in `internal_checks/West_Slomianka_1998_CorrigendumTable1_internal_check.R`** (writes `West_Slomianka_1998_CorrigendumTable1_internal_check.csv`): the corrigendum table against the article's superseded Table 3 (reference snapshot `reference_tables/West_Slomianka_1998_Table3_superseded_snapshot.csv`) and the factor stated in the corrigendum; 44 of 45 pass. R run 2026-12-05 (outputs byte-identical to the Python mirror).
- **Unchanged values (9 of 9 pass):** the corrected table repeats the article's CVs and mean CEs, as the corrigendum says.
- **The correction (29 of 30 pass):** for each donor-by-layer value and each group mean, the article's value divided by the corrigendum's value fits 1.66 within the rounding of both printed values.
  - **One mismatch, kept as printed:** donor 1, layer VI (4.71 / 2.82). Rounding allows ratios from 1.6655 to 1.6750, just above 1.66.
  - Taken together, all 25 donor cells fit one factor between 1.6655 and 1.6688 (common-factor check: pass). The factor actually applied was about 1.667, which the corrigendum states as "1.66".
- **The article's Table 3** (reference snapshot, 5 of 5 pass): its layers add up to its printed totals.

## Notes
- **Source:** the corrigendum PDF is **not yet in this folder.** The snapshot was transcribed on 4 Dec 2026 from the text of the Wiley corrigendum PDF as served online. That text lists the table column by column, so the snapshot uses the layout of the article's Table 3. Check both against the corrigendum PDF.
- **Abstract:** the article's abstract ("about 1 million layer II cells, 5 million layer III ... slightly more than 13 million") describes the uncorrected numbers. Its "5 million" for layer III does not match Table 3's 6.09 million either.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
