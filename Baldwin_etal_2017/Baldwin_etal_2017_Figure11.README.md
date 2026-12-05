# Baldwin_etal_2017_Figure11

Baldwin, M. K. L., Cooke, D. F., & Krubitzer, L. (2017). Intracortical microstimulation maps of motor, somatosensory, and posterior parietal cortex in tree shrews (*Tupaia belangeri*) reveal complex movement representations. *Cerebral Cortex*, 27(2), 1439–1456. DOI: [10.1093/cercor/bhv329](https://doi.org/10.1093/cercor/bhv329).

**Item full original title:** Figure 11. LT-ICMS maps of Case 14–39 (A) and Case 14–124 (B) with corresponding threshold maps in which larger black circles indicate sites where movements could be evoked with smaller currents (14–39: C), (14–124: D).

**Full legend (PDF text layer, p. 11):** Figure 11. LT-ICMS maps of Case 14–39 (A) and Case 14–124 (B) with corresponding threshold maps in which larger black circles indicate sites where movements could be evoked with smaller currents (14–39: C), (14–124: D). Other conventions as in previous figures.

## What this item is
Fig. 11A–D, PDF p. 11: one snapshot row per site per panel (50 + 36 sites, each in a movement and a threshold panel = 172 rows). Panels: A (case 14–39, LT movement map), B (case 14–124, LT movement map), C (14–39 threshold map), D (14–124 threshold map). Each site is a white dot (movement evoked), a grey X (no movement), or — in threshold maps — a black circle whose size codes the current threshold (larger = lower). Built 2026-12-03 for primary-data candidate I01 (site-level ICMS maps; the paper publishes no site-level numeric file). The case-level counts are already held as `Baldwin_etal_2017_Table2` and `_Table3`; this item does **not** turn Table 4 area means into site thresholds.

## Files
| File | Role |
|---|---|
| `Baldwin_etal_2017_Figure11_snapshot.csv` | Frozen digitisation: 172 rows (site × panel), 52 columns; coordinates, marker, tile colours (stripe order), B/R, ratio/threshold class, how found, note |
| `Baldwin_etal_2017_Figure11.R` | Reader: snapshot → `Baldwin_etal_2017_Figure11.csv` (long: one row per site × panel × movement category; 218 rows × 52 cols) + public TSV `10.1093%2Fcercor%2Fbhv329_Figure11.tsv`; panel-vs-panel count checks in `table_checks` |
| `Baldwin_etal_2017_Figure11.csv` | Analysis CSV (Python parity output) |
| `../tsv/10.1093_cercor_bhv329_Figure11.tsv` | Public TSV, saved locally under a safe name (no `%2F`); publish as `__Public/comparative-data/10.1093%2Fcercor%2Fbhv329_Figure11.tsv` |
| `Baldwin_etal_2017_Figure11_replot.R` / `_replot.png` | Visual check: every panel redrawn in mm from the analysis CSV (pie glyph = striped tile, X = no movement, black discs at digitised diameter) |
| `reference_tables/Baldwin_etal_2017_Figure11_calibration.csv` | Scale-bar calibration (px per 2 mm), panel registrations (affine, residuals), threshold legend ladder diameters |
| `reference_tables/Baldwin_etal_2017_Figure11_definitions.csv` | Column definitions (analysis CSV, snapshot-only columns) |
| `reference_tables/Baldwin_etal_2017_Figure11_digitisation_check.png` | Source panels with every site outlined and numbered (panel_site_id), colour-coded by how found, for human sign-off |
| `internal_checks/Baldwin_etal_2017_Figure11_internal_check.R` | Cross-item check: figure counts vs Tables 2 and 3 (reads their snapshots) |
| `internal_checks/Baldwin_etal_2017_Figure11_internal_check.csv` | Its result, one row per check |
| `reference_tables/Baldwin_etal_2017_legend_colours.csv` | Legend swatch RGB per category, ratio class and threshold rung (all four figures), plus observed tile-colour variants and their mapping |
| `digitisation/` | Python digitisation pipeline that produced the snapshot (embedded-image extraction, template detection, registration, `manual_edits.csv`, `letters_manual.csv`, `thr_overrides.csv`) |
| `python_parity/` | Python parity of the R reader and replot (`parity_reader.py`, `parity_replot.py`) used because R is not installed |

## Method
- **Source form: raster.** PDF p. 11 holds the whole figure as one embedded JPEG (DCTDecode, ~175 ppi); pdfplumber finds no vector curves, so no exact shapes or colours can be read from the PDF. The image was extracted at native resolution with pypdfium2 (`digitisation/extract_native.py`, pixel-identical on re-extraction). All `x_px`/`y_px` are native embedded-image pixels (origin top-left, y down); the 300-ppi page renders are upsampled and were not used for measurement.
- **Site detection (hybrid trace).** White dots and grey Xs were found by normalised template matching with contrast tests. Panels of the same case are pure translations of one another (affine registration on matched sites; residuals in the calibration table), so every mark found in one panel but missing in another was inspected at 8–16× zoom. Additional searches covered white fragments beside lines, grey arm tips under lines, coloured tiles nearest to an X, and unexplained black blobs in threshold maps. **10 sites were added by hand** (letters' counters, dots or Xs touching or hidden by area-border lines and labels, dots on striped tiles, sites on white tiles); each has `how_found = manual_added` and a reason in `note`. 1 site was set by eye (`manual_adjusted`). Edits are listed in `digitisation/manual_edits.csv`.
- **Shared site key.** Each site position, mapped into the case's reference panel, receives `site_key` (case_Snn); panels of one case match one-to-one within 4.5 px, so 50- vs 500-ms responses, ratio classes and threshold circles can be joined per site.
- **Tile colours.** Pixels within 13 px of the site, nearer to it than to any other site (a Voronoi-like tile), excluding black lines and the white dot, were assigned to the nearest colour among the Fig. 6B legend swatches and explicitly mapped tile-colour variants (`legend_colours.csv`). Categories with ≥ 8% of the pixels are recorded, in stripe order (first appearance top to bottom through the site); `striped` = the vertical profile alternates between categories. Median RGB and its distance to the legend swatch are kept per category; off-legend colours are flagged `unclear` instead of being guessed.
- **B and R letters** were identified by eye at zoom (`digitisation/letters_manual.csv`, 17 letters in this figure) and assigned to the nearest movement site (all assignments unambiguous: nearest site ≤ 22 px away, second-nearest at least 2× further).
- **Threshold circles.** At each registered movement site, the circle diameter was measured by an anchored 72-ray fit (radius + centre offset, robust to overlapping neighbours) with the edge at grey level 128. The same method measured all 20 circles of the figure's own legend ladder (`calibration.csv`). Each site gets the nearest labelled reference (25, 100, 200, 300, 400, 500 µA) and an interval bounded by reference circles that are clearly (> 0.75 px) larger or smaller. Open circles ('did not measure') were detected with a ring template.
- **mm coordinates.** 2-mm bars printed in panels A and B (one per case); C and D are registered to A and B (scale factors within 0.3% of 1). Bars: reference panel A (case 14–39): 90.03 px = 2 mm (45.015 px/mm; 1 px = 22.2 µm); reference panel B (case 14–124): 87.3 px = 2 mm (43.648 px/mm; 1 px = 22.9 µm). Origin = top-left of the reference panel crop box.

## Sites per panel
| panel | role | case | train_ms | sites | white_dots | grey_X | threshold_circles | open_circles | unclear | striped | B | R | auto | manual_added | manual_adjusted |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| A | movement map | 14–39 | 500 | 50 | 38 | 12 | 0 | 0 | 0 | 22 | 8 | 2 | 45 | 5 | 0 |
| B | movement map | 14–124 | 500 | 36 | 26 | 10 | 0 | 0 | 0 | 10 | 5 | 2 | 34 | 2 | 0 |
| C | threshold map | 14–39 | 500 | 50 | 0 | 12 | 36 | 2 | 0 |  |  |  | 47 | 2 | 1 |
| D | threshold map | 14–124 | 500 | 36 | 0 | 10 | 24 | 2 | 0 |  |  |  | 35 | 1 | 0 |

## Table checks
Figure values are kept as seen; differences are reported, **never balanced**.

**In the reader** (`table_checks`, not written to a file): 8 checks: 4 pass, 0 mismatch, 4 not evaluable (Python parity, 3 Dec 2026; R execution pending). Panel-vs-panel counts inside the figure, tolerance 0; the threshold-panel tallies have nothing printed to compare, so they are `not_evaluable`.

| panel | check | figure_value | compared with | value | difference | result |
|---|---|---|---|---|---|---|
| C | circles (filled + open) vs movement dots in panel | 38 | movement dots in panel A | 38 | 0 | pass |
| C | grey X vs grey X in movement panel | 12 | panel A | 12 | 0 | pass |
| D | circles (filled + open) vs movement dots in panel | 26 | movement dots in panel B | 26 | 0 | pass |
| D | grey X vs grey X in movement panel | 10 | panel B | 10 | 0 | pass |

Threshold-panel tallies (no table equivalent; reported only, `not_evaluable`):

| panel | check | n |
|---|---|---|
| C | filled black threshold circles | 36 |
| C | open 'did not measure' circles | 2 |
| D | filled black threshold circles | 24 |
| D | open 'did not measure' circles | 2 |

**Cross-item check in `internal_checks/Baldwin_etal_2017_Figure11_internal_check.R` (writes `Baldwin_etal_2017_Figure11_internal_check.csv`):** 23 checks: 20 pass, 3 mismatch. Figure counts against Tables 2 and 3, read from their snapshots `Baldwin_etal_2017_Table2_snapshot.csv` and `Baldwin_etal_2017_Table3_snapshot.csv` (tolerance 0).

| panel | check | figure_value | table_value | difference | result | table_source |
|---|---|---|---|---|---|---|
| A | white movement dots | 38 | 38 | 0 | pass | Table 2 printed responsive total, 14–39 500 ms |
| A | movement sites incl. coloured tiles without a visible dot | 38 | 38 | 0 | pass | Table 2 printed responsive total |
| A | grey X (no movement), incl. unclear probable X | 12 | 12 | 0 | pass | Table 2 area-cell sums: tested - responsive |
| A | all sites (tested) | 50 | 50 | 0 | pass | Table 2 printed row total (tested) |
| A | all sites (tested) | 50 | 50 | 0 | pass | Table 3 total sites tested |
| A | movement sites incl. tiles without dot | 38 | 38 | 0 | pass | Table 3 sites with movements (LT) |
| A | striped (multi-movement) tiles | 22 | 22 | 0 | pass | Table 3 total complex movements |
| A | striped tiles with >= 2 forelimb joints (multijoint) | 15 | 15 | 0 | pass | Table 3 multijoint |
| A | striped tiles with >= 2 body parts (forelimb = 1 part) | 13 | 14 | -1 | **mismatch** | Table 3 multibody-part |
| A | striped tiles both multijoint and multibody-part | 6 | 6 | 0 | pass | Table 3 multibody-part + multijoint |
| B | white movement dots | 26 | 25 | 1 | **mismatch** | Table 2 printed responsive total, 14–124 500 ms |
| B | movement sites incl. coloured tiles without a visible dot | 26 | 25 | 1 | **mismatch** | Table 2 printed responsive total |
| B | movement sites incl. coloured tiles without a visible dot | 26 | 26 | 0 | pass | Table 2 sum of six area cells (responsive) |
| B | grey X (no movement), incl. unclear probable X | 10 | 10 | 0 | pass | Table 2 area-cell sums: tested - responsive |
| B | all sites (tested) | 36 | 36 | 0 | pass | Table 2 printed row total (tested) |
| B | all sites (tested) | 36 | 36 | 0 | pass | Table 3 total sites tested |
| B | movement sites incl. tiles without dot | 26 | 26 | 0 | pass | Table 3 sites with movements (LT) |
| B | striped (multi-movement) tiles | 10 | 10 | 0 | pass | Table 3 total complex movements |
| B | striped tiles with >= 2 forelimb joints (multijoint) | 7 | 7 | 0 | pass | Table 3 multijoint |
| B | striped tiles with >= 2 body parts (forelimb = 1 part) | 4 | 4 | 0 | pass | Table 3 multibody-part |
| B | striped tiles both multijoint and multibody-part | 1 | 1 | 0 | pass | Table 3 multibody-part + multijoint |
| C | circles (filled + open) vs Table 3 movement sites | 38 | 38 | 0 | pass | Table 3 sites with movements (LT) |
| D | circles (filled + open) vs Table 3 movement sites | 26 | 26 | 0 | pass | Table 3 sites with movements (LT) |

- 14–124 responsive count: 11B shows 26 dots; Table 2 prints 25 for the row total but its six area cells sum to 26, and Table 3 gives 26. The figure agrees with the area cells and Table 3.
- Table 3 multibody-part (14–39): 13 striped tiles meet the figure-side multibody rule vs 14 in Table 3 (all other complexity counts match). The rule (≥ 2 body parts, the forelimb joints counting as one part) is a reading of the table's categories, not the authors' definition.
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

Threshold intervals assigned (filled circles, both cases):

| interval (µA) | n_circles |
|---|---|
| ≤ 100 | 8 |
| 100–200 | 14 |
| 200–300 | 4 |
| 200–400 | 1 |
| 25–100 | 18 |
| 25–200 | 6 |
| 300–400 | 2 |
| 300–500 | 1 |
| ≥ 400 | 6 |

## Limitations
- **14–124 responsive count**: 11B shows 26 dots; Table 2 prints 25 for the row total but its six area cells sum to 26, and Table 3 gives 26. The figure agrees with the area cells and Table 3.
- **Table 3 multibody-part (14–39)**: 13 striped tiles meet the figure-side multibody rule vs 14 in Table 3 (all other complexity counts match). The rule (≥ 2 body parts, the forelimb joints counting as one part) is a reading of the table's categories, not the authors' definition.
- **Fig. 11 inset legend** uses 'Trunk' (red-orange), a teal Tongue (9,114,125) and a lighter 'Vibrissae' (127,81,161). Tiles were named from the Fig. 6B master legend; inset names are kept in `category_inset_legend_name`. Dark blue-purple tiles (11A_33, _36, _38, _40, _43) are mapped to Vibrissa and flagged `unclear` (see Fig. 6 item).
- **Threshold circles**: diameters come from an anchored 72-ray fit at the registered movement site, with the same method on the 20-circle legend. Only six legend circles carry printed values (25, 100, 200, 300, 400, 500 µA), so each site gets the nearest labelled reference and a conservative interval. **No exact µA value is assigned.** Six circles overlap a neighbour or a line (11C_05, _15, _35, _36, _42; 11D_34) and are flagged `unclear`.
- 11C_40 (site 14-39_S41) is an open 'did not measure' circle crossed by two border lines; the automatic ring test failed, so it was set by eye (`manual_adjusted`).
- JPEG compression (~175 ppi) blurs 2-px stripes and shifts colours (e.g. tile yellow sits ~35 RGB units from the Shoulder swatch, tile orange ~44 from Eye squint). Category shares and distances are evidence, not measurements.
- Stripe order is the drawing order in the tile, not an order of movements. Tile boundaries are not redrawn; area borders, labels and the medial-wall shading are not extracted.
- Positions are penetration-site marks on a flattened-cortex drawing; mm are map distances at the printed scale.

## Status
- **R run 2026-12-05 (outputs byte-identical to the Python mirror).** `Baldwin_etal_2017_Figure11.csv`, the TSV and `Baldwin_etal_2017_Figure11_replot.png` were written by `python_parity/parity_reader.py` and `python_parity/parity_replot.py`, which mirror `Baldwin_etal_2017_Figure11.R` and `Baldwin_etal_2017_Figure11_replot.R` (Cowork has no R). Run `Rscript --vanilla Baldwin_etal_2017/Baldwin_etal_2017_Figure11.R` and `Rscript --vanilla Baldwin_etal_2017/Baldwin_etal_2017_Figure11_replot.R` in the repository, then `_tools/file_list.R`.
- The reader needs `__ReadMe.xlsx` (or `__ReadMeAddON.xlsx`) to list `Baldwin_etal_2017_Figure11` with Item encoded `10.1093%2Fcercor%2Fbhv329_Figure11`; it refuses to write a TSV otherwise. Species comes from `_keys/General/species_key.csv` (variant 'tree shrews'), as in the Table 2 reader.
- The replot was inspected against the source panels (positions, colours, stripes, B/R, ratio and circle sizes agree).
- **Human visual check of snapshot: pending.** Compare `reference_tables/Baldwin_etal_2017_Figure11_digitisation_check.png` with PDF p. 11; start with the `unclear` rows and the manual additions.
