# Elston_etal_1999_TABLE1

Elston, G. N., Tweedale, R., & Rosa, M. G. P. (1999). Cellular heterogeneity in cerebral cortex: a study of the morphology of pyramidal neurones in visual areas of the marmoset monkey. *The Journal of Comparative Neurology*, 415(1), 33–51. https://doi.org/10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M (PMID 10540356)

**Source location.** TABLE 1, “Dendritic Field Areas of Layer III DAPI-Labelled Pyramidal Neurones”, printed page 38 (PDF page 6): n, mean, SD, SEM, minimum and maximum basal dendritic field area by case (animal) and visual area, printed in units of 10⁴ (µm²).

**Animals and method (Methods pp.34–35).** Four adult male marmosets (20–28 months, 320–345 g), cases CJ17, CJ715, BS10, ML7. Flattened cortex cut tangentially at 250 µm; layer III pyramidal cells injected with Lucifer yellow; cells drawn by camera lucida; dendritic field = polygon joining the outermost distal dendritic tips; Sholl circles 25 µm apart; shrinkage checked.

## Files
| file | role |
|---|---|
| `Elston_etal_1999_TABLE1_snapshot.csv` | frozen snapshot (written by the snapshot script) |
| `Elston_etal_1999_TABLE1_snapshot.R` | reads the PDF word layer and writes only the snapshot (frozen-file guard) |
| `Elston_etal_1999_TABLE1.R` | item reader: snapshot → analysis CSV + public TSV; holds `table_checks` |
| `Elston_etal_1999_TABLE1.csv` | analysis CSV |
| `reference_tables/Elston_etal_1999_TABLE1_definitions.csv` | data dictionary (10-column schema) |
- Public TSV: `__Public/comparative-data/10.1002%2F(SICI)1096-9861(19991206)415%3A1%3C33%3A%3AAID-CNE3%3E3.0.CO;2-M_TABLE1.tsv`

## How the snapshot was made (the reader)
`Elston_etal_1999_TABLE1_snapshot.R` reads the PDF's word layer (`pdftools::pdf_data`, HOWTO method 3). The PDF is the publisher's (Wiley) scan with a text layer. No table value is typed in the script; the caption, column headings and footnote are typed literals checked against the page text. Printed superscripts are separate, smaller words in the layer; the script re-attaches each to the number it touches and writes it as a Unicode superscript. Case headings (`Case CJ17` …) stay as their own rows, so the snapshot keeps the printed layout. An AI assistant compared every cell with a 150–200 dpi render of PDF page 6 on 2026-12-03: all 17 × 6 cells agree.

## What the item reader does
Carries the case heading onto each area row, keeps every printed string, and converts the five statistics to µm² (× 10⁴; the Results text gives V1 as “30.6 × 10³ ± 1.0 × 10³ µm²”, checked in `internal_checks/Elston_etal_1999_ResultsText_internal_check.R`). 17 rows × 22 columns, one per case × area.

## Table checks
The table prints n, SD and SEM, so SEM = SD/√n is recomputed per row (tolerance: half a unit of the SEM's last decimal plus the SD's rounding/√n); also minimum ≤ mean ≤ maximum. 34 pass, 0 mismatch, 0 not evaluable (Python parity run 2026-12-03; R execution pending).

Cross-item check in `internal_checks/Elston_etal_1999_TABLE1_internal_check.R` (writes `Elston_etal_1999_TABLE1_internal_check.csv`): the n of each case × area row against the n TABLE 5 prints for the same case and area (same cells), read from both snapshots; counts, no rounding allowed. 16 pass, 1 mismatch (R run 2026-12-05; outputs byte-identical to the Python mirror).
- **n_CJ715_DM** — TABLE 1 n = 22, TABLE 5 n = 23 (difference +1; tolerance 0). Kept as printed.

## Source issues kept as printed (owner review)
- **DM, case CJ715: n = 22 here but n = 23 in TABLE 5** (same cells). With n = 22 the rows of TABLE 1 sum to 440, against 441 in TABLE 5 and in the Results (“441 neurones”). The SEM check passes with either n. Cross-item checks `n_CJ715_DM` (Table checks) and `included_vs_TABLE1_n_sum` (`internal_checks/Elston_etal_1999_ResultsText_internal_check.R`).
- The table heading gives the scale (×10⁴) but no unit; µm² comes from the Results text.

## Data role
**Primary.** Observation level: one animal × one area, over technical replicate cells; pool cases before species-level use.

## Species
The paper names the animal only as the marmoset (monkey); its own text prints no binomial. `species_as_published` = `marmoset monkey`. The same laboratory's marmoset papers cited here name *Callithrix jacchus* (Fritsches & Rosa 1996; Rosa & Elston 1998, in the reference list). The accepted name is proposed in `reference_tables/Elston_etal_1999_species_key_proposed.csv` for the owner to adopt; no central key was changed.

## Not built from this paper
- **TABLE 2 and TABLE 3** (pp.39–40) are ANOVA and post-hoc test results (sums of squares, F, P, N.S.), not trait measurements. Not built; they can be added as items if wanted.
- **Figures 5–12** (histograms, Sholl curves, spine-density curves, somal histograms) and **Figure 14** (spine totals, marmoset vs macaque): not digitised. Their summary values are in TABLES 1, 4, 5 and the Results text item.
- Discussion values for the macaque (750, 1,170 and 2,077 spines; Elston & Rosa 1997, 1998a) are secondary and were not extracted.

## Build record
Built 2026-12-03 by Microsoft Copilot (AI assistant). **R NOT RUN**: no R was available in that session, so the snapshot and the analysis CSV/public TSV were written by a Python parity of the R scripts (same rules, same output format). Run the snapshot script (it should report `unchanged (frozen)`) and then the item script from a clean R session to confirm. An AI check is not the human visual check: `Human visual check of snapshot` stays pending.
