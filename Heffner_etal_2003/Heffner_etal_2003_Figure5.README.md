# Heffner et al. (2003) — Figure 5 (digitised), interaural distance vs high-frequency hearing

## Remaining-eleven source correction pass (2026-11-30)

Recovered eight separate open circles by following native source ring arcs, including two extra rings in the rhesus cluster. Snapshot now has70 glyphs:59 open circles,8 filled circles,3 triangles. Coordinates and source overlays preserved; all prior coordinates retained. Aj remains as plotted, with its own-paper Results discrepancy documented rather than forced to agree.

Assistant geometry comparison complete for70 source glyphs. Unlabelled glyphs remain anonymous and comparative provenance remains secondary. Human visual signoff pending.

Commands from the repository root: `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure5.R`; `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure5_replot.R`. The replot reads only the item CSV. Output changes: `reference_tables/Heffner_etal_2003_Figure5_remaining11_output_diff.csv`; earlier capture: `reference_tables/Heffner_etal_2003_Figure5_pre_remaining11_capture.csv`. No merge was run.

Earlier capture/review history follows; this pass supersedes conflicting old counts, copying assumptions and methods.

## Further source search and correction (2026-11-30)

PublisherFigure5 JPEG533x426 is lower resolution than native945x755; large-image endpoint404. Aj plotted position still differs from131kHz/96us Results; source image itself shows Aj at plotted position. Existing62 source glyphs retained.

Remaining: Eight caption-count circles remain merged. Aj discrepancy belongs to source figure versus Results; plotted and printed measurements are kept separate.

Obtain original artwork/source point table to separate merged circles; retain Aj as plotted with own-Results discrepancy, rather than adjusting it to force agreement. Human signoff pending.

Earlier capture/review history follows; where it conflicts, the current correction above supersedes it.

Heffner, R. S., Koay, G., & Heffner, H. E. (2003). *Hearing in American leaf-nosed bats. III:
Artibeus jamaicensis.* Hearing Research 184, 113–122.
https://doi.org/10.1016/s0378-5955(03)00233-8

**Item:** `Heffner_etal_2003_Figure5` · **Item encoded:** `10.1016%2Fs0378-5955(03)00233-8_Figure5` ·
**Public TSV:** `__Public/comparative-data/10.1016%2Fs0378-5955(03)00233-8_Figure5.tsv`

**Fig. 5** (p. 119). Log–log scatter of highest audible frequency at 60 dB SPL against functional
interaural distance for mammals; printed statistics *r* = −0.792, *p* ≤ .0001, **n = 67**, plus
three subterranean species drawn as open triangles and excluded from the correlation.

## ⚠️ Digitised data, not printed values — and incomplete by construction

## Method, precision, and what was resolved

- **Digitisation method:** pixel digitisation of the **embedded 755 × 945 px bitmap** at native
  resolution by `Heffner_etal_2003_Figure5_extract.py` (conda env `python`), run 2026-10-31; a
  second run reports "snapshot unchanged". Ticks were read just outside the axis lines and matched
  to the printed decade labels. Markers were found by normalised cross-correlation with three
  templates cut from the figure itself — an open-circle ring, a filled disc (the eight bat species
  the caption keys) and an open triangle — at peak thresholds (0.40 / 0.50 / 0.60 of the map
  maximum) chosen so that no text glyph is accepted; centres were then refined on the marker's own
  ink (ring annulus or disc centroid).
- **Estimated error in the figure's own units: ±0.9% on both axes** (log-fit residuals on the
  printed ticks: −0.51% to +0.75% on *x*, −0.81% to +0.91% on *y*), plus roughly 0.3% per pixel of
  marker centring.
- **Points contained vs resolved: the figure contains 70 plotted points — the caption's 67 circles
  plus 3 subterranean open triangles — and 62 were individually resolved** (51 open circles,
  8 filled circles, 3 triangles). **8 circles could not be separated from an overlapping neighbour
  and are absent from this item**; this dataset therefore *undercounts* the figure. **No point was
  inferred**: every row in the CSV is a marker found in the ink, and nothing was placed by
  assumption.
- **Identity:** only **21 of the 62 resolved markers carry a printed label**; the other 41 are
  unlabelled comparison points and keep `Species = NA`. Label-to-marker assignment was a separate
  visual step recorded in `reference_tables/Heffner_etal_2003_Figure5_label_assignment.csv`
  (20 `high`, 1 `medium` — "rhesus", whose leader line crosses a crowded cluster).

