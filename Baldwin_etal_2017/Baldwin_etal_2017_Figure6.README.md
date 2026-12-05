# Baldwin_etal_2017_Figure6

Baldwin, M. K. L., Cooke, D. F., & Krubitzer, L. (2017). Intracortical microstimulation maps of motor, somatosensory, and posterior parietal cortex in tree shrews (*Tupaia belangeri*) reveal complex movement representations. *Cerebral Cortex*, 27(2), 1439–1456. DOI: [10.1093/cercor/bhv329](https://doi.org/10.1093/cercor/bhv329).

**Item full original title:** Figure 6. Short-train (ST, 50 ms) and long-train (LT, 500 ms) intracortical microstimulation (ICMS) maps of Case 14–88.

**Full legend (PDF text layer, p. 7):** Figure 6. Short-train (ST, 50 ms) and long-train (LT, 500 ms) intracortical microstimulation (ICMS) maps of Case 14–88. (A) Entire flattened cortical hemisphere with anatomical borders indicated with solid black lines. The gray region represents tissue that was located along the medial wall prior to flattening. The boxed region is enlarged in Panels (C,D) and (E). (B) Color-coded legend of joints and body parts moving during ICMS and the corresponding location on the lateral view of the tree shrew body. This legend is used for Figures 6, 7, 11, and 12. Different colors are used to indicate the types of movements elicited at different locations within panels (C) and (D). (C) ST-ICMS motor map. White dots represent the location of penetration sites where ICMS-evoked movements. Surrounding color tiles represent the location of the body moving during ST-ICMS. Striped tiles indicate multiple simultaneous movements. Solid black lines represent borders of cortical areas based on myelin. (D) LT-ICMS motor map. (E) Map of ratios in stimulation current thresholds required to elicit motor movements. Darker orange and red colored tiles indicate greater ratios of ST:LT thresholds. Burgundy tiles indicate no ST-evoked movements up to 500 μA, and white tiles indicate sites where threshold values were not measured. For the most part, greater currents were required to elicit movements using ST- versus LT-ICMS (at one site, shown in green, LT threshold > ST threshold).

## What this item is
Fig. 6C–E, PDF p. 7: one snapshot row per penetration site per panel (43 sites × 3 panels = 129 rows). Panels A (whole hemisphere) and B (legend/body drawing) carry no site data; B's colour legend is the master legend for Figs 6, 7, 11 and 12 and is recorded in `reference_tables/Baldwin_etal_2017_legend_colours.csv`. Panels: C (50-ms ST movement map), D (500-ms LT movement map), E (50:500 threshold-ratio map); case 14–88. Each site is a white dot (movement evoked), a grey X (no movement), or — in threshold maps — a black circle whose size codes the current threshold (larger = lower). Built 2026-12-03 for primary-data candidate I01 (site-level ICMS maps; the paper publishes no site-level numeric file). The case-level counts are already held as `Baldwin_etal_2017_Table2` and `_Table3`; this item does **not** turn Table 4 area means into site thresholds.

## Files
| File | Role |
|---|---|
| `Baldwin_etal_2017_Figure6_snapshot.csv` | Frozen digitisation: 129 rows (site × panel), 52 columns; coordinates, marker, tile colours (stripe order), B/R, ratio/threshold class, how found, note |
| `Baldwin_etal_2017_Figure6.R` | Reader: snapshot → `Baldwin_etal_2017_Figure6.csv` (long: one row per site × panel × movement category; 164 rows × 52 cols) + public TSV `10.1093%2Fcercor%2Fbhv329_Figure6.tsv`; panel-vs-panel count checks in `table_checks` |
| `Baldwin_etal_2017_Figure6.csv` | Analysis CSV (Python parity output) |
| `../tsv/10.1093_cercor_bhv329_Figure6.tsv` | Public TSV, saved locally under a safe name (no `%2F`); publish as `__Public/comparative-data/10.1093%2Fcercor%2Fbhv329_Figure6.tsv` |
| `Baldwin_etal_2017_Figure6_replot.R` / `_replot.png` | Visual check: every panel redrawn in mm from the analysis CSV (pie glyph = striped tile, X = no movement, black discs at digitised diameter) |
| `reference_tables/Baldwin_etal_2017_Figure6_calibration.csv` | Scale-bar calibration (px per 2 mm), panel registrations (affine, residuals) |
| `reference_tables/Baldwin_etal_2017_Figure6_definitions.csv` | Column definitions (analysis CSV, snapshot-only columns) |
| `reference_tables/Baldwin_etal_2017_Figure6_digitisation_check.png` | Source panels with every site outlined and numbered (panel_site_id), colour-coded by how found, for human sign-off |
| `internal_checks/Baldwin_etal_2017_Figure6_internal_check.R` | Cross-item check: figure counts vs Tables 2 and 3 (reads their snapshots) |
| `internal_checks/Baldwin_etal_2017_Figure6_internal_check.csv` | Its result, one row per check |
| `reference_tables/Baldwin_etal_2017_legend_colours.csv` | Legend swatch RGB per category, ratio class and threshold rung (all four figures), plus observed tile-colour variants and their mapping |
| `digitisation/` | Python digitisation pipeline that produced the snapshot (embedded-image extraction, template detection, registration, `manual_edits.csv`, `letters_manual.csv`, `thr_overrides.csv`) |
| `python_parity/` | Python parity of the R reader and replot (`parity_reader.py`, `parity_replot.py`) used because R is not installed |

## Method
- **Source form: raster.** PDF p. 7 holds the whole figure as one embedded JPEG (DCTDecode, ~175 ppi); pdfplumber finds no vector curves, so no exact shapes or colours can be read from the PDF. The image was extracted at native resolution with pypdfium2 (`digitisation/extract_native.py`, pixel-identical on re-extraction). All `x_px`/`y_px` are native embedded-image pixels (origin top-left, y down); the 300-ppi page renders are upsampled and were not used for measurement.
- **Site detection (hybrid trace).** White dots and grey Xs were found by normalised template matching with contrast tests. Panels of the same case are pure translations of one another (affine registration on matched sites; residuals in the calibration table), so every mark found in one panel but missing in another was inspected at 8–16× zoom. Additional searches covered white fragments beside lines, grey arm tips under lines, coloured tiles nearest to an X, and unexplained black blobs in threshold maps. **20 sites were added by hand** (letters' counters, dots or Xs touching or hidden by area-border lines and labels, dots on striped tiles, sites on white tiles); each has `how_found = manual_added` and a reason in `note`. Edits are listed in `digitisation/manual_edits.csv`.
- **Shared site key.** Each site position, mapped into the case's reference panel, receives `site_key` (case_Snn); panels of one case match one-to-one within 4.5 px, so 50- vs 500-ms responses, ratio classes and threshold circles can be joined per site.
- **Tile colours.** Pixels within 13 px of the site, nearer to it than to any other site (a Voronoi-like tile), excluding black lines and the white dot, were assigned to the nearest colour among the Fig. 6B legend swatches and explicitly mapped tile-colour variants (`legend_colours.csv`). Categories with ≥ 8% of the pixels are recorded, in stripe order (first appearance top to bottom through the site); `striped` = the vertical profile alternates between categories. Median RGB and its distance to the legend swatch are kept per category; off-legend colours are flagged `unclear` instead of being guessed.
- **B and R letters** were identified by eye at zoom (`digitisation/letters_manual.csv`, 6 letters in this figure) and assigned to the nearest movement site (all assignments unambiguous: nearest site ≤ 22 px away, second-nearest at least 2× further).
- **Ratio classes.** The tile's majority-colour median was projected onto the legend ramp (0.5 → 6.0). Within a quarter-step of a swatch it takes that class; otherwise it is recorded as 'between a and b' with the ramp position. Burgundy, white ('not measured') and grey (no movement) are matched directly.
- **mm coordinates.** 2-mm bar printed in panel E only; panels C, D and E are same-scale copies (registration scale factors within 0.05% of 1), so the bar calibrates all three. Bars: reference panel C (case 14–88): 101.25 px = 2 mm (50.627 px/mm; 1 px = 19.8 µm). Origin = top-left of the reference panel crop box.

## Sites per panel
| panel | role | case | train_ms | sites | white_dots | grey_X | threshold_circles | open_circles | unclear | striped | B | R | auto | manual_added | manual_adjusted |
|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|---|
| C | movement map | 14–88 | 50 | 43 | 24 | 19 | 0 | 0 | 0 | 6 | 0 | 0 | 37 | 6 | 0 |
| D | movement map | 14–88 | 500 | 43 | 31 | 11 | 0 | 0 | 1 | 20 | 4 | 2 | 38 | 5 | 0 |
| E | threshold ratio map | 14–88 | 50:500 | 43 | 27 | 11 | 0 | 0 | 5 |  |  |  | 34 | 9 | 0 |

## Table checks
Figure values are kept as seen; differences are reported, **never balanced**.

**In the reader** (`table_checks`, not written to a file): 14 checks: 4 pass, 0 mismatch, 10 not evaluable (Python parity, 3 Dec 2026; R execution pending). Panel-vs-panel counts inside the figure, tolerance 0; the ratio-class tallies have nothing printed to compare, so they are `not_evaluable`.

| panel | check | figure_value | compared with | value | difference | result |
|---|---|---|---|---|---|---|
| E | sites matched to both comparison panels by site_key | 43 | sites in this ratio panel | 43 | 0 | pass |
| E | grey ratio tiles at sites with no movement in the longer-train panel | 11 | no-movement sites in panel D | 11 | 0 | pass |
| E | coloured/white ratio tiles at sites with movement in the longer-train panel | 32 | movement sites in panel D | 32 | 0 | pass |
| E | burgundy tiles at sites with no movement in the short train and movement in the long train | 8 | X in C and movement in D | 8 | 0 | pass |

Ratio-class tallies (no table equivalent; reported only, `not_evaluable`):

| panel | check | n |
|---|---|---|
| E | ratio tiles: 1 | 6 |
| E | ratio tiles: 1.5 | 7 |
| E | ratio tiles: 2.0 | 2 |
| E | ratio tiles: 3.0 | 1 |
| E | ratio tiles: between 0.5 and 1 | 1 |
| E | ratio tiles: between 1 and 1.5 | 1 |
| E | ratio tiles: between 2.0 and 3.0 | 2 |
| E | ratio tiles: grey tile (no movement) | 11 |
| E | ratio tiles: no movement with ST-ICMS (burgundy) | 8 |
| E | ratio tiles: not measured (white) | 4 |

**Cross-item check in `internal_checks/Baldwin_etal_2017_Figure6_internal_check.R` (writes `Baldwin_etal_2017_Figure6_internal_check.csv`):** 15 checks: 8 pass, 7 mismatch. Figure counts against Tables 2 and 3, read from their snapshots `Baldwin_etal_2017_Table2_snapshot.csv` and `Baldwin_etal_2017_Table3_snapshot.csv` (tolerance 0).

| panel | check | figure_value | table_value | difference | result | table_source |
|---|---|---|---|---|---|---|
| C | white movement dots | 24 | 24 | 0 | pass | Table 2 printed responsive total, 14–88 50 ms |
| C | movement sites incl. coloured tiles without a visible dot | 24 | 24 | 0 | pass | Table 2 printed responsive total |
| C | grey X (no movement), incl. unclear probable X | 19 | 18 | 1 | **mismatch** | Table 2 area-cell sums: tested - responsive |
| C | all sites (tested) | 43 | 52 | -9 | **mismatch** | Table 2 printed row total (tested) |
| C | all sites (tested) | 43 | 42 | 1 | **mismatch** | Table 2 sum of six area cells (tested) |
| D | white movement dots | 31 | 32 | -1 | **mismatch** | Table 2 printed responsive total, 14–88 500 ms |
| D | movement sites incl. coloured tiles without a visible dot | 32 | 32 | 0 | pass | Table 2 printed responsive total |
| D | grey X (no movement), incl. unclear probable X | 11 | 10 | 1 | **mismatch** | Table 2 area-cell sums: tested - responsive |
| D | all sites (tested) | 43 | 42 | 1 | **mismatch** | Table 2 printed row total (tested) |
| D | all sites (tested) | 43 | 42 | 1 | **mismatch** | Table 3 total sites tested |
| D | movement sites incl. tiles without dot | 32 | 32 | 0 | pass | Table 3 sites with movements (LT) |
| D | striped (multi-movement) tiles | 20 | 20 | 0 | pass | Table 3 total complex movements |
| D | striped tiles with >= 2 forelimb joints (multijoint) | 8 | 8 | 0 | pass | Table 3 multijoint |
| D | striped tiles with >= 2 body parts (forelimb = 1 part) | 14 | 14 | 0 | pass | Table 3 multibody-part |
| D | striped tiles both multijoint and multibody-part | 2 | 2 | 0 | pass | Table 3 multibody-part + multijoint |

- Site total 43 vs 42 tested: all three panels show the same 43 site positions; Tables 2 and 3 give 42 tested (Table 2 prints 52 for 50 ms, a known printed discrepancy). The extra site is an X: 19 Xs in C and 11 in D, one more than the tables imply (see Limitations).
- D white movement dots 31 vs 32: 6D also shows one Digits-coloured tile with no dot (6D_42, site 14-88_S42), so movement sites = 32, as in Tables 2 and 3 (see Limitations).
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Limitations
- **Site total 43 vs 42 tested.** All three panels show the same 43 site positions; Table 2/3 give 42 tested (Table 2 prints 52 for 50 ms, a known printed discrepancy). 6C shows 24 dots (= Table 2) and 6D 31 dots plus one Digits-coloured tile with no dot (6D_42, site 14-88_S42) = 32 (= Tables 2 and 3). The extra site is therefore an X: 19 Xs in C and 11 in D, one more than the tables imply. Not balanced.
- **6D_42**: Digits tile printed without a white dot; the same site is an X in 6C and burgundy (no ST movement) in 6E, which is consistent with an LT-only movement site. Recorded as marker `unclear` and counted as a movement site only in the 'incl. tiles without dot' check.
- **6E white tiles** (6E_06, _14, _20, _27; 'not measured'): the white dot cannot be seen on a white tile; positions are the registered 6D sites (`manual_added`, marker `unclear`). 6E_42 (burgundy) also has no visible dot.
- **Caption 'one site shown in green (LT > ST)'**: no 6E tile matches the 0.5 swatch exactly; the only greenish tile is 6E_28 (RGB 191,214,48), recorded as 'between 0.5 and 1'. It is probably the caption's green site.
- **Off-legend dark blue-purple (100,44,148)** appears in striped tiles (6C_27, 6C_33, 6D_26, 6D_33, 6D_35, 6D_36) next to the legend Vibrissa purple. It is mapped to Vibrissa (nearest legend colour, distance ~48) and flagged `unclear`; it may be a separate, unlisted category or a JPEG rendering of thin purple stripes.
- JPEG compression (~175 ppi) blurs 2-px stripes and shifts colours (e.g. tile yellow sits ~35 RGB units from the Shoulder swatch, tile orange ~44 from Eye squint). Category shares and distances are evidence, not measurements.
- Stripe order is the drawing order in the tile, not an order of movements. Tile boundaries are not redrawn; area borders, labels and the medial-wall shading are not extracted.
- Positions are penetration-site marks on a flattened-cortex drawing; mm are map distances at the printed scale.

## Status
- **R run 2026-12-05 (outputs byte-identical to the Python mirror).** `Baldwin_etal_2017_Figure6.csv`, the TSV and `Baldwin_etal_2017_Figure6_replot.png` were written by `python_parity/parity_reader.py` and `python_parity/parity_replot.py`, which mirror `Baldwin_etal_2017_Figure6.R` and `Baldwin_etal_2017_Figure6_replot.R` (Cowork has no R). Run `Rscript --vanilla Baldwin_etal_2017/Baldwin_etal_2017_Figure6.R` and `Rscript --vanilla Baldwin_etal_2017/Baldwin_etal_2017_Figure6_replot.R` in the repository, then `_tools/file_list.R`.
- The reader needs `__ReadMe.xlsx` (or `__ReadMeAddON.xlsx`) to list `Baldwin_etal_2017_Figure6` with Item encoded `10.1093%2Fcercor%2Fbhv329_Figure6`; it refuses to write a TSV otherwise. Species comes from `_keys/General/species_key.csv` (variant 'tree shrews'), as in the Table 2 reader.
- The replot was inspected against the source panels (positions, colours, stripes, B/R, ratio and circle sizes agree).
- **Human visual check of snapshot: pending.** Compare `reference_tables/Baldwin_etal_2017_Figure6_digitisation_check.png` with PDF p. 7; start with the `unclear` rows and the manual additions.
