# Gatome_etal_2010_c_Table2

Gatome, C. W., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). Hippocampal neurogenesis and cortical cellular plasticity in Wahlberg's epauletted fruit bat: A qualitative and quantitative study. *Brain, Behavior and Evolution*, 76(2), 116–127. https://doi.org/10.1159/000320210

**Item full original title:** Table 2. Unilateral quantification of hippocampal cell numbers

## What this item is
Table 2, printed p. 119 (PDF p. 4). Estimated cell numbers for young and adult *Epomophorus wahlbergi*, from one hemisphere. Columns: n, mean ± SD, % of granule cells (GC), CE²/CV², and the age-difference p value (general linear model). The counts by marker:
- PCNA+ and BrdU+ cells: subgranular layer.
- DCX+ and PSA-NCAM+ cells: subgranular plus granule cell layer.
- Pyknotic cells: subgranular layer.
- Granule cells: optical fractionator on GMA Nissl sections.

The analysis table has 12 rows (6 markers × 2 age groups).

## Files
| File | Role |
|---|---|
| `Gatome_etal_2010_c_Table2_snapshot.csv` | Frozen transcription in the printed layout (Young and Adult blocks side by side; footnotes and superscripts kept) |
| `Gatome_etal_2010_c_Table2.R` | Reader: snapshot → CSV, table checks (`table_checks`) and public TSV `10.1159%2F000320210_Table2.tsv` |
| `internal_checks/Gatome_etal_2010_c_Table2_internal_check.R` | Cross-item check: every mean ± SD cell vs the PDF text layer (pdftools) |
| `internal_checks/Gatome_etal_2010_c_Table2_internal_check.csv` | Its result, one row per check |
| `reference_tables/Gatome_etal_2010_c_Table2_definitions.csv` | Column definitions |

## How the snapshot was made
The PDF text layer drops the ± sign (it reads as "8") and the spaces around it, so "322 ± 74" comes out as "322874". The table was therefore transcribed from the page rendered at 400 ppi. `internal_checks/Gatome_etal_2010_c_Table2_internal_check.R` checks every mean ± SD cell against the text layer when pdftools and the PDF are available. The Python check found all 12.

## Table checks
**In the reader** (`table_checks`, not written to a file): 16 checks, 16 pass, 0 mismatch (Python parity, 3 Dec 2026; R execution pending).
- **p values, 6/6 pass.** The p values were recomputed as pooled two-sample t-tests (the same as a two-group GLM) from the printed mean, SD and n, and all six reproduce the printed values (tolerance 0.02; PCNA: p is below the printed bound < 0.0001). Examples: GC 0.047, BrdU 0.016, DCX 0.158; PSA-NCAM gives 0.205 against 0.196 printed, a difference that comes from the rounded inputs.
- **Informational, 10/10 within 0.01 points.** The printed % of GC agrees with mean ÷ GC mean. Footnotes ¹ and ² say these percentages were calculated on animal subsets, so the agreement is only approximate.

**Cross-item check in `internal_checks/Gatome_etal_2010_c_Table2_internal_check.R` (writes `Gatome_etal_2010_c_Table2_internal_check.csv`):** 12 checks, 12 pass, 0 mismatch, 0 not evaluable.
- The 12 mean ± SD cells match the text layer of PDF page 4 (`Gatome-2010-Hippocampal Neurogenesis and Corti.pdf`). The check needs pdftools and the PDF (held in the private source repository: `Gatome_etal_2010_c/Gatome-2010-Hippocampal Neurogenesis and Corti.pdf`); without either, all 12 rows are `not_evaluable`.
- R run 2026-12-05 (outputs byte-identical to the Python mirror). The mirror read the text layer with pdfplumber; poppler's `pdftotext -layout`, the engine pdftools uses, gives the same table lines and the same 12 results.

## Notes
- Granule cells were slightly more numerous in adults (945,273 vs 819,674; p = 0.047). Markers of new neurons fall with age.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
