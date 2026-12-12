# Baldwin et al. (2017)

Baldwin, M. K. L., Cooke, D. F., & Krubitzer, L. (2017). Intracortical microstimulation maps of motor, somatosensory, and posterior parietal cortex in tree shrews (*Tupaia belangeri*) reveal complex movement representations. *Cerebral Cortex*, 27(2), 1439–1456. DOI: 10.1093/cercor/bhv329. Source: the open PMC PDF held in the private source repository: `Baldwin_etal_2017/Baldwin-2017-Intracortical-microstimulation-maps.pdf`.

## Table items (built 2026-11-23)
`Baldwin_etal_2017_Table2` (responsive/tested sites by case, train and area), `Baldwin_etal_2017_Table3` (complex and simple movements with LT ICMS) and `Baldwin_etal_2017_Table4` (mean thresholds by case and area). See their item READMEs. `Baldwin_etal_2017_ICMSmaps_handoff.md` is the 23 Nov digitisation plan; the figure items below carry it out.

## Figure items: site-level ICMS maps (built 2026-12-03; primary-data candidate I01)

Figs 6, 7, 11 and 12 were digitised site by site from the embedded figure images of the open PMC PDF (PDF pp. 7, 8, 11, 12). Each figure is one raster JPEG (~175 ppi), not vector art, so sites were traced in native image pixels: template detection, cross-panel registration (panels of a case are exact translations), then a manual pass at 8–16× zoom that added sites hidden by area-border lines, letters or white tiles. Every site carries a `site_key` shared across the panels of its case, so 50- vs 500-ms responses, ratio classes and threshold circles can be joined per site.

| Item | Source | Snapshot rows | Analysis rows | Content |
|---|---|---:|---:|---|
| `Baldwin_etal_2017_Figure6` | Fig. 6C–E, p. 7 | 129 | 164 | Case 14–88: 50-ms and 500-ms movement maps; 50:500 threshold-ratio classes |
| `Baldwin_etal_2017_Figure7` | Fig. 7B–E, p. 8 | 344 | 381 | Case 14–89: 50-ms and 500-ms movement maps; 50:500 and 500:800 ratio classes |
| `Baldwin_etal_2017_Figure11` | Fig. 11A–D, p. 11 | 172 | 218 | Cases 14–39 and 14–124: LT movement maps; threshold-circle classes |
| `Baldwin_etal_2017_Figure12` | Fig. 12A–D, p. 12 | 192 | 248 | Cases 14–36 and 14–93: LT movement maps; threshold-circle classes |

All four items are **R run 2026-12-05 (outputs byte-identical to the Python mirror)**: CSVs, TSVs, count checks and replots were written by `python_parity/` scripts that mirror the R readers. Human visual check of all four snapshots: **pending**.

### Internal checks (`internal_checks/`)
Figure counts against Tables 2 and 3 (read from `Baldwin_etal_2017_Table2_snapshot.csv` and `Baldwin_etal_2017_Table3_snapshot.csv`). The panel-vs-panel counts inside each figure stay in its reader as `table_checks`.

| File | Checks |
|---|---|
| `internal_checks/Baldwin_etal_2017_Figure6_internal_check.R` / `.csv` | 15: 8 pass, 7 mismatch |
| `internal_checks/Baldwin_etal_2017_Figure7_internal_check.R` / `.csv` | 14: 9 pass, 5 mismatch |
| `internal_checks/Baldwin_etal_2017_Figure11_internal_check.R` / `.csv` | 23: 20 pass, 3 mismatch |
| `internal_checks/Baldwin_etal_2017_Figure12_internal_check.R` / `.csv` | 22: 20 pass, 2 mismatch |

### Site counts against Tables 2 and 3 (figure values kept as seen; never balanced)
| Case, train | Figure: dots + dot-less tiles / X (incl. probable) / all | Table 2 responsive/tested | Result |
|---|---|---|---|
| 14–88, 50 ms (6C) | 24 / 19 / 43 | 24/52 (area cells 42) | dots match; 43 sites vs 42 |
| 14–88, 500 ms (6D) | 31 + 1 / 11 / 43 | 32/42 (Table 3: 32/42) | movement sites match; 43 sites vs 42 |
| 14–89, 50 ms (7B) | 40 / 45 + 1 / 86 | 40/84 | dots match; 86 sites vs 84 |
| 14–89, 500 ms (7C) | 58 / 27 + 1 / 86 | 58/84 (Table 3: 58/84) | dots match; 86 sites vs 84 |
| 14–39, 500 ms (11A) | 38 / 12 / 50 | 38/50 | match |
| 14–124, 500 ms (11B) | 26 / 10 / 36 | 25/36 (area cells 26; Table 3: 26) | matches area cells and Table 3 |
| 14–36, 500 ms (12A) | 38 / 10 / 48 | 38/48 | match |
| 14–93, 500 ms (12B) | 34 / 14 / 48 | 34/48 | match |

