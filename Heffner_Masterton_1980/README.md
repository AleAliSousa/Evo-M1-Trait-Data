# Heffner & Masterton (1980)

Heffner, H., & Masterton, B. (1980). Hearing in Glires: Domestic rabbit, cotton rat, feral house mouse, and kangaroo rat. *Journal of the Acoustical Society of America*, 68(6), 1584–1599. DOI: 10.1121/1.385213.

The unchanged author-hosted PDF was recovered from the user-provided local Wayback collection. The original and archive URLs, capture date, archive digest and SHA-256 are recorded in `____TODO/figure_wayback_sources_2026-12-01.json`.

## Items (built 2026-12-03; primary-data candidate L01)
| Item | Source | Rows | Content |
|---|---|---|---|
| `Heffner_Masterton_1980_Figure1` | Fig. 1, p. 1586 | 24 | Rabbit audiograms, animals A and B |
| `Heffner_Masterton_1980_Figure2` | Fig. 2, p. 1587 | 23 | Cotton rat audiograms, animals A, F and I |
| `Heffner_Masterton_1980_Figure3` | Fig. 3, p. 1588 | 20 | Feral house mouse audiograms, animals A, B and C |
| `Heffner_Masterton_1980_Figure6` | Fig. 6, p. 1591 | 17 | Kangaroo rat audiograms: B and C from this study, 7 W points from Webster and Webster (secondary) |
| `Heffner_Masterton_1980_TableI` | Table I, p. 1587 | 7 | Frequency difference thresholds (ΔF/F), cotton rat and feral mouse |

All five items are **R NOT RUN**: their CSVs, public TSVs and replots were written by a Python parity of the R scripts. Every item README lists its own checks.

## Internal checks (`internal_checks/`)
Digitised letters compared with values stated in the text (observed = digitised, printed = stated). Table I has none.

| File | Compares |
|---|---|
| `internal_checks/Heffner_Masterton_1980_Figure1_internal_check.R` / `.csv` | 60-dB limits and the frequency of the largest A-B difference vs p. 1586 (3 checks: 3 pass) |
| `internal_checks/Heffner_Masterton_1980_Figure2_internal_check.R` / `.csv` | 76-kHz thresholds and the 8-kHz average vs p. 1587 (4 checks: 4 pass) |
| `internal_checks/Heffner_Masterton_1980_Figure3_internal_check.R` / `.csv` | 16-kHz range, 91-kHz thresholds and mouse C at 2 kHz vs p. 1588 (5 checks: 5 pass) |
| `internal_checks/Heffner_Masterton_1980_Figure6_internal_check.R` / `.csv` | 50-Hz and 62-kHz thresholds vs p. 1591 (3 checks: 3 pass) |

## Not built (decide if needed)
- **Fig. 4.** Average feral-mouse audiogram (H) with three laboratory-mouse strains from the literature (B, Bi, M). The literature curves are secondary data.
- **Fig. 7.** Kangaroo rat sound localization: click train and single click by angle; tone pips at 60°.
- **Fig. 8 and Table II.** Glires distributions and averages compared with mammals. These are compiled across nine species, so they are secondary.
- **Figs. 9–10 and Table III.** Regressions and correlations.

## Open checks
- [ ] Human visual check of the four figure snapshots against the PDF pages. Use `reference_tables/*_digitisation_check.png`.
- [ ] Human visual check of the Table I snapshot.
- [ ] Run the five readers and the four replot scripts in R, then run `_tools/file_list.R`.
- [ ] Register the items in `__ReadMe.xlsx`. Item encoded = `10.1121%2F1.385213_<Item number>`.
- [ ] Add the species-key rows in `reference_tables/Heffner_Masterton_1980_species_key_proposed.csv`.
- [ ] Mouse 91 kHz: the text says A and B responded at 58 dB SPL; the letters read 56.2 dB (within the 2-dB tolerance, but low).
- [ ] Cotton rat 8 kHz: only letters A and F are visible. The text's average of −6 dB SPL implies a third, hidden threshold near −8 dB.
- [ ] Kangaroo rat: the text uses KR-C for the localization animal. Fig. 6 letters B and C are taken as KR-B and KR-C.
- [x] Run `internal_checks/Heffner_Masterton_1980_Figure1_internal_check.R` (R run 2026-12-05)
- [x] Run `internal_checks/Heffner_Masterton_1980_Figure2_internal_check.R` (R run 2026-12-05)
- [x] Run `internal_checks/Heffner_Masterton_1980_Figure3_internal_check.R` (R run 2026-12-05)
- [x] Run `internal_checks/Heffner_Masterton_1980_Figure6_internal_check.R` (R run 2026-12-05)

## Low-frequency limit note (2 Dec 2026)
PDF p. 10 (printed p. 1593) defines low-frequency hearing at 60 dB SPL and gives 42 Hz for the kangaroo rat. Its abstract gives 50 Hz without the same criterion; do not substitute the abstract number for the 60-dB value. The related 1985 Table 1 reports 0.042 kHz and 52 kHz and marks the low limit as extrapolated. Both source contexts are kept in the Koay Figure 7 comparison. Fig. 6 here shows the 50-Hz threshold (55 dB SPL). The 42-Hz figure is an extrapolation below the tested range.
