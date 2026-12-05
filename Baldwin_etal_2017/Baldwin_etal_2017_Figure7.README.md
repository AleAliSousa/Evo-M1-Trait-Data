# Baldwin_etal_2017_Figure7

Baldwin, M. K. L., Cooke, D. F., & Krubitzer, L. (2017). Intracortical microstimulation maps of motor, somatosensory, and posterior parietal cortex in tree shrews (*Tupaia belangeri*) reveal complex movement representations. *Cerebral Cortex*, 27(2), 1439–1456. DOI: [10.1093/cercor/bhv329](https://doi.org/10.1093/cercor/bhv329).

**Item full original title:** Figure 7. Short-train (ST, 50 ms) and long-train (LT, 500 ms) intracortical microstimulation (ICMS) maps of Case 14–89.

**Full legend (PDF text layer, p. 8):** Figure 7. Short-train (ST, 50 ms) and long-train (LT, 500 ms) intracortical microstimulation (ICMS) maps of Case 14–89. (A) Flattened cortical hemisphere with anatomical borders indicated. (B) ST-ICMS motor map. (C) LT ICMS motor map. (D) and (E) Map of ratios in stimulation current thresholds required to elicit motor movements. Greater currents were required to elicit movements using ST- versus LT-ICMS (D); however, most thresholds are similar for 500 and 800 ms trains, that is, threshold(500 ms):threshold(800 ms) ratio was near 1 (E). See Figure 6 for figure conventions.

## What this item is
Fig. 7B–E, PDF p. 8: one snapshot row per penetration site per panel (86 sites × 4 panels = 344 rows). Panel A (flattened hemisphere) carries no site data. The figure has its own inset movement legend (left) and ratio legend; both are sampled in the legend-colour table. Panels: B (50-ms ST movement map), C (500-ms LT movement map), D (50:500 threshold-ratio map), E (500:800 threshold-ratio map); case 14–89. Each site is a white dot (movement evoked), a grey X (no movement), or — in threshold maps — a black circle whose size codes the current threshold (larger = lower). Built 2026-12-03 for primary-data candidate I01 (site-level ICMS maps; the paper publishes no site-level numeric file). The case-level counts are already held as `Baldwin_etal_2017_Table2` and `_Table3`; this item does **not** turn Table 4 area means into site thresholds.

## Files
| File | Role |
|---|---|
| `Baldwin_etal_2017_Figure7_snapshot.csv` | Frozen digitisation: 344 rows (site × panel), 52 columns; coordinates, marker, tile colours (stripe order), B/R, ratio/threshold class, how found, note |
| `Baldwin_etal_2017_Figure7.R` | Reader: snapshot → `Baldwin_etal_2017_Figure7.csv` (long: one row per site × panel × movement category; 381 rows × 52 cols) + public TSV `10.1093%2Fcercor%2Fbhv329_Figure7.tsv`; panel-vs-panel count checks in `table_checks` |
| `Baldwin_etal_2017_Figure7.csv` | Analysis CSV (Python parity output) |
| `../tsv/10.1093_cercor_bhv329_Figure7.tsv` | Public TSV, saved locally under a safe name (no `%2F`); publish as `__Public/comparative-data/10.1093%2Fcercor%2Fbhv329_Figure7.tsv` |
| `Baldwin_etal_2017_Figure7_replot.R` / `_replot.png` | Visual check: every panel redrawn in mm from the analysis CSV (pie glyph = striped tile, X = no movement, black discs at digitised diameter) |
| `reference_tables/Baldwin_etal_2017_Figure7_calibration.csv` | Scale-bar calibration (px per 2 mm), panel registrations (affine, residuals) |
| `reference_tables/Baldwin_etal_2017_Figure7_definitions.csv` | Column definitions (analysis CSV, snapshot-only columns) |
| `reference_tables/Baldwin_etal_2017_Figure7_digitisation_check.png` | Source panels with every site outlined and numbered (panel_site_id), colour-coded by how found, for human sign-off |
| `internal_checks/Baldwin_etal_2017_Figure7_internal_check.R` | Cross-item check: figure counts vs Tables 2 and 3 (reads their snapshots) |
| `internal_checks/Baldwin_etal_2017_Figure7_internal_check.csv` | Its result, one row per check |
| `reference_tables/Baldwin_etal_2017_legend_colours.csv` | Legend swatch RGB per category, ratio class and threshold rung (all four figures), plus observed tile-colour variants and their mapping |
| `digitisation/` | Python digitisation pipeline that produced the snapshot (embedded-image extraction, template detection, registration, `manual_edits.csv`, `letters_manual.csv`, `thr_overrides.csv`) |
| `python_parity/` | Python parity of the R reader and replot (`parity_reader.py`, `parity_replot.py`) used because R is not installed |

## Method
- **Source form: raster.** PDF p. 8 holds the whole figure as one embedded JPEG (DCTDecode, ~175 ppi); pdfplumber finds no vector curves, so no exact shapes or colours can be read from the PDF. The image was extracted at native resolution with pypdfium2 (`digitisation/extract_native.py`, pixel-identical on re-extraction). All `x_px`/`y_px` are native embedded-image pixels (origin top-left, y down); the 300-ppi page renders are upsampled and were not used for measurement.
- **Site detection (hybrid trace).** White dots and grey Xs were found by normalised template matching with contrast tests. Panels of the same case are pure translations of one another (affine registration on matched sites; residuals in the calibration table), so every mark found in one panel but missing in another was inspected at 8–16× zoom. Additional searches covered white fragments beside lines, grey arm tips under lines, coloured tiles nearest to an X, and unexplained black blobs in threshold maps. **43 sites were added by hand** (letters' counters, dots or Xs touching or hidden by area-border lines and labels, dots on striped tiles, sites on white tiles); each has `how_found = manual_added` and a reason in `note`. Edits are listed in `digitisation/manual_edits.csv`.
- **Shared site key.** Each site position, mapped into the case's reference panel, receives `site_key` (case_Snn); panels of one case match one-to-one within 4.5 px, so 50- vs 500-ms responses, ratio classes and threshold circles can be joined per site.
- **Tile colours.** Pixels within 13 px of the site, nearer to it than to any other site (a Voronoi-like tile), excluding black lines and the white dot, were assigned to the nearest colour among the Fig. 6B legend swatches and explicitly mapped tile-colour variants (`legend_colours.csv`). Categories with ≥ 8% of the pixels are recorded, in stripe order (first appearance top to bottom through the site); `striped` = the vertical profile alternates between categories. Median RGB and its distance to the legend swatch are kept per category; off-legend colours are flagged `unclear` instead of being guessed.
- **B and R letters** were identified by eye at zoom (`digitisation/letters_manual.csv`, 10 letters in this figure) and assigned to the nearest movement site (all assignments unambiguous: nearest site ≤ 22 px away, second-nearest at least 2× further).
- **Ratio classes.** The tile's majority-colour median was projected onto the legend ramp (0.5 → 6.0). Within a quarter-step of a swatch it takes that class; otherwise it is recorded as 'between a and b' with the ramp position. Burgundy, white ('not measured') and grey (no movement) are matched directly.
- **mm coordinates.** 2-mm bar printed in panel E only; panels B–E are same-scale copies (registration scale factors within 0.1% of 1). Bars: reference panel B (case 14–89): 84.36 px = 2 mm (42.182 px/mm; 1 px = 23.7 µm). Origin = top-left of the reference panel crop box.

## Sites per panel
| panel | role | case | train_ms | sites | white_dots | grey_X | threshold_circles | open_circles | unclear | striped | B | R | auto | manual_added | manual_adjusted |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| B | movement map | 14–89 | 50 | 86 | 40 | 45 | 0 | 0 | 1 | 2 | 0 | 0 | 73 | 13 | 0 |
| C | movement map | 14–89 | 500 | 86 | 58 | 27 | 0 | 0 | 1 | 26 | 2 | 8 | 76 | 10 | 0 |
| D | threshold ratio map | 14–89 | 50:500 | 86 | 54 | 28 | 0 | 0 | 4 |  |  |  | 76 | 10 | 0 |
| E | threshold ratio map | 14–89 | 500:800 | 86 | 56 | 28 | 0 | 0 | 2 |  |  |  | 76 | 10 | 0 |

## Table checks
Figure values are kept as seen; differences are reported, **never balanced**.

**In the reader** (`table_checks`, not written to a file): 26 checks: 4 pass, 3 mismatch, 19 not evaluable (Python parity, 3 Dec 2026; R execution pending). Panel-vs-panel counts inside the figure, tolerance 0; the ratio-class tallies have nothing printed to compare, so they are `not_evaluable`.

| panel | check | figure_value | compared with | value | difference | result |
|---|---|---|---|---|---|---|
| D | sites matched to both comparison panels by site_key | 86 | sites in this ratio panel | 86 | 0 | pass |
| D | grey ratio tiles at sites with no movement in the longer-train panel | 27 | no-movement sites in panel C | 28 | -1 | **mismatch** |
| D | coloured/white ratio tiles at sites with movement in the longer-train panel | 58 | movement sites in panel C | 58 | 0 | pass |
| D | burgundy tiles at sites with no movement in the short train and movement in the long train | 13 | X in B and movement in C | 18 | -5 | **mismatch** |
| E | sites matched to both comparison panels by site_key | 86 | sites in this ratio panel | 86 | 0 | pass |
| E | grey ratio tiles at sites with no movement in the longer-train panel | 27 | no-movement sites in panel C | 28 | -1 | **mismatch** |
| E | coloured/white ratio tiles at sites with movement in the longer-train panel | 58 | movement sites in panel C | 58 | 0 | pass |

Ratio-class tallies (no table equivalent; reported only, `not_evaluable`):

| panel | check | n |
|---|---|---|
| D | ratio tiles: 1 | 4 |
| D | ratio tiles: 1.5 | 17 |
| D | ratio tiles: 2.0 | 3 |
| D | ratio tiles: 3.0 | 3 |
| D | ratio tiles: 6.0 | 1 |
| D | ratio tiles: between 1 and 1.5 | 2 |
| D | ratio tiles: between 1.5 and 2.0 | 5 |
| D | ratio tiles: between 2.0 and 3.0 | 2 |
| D | ratio tiles: between 4.0 and 5.0 | 1 |
| D | ratio tiles: grey tile (no movement) | 27 |
| D | ratio tiles: no movement with ST-ICMS (burgundy) | 16 |
| D | ratio tiles: not measured (white) | 5 |
| E | ratio tiles: 0.5 | 1 |
| E | ratio tiles: 1 | 34 |
| E | ratio tiles: 1.5 | 8 |
| E | ratio tiles: between 0.5 and 1 | 9 |
| E | ratio tiles: between 1 and 1.5 | 4 |
| E | ratio tiles: grey tile (no movement) | 27 |
| E | ratio tiles: not measured (white) | 3 |

- D and E grey ratio tiles 27 vs 28 no-movement sites in panel C: site S34 is a grey X in 7B/7C but sits on a white ('not measured') tile in 7D/7E (see Limitations, X on a white tile).
- D burgundy tiles 13 vs 18: five sites that are grey Xs in 7B (no ST movement) carry numeric ratio colours in 7D instead of burgundy (S07, S24, S30, S35, S67; see Limitations).

**Cross-item check in `internal_checks/Baldwin_etal_2017_Figure7_internal_check.R` (writes `Baldwin_etal_2017_Figure7_internal_check.csv`):** 14 checks: 9 pass, 5 mismatch. Figure counts against Tables 2 and 3, read from their snapshots `Baldwin_etal_2017_Table2_snapshot.csv` and `Baldwin_etal_2017_Table3_snapshot.csv` (tolerance 0).

| panel | check | figure_value | table_value | difference | result | table_source |
|---|---|---|---|---|---|---|
| B | white movement dots | 40 | 40 | 0 | pass | Table 2 printed responsive total, 14–89 50 ms |
| B | movement sites incl. coloured tiles without a visible dot | 40 | 40 | 0 | pass | Table 2 printed responsive total |
| B | grey X (no movement), incl. unclear probable X | 46 | 44 | 2 | **mismatch** | Table 2 area-cell sums: tested - responsive |
| B | all sites (tested) | 86 | 84 | 2 | **mismatch** | Table 2 printed row total (tested) |
| C | white movement dots | 58 | 58 | 0 | pass | Table 2 printed responsive total, 14–89 500 ms |
| C | movement sites incl. coloured tiles without a visible dot | 58 | 58 | 0 | pass | Table 2 printed responsive total |
| C | grey X (no movement), incl. unclear probable X | 28 | 26 | 2 | **mismatch** | Table 2 area-cell sums: tested - responsive |
| C | all sites (tested) | 86 | 84 | 2 | **mismatch** | Table 2 printed row total (tested) |
| C | all sites (tested) | 86 | 84 | 2 | **mismatch** | Table 3 total sites tested |
| C | movement sites incl. tiles without dot | 58 | 58 | 0 | pass | Table 3 sites with movements (LT) |
| C | striped (multi-movement) tiles | 26 | 26 | 0 | pass | Table 3 total complex movements |
| C | striped tiles with >= 2 forelimb joints (multijoint) | 12 | 12 | 0 | pass | Table 3 multijoint |
| C | striped tiles with >= 2 body parts (forelimb = 1 part) | 18 | 18 | 0 | pass | Table 3 multibody-part |
| C | striped tiles both multijoint and multibody-part | 4 | 4 | 0 | pass | Table 3 multibody-part + multijoint |

- Site total 86 vs 84 tested (Tables 2 and 3): dots match exactly (7B 40 = Table 2 ST; 7C 58 = Tables 2 and 3). The two extra sites are Xs: 7B/7C have 45/27 clear Xs plus one probable X hidden under a border line (site 14-89_S80). Without that probable X the total is 85 (see Limitations).
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Limitations
- **Site total 86 vs 84 tested** (Tables 2 and 3) in all four panels. Dots match exactly (7B 40 = Table 2 ST; 7C 58 = Tables 2 and 3). The two extra sites are Xs: 7B/7C have 45/27 clear Xs plus one probable X hidden under a border line (7B_80/7C_80, site 14-89_S80, marker `unclear`). Without that probable X the total is 85. Not balanced.
- **Fig. 7 inset legend swaps the Elbow and Wrist colours** relative to the Fig. 6B master legend (inset: Elbow = medium green, Wrist = light green). Categories use the master legend, as the Fig. 6 caption states; the inset names are kept in `category_inset_legend_name`. A human must decide which legend applies to Fig. 7.
- **7D vs 7B internal inconsistency**: five sites that are grey Xs in 7B (no ST movement) carry numeric ratio colours in 7D instead of burgundy (sites S07, S24, S30, S35, S67; 7D_07, _24, _30, _35, _67). The count check reports 13 burgundy of 18 expected. Values are kept as printed.
- **X on a white tile**: site S34 is a grey X in 7B/7C but sits on a white ('not measured') tile in 7D/7E. Recorded as printed.
- **Intermediate ratio colours**: 10 tiles in 7D and 13 in 7E lie between two legend swatches (mostly 0.5–1 yellow-greens in 7E). They are recorded as 'between a and b' with `ratio_ramp_t`; no ratio is interpolated.
- White 'not measured' tiles in 7D/7E hide the white dot; those sites are placed from the registered 7C position (marker `unclear`).
- JPEG compression (~175 ppi) blurs 2-px stripes and shifts colours (e.g. tile yellow sits ~35 RGB units from the Shoulder swatch, tile orange ~44 from Eye squint). Category shares and distances are evidence, not measurements.
- Stripe order is the drawing order in the tile, not an order of movements. Tile boundaries are not redrawn; area borders, labels and the medial-wall shading are not extracted.
- Positions are penetration-site marks on a flattened-cortex drawing; mm are map distances at the printed scale.

## Status
- **R run 2026-12-05 (outputs byte-identical to the Python mirror).** `Baldwin_etal_2017_Figure7.csv`, the TSV and `Baldwin_etal_2017_Figure7_replot.png` were written by `python_parity/parity_reader.py` and `python_parity/parity_replot.py`, which mirror `Baldwin_etal_2017_Figure7.R` and `Baldwin_etal_2017_Figure7_replot.R` (Cowork has no R). Run `Rscript --vanilla Baldwin_etal_2017/Baldwin_etal_2017_Figure7.R` and `Rscript --vanilla Baldwin_etal_2017/Baldwin_etal_2017_Figure7_replot.R` in the repository, then `_tools/file_list.R`.
- The reader needs `__ReadMe.xlsx` (or `__ReadMeAddON.xlsx`) to list `Baldwin_etal_2017_Figure7` with Item encoded `10.1093%2Fcercor%2Fbhv329_Figure7`; it refuses to write a TSV otherwise. Species comes from `_keys/General/species_key.csv` (variant 'tree shrews'), as in the Table 2 reader.
- The replot was inspected against the source panels (positions, colours, stripes, B/R, ratio and circle sizes agree).
- **Human visual check of snapshot: pending.** Compare `reference_tables/Baldwin_etal_2017_Figure7_digitisation_check.png` with PDF p. 8; start with the `unclear` rows and the manual additions.
