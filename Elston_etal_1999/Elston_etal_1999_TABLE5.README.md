# Elston_etal_1999_TABLE5

Elston, G. N., Tweedale, R., & Rosa, M. G. P. (1999). Cellular heterogeneity in cerebral cortex: a study of the morphology of pyramidal neurones in visual areas of the marmoset monkey. *The Journal of Comparative Neurology*, 415(1), 33–51. https://doi.org/10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M (PMID 10540356)

**Source location.** TABLE 5, “Cross-Sectional Areas of Somata of Layer III Pyramidal Neurones in Visual Areas of the Marmoset Monkey”, printed page 45 (PDF page 13): n, mean, SD, SEM, minimum and maximum somal area (µm², tangential plane) by case and visual area.

**Animals and method (Methods pp.34–35).** Four adult male marmosets (20–28 months, 320–345 g), cases CJ17, CJ715, BS10, ML7. Flattened cortex cut tangentially at 250 µm; layer III pyramidal cells injected with Lucifer yellow; cells drawn by camera lucida; dendritic field = polygon joining the outermost distal dendritic tips; Sholl circles 25 µm apart; shrinkage checked.

## Files
| file | role |
|---|---|
| `Elston_etal_1999_TABLE5_snapshot.csv` | frozen snapshot (written by the snapshot script) |
| `Elston_etal_1999_TABLE5_snapshot.R` | reads the PDF word layer and writes only the snapshot (frozen-file guard) |
| `Elston_etal_1999_TABLE5.R` | item reader: snapshot → analysis CSV + public TSV; holds `table_checks` |
| `Elston_etal_1999_TABLE5.csv` | analysis CSV |
| `reference_tables/Elston_etal_1999_TABLE5_definitions.csv` | data dictionary (10-column schema) |
- Public TSV: `__Public/comparative-data/10.1002%2F(SICI)1096-9861(19991206)415%3A1%3C33%3A%3AAID-CNE3%3E3.0.CO;2-M_TABLE5.tsv`

## How the snapshot was made (the reader)
`Elston_etal_1999_TABLE5_snapshot.R` reads the PDF's word layer (`pdftools::pdf_data`, HOWTO method 3). The PDF is the publisher's (Wiley) scan with a text layer. No table value is typed in the script; the caption, column headings and footnote are typed literals checked against the page text. Printed superscripts are separate, smaller words in the layer; the script re-attaches each to the number it touches and writes it as a Unicode superscript. Case headings (`Case CJ17` …) stay as their own rows, so the snapshot keeps the printed layout. An AI assistant compared every cell with a 150–200 dpi render of PDF page 13 on 2026-12-03: all 17 × 6 cells agree.

## What the item reader does
Carries the case heading onto each area row; values are already µm² (Results p.45: V1 “111.9 ± 3.5 µm²”), so no conversion. 17 rows × 22 columns.

## Table checks
SEM = SD/√n per row and minimum ≤ mean ≤ maximum, as for TABLE 1. 32 pass, 2 mismatch, 0 not evaluable (Python parity run 2026-12-03; R execution pending).
- **sem_CJ715_PP** — printed SEM vs printed SD / sqrt(printed n): printed 7.65, recomputed 7.643 (difference -0.006775; tolerance 0.00658). Kept as printed.
- **sem_BS10_ITc** — printed SEM vs printed SD / sqrt(printed n): printed 4.76, recomputed 4.752 (difference -0.008407; tolerance 0.00572). Kept as printed.
Both mismatches are small (under 0.01 µm² beyond the rounding allowance) and may come from SDs rounded before printing.

Cross-item checks that read this table's n (it has no internal check of its own): `internal_checks/Elston_etal_1999_TABLE1_internal_check.R` compares TABLE 1's n with this table's, row by row (16 pass, 1 mismatch: **n_CJ715_DM**, 22 vs 23), and `internal_checks/Elston_etal_1999_ResultsText_internal_check.R` compares the Results' “441 neurones” with this table's n sum (**included_vs_TABLE5_n_sum**: pass) (R run 2026-12-05; outputs byte-identical to the Python mirror).

## Source issues kept as printed (owner review)
- DM, case CJ715 has n = 23 here and n = 22 in TABLE 1; this table's n sum to 441, matching the Results (cross-item checks under Table checks).
- Minimum/maximum are printed as integers for cases CJ17 and CJ715 and to one decimal for BS10 and ML7; kept as printed.

## Data role
**Primary.** Observation level as for TABLE 1.

## Species
The paper names the animal only as the marmoset (monkey); its own text prints no binomial. `species_as_published` = `marmoset monkey`. The same laboratory's marmoset papers cited here name *Callithrix jacchus* (Fritsches & Rosa 1996; Rosa & Elston 1998, in the reference list). The accepted name is proposed in `reference_tables/Elston_etal_1999_species_key_proposed.csv` for the owner to adopt; no central key was changed.

## Not built from this paper
- **TABLE 2 and TABLE 3** (pp.39–40) are ANOVA and post-hoc test results (sums of squares, F, P, N.S.), not trait measurements. Not built; they can be added as items if wanted.
- **Figures 5–12** (histograms, Sholl curves, spine-density curves, somal histograms) and **Figure 14** (spine totals, marmoset vs macaque): not digitised. Their summary values are in TABLES 1, 4, 5 and the Results text item.
- Discussion values for the macaque (750, 1,170 and 2,077 spines; Elston & Rosa 1997, 1998a) are secondary and were not extracted.

## Build record
Built 2026-12-03 by Microsoft Copilot (AI assistant). **R NOT RUN**: no R was available in that session, so the snapshot and the analysis CSV/public TSV were written by a Python parity of the R scripts (same rules, same output format). Run the snapshot script (it should report `unchanged (frozen)`) and then the item script from a clean R session to confirm. An AI check is not the human visual check: `Human visual check of snapshot` stays pending.