Striped (multi-movement) tiles match Table 3 'total complex movements' for 14–88 (20), 14–89 (26), 14–39 (22), 14–124 (10) and 14–36 (20); 14–93 shows 20 vs 19. Multijoint / multibody-part / both match Table 3 except 14–39 multibody (13 vs 14) and 14–93 multibody (18 vs 17). Threshold maps: filled + open circles equal the movement dots and the Table 3 movement counts in all four cases.

Manual work: 91 sites hand-added (Fig 6: 20, Fig 7: 43, Fig 11: 10, Fig 12: 18), 1 false detection removed (letter counter in 'Pv'), 1 threshold marker set by eye; all 42 B/R letters read by eye.

### Open checks
- [ ] Human visual check of the four snapshots: `reference_tables/<Item>_digitisation_check.png` against PDF pp. 7, 8, 11, 12. Start with rows whose marker or flag starts `unclear`, and with `how_found = manual_added`.
- [ ] Fig 7 inset legend swaps Elbow and Wrist colours relative to the Fig 6B master legend. Categories currently follow Fig 6B (as the Fig 6 caption says); decide which legend governs Fig 7 (inset names are kept in `category_inset_legend_name`).
- [ ] Off-legend dark blue-purple (RGB ~100,44,148) in Figs 6 and 11 striped tiles is mapped to Vibrissa and flagged `unclear`. It might be an unlisted category.
- [ ] Extra sites: 14–88 shows 43 sites (42 tested in Tables 2/3); 14–89 shows 86 (84 tested), including one probable X hidden under a border line (S80).
- [ ] 14–88 site S42: Digits tile with no white dot in 6D (X in 6C, burgundy in 6E). Confirm it is an LT movement site.
- [ ] 14–89: five sites are grey Xs in 7B (no ST movement) but carry numeric ratio colours in 7D, not burgundy (S07, S24, S30, S35, S67).
- [ ] Fig 6 caption's "one site shown in green (LT > ST)" is probably 6E_28, recorded as 'between 0.5 and 1'.
- [ ] Threshold circles are recorded as nearest legend reference plus an interval between labelled legend sizes. Do not convert them to exact µA. Six overlapping circles in Fig 11 are flagged.
- [ ] Run the four readers and four replot scripts in R, then `_tools/file_list.R`. Register the items in `__ReadMe.xlsx` (Item encoded `10.1093%2Fcercor%2Fbhv329_Figure6`, `_Figure7`, `_Figure11`, `_Figure12`; registry rows in `Baldwin_etal_2017_figures_registry_rows.csv`). The Python-parity public TSVs were uploaded to `__Public/comparative-data/` on 3 Dec 2026; the R readers overwrite them when run.
- [x] Run `internal_checks/Baldwin_etal_2017_Figure6_internal_check.R` (R run 2026-12-05)
- [x] Run `internal_checks/Baldwin_etal_2017_Figure7_internal_check.R` (R run 2026-12-05)
- [x] Run `internal_checks/Baldwin_etal_2017_Figure11_internal_check.R` (R run 2026-12-05)
- [x] Run `internal_checks/Baldwin_etal_2017_Figure12_internal_check.R` (R run 2026-12-05)
- [x] Delete the superseded `reference_tables/Baldwin_etal_2017_Figure6_count_checks.csv` (checks are no longer written to the paper folder)
- [x] Delete the superseded `reference_tables/Baldwin_etal_2017_Figure7_count_checks.csv` (checks are no longer written to the paper folder)
- [x] Delete the superseded `reference_tables/Baldwin_etal_2017_Figure11_count_checks.csv` (checks are no longer written to the paper folder)
- [x] Delete the superseded `reference_tables/Baldwin_etal_2017_Figure12_count_checks.csv` (checks are no longer written to the paper folder)
