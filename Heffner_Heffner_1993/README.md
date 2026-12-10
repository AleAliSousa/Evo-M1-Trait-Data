# Heffner & Heffner 1993 — Degenerate hearing and sound localization in naked mole rats

Heffner, R. S., & Heffner, H. E. (1993). Degenerate hearing and sound localization in naked mole rats (Heterocephalus glaber), with an overview of central auditory structures. Journal of Comparative Neurology, 331(3), 418–433. https://doi.org/10.1002/cne.903310311

Laboratory of Comparative Hearing, University of Toledo. PDF identity verified from the title-page image (PDF p. 1, printed p. 418): title, authors and journal exactly as the candidates sheet cites them. The PDF is a 16-page scanned copy (Acrobat 5.0 Paper Capture), supplied by the owner Dec 9, 2026.

## What the sheet asked (candidates workbook, row L04)

Priority 3; theme "Sensory: hearing"; status "Conditional source request". Next action: "Obtain the naked-mole-rat article only if the original audiogram or sound-localization measures are needed. Template if a full curve is needed: Heffner_Masterton_1980 (L01)." Proposed item `Heffner_Heffner_1993_audiogram` (item number "audiogram"); primary-data field: "Audiogram (65 Hz–12.8 kHz at 60 dB SPL), temporal integration, sound localisation, and retinal ganglion-cell density"; data role primary; check before building: "Same compilation-dependency rule as L01"; evidence note: "Workbook says summary limits largely held."

The condition is treated as met on the same basis as Kojima 1990 (L06) and the other Heffner hearing papers (L03, L07, L02): the owner's Dec 9, 2026 build-then-register instruction plus the PDF supplied by the owner that day.

## Scope decision

The paper contains **no tables at all**. Its data figures are Figs. 2–6, and the sheet's primary-data field names three of the four measure families they carry (audiogram, temporal integration, sound localisation). Five items are built, one per figure:

| Item | Figure | Content | Rows | Role |
|---|---|---|---|---|
| `Heffner_Heffner_1993_audiogram` | Fig. 2 (p. 422) | Pure-tone audiograms, 4 animals × 13 frequencies | 52 | all primary |
| `Heffner_Heffner_1993_Figure3` | Fig. 3 (p. 423) | Temporal summation: mole rats + 2 chinchillas | 20 | all primary |
| `Heffner_Heffner_1993_Figure4` | Fig. 4 (p. 423) | Localization vs burst duration at 180° | 36 | all primary |
| `Heffner_Heffner_1993_Figure5` | Fig. 5 (p. 424) | Localization vs duration × hearing level (retest) | 16 | all primary |
| `Heffner_Heffner_1993_Figure6` | Fig. 6 (p. 424) | Localization vs angle of separation, two burst conditions | 50 | all primary |

**174 rows total, all primary; nothing secondary is built.** The extra items beyond the sheet's named audiogram are modular — each has its own reader, snapshot and registry row, and any of them can be dropped at registration without affecting the others (Beecher/West precedent).

Subjects: four laboratory-reared naked mole-rat workers (A–D), ~1 year old, 18–28 g, sexes not stated; two chinchillas (*Chinchilla laniger*, A and B) as comparison subjects for the temporal-summation test only (Methods, pp. 419–420).

## Method

All values were digitised from **page images** (300-dpi renders; 600-dpi for Fig. 2), never from the OCR/text layer. Glyph centres were measured (component centroids for isolated glyphs, grid-crop inspection for merged/stacked glyphs) and converted through least-squares axis calibrations fitted to each figure's printed ticks. Every item carries its calibration evidence (`reference_tables/<Item>_calibration.csv`), a frozen snapshot of the full digitised point set, and an overlay digitisation-check PNG on which the digitised points were visually verified against the printed glyphs. Per-row reading precision is carried in the built CSVs. Readers keep their text-fact checks in memory (`message()`/`warning()` only); fuller check tables live in `internal_checks/`.

Headline validations: the audiogram reproduces the text's best sensitivity (35.9 dB mean at 4 kHz vs 35 dB stated) and low-frequency limit (66.3 Hz interpolated vs 65 Hz stated); Fig. 6's recomputed mean-curve thresholds are 28.1° and 63.5° against the text's 28° and 63°.

## Overlap / compilation check

