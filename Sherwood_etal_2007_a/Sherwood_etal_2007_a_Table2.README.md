# Sherwood_etal_2007_a_Table2

Sherwood, C. C., Raghanti, M. A., Stimpson, C. D., Bonar, C. J., de Sousa, A. A., Preuss, T. M., & Hof, P. R. (2007). Scaling of inhibitory interneurons in areas V1 and V2 of anthropoid primates as revealed by calcium-binding protein immunohistochemistry. *Brain, Behavior and Evolution*, 69(3), 176–195. https://doi.org/10.1159/000096986

**Item full original title:** Table 2. Results of stereologic estimates of cellular densities in layer II/III (genus mean cells per mm3)

## What this item is
Table 2, printed pp. 184–185 (PDF pp. 9–10). Genus means for 18 anthropoid genera (27 individuals): N, brain weight (g), and layer II/III densities (cells/mm³) in V1 and V2 of all Nissl-stained neurons and of calbindin (CB; split into ovoid and multipolar), calretinin (CR) and parvalbumin (PV) immunoreactive interneurons. Optical disector with fractionator sampling, z-shrinkage corrected (Methods p. 179). The analysis table has 216 rows (18 genera × 2 areas × 6 classes).

The printed table runs across two pages: species, N, brain weight and the V1 block on p. 184, and the V2 block for the same 18 rows on p. 185. The snapshot keeps the two blocks side by side.

## Files
| File | Role |
|---|---|
| `Sherwood_etal_2007_a_Table2_snapshot.csv` | Frozen transcription in the printed layout (two header rows, thousands separators kept) |
| `Sherwood_etal_2007_a_Table2_snapshot.R` | Freezes the snapshot from the PDF text layer (pdftools). Run only to rebuild the snapshot; if a rebuild differs from the frozen copy it is diverted to a `_NEW.csv` file and the run stops. The pdftools path is not tested in R; a token-count bug was fixed on 3 Dec |
| `Sherwood_etal_2007_a_Table2.R` | Reader: snapshot → long CSV, table checks (`table_checks`) and public TSV `10.1159%2F000096986_Table2.tsv`. Reads the frozen snapshot only; if it is missing the reader stops and names the snapshot script to run first |
| `internal_checks/Sherwood_etal_2007_a_Table2_internal_check.R` | Cross-item check: N and genera vs the Methods; Table 3 r and RMA slopes recomputed from the genus means |
| `internal_checks/Sherwood_etal_2007_a_Table2_internal_check.csv` | Its result, one row per check |
| `reference_tables/Sherwood_etal_2007_a_Table2_definitions.csv` | Column definitions |
| `reference_tables/Sherwood_etal_2007_a_species_key_proposed.csv` | Proposed species-key rows (shared with Table 5) |

## Table checks
**In the reader** (`table_checks`, not written to a file): 36 checks, 36 pass, 0 mismatch (Python parity, 3 Dec 2026; R execution pending).
- **In-table relation:** CB = CB ovoid + CB multipolar holds within ±1 cell/mm³ in all 36 genus × area rows (genus means are rounded).

**Cross-item check in `internal_checks/Sherwood_etal_2007_a_Table2_internal_check.R` (writes `Sherwood_etal_2007_a_Table2_internal_check.csv`):** 26 checks, 20 pass, 6 mismatch.
- **Sample:** N sums to 27 individuals and there are 18 genera, as in the Methods (printed p. 177).
- **Cross-table (informational):** Table 3 regressions (printed p. 184) were recomputed from these genus means (log₁₀, RMA; tolerance 0.02 for r and 0.05 for slopes). Total-neuron, CB, CR and PV slopes match the printed slopes (for example V1 total neurons on brain weight −0.29, V1 CR 1.39 vs 1.38). Correlations run 0.005–0.02 higher than printed, except V1 CB ovoid (0.817 vs 0.788 printed, just outside the tolerance) and V1 CB multipolar (below). The CB ovoid and CB multipolar slopes do **not** match: recomputed V1 1.52 and 2.82 vs printed 3.47 and 1.55, and V2 1.72 and 2.88 vs printed 2.97 and 1.74. The printed slopes look swapped between the two rows, and the V1 multipolar r (0.69 recomputed vs 0.358 printed) also differs.
- The 6 mismatches: `T3_r V1 CB ovoid`, `T3_slope V1 CB ovoid`, `T3_r V1 CB multipolar`, `T3_slope V1 CB multipolar`, `T3_slope V2 CB ovoid` and `T3_slope V2 CB multipolar`. These are Table 3 issues. The Table 2 values pass every in-table check and are kept as printed.
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Notes
- The snapshot was transcribed on 3 Dec 2026 from the text layer of the Karger publisher PDF (the copy on your academia.edu page). The PDF is now held in the private source repository: `Sherwood_etal_2007_a/Sherwood-2007-Scaling of inhibitory interneuro.pdf` (`Sherwood-2007-Scaling of inhibitory interneuro.pdf`, added by the owner on 3 Dec 2026), and all 36 row blocks match its text layer.
- "Saimiri sp." is the genus mean of one *S. boliviensis* and one *S. sciureus* (Table 1).
- Sequence letter **_a**: published online 13 Nov 2006, before the J Comp Neurol handedness paper (folder `Sherwood_etal_2007`, which takes _b later). Owner decision, 3 Dec 2026.
- Specimen overlap: several individuals probably also appear in other Sherwood/Hof datasets (for example the Sherwood 2004 M1 interneuron set). Check before pooling.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
- **Snapshot split, 2026-12-05:** the snapshot-building step moved out of the reader into `Sherwood_etal_2007_a_Table2_snapshot.R` (decision (e) of the internal-checks handoff); the parsing is unchanged.
