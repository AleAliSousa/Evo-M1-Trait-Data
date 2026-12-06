# Elston_etal_1999_ResultsText

Elston, G. N., Tweedale, R., & Rosa, M. G. P. (1999). Cellular heterogeneity in cerebral cortex: a study of the morphology of pyramidal neurones in visual areas of the marmoset monkey. *The Journal of Comparative Neurology*, 415(1), 33–51. https://doi.org/10.1002/(SICI)1096-9861(19991206)415:1<33::AID-CNE3>3.0.CO;2-M (PMID 10540356)

**Source location.** Values stated in the text that no table prints: Materials and Methods p.34 (animals), Results pp.38–41 (neurones injected and included, V1/V2 dendritic field area with its ±, peak Sholl intersections, peak spine densities and their distance from the soma, total spines on the “average” neurone per area, and the printed fold differences).

## Files
| file | role |
|---|---|
| `Elston_etal_1999_ResultsText_snapshot.csv` | frozen snapshot (constructed by hand transcription; no snapshot script) |
| `Elston_etal_1999_ResultsText.R` | item reader: snapshot → analysis CSV + public TSV; holds `table_checks` |
| `Elston_etal_1999_ResultsText.csv` | analysis CSV |
| `reference_tables/Elston_etal_1999_ResultsText_definitions.csv` | data dictionary (10-column schema) |
- Public TSV: `__Public/comparative-data/10.1002%2F(SICI)1096-9861(19991206)415%3A1%3C33%3A%3AAID-CNE3%3E3.0.CO;2-M_ResultsText.tsv`

## How the snapshot was made (the reader)
Constructed text snapshot: 31 records (X01–X31), one per printed value, with section, page, area (and case where the sentence names one), measure, statistic, qualifier (“approximately”), value, unit, uncertainty, distance from the soma and the source sentence. Hand transcription by an AI assistant on 2026-12-03; every value was then located programmatically in the PDF text layer (all 31 found; the layer prints ± as ⫾ and × as ⫻, restored in the sentences).

## What the item reader does
Converts thousands separators, “Four”, ranges (20–28 months; 320–345 g → `value_low`/`value_high`) and the × 10³ scale; peak branching is in Sholl intersections; spine density in spines per 10 µm (stated in the Methods where the sentence omits it). The ± type is not stated for any of these values (`uncertainty_type` = “not stated”); V1's ± 1.0 × 10³ equals TABLE 1's SEM (cross-item check under Table checks). 31 rows × 23 columns.

## Table checks
The printed fold differences are recomputed from the printed spine totals (tolerance 0.05). 2 pass, 1 mismatch, 0 not evaluable (Python parity run 2026-12-03; R execution pending).
- **spine_ratio_PP_V1** — X24: printed fold difference vs PP total (1806) / V1 total (699): printed 2.5, recomputed 2.584 (difference +0.08369; tolerance 0.05). Kept as printed.
The “2.5-fold” V1–PP difference is 1,806/699 = 2.58 (would round to 2.6).

Cross-item check in `internal_checks/Elston_etal_1999_ResultsText_internal_check.R` (writes `Elston_etal_1999_ResultsText_internal_check.csv`): the text values that TABLE 1, TABLE 5 and TABLE 6 also print, read from their snapshots — “441 neurones” against the sum of n in TABLE 5 and in TABLE 1, and the V1 and V2 dendritic field areas (mean and ±) against TABLE 1, case CJ715 (mean, SEM), and TABLE 6 (tolerance: half a unit of each value's last printed digit; counts exact). Two further rows compare constants typed in the script from the Results text (p.41, “Somal areas”: V1 somata 111.9 ± 3.5 µm² — not a snapshot record) against TABLE 5, case CJ715, V1: mean and SEM, both pass. 8 pass, 2 mismatch (R run 2026-12-05; the original eight rows byte-identical to the Python mirror; the two typed-constant rows added the same day, decision (i)).
- **included_vs_TABLE1_n_sum** — “441 neurones” vs TABLE 1 n sum 440 (difference −1; tolerance 0): TABLE 1 prints n = 22 for DM, case CJ715, TABLE 5 n = 23. Kept as printed.
- **dendritic_field_V2_vs_TABLE6** — V2 51.1 × 10³ vs TABLE 6 51.4 × 10³ µm² (difference +0.3; tolerance 0.1). Kept as printed.
The text's V2 values match TABLE 1's case CJ715 V2 row (5.10 ± 0.21 × 10⁴): ± equal, mean 51.1 vs 51.0 (one unit of the last digit, at the tolerance limit); TABLE 6 averages the two V2 cases.

## Source issues kept as printed (owner review)
- Results “441 neurones satisfied the above criteria”: TABLE 5 rows sum to 441, TABLE 1 rows to 440 (DM CJ715 n = 22 vs 23). Cross-item checks `included_vs_TABLE5_n_sum` and `included_vs_TABLE1_n_sum` (Table checks).
- V2 dendritic field area 51.1 × 10³ here vs 51.4 in TABLE 6. Cross-item check `dendritic_field_V2_vs_TABLE6` (Table checks).
- The V2 peak spine density sentence prints “6.8 ± 0.6/10 µm”; the same value and ± are printed for DM.

## Data role
**Primary.**

## Species
The paper names the animal only as the marmoset (monkey); its own text prints no binomial. `species_as_published` = `marmoset monkey`. The same laboratory's marmoset papers cited here name *Callithrix jacchus* (Fritsches & Rosa 1996; Rosa & Elston 1998, in the reference list). The accepted name is proposed in `reference_tables/Elston_etal_1999_species_key_proposed.csv` for the owner to adopt; no central key was changed.

## Not built from this paper
- **TABLE 2 and TABLE 3** (pp.39–40) are ANOVA and post-hoc test results (sums of squares, F, P, N.S.), not trait measurements. Not built; they can be added as items if wanted.
- **Figures 5–12** (histograms, Sholl curves, spine-density curves, somal histograms) and **Figure 14** (spine totals, marmoset vs macaque): not digitised. Their summary values are in TABLES 1, 4, 5 and the Results text item.
- Discussion values for the macaque (750, 1,170 and 2,077 spines; Elston & Rosa 1997, 1998a) are secondary and were not extracted.

## Build record
Built 2026-12-03 by Microsoft Copilot (AI assistant). **R NOT RUN**: no R was available in that session, so the snapshot and the analysis CSV/public TSV were written by a Python parity of the R scripts (same rules, same output format). Run the snapshot script (it should report `unchanged (frozen)`) and then the item script from a clean R session to confirm. An AI check is not the human visual check: `Human visual check of snapshot` stays pending.
