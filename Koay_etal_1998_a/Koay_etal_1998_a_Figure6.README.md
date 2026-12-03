# Koay, Heffner & Heffner (1998) — Figure 6

## Remaining-eleven source correction pass (2026-11-30)

Recovered point13 directly from its native circle lobe and label, using separately frozen printed-tick calibration. Now68 numeric source points plus the structurally absent Figure7-only beluga row. Reviewed all68 label-neighbourhood source crops; retained the other67 readings. Native reading reference and full source overlay deposited.

Assistant comparison complete at extracted precision. Keep61 absent from Figure6 and retain source-specific taxonomic/citation notes. Human visual signoff pending.

Commands from the repository root: `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure6.R`; `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure6_replot.R`. The replot reads only the item CSV. Output changes: `reference_tables/Koay_etal_1998_a_Figure6_remaining11_output_diff.csv`; earlier capture: `reference_tables/Koay_etal_1998_a_Figure6_pre_remaining11_capture.csv`. No merge was run.

Earlier capture/review history follows; this pass supersedes conflicting old counts, copying assumptions and methods.

## Further source search and correction (2026-11-30)

Inspected native1239x1650 150-dpi page and dense13/14/18 cluster. Author PDF URL and moved-path retry return university HTML, not a PDF (search cache had looked like PDF). Second EndNote1998PDF is a different paper, not a better copy. Corrected missing-case accounting:13 genuinely unresolved;61 is explicitly Figure7-only.

Remaining: One genuine Figure6 point13 (Macaca irus) lacks coordinates; dense13/14/18 and other labels lack independent click evidence.61 is not a missing Figure6 measurement.

Seek genuine original APA artwork/click evidence for point13 and dense labels. Keep61 structurally absent; do not fill either from related1998 papers. Human signoff pending.

Earlier capture/review history follows; where it conflicts, the current correction above supersedes it.

## Replot check (2026-11-26)

Run `Rscript --vanilla Koay_etal_1998_a_Figure6_replot.R` from the paper
folder, or pass its full path. The script reads the analysis CSV directly and
saves `Koay_etal_1998_a_Figure6_replot.png`. The 67 numeric points reproduce
the source's descending cloud on logarithmic axes with the printed marker
groups. The two rows lacking Figure 6 coordinates are not plotted. The
published fitted line, correlation and slope annotation are omitted; no fit
or extraction is rerun. Labels overlap in the dense cluster, as they do in the
source. Assistant source comparison found no new shape discrepancy; human
visual signoff remains pending.

**Source paper.** Koay, G., Heffner, R. S., & Heffner, H. E. (1998). Hearing in a megachiropteran fruit bat (*Rousettus aegyptiacus*). *Journal of Comparative Psychology*, 112(4), 371–382. https://doi.org/10.1037/0735-7036.112.4.371

**The item is a figure, not a table.** The paper prints no comparative table. Figure 6 (journal p. 378) plots **high-frequency hearing limit** (highest frequency audible at 60 dB SPL, kHz, log axis) against **functional interaural distance** (µs, log axis) for 68 labeled points; the **key to species — with the audiogram reference for every point — is the Figure 6 caption printed on the facing page** (p. 379). Registry row added by the owner (Item number "Figure 6"). This is the single most-cited source in the Bath sensory compilation (128 value uses).

## Files in this folder

| file | what it is |
| --- | --- |
| `koay_etal_1998.pdf` | the publication (scan; copy of the archive PDF) |
| `Koay_etal_1998_a_Figure6_snapshot.csv` | **frozen digitisation** of the figure's 67 recoverable points, full precision, verbatim from the Bath extraction |
| `Koay_etal_1998_a_Figure6.R` | canonical reformat: snapshot + caption key → CSV + public TSV |
| `Koay_etal_1998_Figure6_mirror.py` | offline Python mirror that generated the committed outputs — delete after verifying the `.R` |
| `Koay_etal_1998_a_Figure6.csv` | analysis-ready data, one row per caption entry (69 rows) |
| `reference_tables/…_caption_key.csv` | the caption's species key, verbatim (69 entries: Ef/Ml/Nl/Ra/Rf + 1–64), with medium and printed marker |
| `reference_tables/…_species_crosswalk.csv` | printed misprints/older names → corrected binomials (verified against page images) |
| `reference_tables/…_definitions.csv` | data dictionary (10-col schema) |
| `…_vs_SensoryData_compiled.csv` (moved 2026-09-05 to `Evo-M1-Trait-Data-restricted/restricted_checks/Koay_etal_1998_a/comparison/`) | audit vs the compiled sensory check fixture |

Public TSV: `__Public/comparative-data/10.1037%2F0735-7036.112.4.371_Figure6.tsv`.

## Provenance of the values — read before using

**Every value is digitised from the figure** (`value_origin = digitised_from_figure`): the underlying numbers appear nowhere in print. The digitisation is the Bath team's 2021 pass (`hearing data.xlsx`, sheet "Koay 1998 extract", Fig-6 block), frozen verbatim as the snapshot — per the house rule that a figure-derived value must be reproducible from a saved extraction, not hand-typed. Spot-checks against the rendered figure (pig ~500 µs/40 kHz; cattle ~1300/35; Ra ~139/64; Tursiops ~76/143) confirm the axes were read correctly.