## Cross-checks against numbers printed in this paper (actual R run 2026-10-31)

| check | observed | printed | status |
|---|---|---|---|
| pocket gopher 60-dB limit | 8.70 kHz | 8.7 kHz (§4.2.3) | pass |
| naked mole rat 60-dB limit | 11.31 kHz | 11.5 kHz (§4.2.3) | pass |
| blind mole rat 60-dB limit | 5.95 kHz | 5.9 kHz (§4.2.3) | pass |
| *A. jamaicensis* 60-dB limit | 137.0 kHz | 131 kHz (Results p. 116) | pass |
| *A. jamaicensis* interaural distance | 92.4 µs | 96 µs (Fig. 4 label) | pass |
| *C. perspicillata* interaural distance | 45.1 µs | 47 µs (Fig. 4 label) | pass |
| *P. hastatus* interaural distance | 102.9 µs | 108 µs (Fig. 4 label) | pass |
| markers resolved of the 70 plotted | 62 | 62 | pass |
| resolved markers carrying a label | 21 | 21 | pass |

The three subterranean triangles reproduce the three numbers §4.2.3 prints to 0.0–1.7%, which is
the strongest evidence that the ordinate calibration is right. The three bat abscissa values sit
2–5% below their printed labels — within the plotting precision of the figure itself, since several
unlabelled points (elephant 3370 µs / 10.4 kHz; human 879 µs / 17.5 kHz; chinchilla 227 µs /
33.0 kHz; cat 260 µs / 78.9 kHz) land on their literature values to ≈1%.

## Source traceability (secondary data)

`reference_tables/Heffner_etal_2003_Figure5_references.csv` resolves **every key the caption
prints** (Aj, Cp, Ef, Ml, Nl, Ph, Ra, Rf) to the full bibliography entry, and adds the three
subterranean triangles from §4.2.3. The ten labels the caption calls "some familiar species …
labeled for comparison" (porpoise, wild mouse, dolphin, harp seal, hooded rat, cat, chinchilla,
rhesus, human, elephant) carry **no citation anywhere in the paper** and are recorded as
`UNRESOLVED`; the 41 unlabelled markers cannot be traced at all.

## Pipeline

