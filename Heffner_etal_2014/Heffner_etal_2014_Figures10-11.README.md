# Heffner et al. (2014) — Figures 10 and 11 (digitised), one vs both binaural locus cues

Heffner, R. S., Koay, G., & Heffner, H. E. (2014). *Hearing in alpacas (Vicugna pacos):
Audiogram, localization acuity, and use of binaural locus cues.* J. Acoust. Soc. Am.
135, 778–788. https://doi.org/10.1121/1.4861344

**Item:** `Heffner_etal_2014_Figures10-11` · **Item encoded:** `10.1121%2F1.4861344_Figures10-11` ·
**Public TSV:** `__Public/comparative-data/10.1121%2F1.4861344_Figures10-11.tsv`

## Why the two figures are one item

The registry's `Item number` is **"Figures 10-11"** and its `Item full original title` is
*"Sound-localization acuity and functional interaural distance among species using one vs both
binaural locus cues"* — i.e. the item is defined as the pair. The figures carry the **same species
roster** and the **same left/right cue-use grouping**; FIG. 10 (p. 786) puts sound-localization
threshold on a **linear 0–35°** scale and FIG. 11 (p. 787) functional interaural distance on a
**logarithmic 40–4000 µs** scale. They are therefore joined into **one row per species with both
measures**, which is also what makes the item useful (the two figures exist to be read together).

## ⚠️ Digitised data, not printed values

No value in either figure is printed as a number anywhere in the paper.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded 1273 × 754 px (Fig. 10) and
  1280 × 754 px (Fig. 11) bitmaps** at native resolution by
  `Heffner_etal_2014_Figures10-11_snapshot.R` (R port of the former `_snapshot.py`, now
  `_snapshot.py.retired`; conda env `evom1-r`: magick + poppler `pdfimages`), first run 2026-10-31 in Python; the R port
  regenerates the frozen snapshot **byte-identically** (run in a temporary directory, never in place). Same geometry as Fig. 9: grey bar located by its black border
  columns, calibration from the numeric labels printed inside the bar, species leader lines as the
  connected components touching a border from outside and wider than 40 px.
- **Estimated error in each figure's own units:** Fig. 10 **±0.04°** (the linear fit to the eight
  printed ticks 35…0 leaves residuals of −0.031 to +0.039°); Fig. 11 **±0.35%** (the log fit to the
  nine printed ticks 4000…40 leaves residuals of −0.34% to +0.19%). Add roughly one pixel of
  leader-line placement (≈0.03° and ≈0.4%).
- **Points contained vs resolved: Fig. 10 contains 24 plotted ticks and Fig. 11 contains 24; all 48
  were individually resolved**, and together they carry **25 species**.
- **Inferred (shared-marker) points — four species, flagged in `shares_tick_Fig10` /
  `shares_tick_Fig11`:** in Fig. 11 the leader lines of *Egyptian fruit bat* and *prairie dog*
  converge on one tick (134.6 µs), and those of *kangaroo rat* and *Jamaican fruit bat* converge on
  another (90.3 µs). In Fig. 10 the label "kangaroo rat, gerbil" is one tick for two species, and in
  Fig. 11 "\*goat, horse" likewise. For those species the individual value is **inferred from a
  shared marker, not independently resolved**.
- **Binaural cue use** comes from the printed type style, which the captions define (roman on the
  left = both cues; bold italic on the right = only time cues; bold upright on the right = only
  intensity cues; `*` = elephants and goats also use intensity cues, but only at low frequencies).
  The style was read visually and frozen in
  `reference_tables/Heffner_etal_2014_Figures10-11_label_typography.csv`.

## Table checks (actual R run 2026-10-31; cross-item check run 2026-11-12)

| check | observed | expected | status |
|---|---|---|---|
| alpaca threshold, Fig. 10 | 22.96° | 23° (Results III.B) | pass |
| short-tailed fruit bat interaural distance | 47.3 µs | 47 µs (Heffner et al. 2003, Fig. 4) | pass |
| greater spear-nosed bat interaural distance | 107.5 µs | 108 µs (Koay et al. 2002) | pass |
| **Jamaican fruit bat interaural distance** | **90.3 µs** | **96 µs (Heffner et al. 2003)** | **mismatch** |
| species in the item | 25 | 25 | pass |

