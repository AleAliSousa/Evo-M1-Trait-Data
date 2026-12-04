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
| `Gatome_etal_2010_c_Table2.R` | Reader: snapshot → CSV, checks and public TSV `10.1159%2F000320210_Table2.tsv` |
| `reference_tables/Gatome_etal_2010_c_Table2_definitions.csv` | Column definitions |
| `reference_tables/Gatome_etal_2010_c_Table2_checks.csv` | Check results |

## How the snapshot was made
The PDF text layer drops the ± sign (it reads as "8") and the spaces around it, so "322 ± 74" comes out as "322874". The table was therefore transcribed from the page rendered at 400 ppi. Section 4 of the reader checks every mean ± SD cell against the text layer when pdftools and the PDF are available. The Python check found all 12.

## Checks (Python parity, 3 Dec 2026)
- **Core, 18/18 pass.** The 12 mean ± SD cells match the text layer. The p values were recomputed as pooled two-sample t-tests (the same as a two-group GLM) from the printed mean, SD and n, and all six reproduce the printed values. Examples: GC 0.047, BrdU 0.016, DCX 0.158; PSA-NCAM gives 0.205 against 0.196 printed, a difference that comes from the rounded inputs.
- **Informational, 10/10 within 0.01 points.** The printed % of GC agrees with mean ÷ GC mean. Footnotes ¹ and ² say these percentages were calculated on animal subsets, so the agreement is only approximate.

## Notes
- Granule cells were slightly more numerous in adults (945,273 vs 819,674; p = 0.047). Markers of new neurons fall with age.
- **R NOT RUN** (Python parity). **Human visual check of the snapshot: pending.**
