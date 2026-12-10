# Beecher__1974_audiogram

**Beecher, M. D. (1974). Hearing in the owl monkey (*Aotus trivirgatus*): I. Auditory sensitivity. *Journal of Comparative and Physiological Psychology*, 86(5), 898–901. https://doi.org/10.1037/h0036416**

One item, 28 rows, all primary.

## What this item is

Absolute pure-tone thresholds (dB SPL re 0.0002 µbar) by frequency — the audibility functions — for the paper's two owl-monkey subjects, digitised from **Fig. 1** (printed p. 899). 14 tested frequencies per subject: 0.125, 0.25, 0.5, 1, 2, 4, 8, 10, 16, 20, 32, 40, 44, 45 kHz (the axis labels ten of them; the caption adds "Frequencies used in addition to those indicated on the abscissa were 10, 20, 40, and 44 kc/s").

The subjects are two wild-born **male** owl monkeys. The paper never names them, gives no ages, and Fig. 1 prints **no legend**: the two series are identified only by their symbols, so the rows carry `series_as_printed` / `animal_id` = "filled-circle subject" and "open-circle subject". Thresholds were measured with a two-response tracking procedure, 3 dB steps; each plotted point is the mean of two estimates based on at least 15 reversals each, the two estimates agreeing within 3 dB (Methods, p. 898).

## Sheet condition (candidate L05) — met

The candidates sheet marks L05 conditional: "Obtain the owl-monkey article only if the original pure-tone threshold curve is needed. Template if a full curve is needed: Heffner_Masterton_1980 (L01)"; "Check before building: Same compilation-dependency rule as L01". The owner's Dec 9, 2026 instruction to run the build-then-register cycle for the remaining in-hand candidates treats the condition as met (the Kojima L06 precedent), and the full curve is the item: it is held nowhere (see "Compilation check"). The build follows the Heffner_Masterton_1980 / Kojima template: calibration CSV, digitisation-check image, replot script + PNG, internal-check script against text-stated values.

## Digitisation method

- PDF p. 2 (printed p. 899) rendered at 300 dpi; axes calibrated by least squares on the printed ticks (see `reference_tables/Beecher__1974_audiogram_calibration.csv`): log2(kHz) = 0.008556·x − 8.1640 (max tick residual 2.5 px = 0.021 octaves); dB = −0.16935·y + 410.629 (max tick residual 0.19 dB). The axes are square (no rotation: top and bottom x-tick rows give the same fit).
- Marker centres: filled circles by distance-transform maxima, open circles by their enclosed white interiors; pairs whose markers overlap (1, 4, 20, 44 kHz) were resolved from the union's vertical extent (marker radius 6.7 px) together with the ring interiors. Centres were confirmed on a 600-dpi render.
- Reading precision: 1 dB for cleanly separated markers, 2 dB for the merged pairs, the steep 40 kHz rise and the displaced 44/45 kHz pairs.
- The digitisation-check image (`reference_tables/Beecher__1974_audiogram_digitisation_check.png`) circles all 28 points on the figure; every circle sits on its marker (visually verified). The replot (`Beecher__1974_audiogram_replot.png`, from `Beecher__1974_audiogram_replot.R`, base R, run in the item folder) reproduces the printed curves' shape: gradual low-frequency slope, notch at 4 kHz, minima at 8–10 kHz, flat 16–32 kHz region, sharp cutoff after 32–40 kHz.

## Values (dB SPL)

| kHz | filled-circle subject | open-circle subject |
|-----|-----|------|
| 0.125 | 38.2 | 40.1 |
| 0.25 | 25.5 | 23.4 |
| 0.5 | 11.3 | 11.3 (shared marker) |
| 1 | 6.9 | 6.4 |
| 2 | 3.9 | 5.8 |
| 4 | 12.0 | 11.9 |
| 8 | −8.1 | −6.3 |
| 10 | −6.8 | −8.6 |
| 16 | 7.2 | 3.5 |
| 20 | 7.2 | 7.1 |
| 32 | 16.5 | 11.7 |
| 40 | 28.2 | 25.8 |
| 44 | 54.7 | 53.7 |
| 45 | 67.1 | 63.7 |

## Compilation check

