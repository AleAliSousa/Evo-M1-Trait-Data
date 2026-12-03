# Heffner et al. (2014) — Figure 3 (digitised), alpaca audiogram

**Replot check (2026-11-28):** Run `Rscript --vanilla Heffner_etal_2014/Heffner_etal_2014_Figure3_replot.R` from the repository root. It reads the item CSV and saves `Heffner_etal_2014_Figure3_replot.png`. The assistant checked the A/B/C letter series, source mean curve, log frequency axis and 0/60-dB guides against PDF p. 6 (printed p. 782). Letter offsets are simplified. The source's 20-versus-22.5-kHz tick ambiguity is retained as documented below; no value was altered to resolve it. Human visual signoff remains pending.

Heffner, R. S., Koay, G., & Heffner, H. E. (2014). *Hearing in alpacas (Vicugna pacos):
Audiogram, localization acuity, and use of binaural locus cues.* J. Acoust. Soc. Am.
135, 778–788. https://doi.org/10.1121/1.4861344

**Item:** `Heffner_etal_2014_Figure3` · **Item encoded:** `10.1121%2F1.4861344_Figure3` ·
**Public TSV:** `__Public/comparative-data/10.1121%2F1.4861344_Figure3.tsv`

**FIG. 3** (p. 782). Auditory detection thresholds for three alpacas; the plotted symbols are the
letters **A**, **B** and **C**, one per individual, and the solid line is their mean. Arrows mark
the frequencies audible at 60 dB SPL.

## ⚠️ Digitised data, not printed values

Every threshold in `Heffner_etal_2014_Figure3.csv` was read off the plotted figure. The paper
prints only six summary numbers (the Results text); the 42 individual thresholds appear nowhere
else. Use `Heffner_etal_2014_ResultsText` for the headline values.

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded 682 × 1015 px bitmap** at native
  resolution (never a re-render) by `Heffner_etal_2014_Figure3_snapshot.R` (R port of the former `_snapshot.py`, now
  `_snapshot.py.retired`; conda env `evom1-r`: magick + poppler `pdfimages`), first run 2026-10-31 in Python; the R port
  regenerates the frozen snapshot **byte-identically** (run in a temporary directory, never in place).
  Axis lines were found as the longest fully dark column/row, ticks as the dark runs just outside
  them, giving nine ordinate ticks (80…0 dB SPL, linear fit, residuals ≤ 0.24 dB) and 14 abscissa
  ticks (log fit). Letter glyphs were segmented as connected components inside the plot frame
  (splitting components taller than 24 px or wider than 22 px into two) and identified as A, B or C
  by normalised cross-correlation against exemplars cut from the uncrowded 1 kHz cluster.
- **Estimated error in the figure's own units: ±0.4 dB.** The mean of the three digitised letters
  reproduces the three means the Results text prints — 70.5 dB at 25 Hz, −0.5 dB at 8 kHz,
  79 dB at 40 kHz — to −0.29, −0.40 and −0.23 dB respectively. Frequencies are the printed tick
  labels, not digitised.
- **Points contained vs resolved: the figure contains 42 plotted points (14 frequencies × 3
  animals) and all 42 were individually resolved.** Ten of the 42 were printed as a merged glyph
  pair; those were split at the nominal glyph size (17 × 15 px) rather than measured separately and
  are flagged `marker_glyphs_overlapped = yes`. **No point was inferred** — every one of the 42
  letters is present in the ink.

## Cross-checks against this paper's own printed numbers (actual R run 2026-10-31)

| check | observed | printed | status |
|---|---|---|---|
| mean threshold at 0.025 kHz | 70.21 dB SPL | 70.5 | pass |
| lowest mean threshold | −0.90 dB SPL | −0.5 | pass |
| frequency of best hearing | 8 kHz | 8 | pass |
| mean threshold at 40 kHz | 78.77 dB SPL | 79 | pass |
| largest inter-individual range | 9.14 dB | "up to 9 dB" | pass |
| mean at the tick printed "20" | 23.52 dB SPL | ≤ 25 dB SPL to 22.5 kHz | pass |

The 60-dB arrows digitise to 0.039 kHz and 33.6 kHz against the text's 40 Hz and 32.8 kHz.