The compiled sensory merge holds, for *Heterocephalus glaber*: Audible_freq_low_60dB = 0.065 kHz (via Heffner_Heffner_1992_c Table I — matches this paper's stated 65 Hz); Audible_freq_high_60dB = 11.484417 kHz (via Heffner_Heffner_1992_c Table I and Koay_etal_1998_Figure6); Hearing_range = 7.465022 octaves (derived); Interaural_distance_functional = 62.065116 µs (Koay_etal_1998_Figure6, primary — not from this paper); Sound_localization_threshold = 63° (via Heffner_etal_1994_c Table 1 — matches this paper's stated single-burst average); Visual_acuity_anatomical = 0.44 c/deg (via Veilleux_Kirk_2014 Supplemental Table 1, keyed to this paper — matches the text value below). This build is the **primary source** behind the second-hand summary values; no summary value is re-built as a row, so nothing double-counts. One discrepancy: the paper's **stated** high-frequency limit is 12.8 kHz, but the held second-hand value (11.48 kHz) matches the digitised individual-crossing mean (≈ 11.5 kHz), not the stated 12.8 kHz — see the audiogram README, Anomaly 3. Reconciliation of the held value against the primary source belongs to the restricted-repo cross-publication checks.

## Anomalies (detail in the item READMEs)

1. Methods (p. 420) describe tones only to 8 kHz plus 11,200 Hz and never mention 16 kHz, but Fig. 2 plots a 16 kHz cluster and the Results state responses to 16 kHz — the build follows the figure (13 frequencies).
2. The fourth 11.2 kHz glyph (animal B, 48.0 dB) is printed down at 8-kHz height; its assignment to 11.2 kHz rests on glyph count, x-position and curve smoothness (audiogram README, Anomaly 2); it carries 3 dB reading precision.
3. Stated high-frequency limit 12.8 kHz is not reproduced from the Fig. 2 letters (interpolated ≈ 11.7 kHz); recorded as a documented FALSE in the internal checks, not adjusted.
4. Fig. 3's 100 ms species gap digitises at 41.9 dB vs the text's rounded "35–40 dB at all durations"; recorded as a documented FALSE.
5. Fig. 6 panel B's printed mean dot at 45° does not equal the mean of the three plotted letters; it matches the C/B mean (or a four-animal mean with A = 0). Letters govern; dots are not built.
6. Fig. 6's smallest panel A angle (6°) is not stated in the text; it is the cluster's calibrated position, flagged in the snapshot and definitions.

## Not built

- **Retinal ganglion-cell density** (named in the sheet's primary-data field): the paper gives it only as text values and maps, not as extractable point data — peak density **21,052 cells/mm²** (p. 427), theoretical maximum visual acuity **0.44 cycles/degree** (p. 427), field of best vision ≈ **126°** (pp. 427–428). Fig. 10E is a binned dot-size map and Fig. 11 a set of isodensity contours; neither is point data. Documented here, not built.
- **Fig. 1** (p. 421): noise spectrum — stimulus characterisation, not data.
- **Figs. 7–9**: photomicrographs, no data.
- **Fig. 12** (p. 429): compilation audiograms of other species/studies — not built (compilation; L02 Fig. 4 precedent).
- **Fig. 13** (p. 431): cross-species compilation plot — not built.
- Mean lines/dots drawn in Figs. 2 and 6 are not extracted; the per-animal glyphs are the data.

## Validation

All five readers were run directly on the VM and regenerate their built CSVs byte-identically from the frozen snapshots. Internal checks: 25 checks across the five items, 23 pass; the 2 FALSE results are the documented discrepancies (Anomalies 3 and 4), recorded openly.

`validate_dataset_item()` could **not** be run for this build: a system security notice (Dec 9, 2026) blocks use of the repo clone at `~/workspace/evom1-rerun-2026-12-05/repo` (including its `_tools/dataset_builder/load_dataset_builder.R`). Per standing instructions this was not routed around — no scripts were run inside the clone and no files were copied from it. The pre-registration profile seen in comparable builds is **not** claimed as this build's result. Validation must be completed at registration, when the clone is usable again. Public TSVs are withheld pending registration (the readers do not emit them, by design).

Human visual check of the digitisation: the Fig. 2 overlay was verified glyph-by-glyph during the build (all 52 points on their letters); the registry rows record the human visual check as "Pending" for the formal registration pass.

## Files

Per item `<Item>`: `<Item>.R` (reader), `<Item>.README.md`, `<Item>.csv` (built), `<Item>_snapshot.csv` (frozen digitisation), `<Item>_replot.R` + `<Item>_replot.png`; `reference_tables/` holds per-item calibration, definitions and species-key CSVs plus the digitisation-check PNGs; `internal_checks/` holds per-item check scripts and result CSVs. The folder also holds the article PDF (reference copy) and `Heffner_Heffner_1993_registry_rows.csv` (five staging rows, one per item).
