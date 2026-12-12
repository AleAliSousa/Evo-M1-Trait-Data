# Kooijmans et al. (2020)

Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. *Cerebral Cortex Communications*, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0; PMC8152890)

**Sources:** the PMC full text (HTML, read 4 Dec 2026) for the text item; the journal PDF `Kooijmans-2020-A Quantitative Comparison of In.pdf` (held in the private source repository: `Kooijmans_etal_2020/Kooijmans-2020-A Quantitative Comparison of In.pdf`, added 5 Dec 2026; 14 pages, printed page = PDF page) for the figure items, digitised from the native embedded bitmaps.

## Items (part of primary-data candidate C06)
| Item | Source | Rows × cols | Content |
|---|---|---|---|
| `Kooijmans_etal_2020_ResultsText` | Methods, Results and Discussion text | 62 × 32 | Mouse (2 C57BL/6) and rhesus macaque (2) V1: cells counted per animal; percentages of PV+, CB+, CR+ and of the single-labelled and coexpressing classes; layer I share; PV–CB depth correlation; soma diameters; the authors' comparisons; design counts |
| `Kooijmans_etal_2020_Figure3` | Figure 3, p. 6 (donuts) | 42 × 26 | Class composition (7 classes) of all counted cells per species and per animal, read from the slice angles; printed % labels kept |
| `Kooijmans_etal_2020_Figure4` | Figure 4, p. 6 (bars ± SEM) | 70 × 29 | Fraction of all cells per class and layer (I–VI), species means across sections with SEM endpoints |
| `Kooijmans_etal_2020_Figure5` | Figure 5, p. 7 (100% stacks) | 210 × 29 | Class composition within each layer, per species and per animal |
| `Kooijmans_etal_2020_Figure6` | Figure 6 A–B, p. 8 (lines) | 288 × 27 | PV, CB and CR depth profiles (mouse 11, macaque 21 vertices), per species and per animal |
| `Kooijmans_etal_2020_Figure7` | Figure 7, p. 10 (violins) | 39 × 25 | Mean soma diameter (µm) per CBP, species and layer, with the drawn violin extents |

All six items are **R run 2026-12-05** (outputs byte-identical to the Python mirrors). Figure items built 2026-12-05 by Microsoft Copilot (AI assistant): snapshot script + frozen constructed snapshot + reader + replot script per item, reference tables (source bitmap, pixel points, axis calibration, review overlay, provenance, 10-column definitions) in `reference_tables/`. Each item README gives the method, calibration, reading precision, omissions and table checks.

Table checks (in each reader; printed, not written): ResultsText 42 pass / 3 mismatch / 1 not evaluable; Figure3 35 / 1 / 2; Figure4 43 / 0 / 12; Figure5 69 / 0 / 31; Figure6 57 / 7 / 32; Figure7 47 / 0 / 1.

## Internal checks (`internal_checks/`)
| Script → CSV | Compares | Result (Python mirror) |
|---|---|---|
| `Kooijmans_etal_2020_ResultsText_internal_check.R` | every text value or claim citing Figs 3–7 with the figure snapshots (numeric and ordinal) | 78: 71 pass, 5 mismatch, 2 not evaluable |
| `Kooijmans_etal_2020_Figure4_internal_check.R` | Fig 4 class totals vs Fig 3 slices; Fig 5 layer composition vs Fig 4 ratios | 84: 57 pass, 7 mismatch, 20 not evaluable |

Mismatches (values kept as printed and as read): text PV+ mouse 45% (Fig 3 slices 46.4%), CB+ mouse 33% (33.8%), PV+ macaque 49% (50.0%); layer I "<3%" in mouse (Fig 4: 4.2%); macaque CR % "decreases with laminar depth" (Fig 5: IV < V < VI). Between figures: Fig 4 mouse CR and CB+CR totals vs Fig 3 (24.4 vs 23.7%; 4.9 vs 5.9%), five mouse II/III–IV compositions of Fig 5 vs Fig 4 ratios, and the Fig 6 macaque CB species profile vs the mean of its two animals (in the Figure6 table checks). Details in `SUMMARY.md`.

## Not built
- **Figure 6:** coexpression lines (faint, overlapping, near zero), SEM bands (translucent, overlapping) and panel C (enlarged repeat of II/III–IV). **Figure 7:** violin widths. **Figure 3:** CB+CR+PV slices that are not visible (Mouse 1, Macaque, Monkey A, Monkey R) stay empty with their detection limit.
- **Figures 1–2:** images and method illustrations, no data. **Statistics:** ANOVA and t-test results; their degrees of freedom are used in the text item's checks.

## Open checks
- [ ] Human visual check of each snapshot against the PDF: `Kooijmans_etal_2020_ResultsText_snapshot.csv` and `Kooijmans_etal_2020_Figure3_snapshot.csv` … `Figure7_snapshot.csv` (use the `reference_tables/*_digitization_review.png` overlays). Page numbers for the text item can now be added from the PDF.
- [ ] Run from a clean R session, in this order: the five `*_snapshot.R` (each must report "Frozen snapshot reproduced identically"), the six item readers (`Kooijmans_etal_2020_ResultsText.R`, `Kooijmans_etal_2020_Figure3.R` … `Figure7.R`), the five `*_replot.R` (inspect the PNGs against the source), then `internal_checks/Kooijmans_etal_2020_ResultsText_internal_check.R` and `internal_checks/Kooijmans_etal_2020_Figure4_internal_check.R` (their CSVs must be reproduced byte for byte); then `_tools/file_list.R`.
- [x] Registry: the six items are in `__ReadMe.xlsx` (Sheet1 rows 1399–1404, added 5 Dec 2026; Item encoded `10.1093%2Ftexcom%2Ftgaa068_ResultsText`, `_Figure3` … `_Figure7`). The same rows are in `Kooijmans_etal_2020_registry_rows.csv` (UTF-8 with BOM).
- [ ] Delete the superseded `reference_tables/Kooijmans_etal_2020_ResultsText_checks.csv` (the reader no longer writes it).
- [ ] Add the five figure items to `____TODO/figure_snapshot_audit_ledger.csv` and `_keys/figure_matrix_layout.json` (owner tooling; not edited here), then `python3 ____TODO/verify_figure_matrix_format.py`.
- [ ] Adopt the 8 proposed species-key rows (`reference_tables/Kooijmans_etal_2020_species_key_proposed.csv`) if wanted.
- [ ] Decide on these points:
  - The size rows are presumably single-labelled cells (inferred from the counts).
  - The "17% smaller" CB somata are 14.4% smaller (17% is mouse relative to macaque).
  - The mouse PV+ value: 45% printed vs 46.5% from its own classes.
  - The text's any-positive percentages (PV+ 45%, CB+ 33% mouse; PV+ 49% macaque) are 0.8–1.4 points below the Figure 3 classes; the single-labelled percentages and the coexpressing classes agree with the figure.
  - Monkey A PV: printed label 47%, slice 46.3%.
  - Layer I "<3%" holds for the macaque (3.1%, within tolerance) but not for the mouse (4.2%).
  - Figure 6 macaque CB: the species profile is not the mean of the two animal profiles (others are).
  - Macaque CR: the text says the CR share decreases with laminar depth; Figure 5 has it lowest in IV (IV < V < VI). It holds for the mouse.
  - These are 2-D counts on 4 sections per animal, not stereology: if served with histology cell counts, they need a row in `_keys/cell_count_methods/source_methods.csv`.
