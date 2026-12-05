# Baldwin_etal_2017_Figure12

Baldwin, M. K. L., Cooke, D. F., & Krubitzer, L. (2017). Intracortical microstimulation maps of motor, somatosensory, and posterior parietal cortex in tree shrews (*Tupaia belangeri*) reveal complex movement representations. *Cerebral Cortex*, 27(2), 1439–1456. DOI: [10.1093/cercor/bhv329](https://doi.org/10.1093/cercor/bhv329).

**Item full original title:** Figure 12. LT-ICMS maps for Cases 14–36 (A) and 14–93 (B) with corresponding threshold maps (14–36: C), (14–93: D).

**Full legend (PDF text layer, p. 12):** Figure 12. LT-ICMS maps for Cases 14–36 (A) and 14–93 (B) with corresponding threshold maps (14–36: C), (14–93: D). Other figure conventions are the same as those described in previous figures.

## What this item is
Fig. 12A–D, PDF p. 12: one snapshot row per site per panel (48 + 48 sites, each in a movement and a threshold panel = 192 rows). Panels: A (case 14–36, LT movement map), B (case 14–93, LT movement map), C (14–36 threshold map), D (14–93 threshold map). Each site is a white dot (movement evoked), a grey X (no movement), or — in threshold maps — a black circle whose size codes the current threshold (larger = lower). Built 2026-12-03 for primary-data candidate I01 (site-level ICMS maps; the paper publishes no site-level numeric file). The case-level counts are already held as `Baldwin_etal_2017_Table2` and `_Table3`; this item does **not** turn Table 4 area means into site thresholds.

## Files
| File | Role |
|---|---|
| `Baldwin_etal_2017_Figure12_snapshot.csv` | Frozen digitisation: 192 rows (site × panel), 52 columns; coordinates, marker, tile colours (stripe order), B/R, ratio/threshold class, how found, note |
| `Baldwin_etal_2017_Figure12.R` | Reader: snapshot → `Baldwin_etal_2017_Figure12.csv` (long: one row per site × panel × movement category; 248 rows × 52 cols) + public TSV `10.1093%2Fcercor%2Fbhv329_Figure12.tsv`; panel-vs-panel count checks in `table_checks` |
| `Baldwin_etal_2017_Figure12.csv` | Analysis CSV (Python parity output) |
| `../tsv/10.1093_cercor_bhv329_Figure12.tsv` | Public TSV, saved locally under a safe name (no `%2F`); publish as `__Public/comparative-data/10.1093%2Fcercor%2Fbhv329_Figure12.tsv` |
| `Baldwin_etal_2017_Figure12_replot.R` / `_replot.png` | Visual check: every panel redrawn in mm from the analysis CSV (pie glyph = striped tile, X = no movement, black discs at digitised diameter) |
| `reference_tables/Baldwin_etal_2017_Figure12_calibration.csv` | Scale-bar calibration (px per 2 mm), panel registrations (affine, residuals), threshold legend ladder diameters |
| `reference_tables/Baldwin_etal_2017_Figure12_definitions.csv` | Column definitions (analysis CSV, snapshot-only columns) |
| `reference_tables/Baldwin_etal_2017_Figure12_digitisation_check.png` | Source panels with every site outlined and numbered (panel_site_id), colour-coded by how found, for human sign-off |
| `internal_checks/Baldwin_etal_2017_Figure12_internal_check.R` | Cross-item check: figure counts vs Tables 2 and 3 (reads their snapshots) |
| `internal_checks/Baldwin_etal_2017_Figure12_internal_check.csv` | Its result, one row per check |
| `reference_tables/Baldwin_etal_2017_legend_colours.csv` | Legend swatch RGB per category, ratio class and threshold rung (all four figures), plus observed tile-colour variants and their mapping |
| `digitisation/` | Python digitisation pipeline that produced the snapshot (embedded-image extraction, template detection, registration, `manual_edits.csv`, `letters_manual.csv`, `thr_overrides.csv`) |
| `python_parity/` | Python parity of the R reader and replot (`parity_reader.py`, `parity_replot.py`) used because R is not installed |

## Method
- **Source form: raster.** PDF p. 12 holds the whole figure as one embedded JPEG (DCTDecode, ~175 ppi); pdfplumber finds no vector curves, so no exact shapes or colours can be read from the PDF. The image was extracted at native resolution with pypdfium2 (`digitisation/extract_native.py`, pixel-identical on re-extraction). All `x_px`/`y_px` are native embedded-image pixels (origin top-left, y down); the 300-ppi page renders are upsampled and were not used for measurement.
- **Site detection (hybrid trace).** White dots and grey Xs were found by normalised template matching with contrast tests. Panels of the same case are pure translations of one another (affine registration on matched sites; residuals in the calibration table), so every mark found in one panel but missing in another was inspected at 8–16× zoom. Additional searches covered white fragments beside lines, grey arm tips under lines, coloured tiles nearest to an X, and unexplained black blobs in threshold maps. **18 sites were added by hand and 1 false detection removed** (letters' counters, dots or Xs touching or hidden by area-border lines and labels, dots on striped tiles, sites on white tiles); each has `how_found = manual_added` and a reason in `note`. Edits are listed in `digitisation/manual_edits.csv`.
- **Shared site key.** Each site position, mapped into the case's reference panel, receives `site_key` (case_Snn); panels of one case match one-to-one within 4.5 px, so 50- vs 500-ms responses, ratio classes and threshold circles can be joined per site.
- **Tile colours.** Pixels within 13 px of the site, nearer to it than to any other site (a Voronoi-like tile), excluding black lines and the white dot, were assigned to the nearest colour among the Fig. 6B legend swatches and explicitly mapped tile-colour variants (`legend_colours.csv`). Categories with ≥ 8% of the pixels are recorded, in stripe order (first appearance top to bottom through the site); `striped` = the vertical profile alternates between categories. Median RGB and its distance to the legend swatch are kept per category; off-legend colours are flagged `unclear` instead of being guessed.
- **B and R letters** were identified by eye at zoom (`digitisation/letters_manual.csv`, 9 letters in this figure) and assigned to the nearest movement site (all assignments unambiguous: nearest site ≤ 22 px away, second-nearest at least 2× further).
- **Threshold circles.** At each registered movement site, the circle diameter was measured by an anchored 72-ray fit (radius + centre offset, robust to overlapping neighbours) with the edge at grey level 128. The same method measured all 20 circles of the figure's own legend ladder (`calibration.csv`). Each site gets the nearest labelled reference (25, 100, 200, 300, 400, 500 µA) and an interval bounded by reference circles that are clearly (> 0.75 px) larger or smaller. Open circles ('did not measure') were detected with a ring template.
- **mm coordinates.** 2-mm bars printed in panels A and B (one per case; their pixel lengths differ, 94.6 vs 107.6 px, so each case uses its own bar); C and D are registered to A and B. Bars: reference panel A (case 14–36): 94.55 px = 2 mm (47.277 px/mm; 1 px = 21.2 µm); reference panel B (case 14–93): 107.56 px = 2 mm (53.781 px/mm; 1 px = 18.6 µm). Origin = top-left of the reference panel crop box.

## Sites per panel
| panel | role | case | train_ms | sites | white_dots | grey_X | threshold_circles | open_circles | unclear | striped | B | R | auto | manual_added | manual_adjusted |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| A | movement map | 14–36 | 500 | 48 | 38 | 10 | 0 | 0 | 0 | 20 | 0 | 1 | 41 | 7 | 0 |
| B | movement map | 14–93 | 500 | 48 | 34 | 14 | 0 | 0 | 0 | 20 | 6 | 2 | 44 | 4 | 0 |
| C | threshold map | 14–36 | 500 | 48 | 0 | 10 | 37 | 1 | 0 |  |  |  | 45 | 3 | 0 |
| D | threshold map | 14–93 | 500 | 48 | 0 | 14 | 32 | 2 | 0 |  |  |  | 44 | 4 | 0 |

## Table checks
Figure values are kept as seen; differences are reported, **never balanced**.

**In the reader** (`table_checks`, not written to a file): 8 checks: 4 pass, 0 mismatch, 4 not evaluable (Python parity, 3 Dec 2026; R execution pending). Panel-vs-panel counts inside the figure, tolerance 0; the threshold-panel tallies have nothing printed to compare, so they are `not_evaluable`.

| panel | check | figure_value | compared with | value | difference | result |
|---|---|---|---|---|---|---|
| C | circles (filled + open) vs movement dots in panel | 38 | movement dots in panel A | 38 | 0 | pass |
| C | grey X vs grey X in movement panel | 10 | panel A | 10 | 0 | pass |
| D | circles (filled + open) vs movement dots in panel | 34 | movement dots in panel B | 34 | 0 | pass |
| D | grey X vs grey X in movement panel | 14 | panel B | 14 | 0 | pass |

Threshold-panel tallies (no table equivalent; reported only, `not_evaluable`):

| panel | check | n |
|---|---|---|
| C | filled black threshold circles | 37 |
| C | open 'did not measure' circles | 1 |
| D | filled black threshold circles | 32 |
| D | open 'did not measure' circles | 2 |

**Cross-item check in `internal_checks/Baldwin_etal_2017_Figure12_internal_check.R` (writes `Baldwin_etal_2017_Figure12_internal_check.csv`):** 22 checks: 20 pass, 2 mismatch. Figure counts against Tables 2 and 3, read from their snapshots `Baldwin_etal_2017_Table2_snapshot.csv` and `Baldwin_etal_2017_Table3_snapshot.csv` (tolerance 0).

| panel | check | figure_value | table_value | difference | result | table_source |
|---|---|---|---|---|---|---|
| A | white movement dots | 38 | 38 | 0 | pass | Table 2 printed responsive total, 14–36 500 ms |
| A | movement sites incl. coloured tiles without a visible dot | 38 | 38 | 0 | pass | Table 2 printed responsive total |
| A | grey X (no movement), incl. unclear probable X | 10 | 10 | 0 | pass | Table 2 area-cell sums: tested - responsive |
| A | all sites (tested) | 48 | 48 | 0 | pass | Table 2 printed row total (tested) |
| A | all sites (tested) | 48 | 48 | 0 | pass | Table 3 total sites tested |
| A | movement sites incl. tiles without dot | 38 | 38 | 0 | pass | Table 3 sites with movements (LT) |
| A | striped (multi-movement) tiles | 20 | 20 | 0 | pass | Table 3 total complex movements |
| A | striped tiles with >= 2 forelimb joints (multijoint) | 4 | 4 | 0 | pass | Table 3 multijoint |
| A | striped tiles with >= 2 body parts (forelimb = 1 part) | 17 | 17 | 0 | pass | Table 3 multibody-part |
| A | striped tiles both multijoint and multibody-part | 1 | 1 | 0 | pass | Table 3 multibody-part + multijoint |
| B | white movement dots | 34 | 34 | 0 | pass | Table 2 printed responsive total, 14–93 500 ms |
| B | movement sites incl. coloured tiles without a visible dot | 34 | 34 | 0 | pass | Table 2 printed responsive total |
| B | grey X (no movement), incl. unclear probable X | 14 | 14 | 0 | pass | Table 2 area-cell sums: tested - responsive |
| B | all sites (tested) | 48 | 48 | 0 | pass | Table 2 printed row total (tested) |
| B | all sites (tested) | 48 | 48 | 0 | pass | Table 3 total sites tested |
| B | movement sites incl. tiles without dot | 34 | 34 | 0 | pass | Table 3 sites with movements (LT) |
| B | striped (multi-movement) tiles | 20 | 19 | 1 | **mismatch** | Table 3 total complex movements |
| B | striped tiles with >= 2 forelimb joints (multijoint) | 7 | 7 | 0 | pass | Table 3 multijoint |
| B | striped tiles with >= 2 body parts (forelimb = 1 part) | 18 | 17 | 1 | **mismatch** | Table 3 multibody-part |
| B | striped tiles both multijoint and multibody-part | 5 | 5 | 0 | pass | Table 3 multibody-part + multijoint |
| C | circles (filled + open) vs Table 3 movement sites | 38 | 38 | 0 | pass | Table 3 sites with movements (LT) |
| D | circles (filled + open) vs Table 3 movement sites | 34 | 34 | 0 | pass | Table 3 sites with movements (LT) |

- Table 3 complexity (14–93): 20 striped tiles in 12B vs 19 'total complex movements' in Table 3 (multibody-part 18 vs 17; multijoint and both match). The extra tile is not identified; all 20 show clear stripe alternation.
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

Threshold intervals assigned (filled circles, both cases):

| interval (µA) | n_circles |
|---|---|
| ≤ 100 | 2 |
| 100–200 | 11 |
| 100–300 | 3 |
| 200–300 | 16 |
| 200–400 | 6 |
| 25–100 | 13 |
| 25–200 | 5 |
| 300–400 | 2 |
| 300–500 | 1 |
| ≥ 400 | 3 |
| 400–500 | 7 |

## Limitations
- **Table 3 complexity (14–93)**: 20 striped tiles in 12B vs 19 'total complex movements' in Table 3 (multibody-part 18 vs 17; multijoint and both match). The extra tile is not identified; all 20 show clear stripe alternation.
- **Fig. 12 inset legend has no Vibrissa entry**, but 12B shows purple stripes (12B_19, _34, _37). They are named Vibrissa from the Fig. 6B master legend and flagged.
- **12A_37** (dot next to an X-shaped tile edge) was missed by the detector and added by hand; its threshold counterpart is an open 'did not measure' circle (12C_37). Two grey Xs immediately beside dots (12A at 268,236 and 264.5,285.5) were added by hand in 12A and 12C.
- **Threshold circles**: see Fig. 11 item; Fig. 12 has its own larger legend ladder (25 µA = 31.1 px vs 28.1 px in Fig. 11), and each figure is classified against its own legend. Intervals only, never exact µA.
- JPEG compression (~175 ppi) blurs 2-px stripes and shifts colours (e.g. tile yellow sits ~35 RGB units from the Shoulder swatch, tile orange ~44 from Eye squint). Category shares and distances are evidence, not measurements.
- Stripe order is the drawing order in the tile, not an order of movements. Tile boundaries are not redrawn; area borders, labels and the medial-wall shading are not extracted.
- Positions are penetration-site marks on a flattened-cortex drawing; mm are map distances at the printed scale.

## Status
- **R run 2026-12-05 (outputs byte-identical to the Python mirror).** `Baldwin_etal_2017_Figure12.csv`, the TSV and `Baldwin_etal_2017_Figure12_replot.png` were written by `python_parity/parity_reader.py` and `python_parity/parity_replot.py`, which mirror `Baldwin_etal_2017_Figure12.R` and `Baldwin_etal_2017_Figure12_replot.R` (Cowork has no R). Run `Rscript --vanilla Baldwin_etal_2017/Baldwin_etal_2017_Figure12.R` and `Rscript --vanilla Baldwin_etal_2017/Baldwin_etal_2017_Figure12_replot.R` in the repository, then `_tools/file_list.R`.
- The reader needs `__ReadMe.xlsx` (or `__ReadMeAddON.xlsx`) to list `Baldwin_etal_2017_Figure12` with Item encoded `10.1093%2Fcercor%2Fbhv329_Figure12`; it refuses to write a TSV otherwise. Species comes from `_keys/General/species_key.csv` (variant 'tree shrews'), as in the Table 2 reader.
- The replot was inspected against the source panels (positions, colours, stripes, B/R, ratio and circle sizes agree).
- **Human visual check of snapshot: pending.** Compare `reference_tables/Baldwin_etal_2017_Figure12_digitisation_check.png` with PDF p. 12; start with the `unclear` rows and the manual additions.
