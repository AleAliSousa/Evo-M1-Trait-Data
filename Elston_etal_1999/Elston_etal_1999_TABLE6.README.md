# Elston_etal_1999_TABLE6

Elston, G. N., Tweedale, R., & Rosa, M. G. P. (1999). Cellular heterogeneity in cerebral cortex: a study of the morphology of pyramidal neurones in visual areas of the marmoset monkey. *The Journal of Comparative Neurology*, 415(1), 33–51. https://doi.org/10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M (PMID 10540356)

**Source location.** TABLE 6, “Comparison of Sampling Area of Layer III Pyramidal Neurones and Receptive Field Area”, printed page 48 (PDF page 16): for V1, V2, MT, DM and DA, the surface area of the visual area, the average dendritic field area, the share of the area sampled by one neurone, the sampling ratio, the average receptive-field area at 2.5° eccentricity and its ratio to V1.

## Files
| file | role |
|---|---|
| `Elston_etal_1999_TABLE6_snapshot.csv` | frozen snapshot (written by the snapshot script) |
| `Elston_etal_1999_TABLE6_snapshot.R` | reads the PDF word layer and writes only the snapshot (frozen-file guard) |
| `Elston_etal_1999_TABLE6.R` | item reader: snapshot → analysis CSV + public TSV; holds `table_checks` |
| `Elston_etal_1999_TABLE6.csv` | analysis CSV |
| `reference_tables/Elston_etal_1999_TABLE6_definitions.csv` | data dictionary (10-column schema) |
- Public TSV: `__Public/comparative-data/10.1002%2F(SICI)1096-9861(19991206)415%3A1%3C33%3A%3AAID-CNE3%3E3.0.CO;2-M_TABLE6.tsv`

## How the snapshot was made (the reader)
`Elston_etal_1999_TABLE6_snapshot.R` reads the PDF's word layer (`pdftools::pdf_data`, HOWTO method 3). The PDF is the publisher's (Wiley) scan with a text layer. No table value is typed in the script; the caption, column headings and footnote are typed literals checked against the page text. Printed superscripts are separate, smaller words in the layer; the script re-attaches each to the number it touches and writes it as a Unicode superscript. An AI assistant compared every cell with a 150–200 dpi render of PDF page 16 on 2026-12-03: all 35 cells agree. **This matters here:** the plain text layer runs the footnote numbers into the values (V1 surface area reads “2042”, i.e. 204²), and only the word boxes separate them.

## What the item reader does
Splits surface and receptive-field areas from their footnote numbers (`*_ref_key`: 2 Fritsches & Rosa 1996, 3 Rosa et al. 1997, 4 Rosa & Elston 1998, 5 Rosa & Schmid 1995), converts the dendritic field area (×10³ µm²) to µm², and keeps the other columns as printed. 5 rows.

## Table checks
Three relations per row: sampled share = dendritic field area / surface area; sampling ratio = share / V1 share; RF ratio = RF area / V1 RF area (tolerances from the printed rounding). 15 pass, 0 mismatch, 0 not evaluable (Python parity run 2026-12-03; R execution pending).
The first check passes only when the printed numbers are read as the sampled **fraction** × 10⁴ (V1: 0.0306 mm² / 204 mm² = 1.5 × 10⁻⁴). The heading says “×10⁻⁴ %”, which would be 100 times smaller. The column is kept as printed under the name `area_sampled_x1e-4_as_printed`, with this note in the definitions.

Cross-item check in `internal_checks/Elston_etal_1999_TABLE6_internal_check.R` (writes `Elston_etal_1999_TABLE6_internal_check.csv`): each row's average dendritic field area against the unweighted mean of TABLE 1's case means for that area (× 10⁴ → × 10³ µm²), read from both snapshots; tolerance half a unit of this table's last digit plus half a unit of TABLE 1's. 5 pass, 0 mismatch (R run 2026-12-05; outputs byte-identical to the Python mirror). V2 (TABLE 1 average 51.35) and DM (60.05) lie half a unit below the printed 51.4 and 60.1, within tolerance.

## Source issues kept as printed (owner review)
- V2 average dendritic field area 51.4 here vs “51.1 × 10³” in the Results text (TABLE 1 V2 cases average 5.135 × 10⁴). Cross-item checks `dendritic_field_V2_vs_TABLE6` (`internal_checks/Elston_etal_1999_ResultsText_internal_check.R`; mismatch) and `avg_dendritic_field_V2_vs_TABLE1` (Table checks; pass).
- Elston & Manger (2014) cite this paper for a marmoset V1 area of 341 mm²; this table prints 204 mm² (from Fritsches & Rosa 1996).

## Data role
**Both.** Dendritic field areas are this study's (TABLE 1 areas averaged across cases: V1 30.6, MT 62.4, DM 60.1, DA 71.9 match; cross-item check under Table checks). Surface areas and receptive-field areas are compiled from the four cited mapping studies (secondary); the derived columns combine the two.

## Species
The paper names the animal only as the marmoset (monkey); its own text prints no binomial. `species_as_published` = `marmoset monkey`. The same laboratory's marmoset papers cited here name *Callithrix jacchus* (Fritsches & Rosa 1996; Rosa & Elston 1998, in the reference list). The accepted name is proposed in `reference_tables/Elston_etal_1999_species_key_proposed.csv` for the owner to adopt; no central key was changed.

## Not built from this paper
- **TABLE 2 and TABLE 3** (pp.39–40) are ANOVA and post-hoc test results (sums of squares, F, P, N.S.), not trait measurements. Not built; they can be added as items if wanted.
- **Figures 5–12** (histograms, Sholl curves, spine-density curves, somal histograms) and **Figure 14** (spine totals, marmoset vs macaque): not digitised. Their summary values are in TABLES 1, 4, 5 and the Results text item.
- Discussion values for the macaque (750, 1,170 and 2,077 spines; Elston & Rosa 1997, 1998a) are secondary and were not extracted.

## Build record
Built 2026-12-03 by Microsoft Copilot (AI assistant). **R NOT RUN**: no R was available in that session, so the snapshot and the analysis CSV/public TSV were written by a Python parity of the R scripts (same rules, same output format). Run the snapshot script (it should report `unchanged (frozen)`) and then the item script from a clean R session to confirm. An AI check is not the human visual check: `Human visual check of snapshot` stays pending.