| file | role |
|---|---|
| `Heffner_etal_2003_Figure5_extract.py` | reproducible bitmap digitisation -> frozen snapshot (Python: pymupdf, numpy, scipy, pandas, pillow) |
| `Heffner_etal_2003_Figure5_snapshot.csv` | constructed snapshot (the digitisation as captured, in the figure's own units) |
| `Heffner_etal_2003_Figure5.R` | snapshot -> analysis CSV + public TSV; `table_checks` |
| `Heffner_etal_2003_Figure5.csv` | analysis data |
| `Heffner_etal_2003_Figure5_digitisation_check.png` | overlay check: detected markers and values drawn on the bitmap |
| `reference_tables/Heffner_etal_2003_Figure5_label_assignment.csv` | marker → printed label (visual step) |
| `reference_tables/Heffner_etal_2003_Figure5_references.csv` | per-point sources, with the unresolved labels declared |
| `reference_tables/Heffner_etal_2003_Figure5_definitions.csv` | data dictionary |
| `Heffner_etal_2003_Figure5_registry_row.xlsx` | paste-ready registry update |
| public TSV | `__Public/comparative-data/10.1016%2Fs0378-5955(03)00233-8_Figure5.tsv` |

## Data role
**secondary** — a Heffner-lab compilation. The one point this paper measured itself (Aj) is carried
as primary by `Heffner_etal_2003_ResultsText`.

<!-- errata:begin -->
<!-- errata:end -->

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure5_replot.R`. The script reads `Heffner_etal_2003_Figure5.csv` directly and writes `Heffner_etal_2003_Figure5_replot.png` beside it. Assistant inspection against the original source (PDF page 7): 62 extracted markers follow the source log-log descending cloud. Open circles, filled circles and open triangles are retained; source labels and regression line are omitted. Review all marker identities, coordinates and possible overlap against source. **Human visual signoff: pending.**

## Figure 4 / Results check (2026-11-28)

Run `python3 Heffner_etal_2003/reference_tables/check_figures4_5_against_results.py` from the repository root; it writes `reference_tables/Heffner_etal_2003_Figures4_5_results_crosscheck.csv`. The *Artibeus jamaicensis* Figure 4 curve crosses 60 dB at 2.830 and 130.796 kHz, agreeing with printed 2.8 and 131 kHz; its 96 µs label matches Results text. The labeled `Aj` Figure 5 marker gives 137.02 kHz and 92.39 µs, differing from the printed 131 kHz and 96 µs by +4.60% and −3.76%. The existing digitisation-check overlay places `Aj` on the source's filled marker. This is an open cross-panel precision/placement issue, not evidence to overwrite the plotted coordinate with prose. Independently reconcile the source marker and scale; human source/snapshot signoff remains pending.

A separate cross-paper script and seven-row report are kept in `Evo-M1-Trait-Data-restricted/restricted_checks/_cross_table/Heffner_2003_Figure5_vs_cited_primaries/` because they compare this compilation with its cited earlier measurement lineage. `Cp` and `Ph` high limits differ from their Koay 2003/2002 Results by +0.57% and −0.55%; `Nl` differs from the earlier Koay 1998 plotted high limit by −0.07%; `Ra` differs by −4.87%. The latter remains open for source-marker/scale review, alongside `Aj`. These are related readings of the same underlying studies, not independent animal samples.

## Source audit continuation (2026-11-30; Heffner_etal_2003_Figure5)

Checked native source support for all 62 captured markers and the original Aj label/calibration. Eight source circles remain merged/unextracted; Aj marker-versus-text discrepancy remains a publication/placement ambiguity, not silently corrected.

Still unresolved: Eight circles remain merged; Aj figure-versus-Results values disagree. Obtain a source with separable merged circles and adjudicate the Aj137.02kHz/92.39µs versus printed131kHz/96µs difference without forcing agreement. Human visual signoff pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure5.R`; `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure5_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

Capture context formerly above the snapshot header is retained below and in the layout declaration. Legacy counts/descriptions in these notes may refer to earlier audit stages.

```text
# Heffner_etal_2003_Figure5 constructed snapshot -- digitised scatter markers.
# x ticks [40, 50, 60, 90, 100, 200, 300, 500, 700, 800, 1000, 4000] us at px [140, 178, 209, 278, 295, 412, 481, 565, 622, 645, 682, 915]; log-fit residuals (%): [-0.51, -0.24, -0.04, 0.45, 0.02, 0.27, 0.75, -0.38, -0.14, 0.18, -0.13, -0.22]
# y ticks [100, 70, 60, 50, 30, 20, 10, 5] kHz at px [100, 169, 198, 232, 330, 409, 541, 670]; log-fit residuals (%): [0.34, -0.19, 0.01, 0.41, 0.08, -0.81, -0.74, 0.91]
# caption n = 67 circles + 3 subterranean triangles = 70 plotted points;
# 70 reviewed glyphs:59 open circles,8 filled circles,3 excluded triangles; eight ring-arc readings appended; human signoff pending.
```

## Metadata consistency audit (2026-12-01)

Aligned native center names to source_x_px/source_y_px and refreshed superseded extraction counts in the dictionary. Printed regression and source text labels remain omitted from the simple replot; anonymous glyphs remain anonymous.

Scientific values, units, source row order and existing identity/quality caveats are unchanged. The metadata index in `_keys/figure_metadata.json` records the analysis row unit and evidence locations; item-field dictionaries describe every analysis column.

Commands from the repository root: `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure5.R`; `Rscript --vanilla Heffner_etal_2003/Heffner_etal_2003_Figure5_replot.R`. The saved replot PNG is byte-identical to the pre-metadata version. Assistant inspection against the preserved source confirmed the same panels, series, axis scales, relative shape and available uncertainty. This is a metadata/shape check; human scientific/visual signoff remains pending.

## Replot comparison for Figure5 on 2026-12-02

Restored the published correlation stroke and the axis limits of the source scatterplot. The stroke uses graphical endpoint readings. Run `Rscript --vanilla 'Heffner_etal_2003/Heffner_etal_2003_Figure5_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 7. [Reference-line readings](reference_tables/Heffner_etal_2003_Figure5_reference_lines.csv) give the stroke endpoints and axis ticks in full-page pixels from `pdftoppm -scale-to 1500` with the origin at the upper left. These readings describe the printed line. The item CSV supplies the observations.