## Pipeline

| file | role |
|---|---|
| `Heffner_etal_2014_Figure3_snapshot.R` | reproducible bitmap digitisation -> frozen snapshot (R: magick, poppler `pdfimages`); the earlier Python version is kept as `Heffner_etal_2014_Figure3_snapshot.py.retired` |
| `Heffner_etal_2014_Figure3_snapshot.csv` | constructed snapshot (the digitisation as captured, in the figure's own units) |
| `Heffner_etal_2014_Figure3.R` | snapshot -> analysis CSV + public TSV; `table_checks` |
| `Heffner_etal_2014_Figure3.csv` | analysis data |
| `Heffner_etal_2014_Figure3_digitisation_check.png` | overlay check: detected markers and values drawn on the bitmap |
| `reference_tables/Heffner_etal_2014_Figure3_definitions.csv` | data dictionary |
| `Heffner_etal_2014_Figure3_registry_row.xlsx` | paste-ready registry update |
| public TSV | `__Public/comparative-data/10.1121%2F1.4861344_Figure3.tsv` |

## Data role
**primary** — this paper's own behavioural measurements, but `value_origin = digitised_from_figure`
on every row.

<!-- errata:begin -->
## Errata

Generated from `reference_tables/Heffner_etal_2014_errata.csv` by `_tools/dataset_builder/render_errata.R` -- edit the CSV, not this block. See `_tools/dataset_builder/ERRATA_CONVENTION.md`.

| id | variable | where printed | printed | repo value before | issue | proposed | status | evidence | note |
|---|---|---|---|---|---|---|---|---|---|
| Heffner_etal_2014-E001 | frequency_kHz | FIG. 3, p. 782, abscissa tick printed “20” (second from the right-hand end) | 20 | 20 | publication_ambiguity | 22.5 | proposed | The 14 abscissa ticks were located in the embedded bitmap. Fitting log10(frequency) to pixel column over the other 13 printed labels leaves a residual of +10.4% at this tick if its value is 20 kHz, but +0.07% if it is 22.5 kHz (all other residuals then <= 0.9%). The Results text (p. 781) names 22.5 kHz as a test frequency: "Thresholds remained at 25 dB SPL or better up to 22.5 kHz". | The CSV keeps the printed label 20 in frequency_kHz; the position-implied 22.5 kHz is carried alongside in frequency_kHz_from_tick_position. |

1 recorded, 1 open (proposed), 0 confirmed, 0 withdrawn.
<!-- errata:end -->

## Additional assistant check

Internal arithmetic screen (2026-11-28): `python3 ____TODO/check_figure_internal_arithmetic.py` verifies the recorded three-animal means and ranges at 14 frequencies against the individual thresholds; the maximum difference is 0.0033 dB. This tests the derived fields, not independent source glyph placement. Human visual signoff remains pending.

## Source audit continuation (2026-11-30; Heffner_etal_2014_Figure3)

Inspected all 42 letter-marker source crops and the original printed frequency/ordinate ticks. A/B/C identities are retained even where letters touch; the printed20 versus position22.5-kHz publication discrepancy is preserved.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_etal_2014/Heffner_etal_2014_Figure3.R`; `Rscript --vanilla Heffner_etal_2014/Heffner_etal_2014_Figure3_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Heffner_etal_2014_Figure3 constructed snapshot -- digitised letter markers.
# y ticks (px): [44.0, 107.0, 170.0, 234.0, 297.0, 362.0, 424.0, 487.0, 551.0] -> [80, 70, 60, 50, 40, 30, 20, 10, 0] dB SPL; x ticks (px): [123.0, 151.0, 230.0, 311.0, 392.0, 473.0, 554.0, 635.0, 716.0, 797.0, 880.0, 919.0, 961.0, 986.0]
# 60-dB arrows at px columns [175, 966] -> [0.039, 33.632] kHz (text: 0.040 and 32.8 kHz)
```

## Replot comparison for Figure3 on 2026-12-02

Restored the frequency ticks and open-axis presentation of the printed audiogram. Individual A/B/C glyphs are centred on their measured coordinates. Run `Rscript --vanilla 'Heffner_etal_2014/Heffner_etal_2014_Figure3_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 6.