- **Point 13 (*Macaca irus*)** sits in the dense mid-cluster and was not recoverable by the Bath digitisation — its row carries NA with the audiogram reference (Stebbins et al., 1966) preserved for a Route-A rebuild from the primary.
- **Point 61 (beluga)** appears in **Figure 7 only** (caption states this); no Figure 6 value.
- An **older digitisation pass** survives in `Meeting 23 July/hearing data.xlsx` — see comparisons below.
- The Rousettus point (Ra) is the paper's **own audiogram** (primary); every other point compiles the caption's cited audiogram (secondary) — hence Data role **both**.

## Caption key & species names

The caption was transcribed verbatim (the PDF is a scan; ambiguous binomials verified against 350 dpi page images). The paper prints several misprints/older names — kept as printed and mapped in the crosswalk: *Cercopithecus aithiops* (→ *Chlorocebus aethiops*), *Sylvilagus floridana* (→ *floridanus*), *Sciureus niger* (→ *Sciurus*), *Mesocricetus auritus* (→ *auratus*), *Chinchilla laniger* (→ *lanigera*), *Orcina orca* (→ *Orcinus*), *Macaca irus* (→ *M. fascicularis*), *Lemur fulvus* (→ *Eulemur*), plus genus-era notes (*Marmosa/Thylamys elegans*, *Spalax/Nannospalax ehrenbergi*). Note the caption's hedgehog (#4) is ***Hemiechinus auritus*** (Ravizza et al. 1969b **audiogram**) — distinct from HH1992a's *Paraechinus hypomelas* (Chambers '71 **localization**); the two Heffner-corpus hedgehogs are different species measured for different traits, which explains the compilation's hedgehog confusion flagged in the HH1992a build.

## Comparison vs the compiled check fixture

Check rows citing "Koay et al 1998" for the two figure traits, 94 rows:

- **7 agree exactly** with the frozen digitisation (the check's own `digitised_from_figure` values).
- **4 digitised-origin check values do not match this snapshot**: beluga high-freq is a **Figure 7** value (correctly so); Inia high-freq + interaural and Orcinus interaural trace to the **older Meeting-23-July digitisation pass** (verified present there). Provenance documented, nothing lost.
- **80 differ by design**: published-origin check values follow compilation Rule 3 (values taken from Koay's cited primaries where stated) — the digitisation is not their source.
- **7 rows cite this paper for species not in the figure**: *Delphinus delphis* (the same dolphin-duplication defect found in the HH1992a build) and *Carollia perspicillata*, *Phyllostomus hastatus*, *Rhinolophus rouxii* (those audiograms are Koay et al. **2002/2003** — mis-citation in the compilation).

## Notes for the database

- Figure 7 (low-frequency vs high-frequency limits, incl. the beluga) was also digitised by the Bath team (same extract sheet, separate block) — a natural second item (`Figure 7` registry row) when wanted.
- The compilation's *published* audiogram-limit values route to the individual Heffner-lab papers in the caption key (Route-A candidates), not to this item.
- `species_key.csv` token: `Koay1998`.

**2026-11-28 cross-item check:** Run `python3 Koay_etal_1998_a/reference_tables/Koay_etal_1998_a_Figures6_7_crosscheck.py` from the repository root. The same high-frequency limit is Figure 6's y coordinate and Figure 7's x coordinate. For 57 shared numeric figure labels, independent digitizations differ by a median absolute 0.85% and maximum absolute 3.05%. Figure-specific missing/extra labels are excluded. This supports source identity and axis calibration at the current digitization precision; it is not human signoff or a reason to overwrite either reading.

## Source audit continuation (2026-11-30; Koay_etal_1998_a_Figure6)

Retained prior same-source axes/outlier checks and57-label cross-figure check; current source-limited review does not recover two missing-coordinate rows or separate all dense numbered labels. The public snapshot lacks raw click coordinates.

Still unresolved: Two source rows lack coordinates, and dense-cluster labels cannot all be traced from the public snapshot, which has no click records. Recover the original point/click evidence or a higher-resolution source and reconcile each remaining dense-cluster label; do not supply the two absent coordinates by cross-paper substitution. Human visual signoff pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure6.R`; `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure6_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Metadata consistency audit (2026-12-01)

Marked the Figure-7-only beluga roster row as caption context, retaining its blank Figure 6 values and blank value_origin. Updated the obsolete point-13 recovery description. The source regression is omitted from the replot.

Scientific values, units, source row order and existing identity/quality caveats are unchanged. The metadata index in `_keys/figure_metadata.json` records the analysis row unit and evidence locations; item-field dictionaries describe every analysis column.

Commands from the repository root: `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure6.R`; `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure6_replot.R`. The saved replot PNG is byte-identical to the pre-metadata version. Assistant inspection against the preserved source confirmed the same panels, series, axis scales, relative shape and available uncertainty. This is a metadata/shape check; human scientific/visual signoff remains pending.

## Replot comparison for Figure6 on 2026-12-02

Restored the printed regression stroke. Its endpoint-based log–log slope is approximately −0.399. The paper reports −0.407. Run `Rscript --vanilla 'Koay_etal_1998_a/Koay_etal_1998_a_Figure6_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 9. [Reference-line readings](reference_tables/Koay_etal_1998_a_Figure6_reference_lines.csv) give the stroke endpoints and axis ticks in full-page pixels from `pdftoppm -scale-to 1500` with the origin at the upper left. These readings describe the printed line. The item CSV supplies the observations.