**Cross-item check in `internal_checks/`** (needs the Figure9 snapshot, so it is not part of this item's script, which reads only its own snapshot): `internal_checks/Heffner_etal_2014_Figures10-11_internal_check.R` writes
`internal_checks/Heffner_etal_2014_Figures10-11_internal_check.csv`. Result (actual R run, 2026-11-12): largest
Fig. 10 − Fig. 9 threshold difference over the 21 species common to both scales **0.511°** (tolerance 0.6°, pass);
species common to Figs. 9 and 10 **21** (expected 21, pass). The independent agreement between Fig. 10 and Fig. 9
(two different scales in the same paper, digitised independently, 21 species in common, worst case 0.51°) is the main evidence that the
method is sound. The Jamaican fruit bat mismatch is recorded as
`Heffner_etal_2014-E002` (`cross_source_disagreement`): that point shares its Fig. 11 tick with the
kangaroo rat, so the figure cannot place the two separately. Prefer the printed 96 µs.

## Source traceability (secondary data)

Neither caption keys a per-species source. The only citation either prints is **Heffner and Heffner
(1982)** for the asterisked species; the roster's thresholds are sourced only collectively, through
the Fig. 9 caption of the same paper. All three works, and that limitation, are recorded in
`reference_tables/Heffner_etal_2014_Figures10-11_references.csv`.

## Pipeline

| file | role |
|---|---|
| `Heffner_etal_2014_Figures10-11_snapshot.R` | reproducible bitmap digitisation -> frozen snapshot (R: magick, poppler `pdfimages`); the earlier Python version is kept as `Heffner_etal_2014_Figures10-11_snapshot.py.retired` |
| `internal_checks/Heffner_etal_2014_Figures10-11_internal_check.R` / `.csv` | cross-item check Fig. 10 vs the Figure9 snapshot (read-only; see Table checks) |
| `Heffner_etal_2014_Figures10-11_snapshot.csv` | constructed snapshot (the digitisation as captured, in the figure's own units) |
| `Heffner_etal_2014_Figures10-11.R` | snapshot -> analysis CSV + public TSV; `table_checks` |
| `Heffner_etal_2014_Figures10-11.csv` | analysis data |
| `reference_tables/Heffner_etal_2014_Figures10-11_label_typography.csv` | printed type style → binaural cue use (visual reading) |
| `reference_tables/Heffner_etal_2014_Figures10-11_references.csv` | the sources either caption names |
| `reference_tables/Heffner_etal_2014_Figures10-11_definitions.csv` | data dictionary |
| `Heffner_etal_2014_Figures10-11_registry_row.xlsx` | paste-ready registry update |
| public TSV | `__Public/comparative-data/10.1121%2F1.4861344_Figures10-11.tsv` |

## Data role
**secondary** — a Heffner-lab compilation replotted here.

<!-- errata:begin -->
## Errata

Generated from `reference_tables/Heffner_etal_2014_errata.csv` by `_tools/dataset_builder/render_errata.R` -- edit the CSV, not this block. See `_tools/dataset_builder/ERRATA_CONVENTION.md`.

| id | variable | where printed | printed | repo value before | issue | proposed | status | evidence | note |
|---|---|---|---|---|---|---|---|---|---|
| Heffner_etal_2014-E002 | functional_interaural_distance_us | FIG. 11, p. 787, label “Jamaican fruit bat” (left of scale) | n/a (plotted position only) | 90.344 | cross_source_disagreement |  | proposed | The Fig. 11 leader lines for "kangaroo rat" and "Jamaican fruit bat" converge on a single tick at pixel row 955.5, which calibrates to 90.3 us (calibration spread 0.35%). Heffner, Koay & Heffner (2003) Hear. Res. 184:113-122 prints 96 us for Artibeus jamaicensis in the Fig. 4 label and in its Results, and the repo item Heffner_etal_2003_ResultsText carries 96 us. The same Fig. 11 reads 107.5 us for P. hastatus (printed 108) and 47.3 us for C. perspicillata (printed 47), so the 5.9% shortfall is specific to this point. | The two species share one plotted tick, so the figure cannot place them separately; prefer the printed 96 us from Heffner et al. (2003) over this reading. |

1 recorded, 1 open (proposed), 0 confirmed, 0 withdrawn.
<!-- errata:end -->

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Heffner_etal_2014/Heffner_etal_2014_Figures10-11_replot.R`. The script reads `Heffner_etal_2014_Figures10-11.csv` directly and writes `Heffner_etal_2014_Figures10-11_replot.png` beside it. Assistant inspection against the original source (PDF page 10–11): The two vertical panels retain the source Figure 10 linear 0–35 degree scale and Figure 11 log interaural-distance scale, with both-cue names left and one-cue names right. Close names overlap in the simplified display. Reconcile species labels and both scale positions, including shared ticks. **Human visual signoff: pending.**

**2026-11-28 cross-item check:** Run `python3 Heffner_etal_2014/reference_tables/Heffner_etal_2014_Figures9_10_crosscheck.py` from the repository root. The repeated localization threshold agrees across 21 exact shared species labels to a median absolute 0.42% and maximum absolute 4.08% (least weasel), consistent with independent leader-line digitizations. The figures include additional nonshared species. No values were averaged or replaced; human visual signoff remains pending.

## Source audit continuation (2026-11-30; Heffner_etal_2014_Figures10-11)

Read both original source scales and all 48 snapshot label rows: linear localization threshold versus log interaural distance, left/right cue groups, stars/italics/bold source meanings and the joined Egyptian-fruit-bat/prairie-dog and kangaroo-rat/Jamaican-fruit-bat leaders. Shared tick values retained.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_etal_2014/Heffner_etal_2014_Figures10-11.R`; `Rscript --vanilla Heffner_etal_2014/Heffner_etal_2014_Figures10-11_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Heffner_etal_2014_Figures10-11 constructed snapshot -- digitised leader-line scale positions.
# Fig.10 linear scale [35, 30, 25, 20, 15, 10, 5, 0] deg at px rows [76.4, 227.5, 377.9, 531.6, 682.6, 833.2, 984.8, 1137.7]; fit residuals (deg): [-0.015, 0.001, 0.039, -0.031, -0.011, 0.021, 0.02, -0.024]
# Fig.11 log scale [4000, 2000, 1000, 800, 400, 200, 100, 80, 40] us at px rows [85.5, 244.4, 403.2, 455.5, 613.5, 772.5, 931.7, 984.0, 1142.2]; fit residuals (%): [-0.05, 0.03, 0.15, -0.32, 0.15, 0.19, 0.13, -0.34, 0.04]
```

## Replot comparison for Figures10-11 on 2026-12-02

Restored the vertical strips, source-side label groups, shared ticks and separate attachment and text heights in both figures. Bold and italic cue types follow the item table. Run `Rscript --vanilla 'Heffner_etal_2014/Heffner_etal_2014_Figures10-11_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 10–11.
