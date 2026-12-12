# Sherwood_etal_2007_a_Table5

Sherwood, C. C., Raghanti, M. A., Stimpson, C. D., Bonar, C. J., de Sousa, A. A., Preuss, T. M., & Hof, P. R. (2007). Scaling of inhibitory interneurons in areas V1 and V2 of anthropoid primates as revealed by calcium-binding protein immunohistochemistry. *Brain, Behavior and Evolution*, 69(3), 176–195. https://doi.org/10.1159/000096986

**Item full original title:** Table 5. Mean cell soma volumes (µm3)

## What this item is
Table 5, printed p. 189 (PDF p. 14). Mean soma volume (µm³) of calretinin (CR) and parvalbumin (PV) immunoreactive interneurons in layer II/III of V1 and V2. There is one individual per species: 12 individuals, 4 per group (Methods p. 179). Volumes were measured with the nucleator on neurons sampled by optical disector, averaging 55 (range 32–90) neurons per type, area and individual. The analysis table has 48 rows.

## Files
| File | Role |
|---|---|
| `Sherwood_etal_2007_a_Table5_snapshot.csv` | Frozen transcription in the printed layout (CR V1, CR V2, PV V1, PV V2) |
| `Sherwood_etal_2007_a_Table5_snapshot.R` | Freezes the snapshot from the PDF text layer (pdftools). Run only to rebuild the snapshot; if a rebuild differs from the frozen copy it is diverted to a `_NEW.csv` file and the run stops |
| `Sherwood_etal_2007_a_Table5.R` | Reader: snapshot → long CSV and public TSV `10.1159%2F000096986_Table5.tsv`. Reads the frozen snapshot only; if it is missing the reader stops and names the snapshot script to run first |
| `internal_checks/Sherwood_etal_2007_a_Table5_internal_check.R` | Cross-item check: rows and groups vs the Methods; paired t-tests vs the Results |
| `internal_checks/Sherwood_etal_2007_a_Table5_internal_check.csv` | Its result, one row per check |
| `reference_tables/Sherwood_etal_2007_a_Table5_definitions.csv` | Column definitions |

## Table checks
**In the reader:** none. The table prints no total or other relation that its own cells can check, so the reader has no `table_checks`.

**Cross-item check in `internal_checks/Sherwood_etal_2007_a_Table5_internal_check.R` (writes `Sherwood_etal_2007_a_Table5_internal_check.csv`):** 5 checks, 5 pass, 0 mismatch.
- 12 individuals and 4 in each group, as in the Methods (printed p. 179).
- Paired t-tests from these values reproduce the Results (p. 188): PV V1 vs V2 gives t₁₁ = −3.79 (printed −3.80), and CR gives t₁₁ = −0.61, p = 0.55 (printed −0.61, p = 0.56). Tolerance 0.02 for t and 0.015 for p.
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Notes
- Checked on 3 Dec 2026 against the PDF now (held in the private source repository: `Sherwood_etal_2007_a/Sherwood-2007-Scaling of inhibitory interneuro.pdf`): all 12 rows match its text layer.
- In the PDF the table sits beside body text, so text-layer lines mix table rows and prose. The transcription was checked with the paired-t reproduction above.
- The Saimiri individual here is *S. boliviensis*.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
- **Snapshot split, 2026-12-05:** the snapshot-building step moved out of the reader into `Sherwood_etal_2007_a_Table5_snapshot.R` (decision (e) of the internal-checks handoff); the parsing is unchanged.