The registry holds **no Beecher rows** and no Beecher item. The only *Aotus* hearing value in the compiled dataset is **Koay et al. 1998, Fig. 6**: `high_freq_hearing_limit_60dB_kHz = 50.5` for *Aotus trivirgatus*, digitised there from Koay's figure and sourced to "Beecher, 1974a" — exactly the second-hand summary limit the candidate sheet describes ("Aotus trivirgatus has only a high-frequency limit in the app"). That value does **not** match this paper: Beecher's own mean curve crosses 60 dB at ≈44.5 kHz, and his Table 1 gives the cutoff at the 70 dB criterion as 46 kHz. The mismatch is flagged here, not resolved (comparing a compilation's digitised value against the primary is restricted-repo cross-check work). The full original curves are new primary data, exactly as in L01/L06. All 28 rows are `primary`.

## Anomalies and decisions

- **0.5 kHz — one marker for two subjects.** The figure plots a single filled marker at 0.5 kHz; the 600-dpi render confirms there is no open-circle marker (one distance-transform maximum, no enclosed white interior anywhere in the window). The subjects' thresholds coincide at the plotted position; both subjects are read at the shared marker (11.3 dB) and the snapshot carries the note. No second point was invented.
- **44/45 kHz — drafting displacement.** Both point pairs are plotted ≈17–20 px right of their axis positions (`frequency_kHz_read_from_x` reads ≈48.5 and ≈50.6), while the axes themselves are square. The drawn curve drifts right on the steep rise. Frequencies are assigned from the caption's tested-frequency list and the point order along the curve — the count forces it (14 pairs = 10 labelled + 4 caption frequencies).
- **Fig. 2 cross-check.** Fig. 2 (p. 900) plots the *average* audibility functions; digitised separately, its owl-monkey curve agrees with the mean of this item's two subjects within 0.7 dB at 11 of 13 compared frequencies, but differs by 1.5 dB at 0.25 kHz and 2.2 dB at 0.5 kHz — a drafting difference between the two printed figures (Fig. 1's 0.5 kHz marker is unambiguous). Fig. 1 stands as the primary source. Fig. 2 itself is **not built**: its owl curve is a derived average and its squirrel-monkey curve is the companion paper's data.
- **Species name misprint in the text layer.** The Results text (p. 899) prints "*Aotus trivigatus*" once (read from the page image); the title and the rest of the paper print *Aotus trivirgatus*. The item uses the title's name.
- No numeric bounds invented; no misprints found in Fig. 1 itself beyond the displacement above.

## Checks

- In-reader checks (message/warning only): 14 points per subject; all thresholds inside the plotted axis range (−10 to 90 dB SPL); largest inter-subject difference at 32 kHz ≈ 5 dB and the maximum; each subject's minimum in the 8–10 kHz band; notch at 4 kHz in both subjects; subject-mean at 1 kHz = Table 1's 6 dB ± 1; mean-curve minimum = Table 1's −8 dB ± 1.5. All pass silently.
- Internal check (`internal_checks/Beecher__1974_audiogram_internal_check.R` + `.csv`): 11 checks against the abstract, text and Table 1 (5 dB at 32 kHz; best frequency 8–10 kHz ×2; notch at 4 kHz ×2; +40 dB cutoffs at 125 Hz and 42 kHz; +70 dB point at 46 kHz; Table 1's 6 dB and −8 dB; the Fig. 2 cross-check) — **11 pass, 0 fail**.

## Files

- `Beecher__1974_audiogram.R` — reader (snapshot → analysis CSV)
- `Beecher__1974_audiogram.csv` — analysis file (28 rows; built by the reader)
- `Beecher__1974_audiogram_snapshot.csv` — frozen digitisation (manual; frozen)
- `Beecher__1974_audiogram_replot.R` / `.png` — replot of the two audibility functions
- `reference_tables/Beecher__1974_audiogram_definitions.csv` — variable definitions
- `reference_tables/Beecher__1974_audiogram_species_key_proposed.csv` — species key
- `reference_tables/Beecher__1974_audiogram_calibration.csv` — axis calibrations
- `reference_tables/Beecher__1974_audiogram_digitisation_check.png` — digitised points circled on Fig. 1
- `internal_checks/Beecher__1974_audiogram_internal_check.R` / `.csv` — text-stated value checks

## Not built

- Fig. 2 (average audibility functions, owl monkey and squirrel monkey) — derived average + companion paper's data; digitised only as a cross-check (values in the internal-check script).
- The Discussion's owl-vs-squirrel-monkey differences (2–9 dB, mean 5.3 dB) — text statements about the companion paper's data, not a data table.

## Validation

Expected: PASS everywhere except the pre-registration pair (`registry_row` SKIP — no registry passed at staging; `tsv` FAIL — the public TSV is released by the reader once the registry row exists) and the `errata` SKIP (no errata file).
