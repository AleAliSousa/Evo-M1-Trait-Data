# Koay, Heffner & Heffner (1998) — Figure 7

## Overlapping labels 24 and 32 (2026-12-02)

Figure 7 on p. 380 contains two touching filled discs beside the printed
dashed regression line. The old extractor searched a 29 × 29 rendered-pixel
window for the strongest dark center. For label 24 it moved above the seed for
label 32. The current reader uses the following figure-derived estimates.

| Figure label and provisional assignment | High limit at 60 dB SPL | Low limit at 60 dB SPL |
|---|---:|---:|
| 24, eastern chipmunk, lower disc | 51.80 kHz | 0.0397 kHz |
| 32, kangaroo rat, upper disc | 51.77 kHz | 0.0422 kHz |

The printed labels and their initial extraction seeds place 24 below and 32 to
the right near the upper disc. Neither has a leader line. Both analysis notes
mark the individual assignments provisional. The separately reported chipmunk
39 Hz and kangaroo rat 42 Hz are consistent with this assignment; the extraction
uses only the ink and the printed axis ticks. The logged-out Internet Archive microfilm reader identified p. 380 (leaf 53) and displayed the Figure 7 caption. Its page image did not render the cluster at standard or enlarged zoom. [December 1998 microfilm preview](https://archive.org/details/sim_journal-of-comparative-psychology_1998-12_112_4/page/380/mode/1up)

The two-disc calculation measures shape and edge blur on 25 isolated filled
circles in the same figure. It excludes the neighboring numeral strokes and
the band crossed by the dashed line. Four band widths and three control-marker
sizes were tested on each of the two author/paper JPEGs. Across all 24
comparisons, the mean absolute grayscale residual was 11.8–17.0 for two discs
and 25.9–42.1 for a single disc. The upper center fell at y = 583.29–584.05
native pixels and the lower at y = 588.01–588.17. These ranges describe
sensitivity to those settings. The two similar images offer no independent
specimen evidence. Source detail and fitted centers (held in the private source repository: `Koay_etal_1998_a/reference_tables/Koay_etal_1998_a_Figure7_overlap_source.png`) · [Model comparisons](reference_tables/Koay_etal_1998_a_Figure7_overlap_audit.csv)

From the repository root:

```sh
python3 Koay_etal_1998_a/Koay_etal_1998_a_Figure7_extract_snapshot.py --write
Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure7.R
Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure7_replot.R
```

The first command uses the two native source images and the earlier frozen
capture to replace only the two reviewed records. The second reads the frozen
snapshot and the caption/reference keys; the third plots the 58 data points
on the original log scales. The published regressions, slope labels and
shading are omitted. Human scientific and visual signoff is pending.

## Local Wayback source review (2026-12-01; historical)

Follow-up acquisition: all3 species-table links were pursued successfully. Exact April2005 author pages are preserved in `____TODO/reference_sources/heffner_wayback_2005/`, alongside15 literal SPL-range summary rows and their source/censoring caveats. Chipmunk and kangaroo60dB values corroborate the printed references; groundhog hearing limits supply no retinal width. No original figure coordinate was replaced.

Inspected user-provided Wayback PDFs for1980 Glires,1985 cricetid rodents,2001 five-rodent audiograms and2010 capture of1998 Koay paper. Recovered original public-source files where current live routes failed. Created missing Heffner_Masterton_1980 source folder; retained existing paper identities for1985/2001/1998.

Primary2001 Results3.1/PDF4/printed141 gives chipmunk39Hz-52kHz. Primary1980 PDF10/printed1593 gives kangaroo-rat42Hz at60dB;1985 Table1/PDF8/printed282 gives0.042kHz-52kHz and marks low limit extrapolated. Current approximate Figure7 limits are chipmunk43.4Hz/51.72kHz and kangaroo41.9Hz/51.77kHz. Original24/32 ink/label overlap remains unresolved; printed39Hz is not a measured1998 source centre.

Saved archive provenance and5 unchanged source files, two-row related-source comparison and standalone inspected zoom replot. No original figure value, source coordinate, identity or uncertainty flag changed.

Remaining: Labels24/32 remain low-confidence in Figure7; the11.3% chipmunk low-limit discrepancy needs original-centre/source-data reconciliation.

Next: Use the archived primary PDFs and check the three actual homepages.utoledo.edu species-table links recorded from archive HTML. Their tables were absent from the supplied collections but have now been retrieved from their own exact2005 captures. Seek distinct original Figure7 artwork; do not replace figure coordinates with later reported limits. **Human scientific/visual signoff remains pending.**

Provenance: `____TODO/figure_wayback_sources_2026-12-01.json`; two-case review: `____TODO/figure_wayback_source_review_2026-12-01.csv`. No archive script or document instruction was executed.

Comparison command run: `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure7_wayback_reference_replot.R`. Inspected its PNG against the source2001 Results and1985 Table1. It reads the two-row comparison CSV directly, retains24/32 order, uses log axes and kHz, and explicitly zooms the two uncertain points. Source marks and approximate original readings remain separate; no error bars were supplied or invented. It omits all other species and fits, and does not extract, refit, smooth or merge. The original full Figure7 replot/data remain unchanged; this is an unregistered reference comparison.

## Supplement and thesis follow-up (2026-12-01; prior stage)

Followed original audiogram sources for labels24(eastern chipmunk;Heffner/Contos1989 ARO233-234) and32(kangaroo rat;Heffner/Masterton1980 DOI10.1121/1.385213). The1985 comparative-paper author PDF returned a college-homepage redirect, not the cited paper.

Bibliographic audiogram leads identify the right taxa, but no inspected numerical table or new Figure7 artwork separated the touching24/32 labels. Cached search snippets are not a retrieved primary table.

No plotted limit or source centre changed; both low-confidence flags remain. Recorded the non-paper redirect so HTTP200 cannot be mistaken for successful source retrieval.

Remaining: Source discs 24/32 remain inseparable from touching labels in the available Figure 7 artwork.

Next: Inspect1980 primary audiogram/table and1989 ARO233-234; seek original Figure7 artwork. Keep source figure readings separate from independent hearing-limit estimates until exact correspondence is checked. Human signoff pending. **All human scientific/visual signoffs remain pending.**

Current case review: `____TODO/figure_supplement_and_thesis_leads_2026-12-01.csv`; HTTP/ZIP evidence: `____TODO/figure_supplement_source_retrievals_2026-12-01.json`. Earlier sections are historical.

## Infant and thesis source follow-up (2026-12-01; prior stage)

Followed the prior invalid November2020 archived author PDF with full-file and HTTP Range-tail requests. Both yielded HTTP429; the range request redirected to an October2021 capture.

No authentic missing PDF tail recovered. The previously inspected valid archived Figure7 retains the same24/32 label occlusion. No different source centre identified.

Recorded exact archive/range responses and hashes. No malformed-PDF reconstruction or source-point change.

Remaining: Source discs 24/32 remain inseparable from touching labels in the available Figure 7 artwork.

Next: Seek a genuinely different Figure7 original or numerical table. Revisit the archived payload only when authentic complete bytes are available; HTTP429 is an access failure. Human signoff pending. **Human scientific/visual signoffs remain pending.**

Evidence: `____TODO/figure_infant_thesis_and_source_leads_2026-12-01.csv`; primary PDFs and reviewed pages in `____TODO/reference_sources/figure_infant_followup_2026-12-01/`, with URL/response/hash manifest in `____TODO/figure_infant_source_retrievals_2026-12-01.json`. Earlier sections retain historical counts and access states.

## B/C and thesis source follow-up (2026-12-01; prior stage)

Wayback exact-URL index exposed two distinct archived official author PDFs. Retrieved a valid 12-page2020-01 copy and a 2020-11 payload that fails PDF parsing. APA direct DOI route returned403. Inspected actual Figure 7 from the valid copy on PDF10 rather than inferring improvement from PDF size or adjacent pages.

Archived Figure 7 is 1239x1650, versus current1238x1650, with slight pixel differences;24/32 remain merged into their labels. The archived1981x2640 neighboring page is Figure 6/key, not Figure 7. Saved native side-by-side24/32 comparison and PDF/image hashes.

Ruled out two new archive leads at their actual content scope; no plotted value, centre or replot changed.24/32 low-confidence flags remain.

Remaining: Source discs 24/32 remain inseparable from touching labels in the available Figure 7 artwork.

Next: Seek genuinely different original Figure 7 artwork or a numerical figure table. The verified archived author copy offers no defensible new24/32 centres; the 1MiB invalid payload is not a usable paper. **Human scientific/visual signoffs remain pending.**

Case evidence: `____TODO/figure_BC_thesis_and_source_leads_2026-12-01.csv`. Earlier sections retain historical counts and access states.

## Unmatched-point and source follow-up (2026-12-01; prior stage)

Followed the official Toledo URL again to its actual destination: HTTP200 HTML university JHC landing page, same30462-byte content hash as the prior redirect, not a PDF. Crossref metadata request was rate-limited429; this is an access failure, not a no-match. No genuinely different Figure7 artwork was recovered.

Prior native24/32 source-detail review remains applicable: touching labels prevent independent centres. The duplicate EndNote native image remains excluded as an improvement.

No plotted limits, source centres, species associations or replot changed; low-confidence24/32 flags preserved.

Remaining: Source discs 24/32 remain inseparable from touching labels in the available Figure 7 artwork.

Next: Obtain original author Figure 7 artwork or a genuinely different journal/APA scan. Compare the Figure 7 image itself, not PDF file size, added cover pages or the resolution of adjacent text pages. **Human scientific and visual signoffs remain pending.**

See `____TODO/figure_unmatched_and_source_leads_2026-12-01.csv`; this supersedes older counts/access states below.

## PET supplement and source follow-up (2026-11-30; current)

Rechecked the official Toledo paper and USF bibliographic route through targeted searches. They identify the already reviewed primary paper; no alternate Figure7 artwork/data surfaced. Prior native-pixel comparison already rules out the EndNote variant as higher-resolution Figure7 evidence.

The alternate copy’s higher-resolution 1980×2637 image is the following bibliography page, not Figure 7. It cannot improve the 24/32 readings. Preserved all previous coordinates and low-confidence flags.

No new source pixels or numerical correction justified;24/32 remain explicitly low confidence.

Remaining: Source discs 24/32 remain inseparable from touching labels in the available Figure 7 artwork.

Next: Obtain original author Figure 7 artwork or a genuinely different journal/APA scan. Compare the Figure 7 image itself, not PDF file size, added cover pages or the resolution of adjacent text pages. **All human signoffs remain pending.**

Evidence: `____TODO/figure_PET2014_and_source_leads_2026-11-30.csv`. This section supersedes older access states and drawn-point count assumptions below.

## ARO trail and further source leads (2026-11-30; latest pass)

Public Semantic Scholar DOI metadata exposes no downloadable open-access PDF. Inspected both local EndNote Koay 1998 candidates rather than relying on filenames: one is the different big-brown-bat paper; the Egyptian-fruit-bat copy has a different PDF hash but its Figure 7 native 1238×1650 pixels are exactly identical to the current source.

The alternate copy’s higher-resolution 1980×2637 image is the following bibliography page, not Figure 7. It cannot improve the 24/32 readings. Preserved all previous coordinates and low-confidence flags.

No frequencies, source centres or replot changed; recorded native-pixel equality to rule out the duplicate source lead.

Remaining: Source discs 24/32 remain inseparable from touching labels in the available Figure 7 artwork.

Next: Obtain original author Figure 7 artwork or a genuinely different journal/APA scan. Compare the Figure 7 image itself, not PDF file size, added cover pages or the resolution of adjacent text pages. **Human visual signoff remains pending.**

Six-case results and retrieval log: `____TODO/figure_ARO_and_source_leads_2026-11-30.csv` and `____TODO/figure_ARO_and_source_retrievals_2026-11-30.csv`. Older sections below retain earlier search states; this section supersedes them.

## Six-gap source follow-up (2026-11-30; latest pass)

Retried the author university PDF URL: HTTP 200 but HTML, not a PDF. Located the old CiteSeer record 10.1.1.604.2097 through DOI-location metadata; its PDF endpoint returned 404. The USF record provides bibliographic metadata. No better original plot was retrieved.

Re-inspected the native 24/32 cluster: disc ink runs into the printed labels, leaving no defensible independent centres. Preserved the earlier independent 14/19/54 readings and the source-shared 8/57 glyph. Deposited the unresolved source detail.

No coordinates, frequencies or identities changed. Existing 24/32 approximate readings retain explicit low-confidence notes.

Remaining: The individual source centres for 24/32 remain inseparable from touching label text.

Next source: Obtain an original journal/APA scan or author Figure 7 artwork at higher native resolution, specifically the chipmunk 24 / kangaroo-rat 32 cluster. Do not replace the plotted readings with literature audiogram limits without source reconciliation. **Human visual signoff remains pending.**

Search log and six-case results: `____TODO/figure_remaining6_source_attempts_2026-11-30.csv` and `____TODO/figure_remaining6_review_2026-11-30.csv`. Earlier notes below are history; this section supersedes the old plotting basis and source-search state.

## Remaining-eleven source correction pass (2026-11-30)

Separated the three visible native circle lobes labelled14/19/54 and corrected their individual coordinates. Both8/57 arrows intentionally lead to one source glyph, so its shared plotted position is retained without inventing separate centres.24/32 remain partly obscured by their touching labels; retained values now explicitly qualified.

Remaining evidence gap: The individual24/32 centres are still not independently separable from touching source text. Their retained digitized values are approximate, not new independently verified readings.

Obtain original artwork or author values for24/32; preserve explicit low-confidence flags and source-shared8/57 interpretation. Human signoff pending.

Commands from the repository root: `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure7.R`; `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure7_replot.R`. The replot reads only the item CSV. Output changes: `reference_tables/Koay_etal_1998_a_Figure7_remaining11_output_diff.csv`; earlier capture: `reference_tables/Koay_etal_1998_a_Figure7_pre_remaining11_capture.csv`. No merge was run.

Earlier capture/review history follows; this pass supersedes conflicting old counts, copying assumptions and methods.

## Further source search and correction (2026-11-30)

Source search shares Figure6 author URL failure. Rechecked existing58 source crops and reported overprints8/57,14/19/54,24/32. Higher-dpi other EndNote Koay1998PDF is a different paper and cannot resolve these identities.

Remaining: Shared clusters8/57,14/19/54,24/32 remain physically overprinted in available source.

Obtain original Figure7 artwork/author table; preserve shared-cluster flags and source-specific marker discrepancy for51. Human signoff pending.

Earlier capture/review history follows; where it conflicts, the current correction above supersedes it.

## Replot check (2026-11-26)

Run `Rscript --vanilla Koay_etal_1998_a_Figure7_replot.R` from the paper
folder, or pass its full path. The script reads the analysis CSV directly and
saves `Koay_etal_1998_a_Figure7_replot.png`. All 58 extracted points reproduce
the source's two-cluster shape on logarithmic axes with the printed marker
groups. The published solid/dashed regression lines, slope annotations and
shaded low-frequency region are omitted; no fit or extraction is rerun. Some
point labels overlap in the dense cluster. Assistant source comparison found
no new shape discrepancy; human visual signoff remains pending.

**Source paper.** Koay, G., Heffner, R. S., & Heffner, H. E. (1998). Hearing in a megachiropteran fruit bat (*Rousettus aegyptiacus*). *Journal of Comparative Psychology*, 112(4), 371–382. https://doi.org/10.1037/0735-7036.112.4.371

**The item is a figure, not a table.** Figure 7 (journal p. 380) plots the **low-frequency hearing limit** against the **high-frequency hearing limit** — both the frequencies audible at 60 dB SPL, kHz, both axes logarithmic — for **58 species of mammals**. The caption prints no species names; it says *"(See Figure 6 caption for the key to species.)"*, so the species, the medium and the audiogram reference for every point come from the Figure 6 caption on p. 379.

## ⚠️ This is digitised (pixel-measured) data, not a transcribed printed table

The underlying numbers appear nowhere in the paper. Values here carry an estimated **±1 % on the high-frequency (x) axis and ±3 % on the low-frequency (y) axis**, and **54 of the 58 plotted points resolve to a distinct marker** — points **8/57**, **14/19/54** and **17/44** are printed as merged blobs that cannot be separated at this resolution, so both (or all three) members of each group take the blob's centre and are flagged in `shared_marker_with`. Do not treat this file as equivalent in precision to a transcribed table.

## Method

1. Rendered page index 10 (journal p. 380) of `koay_etal_1998.pdf` at **300 dpi**. The page is a scan whose embedded image is 1238 × 1650 px — about **150 dpi natively** — so the render upsamples it 2×; one native pixel is two rendered pixels, which is why the error estimates below are quoted conservatively.
2. Located the axis frame as the longest dark column (y axis) and row (x axis).
3. Calibrated both axes **from the printed tick marks only** — every major and minor log tick detected by its ink run beside the axis, then a least-squares fit of pixel against log₁₀(value). Residuals: **2.8 px on x (0.003 decade) and 2.9 px on y (0.009 decade)**.
4. Measured each marker centre: distance-transform peak then ink centroid for filled circles and triangles; a ring template (bright 7×7 core, dark radius-7.5 ring) for the five open bat circles; bounding-box centre for the open marine triangles.
5. Assigned each printed label to its marker by reading the figure; that assignment is the one human step and is recorded as the seed pixels in `Koay_etal_1998_a_Figure7_extract_snapshot.py`. Every reported coordinate is re-measured by that script at run time.

**Anchors.** The paper states that at 60 dB SPL the Egyptian fruit bat hears **2.25–64 kHz** (pp. 371, 376); this digitisation reads point Ra at **2.26 and 63.4 kHz**. Point Ef (*Eptesicus fuscus*, Koay et al. 1997) reads **3.70 kHz** against the 3.7 kHz low-frequency limit the companion 1998 *Hearing Research* paper quotes for that species.

## Files in this folder

| file | what it is |
| --- | --- |
| `koay_etal_1998.pdf` | the publication (scan) |
| `Koay_etal_1998_a_Figure7_extract_snapshot.py` | the digitiser: renders the page and measures every coordinate; refuses to overwrite a differing snapshot without `--force` |
| `Koay_etal_1998_a_Figure7_snapshot.csv` | **frozen digitisation** of all 58 points: marker as printed, value as read on each axis, pixel coordinates, read method, merged-marker flag |
| `Koay_etal_1998_a_Figure7.R` | canonical reformat: snapshot + caption key + crosswalk → CSV + public TSV |
| `Koay_etal_1998_a_Figure7.csv` | analysis-ready data, one row per plotted point (58 rows) |
| `reference_tables/…_caption_key.csv` | the Figure 6 caption's species key restricted to the 58 Figure-7 points, with the **Figure 7** marker |
| `reference_tables/…_species_crosswalk.csv` | printed misprints/older names → corrected binomials (9 of the figure's points) |
| `reference_tables/…_references.csv` | the 49 printed audiogram-reference keys resolved to full citations |
| `reference_tables/…_definitions.csv` | data dictionary (10-col schema) |

Public TSV: `__Public/comparative-data/10.1037%2F0735-7036.112.4.371_Figure7.tsv`.

## Data role: both

Point **Ra** (*Rousettus aegyptiacus*) is this paper's own audiogram — the caption prints "present report". The other 57 points replot audiograms from the studies named in the caption, so they are secondary; `audiogram_source` keeps the printed key and `reference_tables/Koay_etal_1998_a_Figure7_references.csv` resolves it (join `audiogram_source` → `ref_key`). **48 of the 49 printed keys resolve to an entry in the paper's own reference list; "Markl & Ehret, 1973" (point 42, house mouse) is cited in the caption but has no entry in the printed reference list** — recorded verbatim in the references CSV `note`, not corrected.

## Markers: read from Figure 7, not inherited from Figure 6

The caption's groups are open circles = bats, filled triangles = subterranean, open triangles = marine, and neither triangle group entered the regression lines (`excluded_from_correlation`). Point **51 (sea lion in air, *Zalophus californianus*)** prints as a **filled circle in Figure 6** but as an **open triangle in Figure 7** — verified on the page image — so in Figure 7 it is grouped with the marine mammals and excluded from the regressions. Point **61 (beluga)**, which the Figure 6 caption marks "Figure 7 only", is present here.

## Comparison with the older Bath digitisation

The Bath team digitised this figure in 2021 (`hearing data.xlsx`, sheet "Koay 1998 extract", Fig-7 block, in the restricted repo). Against that pass this digitisation agrees on the **high-frequency axis to within 2.8 %** (median -0.3 %) but reads the **low-frequency axis higher for 57 of the 58 points, by up to 24 %** (median +8.5 %), the gap growing with the plotted value — the signature of a wrong decade length in that pass's y calibration. The published anchors above (Rousettus 2.25 kHz, *Eptesicus* 3.7 kHz, both read correctly here, 14 % and 16 % low in the Bath pass respectively) decide it, so **this build uses its own digitisation and the Bath Figure-7 block was not used**. The Figure 6 item is unaffected: its y axis is the high-frequency limit, where the two passes agree.

## Notes for the database

- The compilation's *published* audiogram-limit values route to the individual papers in `…_references.csv` (Route-A candidates), not to this item; use the primary source first and the digitised value only as a fallback.
- `species_key.csv` token: `Koay_etal_1998` (collection key rows are keyed by folder name).

**2026-11-28 cross-item check:** Run `python3 Koay_etal_1998_a/reference_tables/Koay_etal_1998_a_Figures6_7_crosscheck.py` from the repository root. The same high-frequency limit is Figure 6's y coordinate and Figure 7's x coordinate. For 57 shared numeric figure labels, independent digitizations differ by a median absolute 0.85% and maximum absolute 3.05%. Figure-specific missing/extra labels are excluded. This supports source identity and axis calibration at the current digitization precision; it is not human signoff or a reason to overwrite either reading.

## Source audit continuation (2026-11-30; Koay_etal_1998_a_Figure7)

Inspected all58 source-coordinate crops on a fresh300-dpi source render, including five bat rings, three subterranean triangles and four marine open triangles. Source-overprinted clusters8/57,14/19/54 and24/32 remain shared/merged as flagged.

Still unresolved: Shared/merged source clusters8/57,14/19/54 and24/32 cannot yield separate individual centers at this resolution. Retain shared-marker flags; obtain a clearer original or author coordinates before separating these clusters. Human visual signoff pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure7.R`; `Rscript --vanilla Koay_etal_1998_a/Koay_etal_1998_a_Figure7_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure7 on 2026-12-02

Restored the 60-Hz floor shading and the two published regression strokes. Endpoint-based log–log slopes are about 4.58 above the floor and 0.49 in the floor group. The paper reports 4.592 and 0.444. Run `Rscript --vanilla 'Koay_etal_1998_a/Koay_etal_1998_a_Figure7_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 11. [Reference-line readings](reference_tables/Koay_etal_1998_a_Figure7_reference_lines.csv) give the stroke endpoints and axis ticks in full-page pixels from `pdftoppm -scale-to 1500` with the origin at the upper left. These readings describe the printed line. The item CSV supplies the observations.
