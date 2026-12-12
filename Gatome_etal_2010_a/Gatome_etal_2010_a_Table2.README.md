# Gatome_etal_2010_a_Table2

Gatome, C. W., Slomianka, L., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). The entorhinal cortex of the Megachiroptera: A comparative study of Wahlberg's epauletted fruit bat and the straw-coloured fruit bat. *Brain Structure and Function*, 214(4), 375–393. https://doi.org/10.1007/s00429-010-0239-z

**Item full original title:** Table 2 Total number of neurons in MEA layer II

## What this item is
Table 2 (printed p. 387, PDF p. 13) gives the optical-fractionator estimate of the total number of neurons in MEA layer II, with its coefficient of error (CE), for each of the 4 adult female animals per species. The analysis table has 8 rows, one per animal.

## Files
| File | Role |
|---|---|
| `Gatome_etal_2010_a_Table2_snapshot.csv` | Frozen manual transcription in the printed layout (one row per animal, species label once per group, thousands separators kept) |
| `Gatome_etal_2010_a_Table2.R` | Reader: snapshot → CSV and public TSV `10.1007%2Fs00429-010-0239-z_Table2.tsv` |
| `internal_checks/Gatome_etal_2010_a_Table2_internal_check.R` | Cross-item check: per-animal values vs the Results text |
| `internal_checks/Gatome_etal_2010_a_Table2_internal_check.csv` | Its result, one row per check |
| `reference_tables/Gatome_etal_2010_a_Table2_definitions.csv` | Column definitions |

## Table checks
**In the reader:** none. The table prints no total or other relation that its own cells can check, so the reader has no `table_checks`.

**Cross-item check in `internal_checks/Gatome_etal_2010_a_Table2_internal_check.R` (writes `Gatome_etal_2010_a_Table2_internal_check.csv`):** 6 checks, 6 pass, 0 mismatch.
- The Results text (printed p. 387) gives *E. helvum* a mean of 62,022 (SD 8469, CE 0.08) and *E. wahlbergi* 30,675 (SD 2470, CE 0.09). The four animals reproduce these (mean and SD within 1, mean CE within 0.005). *E. wahlbergi* SD computes as 2471, within rounding.
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Notes
- The source is the Springer PDF held in the private source repository: `Gatome_etal_2010_a/Gatome-2010-The entorhinal cortex of the Megac.pdf`. The values were first taken from the ZORA postprint, where the table is transposed (animals as columns). They are identical, and the snapshot was re-laid out on 3 Dec 2026 to match the published table.
- Body and brain weights are only means in the Methods: *E. helvum* 267 g and 4.0 g, *E. wahlbergi* 82 g and 1.9 g. They are not built as an item.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
