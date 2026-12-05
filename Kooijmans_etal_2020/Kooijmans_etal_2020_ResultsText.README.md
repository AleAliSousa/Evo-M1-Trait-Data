# Kooijmans_etal_2020_ResultsText

Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. *Cerebral Cortex Communications*, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0; PMC8152890)

**Source location.** Values stated in the text; the paper has no tables. Materials and Methods (animals, sections, depth bins), Results (cells counted per animal; percentages of PV+, CB+ and CR+ cells, single-labelled and coexpressing classes; layer I share; PV–CB depth correlation; soma diameters) and Discussion (the authors' size and prevalence comparisons). Read from the PMC full text (HTML) on 2026-12-04. The journal PDF is not in the folder yet, so no page numbers.

## Files
| file | role |
|---|---|
| `Kooijmans_etal_2020_ResultsText_snapshot.csv` | frozen snapshot (constructed by hand transcription; no snapshot script) |
| `Kooijmans_etal_2020_ResultsText.R` | item reader: snapshot → analysis CSV, table checks (printed, not written), public TSV |
| `Kooijmans_etal_2020_ResultsText.csv` | analysis CSV (62 rows × 32 columns) |
| `reference_tables/Kooijmans_etal_2020_ResultsText_definitions.csv` | data dictionary (10-column schema) |
| `internal_checks/Kooijmans_etal_2020_ResultsText_internal_check.R` / `.csv` | the text checked against Figures 3–7 (cross-item check) |
| `reference_tables/Kooijmans_etal_2020_species_key_proposed.csv` | proposed species-key rows (8) |

- Public TSV: `__Public/comparative-data/10.1093%2Ftexcom%2Ftgaa068_ResultsText.tsv`

## How the snapshot was made
Constructed text snapshot: 73 records (X01–X73), one per printed value, with the section, the species, specimen, cell-class and layer words, a measure name, the statistic wording, qualifier, value, unit, ± or CI, n, the record's use and the source sentence. Hand transcription by an AI assistant on 2026-12-04. Every sentence was then matched programmatically to the PMC text (whitespace normalised; the HTML rendering puts spaces around italics, e.g. "F (1, 1866)", "P s"). Where a sentence leaves the species or class to the sentence before it, the label comes from that context: X34–X35 (mouse), X39–X40 (macaque), and the correlation rows X51–X55 (classes and layers from the preceding sentence).

## What the item reader does
Parses the numbers (minus printed as U+2212; word values "a single" = 1, "twice" = 2, "doubling" = 2), maps the species words to a scope and binomial, normalises cell classes, units and qualifiers, keeps "<3%" as an upper bound (`value_high`), adds each species' cell count as the denominator of its percentages, and leaves out the 11 check-only records (ANOVA and t-test degrees of freedom and statistics, the design count 320). Output: 62 rows (41 data, 13 design, 8 comparison) × 32 columns.

## Table checks
The reader keeps the results in a top-level `table_checks` data frame (check_id, basis, observed, printed, difference, tolerance, status, note); mismatches are warned; nothing is written to a file (the former `reference_tables/Kooijmans_etal_2020_ResultsText_checks.csv` is superseded and should be deleted). 46 checks: **42 pass, 3 mismatch, 1 not evaluable** (Python parity run 2026-12-04, re-run 2026-12-05 after the rename; R execution pending). Tolerance: half a unit of the last printed digit of every value used, propagated for ratios.

Cross-item check in `internal_checks/` (2026-12-05, Python mirror; R run 2026-12-05, outputs byte-identical): every text value or claim that cites Figures 3–7, compared with the figure snapshots: **78 checks, 71 pass, 5 mismatch, 2 not evaluable**. Mismatches: PV+ mouse 45% (slices give 46.4%), CB+ mouse 33% (33.8%), PV+ macaque 49% (50.0%), layer I "<3%" in mouse (Fig 4 gives 4.2%), and macaque CR "decreases with laminar depth" (Fig 5: IV 0.102 < V 0.149 < VI 0.171). See `SUMMARY.md` and the item READMEs of the figures.

What reproduces:
- Animal counts sum to the species totals (388 + 382 = 770; 1526 + 1701 = 3227). Sections: 4 per animal, 16 in all, 8 per species.
- Single-label classes sum to the printed single-CBP share (mouse 90 vs 89.7; macaque 97 vs 97.1). Coexpressing classes sum to 10.3 and 2.9. Single + coexpressing = 100 in both species.
- Five of six any-positive percentages equal their single + coexpressing classes. The marker sums exceed 100 (mouse 108, macaque 102), as the text says.
- ANOVA error df match the design: 210 (16 sections × 5 layers × 3 CBPs − 30), 105 per species, 3794 for size (3824 − 30). The design count 320 = 2 × 2 × 4 × 5 × 4.
- The size analysis is the single-labelled cells. Its total (3824 = 690 + 3134) equals the cells counted minus the coexpressing cells (3824.1). Its per-CBP N (error df + 10: 1876, 1124, 824) match the PV-only, CB-only and CR-only shares (1872, 1121, 830).
- The printed folds recompute: CB+CR 5.8/1.1 = 5.3 and CB+PV 3.7/0.7 = 5.3 ("5 times less"); CR+PV 1.2/0.63 = 1.9 ("twice"). The single triple-labelled neuron is 1/3227 = 0.03%. 20 vs 10 depth bins = "approximate doubling".
- The correlation t values recompute: mouse t(7) 1.07 vs 1.1; macaque t(7) −6.18 vs −6.1 from its CI; t(14) −2.77 vs −2.78. This supports reading "0.2 ± 0.53" as the mouse mean ± SD.
- Pooled soma diameters lie between the species means. The Discussion's "approximately 5% larger" (PV), "14% higher" and "21% higher" recompute.

Mismatches (kept as printed):
- **any_PV_mouse.** PV only + CB+PV + CR+PV + CB+CR+PV = 46.5%, against "45%" printed (tolerance 1.1).
- **size_n_mouse.** 89.7% of 770 = 691 single-labelled mouse cells; the size analysis has 690 (one cell fewer).
- **disc_CB_size.** "17% smaller" (Discussion), but 13.1 vs 15.3 µm is 14.4% smaller. 17% is the mouse relative to the macaque (16.8%).

Not evaluable:
- **abundance_78.** "an increase of 78% in the abundance of inhibitory neurons … even if we take the increased depth of the macaque cortex into account". The cortical depths are not printed. With the bin counts (20 vs 10 bins of ~100 µm), cells per bin give +110%; +78% would need a depth ratio of about 2.35.

## Source issues kept as printed (owner review)
- The mouse PV+ (any) percentage (45%) is 1.5 points below its classes (46.5%).
- The Discussion's prevalence comparisons use the single-labelled percentages. PV only is 48 vs 42 (+14%) and CB only is 29 vs 24 (+21%). With any-positive percentages, PV is 8.9% higher and CB is lower in the macaque (31% vs 33%).
- "17% smaller" CB somata (see Checks).
- The text never says which cells enter the size analysis; the counts imply single-labelled cells only. So the size rows' PV-IR, CB-IR and CR-IR are presumably PV only, CB only and CR only (flagged as inferred).
- The particle size filter differs between sources: Methods "50 to 500 pixels", Figure 2 legend "100–500 pixels".
- The PMC text prints "(F (2, 210 = 36, P < 0.001)" with a parenthesis missing (kept in the sentence).

## Data role
**Primary.** These are the authors' own counts and measurements: 2 adult male C57BL/6 mice and 2 adult male rhesus macaques, 4 sections each, V1. Values cited from other studies in the Introduction and Discussion were not extracted.

## Species
*Macaca mulatta* is printed in the Methods ("macaque monkey (Macaca mulatta)"). The mice are "adult male mice (C57BL/6)", a laboratory strain of the house mouse. No binomial is printed for them, so *Mus musculus* is assigned. Key rows for the printed labels are proposed in `reference_tables/Kooijmans_etal_2020_species_key_proposed.csv`; no central key was changed.

## Not built from this paper
- **Figures 3–7** are now separate items (`Kooijmans_etal_2020_Figure3` … `Figure7`, built 2026-12-05 from the journal PDF). Not read from them: Figure 6 coexpression lines, SEM bands and panel C; Figure 7 violin widths (see their READMEs).
- The ANOVA F values are trait tests, not traits. Only their degrees of freedom are kept, as check-only records.

## Build record
Built 2026-12-04 by Microsoft Copilot (AI assistant). Edited 2026-12-05: `checks` renamed `table_checks` (column `expected` → `printed`), warned, no longer written to `reference_tables/`; definitions converted to the 10-column schema with a `Method:observation_level` row. CSV and public TSV unchanged (byte-identical Python parity output).
- **R run 2026-12-05.** No R was available in that session, so the analysis CSV and public TSV (and, until 2026-12-05, the checks file) were written by a Python parity of the R script (same rules, same output format). Run the item script from a clean R session to confirm.
- An AI check is not the human visual check: `Human visual check of snapshot` stays pending.
