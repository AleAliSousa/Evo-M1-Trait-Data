# Heffner_etal_2013_Figure2

**Replot check (2026-11-28):** Run `Rscript --vanilla Heffner_etal_2013/Heffner_etal_2013_Figure2_replot.R` from the repository root. It reads the 38-row item CSV and saves `Heffner_etal_2013_Figure2_replot.png`. The assistant checked the pure-tone and noise-band shapes, log frequency axis, 60-dB guide and source series order against PDF p. 4 (printed p. 45). Source leader labels are replaced by a legend. The saved vector extraction overlay is separate evidence; human visual signoff remains pending.

## Source
Heffner, R. S., Koay, G., & Heffner, H. E. (2013). Hearing in American leaf-nosed bats. IV: the Common vampire bat, *Desmodus rotundus*. *Hearing Research*, 296, 42-50. doi:10.1016/j.heares.2012.09.011. Public copy: `Heffner_etal_2013/Heffner_etal_2013.pdf` (born-digital).

Registry Item **Figure 2 (p. 45, PDF page 4)**.

## Why this item exists
The full mean pure-tone audiogram of *D. rotundus* (29 frequencies). The Results text (item `Heffner_etal_2013_ResultsText`) gives only the summary (716 Hz-113 kHz at 60 dB; best −5 dB SPL at 20 kHz). Note: the text layer drops that minus sign (encoded as a control byte); erratum Heffner_etal_2013-E001 (proposed) flags `best_sensitivity_dB = 5` in the ResultsText item.

## Snapshot and extraction method
The figure is born-digital vector art. `Heffner_etal_2013_Figure2_extract.py` (PyMuPDF 1.28) reads the drawing commands on PDF page 4: the black 0.97-pt polyline (pure tones, 29 vertices, each with a filled marker at the same position) and the grey 1.16-pt polyline (noise bands, 9 vertices), plus the axis tick segments. Calibration by least squares: x = log10(kHz) on the 11 labelled ticks (.5, 1, 2, 4, 8, 10, 20, 40, 80, 100, 116 kHz; max residual 0.13 pt, ~0.3% in frequency); y = dB SPL on the 18 ticks −5…80 (max residual 0.11 dB). Estimated error: ±0.2 dB, ±0.5% frequency. Rows: legend order (Pure Tone, then Noiseband), then increasing frequency. Pixel/pt coordinates are kept. `Heffner_etal_2013_Figure2_digitisation_check.png` overlays every extracted vertex on a 300-dpi render (checked by eye: all 38 sit on the printed markers).

## Build
`Heffner_etal_2013_Figure2.R` reads the snapshot, labels stimulus, n (3 animals for the mean pure-tone curve), `source_ref_key`, `data_role`, harmonises the caption name 'D. rotundus' via `_keys/General/species_key.csv`.

Run clean 2026-10-30 with `LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 Rscript --vanilla Heffner_etal_2013/Heffner_etal_2013_Figure2.R` (R 4.5.3, conda env `evom1-r`) from the repo root. Reader: an AI assistant (Claude) for A. de Sousa, 2026-10-30.

## Checks
Fatal checks in the script against the text (p. 45): 60-dB SPL crossings of the pure-tone curve = 0.712 kHz (text 716 Hz; Discussion 710 Hz) and 113.3 kHz (text 113 kHz), both within 2%; minimum = −5.0 dB at 19.9 kHz (text '−5 dB at 20 kHz'); Results point values 72 dB at 500 Hz, 20 dB at 63 kHz, 1 dB at 71 kHz, 74.5 dB at 116 kHz reproduced as 71.9, 20.0, 0.6, 74.3 dB.

## Secondary data / sources
The 'Noiseband Thresholds' series is Gröger & Wiegrebe (2006), cited in the caption: `reference_tables/Heffner_etal_2013_Figure2_references.csv` (bibliography entry p. 49; DOI kept as the text layer gives it and noted). Join on `source_ref_key`.

## Data role
both: pure-tone series primary (mean of 3 animals); noiseband series secondary.

## Observation level
Group mean (3 individuals) per frequency; secondary series as plotted by the source.

## Units
kHz; dB SPL.

## Flags (kept as printed)
- Frequencies are kept as extracted (3 s.f.), not snapped to nominal test frequencies.

## Files
| file | role |
|---|---|
| `Heffner_etal_2013_Figure2_snapshot.csv` | constructed/frozen snapshot (read as text, never edited) |
| `Heffner_etal_2013_Figure2_extract.py` | vector extraction script that wrote the snapshot |
| `Heffner_etal_2013_Figure2_digitisation_check.png` | overlay check image |
| `Heffner_etal_2013_Figure2.R` | snapshot -> analysis CSV + public TSV |
| `Heffner_etal_2013_Figure2.csv` | analysis CSV |
| `reference_tables/Heffner_etal_2013_Figure2_definitions.csv` | data dictionary |
| `reference_tables/Heffner_etal_2013_Figure2_references.csv` | cited sources, join on ref_key |
| `Heffner_etal_2013_Figure2_registry_row.xlsx` | registry row proposal (live 34-col Sheet1 header) |
| `__Public/comparative-data/10.1016%2Fj.heares.2012.09.011_Figure2.tsv` | public TSV (repo-level) |

Human visual check of the snapshot: pending (record `DDMMYYYY_initials` in `__ReadMe.xlsx` column AH).

## Source audit continuation (2026-11-30; Heffner_etal_2013_Figure2)

Independently matched all 38 snapshot coordinates to original PDF path vertices within 0.015pt; source black pure-tone and grey noiseband identities, all tick scales and the 60-dB guide were inspected on PDF p.4.

Assistant source comparison is complete at the extracted precision and recorded omissions. Human source/snapshot signoff remains pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_etal_2013/Heffner_etal_2013_Figure2.R`; `Rscript --vanilla Heffner_etal_2013/Heffner_etal_2013_Figure2_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure2 on 2026-12-02

Restored the frequency ticks and open-axis presentation of the printed audiogram. Run `Rscript --vanilla 'Heffner_etal_2013/Heffner_etal_2013_Figure2_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 4.
