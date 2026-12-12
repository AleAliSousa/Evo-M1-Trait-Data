# BallesterosYáñez_etal_2006_Figure3A

## Source check on 2026-12-02

The frozen item contains six distance rows and six plotted series. The reader produces 36 observations, one mean per cortical area, method and radius. The original source is Figure 3A on printed p. 406 (PDF p. 4). The 969 × 1683 publisher JPEG preserves line and marker detail used to read the crowded points. Publisher image (held in the private source repository: `BallesterosYáñez_etal_2006/reference_tables/BallesterosYanez_2006_Figure3_publisher_source.jpg`)

| Radius | What the original panel shows | Approximate mean intersections now in the snapshot |
| --- | --- | --- |
| 25 µm | The diagonal ending in the filled S2 diamond at 50 µm can be followed back beneath the overprinted 25-µm symbols. | S2 2-D 12.8 |
| 50 µm | Six strokes separate before reaching the distinguishable 75-µm shapes. The M2 filled circle lies above the S2 filled diamond. The open V2L/TeA square lies above the filled square. | 3-D M2 23.1, S2 22.1, V2L/TeA 16.9. 2-D M2 22.3, S2 20.4, V2L/TeA 16.3. |
| 100 µm | The S2 diamonds are offset sideways. Their exposed tips have the same ordinate within native pixel resolution. | S2 3-D and 2-D both 11.2 |
| 125 µm | The filled S2 diamond is slightly higher than the open diamond. The exposed right edges of the open V2L/TeA square place its centre at y = 405. | S2 3-D 2.8, S2 2-D 3.0, V2L/TeA 3-D 1.2 |

The source axis runs from 0 at y = 419.5 to 30 at y = 62.5. One native pixel is about 0.084 intersections. Rounding to tenths makes readings reproducible. It does not imply the authors supplied numbers to that precision. Three of the six 50-µm rereadings changed by only 0.1. The analysis retains all 36 record IDs. [Native readings and extraction loci](reference_tables/Figure3A_native_stroke_readings.csv) · [Exact changes to the snapshot and both exports](../____TODO/reference_captures/ballesteros_strokes_2026-12-02/changed_cells.csv)

The horizontal lower cap beneath the filled S2 diamond at 50 µm is visible at y = 187, approximately **19.5 intersections**. The updated extraction has **14 of 72 possible endpoint directions** across 12 observations. Two observations have both tips and ten have one. The other 58 directions remain unresolved, including the 100-µm M2 filled-circle upper shoulder and the touching S2 caps near 75 and 100 µm. The source leaves the error statistic unspecified. An original measurement table or earlier figure artwork could resolve more tips. A source statement about Figure 3A is needed to identify the statistic. [All 72 endpoint directions](reference_tables/BallesterosYáñez_etal_2006_Figure3A_sixgap_endpoint_coverage.csv)

From the paper folder, run the following commands in order. The first script reads the original JPEG and writes the native readings. The item reader uses the frozen means and cap readings to produce the local CSV and registered public TSV. The standalone replot reads that CSV. The final two commands rebuild the separate companion comparison.

```sh
python3 reference_tables/check_Figure3A_strokes.py
Rscript --vanilla BallesterosYáñez_etal_2006_Figure3A.R
Rscript --vanilla BallesterosYáñez_etal_2006_Figure3A_replot.R
Rscript --vanilla BallesterosYáñez_etal_2006_Figure3A_supplement_check.R
Rscript --vanilla BallesterosYáñez_etal_2006_Figure3A_supplement_check_replot.R
```

Both plots were inspected against Figure 3A. The item replot reproduces the six series, 25–150 µm abscissae, newly separated symbols and recovered cap. The three companion panels show only 3-D values. All 18 companion workbook means were reproduced and the seven previously legible 3-D caps remain within 1.55 native pixels of the companion cell-level SEM predictions. A separate comparison of 90 standardized NeuroMorpho traces reproduced 388 of 540 companion worksheet counts exactly. The largest difference was 17 intersections for one neuron and radius. The archive identifies the companion article. NeuroMorpho cell NMO_05603 lists a lab-original Neurolucida ASC and a separate standardized SWC. Its record describes slices parallel to the cortical surface but supplies no link to the Figure 3A projection or cell identifiers. Original cell correspondence, original 2-D orientation and the Figure 3A error statistic remain unverified. The reproducible trace comparison is in the restricted repository under `restricted_checks/_cross_table/Ballesteros2006_vs_BenavidesPiccione2006/`. Human scientific and visual signoff remains pending. [Companion article](https://doi.org/10.1093/cercor/bhj041) · [Cell NMO_05603](https://neuromorpho.org/api/neuron/id/5603) · [NeuroMorpho standardization](https://neuromorpho.org/myfaq.jsp)


## Frozen input for the companion comparison before the native-stroke review

The companion diagnostic reads `bhj041supptab1.xls` directly from the publisher
archive in `reference_tables/BenavidesPiccione_etal_2006_Supplementary_Data.zip`.
The script verifies the extracted member against the SHA-256 in
`reference_tables/BenavidesPiccione_etal_2006_supplement_source.json`.
On 2026-12-02, the archive member matched the recorded 180,736-byte workbook.
The loose local XLS was 198,656 bytes and had a different checksum. Running
the diagnostic with the archive as its workbook source reproduced both the
18-row mean comparison and the 7-row cap comparison byte-for-byte. Running the
companion replot reproduced the saved PNG pixel-for-pixel. Inspection against
Figure 3A shows the M2 3-D peak at 75 µm and both S2 and V2L/TeA 3-D peaks
at 50 µm. The companion comparison omits the 2-D series and displays its own
cell-level SEM. The frozen Figure 3A measurements have their own source,
described below.

## Historical source checks

The following dated entries describe the evidence and outputs available at each earlier review. Current readings, counts and commands appear above.

### Supplement and thesis follow-up (2026-12-01)

Retrieved official Benavides-Piccione2006 publisher ZIP via its actual public browser link: bhj041supptab1.pdf and.xls. The48-page PDF and3-sheet XLS provide90 cell records and156 variables, including540 Sholl counts. Retrieved all90 article-linked NeuroMorpho metadata records. The Docta title search now loads31 broad results, but the Ballesteros author query stalls; no thesis full text obtained. UCM CRIS search index supplies Teseo O130912 as an unverified catalog lead.

Read all six Sholl columns for90 cells and inspected supplementary PDF5-12. Reproduced all18 author summary means exactly from30 cells per area. Original18 approximate3D means differ by at most0.5334 intersections. Seven already-read3D cap tips lie within0.1301 intersections /1.548 source pixels of companion mean±cell-SEM predictions; three exceed nominal1-pixel reading precision. These are consistency checks, not proof of the original statistic or exact cell identity. Workbook temporal key reconciled to S2 using30 secondary-somatosensory metadata records; raw label retained. XLS25mm header checked against PDF/Methods25um.

Preserved original ZIP/PDF/XLS and90-record metadata with hashes. Added reproducible18-mean/7-cap diagnostics and a separate inspected comparison replot. Original36 means,13 extracted tips and unspecified uncertainty labels unchanged; no2D raw Sholl observations or missing endpoint invented.

Remaining: 59 endpoint directions and original Figure3A uncertainty definition remain unresolved; exact original3D cell correspondence is strongly supported numerically but not explicitly documented. Full thesis and2D raw Sholl counts remain unavailable.

Next: Inspect the located UCM thesis (OCLC1025299143;T29057/T591.48BALcel), particularly2D Sholl data and original error definition. Follow Teseo O130912 only after verifying its original record. Use recovered3D supplement/metadata as comparison evidence; retain original uncertainty fields and human signoff pending. **All human scientific/visual signoffs remain pending.**

Current case review: `____TODO/figure_supplement_and_thesis_leads_2026-12-01.csv`; HTTP/ZIP evidence: `____TODO/figure_supplement_source_retrievals_2026-12-01.json`. Earlier sections are historical.

Reproduce checks: `Rscript --vanilla BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A_supplement_check.R`. Replot: `Rscript --vanilla BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A_supplement_check_replot.R`. Both ran; inspected the PNG against Figure3A and supplementary PDF5-12. The separate replot reads the18-row check table directly, preserves area/radius order and units, and displays the calculated companion-cell SEM explicitly. It omits all2D series and the original unspecified bars; those are not supplied by this source. It performs no extraction, fitting, smoothing or merge. This is an unregistered comparison plot, outside the64 registered pairs. The3-sheet source inventory, raw label/unit caveats and hashes are in `reference_tables/BenavidesPiccione_etal_2006_supplement_source.json`; the18-mean and7-cap check CSVs start with common `record_id`/`row_type` metadata. These are diagnostics, not extra observations or replacements for the item snapshot.

## Infant and thesis source follow-up (2026-12-01; prior stage)

Followed verified UCM call T 29057 to inferred legacy ucm-t29057.pdf routes; eprints connection and biblioteca/webs read requests timed out. Exact Wayback URL query returned []; Dialnet thesis194687 explicitly has no full text. Retrieved and inspected primary companion Benavides-Piccione2006 DOI10.1093/cercor/bhj041; publisher supplementary-data link exists but article access is403/inaccessible CDN.

Companion Figure3K explicitly states mean ± SEM and compares90 cells in M2/S2/V2L–TeA. Exact sample/data identity with Ballesteros Figure3A is not established; some means differ visually. Companion Table2 SDs describe other parameters. The original Figure3A statistic is still unspecified.

Saved companion PDF, source hash and rendered comparison pages. No uncertainty definition or endpoint transferred;36 existing means and13 assigned tips remain unchanged.

Remaining: 59 of72 potential endpoint directions remain unassigned; thesis full text and exact source Figure3A uncertainty definition remain unresolved.

Next: Inspect UCM thesis OCLC1025299143 / T29057 or T591.48BALcel, especially normal-mouse Sholl chapter; also inspect companion Supplementary Table1 and any explicit data-reuse statement. Do not transfer SEM unless exact Figure3A identity is established. Human signoff pending. **Human scientific/visual signoffs remain pending.**

Evidence: `____TODO/figure_infant_thesis_and_source_leads_2026-12-01.csv`; primary PDFs and reviewed pages in `____TODO/reference_sources/figure_infant_followup_2026-12-01/`, with URL/response/hash manifest in `____TODO/figure_infant_source_retrievals_2026-12-01.json`. Earlier sections retain historical counts and access states.

## B/C and thesis source follow-up (2026-12-01; prior stage)

Located and inspected the live UCM library holding record OCLC 1025299143. It identifies 2006 print/CD-ROM material, exact defense date 30 March 2006 and two available copies: Biblioteca de Ciencias Biológicas, T591.48BALcel; Servicio de Tesis Doctorales y Publicaciones académicas, T29057. No downloadable thesis was exposed. Public access options are shelf location, reservation and interlibrary loan. No request sent.

The thesis abstract explicitly describes normal-mouse comparisons across three cortical areas, strengthening the same-experiment lead, but the full thesis remains uninspected. Exact Figure 3A overlap, numeric Sholl endpoints and uncertainty statistic are not established. Correct Docta /rest API identified from official served configuration; search/API and browser navigation timed out, not no-match.

Saved verified library identifiers, formats, call numbers and observed availability in thesis_holdings JSON. No measurement or uncertainty type changed.

Remaining: Thesis content, source-specific error statistic and 59 potential endpoint directions remain unresolved. Physical/CD-ROM copies are now specifically located.

Next: Acquire/read the UCM copy via OCLC 1025299143 and call T29057 or T591.48BALcel, checking the normal-mouse cortical/Sholl chapter and source-specific uncertainty definition. A catalog holding is not full-text evidence; keep human signoff pending. **Human scientific/visual signoffs remain pending.**

Case evidence: `____TODO/figure_BC_thesis_and_source_leads_2026-12-01.csv`. Earlier sections retain historical counts and access states.

Holding evidence: `reference_tables/BallesterosYáñez_etal_2006_thesis_holdings_2026-12-01.json`. The catalog combines a149-page physical description with bibliography pages141–152; check pagination in the actual copy. No thesis PDF or chapter artwork was obtained, so this does not supply an error-bar definition or close an endpoint gap.

## Unmatched-point and source follow-up (2026-12-01; prior stage)

Located the author’s2006 UCM thesis, La célula piramidal de la corteza cerebral de roedores: alteraciones microanatómicas en modelos de drogadicción; defense30March2006, directors DeFelipe/Ambrosio. Official UCM/UNED metadata and Dialnet thesis194687 identify it, but Dialnet states full text unavailable and no downloadable thesis was recovered. Publisher XML is core metadata only; alternate figure GIF404.

The thesis is a specific acquisition lead, not inspected evidence that it contains this experiment or defines Figure3A bars. Retained36 means and13 endpoint tips;59 potential directions and uncertainty statistic remain unresolved.

No measurement or uncertainty type changed. Added exact thesis identifiers and distinguished unavailable full text from an absent experiment.

Remaining: The remaining hidden endpoint directions and the Figure 3 uncertainty statistic are not supplied by the available source.

Next: Obtain the2006 UCM thesis via library/author route and verify whether it includes the same mouse motor/somatosensory/visuotemporal Sholl experiment and defines its uncertainty; otherwise seek original Figure3A artwork or numerical table. No request sent. **Human scientific and visual signoffs remain pending.**

See `____TODO/figure_unmatched_and_source_leads_2026-12-01.csv`; this supersedes older counts/access states below.

## PET supplement and source follow-up (2026-11-30; current)

Rechecked the official CSIC record10261/12841: HTTP200, same50926-byte metadata page and SHA256 as the earlier pass; no bitstream/download or artwork link. Targeted title/author searches found related studies rather than this experiment’s Sholl table. Related methods cannot define Figure3 uncertainty.

No genuinely different artwork, raw Sholl table or source-specific statistic definition was recovered. Retained the 72-direction coverage audit: 13 measured tips, 59 unassigned potential directions; no absence or opposite endpoint inferred.

No source-specific numerical table or better artwork recovered; values, endpoint types and replot preserved.

Remaining: The remaining hidden endpoint directions and the Figure 3 uncertainty statistic are not supplied by the available source.

Next: Obtain original Figure 3A artwork or a numerical Sholl mean/uncertainty table with an explicit statistic definition from this experiment. Neither a related study nor Table 1’s separate spine-morphometry SEM is a valid substitute. **All human signoffs remain pending.**

Evidence: `____TODO/figure_PET2014_and_source_leads_2026-11-30.csv`. This section supersedes older access states and drawn-point count assumptions below.

## ARO trail and further source leads (2026-11-30; latest pass)

Checked the coauthor’s Columbia laboratory publication page and searched the DeFelipe publication trail. The current lab page lists selected papers and routes the full bibliography to PubMed; no 2006 figure/data download was exposed there. The EndNote paper is byte-identical to the working PDF. Methodologically related papers are different experiments and cannot define this figure’s bars.

No genuinely different artwork, raw Sholl table or source-specific statistic definition was recovered. Retained the 72-direction coverage audit: 13 measured tips, 59 unassigned potential directions; no absence or opposite endpoint inferred.

No means, endpoint readings, uncertainty type or replot changed.

Remaining: The remaining hidden endpoint directions and the Figure 3 uncertainty statistic are not supplied by the available source.

Next: Obtain original Figure 3A artwork or a numerical Sholl mean/uncertainty table with an explicit statistic definition from this experiment. Neither a related study nor Table 1’s separate spine-morphometry SEM is a valid substitute. **Human visual signoff remains pending.**

Six-case results and retrieval log: `____TODO/figure_ARO_and_source_leads_2026-11-30.csv` and `____TODO/figure_ARO_and_source_retrievals_2026-11-30.csv`. Older sections below retain earlier search states; this section supersedes them.

## Six-gap source follow-up (2026-11-30; latest pass)

Located DIGITAL.CSIC handle 10261/12841 via article-location metadata and inspected the repository record: correct title/DOI, no downloadable artwork or data bitstream. The publisher larger-image probe returned 404. Re-read the full primary paper: Table 1 defines SEM for spine morphometry, but no statement extends that definition to Figure 3 Sholl bars.

Re-inspected all six distance columns in the 969×1683 publisher image. The 13 previously measured tips remain supported; no additional endpoint could be assigned independently where glyphs and neighbouring series cover the stems. Deposited a 72-direction coverage inventory (13 measured, 59 unresolved), with source detail.

No mean or endpoint changed. Unknown directions are unresolved, not evidence of absent error bars; the Figure 3 statistic stays unspecified.

Remaining: 59 potential upper/lower endpoint directions remain unassigned, and the source does not define the Figure 3 uncertainty statistic.

Next source: Obtain original Figure 3A vector artwork or a numeric 36-row Sholl mean/uncertainty table with a statistic definition. DIGITAL.CSIC currently supplies metadata only; Table 1 SEM is not a Figure 3 definition. **Human visual signoff remains pending.**

The 72-direction inventory is `reference_tables/BallesterosYáñez_etal_2006_Figure3A_sixgap_endpoint_coverage.csv`; the new `_sixgap_source_review.png` and four native-column enlargements document the current source. These are source-review aids, not additional measurements or a statistical uncertainty assignment. The existing standalone replot remains valid because no mean or endpoint changed.

Search log and six-case results: `____TODO/figure_remaining6_source_attempts_2026-11-30.csv` and `____TODO/figure_remaining6_review_2026-11-30.csv`. Earlier notes below are history; this section supersedes the old plotting basis and source-search state.

## Remaining-eleven source correction pass (2026-11-30)

Recorded nine additional independently visible one-sided cap tips, alongside the two existing pairs:13 endpoints across11 of36 marker neighbourhoods. Opposite ends remain blank where covered by glyphs. All36 means are unchanged, and the uncertainty statistic remains unspecified. Frozen pixel readings, source detail and one-sided replot segments are preserved.

Remaining evidence gap: The other cap endpoints are covered by symbols/overlaps or not individually readable; their statistic is not defined in the Figure3 caption.

Obtain original artwork or author endpoint/statistic definitions for the remaining hidden tips. Preserve measured one-sided endpoints without reflecting or inventing an opposite tip. Human visual signoff pending.

Commands from the repository root: `Rscript --vanilla BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A.R`; `Rscript --vanilla BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A_replot.R`. The replot reads only the item CSV. Output changes: `reference_tables/BallesterosYáñez_etal_2006_Figure3A_remaining11_output_diff.csv`; earlier capture: `reference_tables/BallesterosYáñez_etal_2006_Figure3A_pre_remaining11_capture.csv`. No merge was run.

Earlier capture/review history follows; this pass supersedes conflicting old counts, copying assumptions and methods.

## Separable uncertainty endpoints (2026-11-30)

Retrieved larger publisher969x1683 source. Added two independently separable M2 3-D cap pairs (75um25.8–27.6;100um22.4–24.2 intersections), with frozen pixels, unspecified statistic and no mean changes. Fixed filled S2 diamond replot symbol; reran/inspected PNG. Remaining34 marker neighborhoods have unresolved or inseparable cap endpoints.

Source cap-stroke centers are in `reference_tables/BallesterosYáñez_etal_2006_Figure3A_uncertainty_readings.csv`, with source-image zero/30 axis calibration. Endpoints are approximate to0.1 intersections (about1 native pixel). No SD/SEM type is inferred. The earlier wide mean snapshot is unchanged; the reader adds endpoint fields from this frozen reference.

Commands: `Rscript --vanilla BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A.R`; `Rscript --vanilla BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A_replot.R`. The assistant inspected the rerun PNG. Output diff: `reference_tables/BallesterosYáñez_etal_2006_Figure3A_followup_output_diff.csv`. Other caps and human visual signoff remain pending.

## Further source search and correction (2026-11-30)

Retrieved publisher300-dpi Figure3 JPEG969x1683, larger than local801x1390. Preserved asset and URL/hash. Inspected all36 marker neighborhoods and source caption; it does not define cap statistic. Several caps remain merged with glyphs/series; no guessed endpoint added.

Remaining: Small caps remain partly merged even in larger publisher asset; full numerical endpoint recovery is not defensible and uncertainty type is unspecified.

Two independently separable pairs are now recorded above; seek original EPS/data for remaining merged caps. Do not infer SD/SEM from Table1. Human signoff pending.

Earlier capture/review history follows; where it conflicts, the current correction above supersedes it.

## Source → Snapshot

**Figure 3A. Sholl analysis of basal dendritic trees in 2-D and 3-D**

Publication PDF: `Ballesteros-Yan-2006-Density and morphology of.pdf`. Identifier from the read-only registry: `10.1016%2Fj.neuroscience.2005.11.038_Figure3A`.

Pre-existing constructed digitized CSV retained byte-for-byte. Original digitizer and click/calibration record were not supplied; do not claim exact source numbers. Checked visually against PDF p.4, Figure3A on 2026-10-10: linear axes, distance ticks 25–150 µm, ordinate 0–30 intersections, marker/legend correspondence (open=3-D, filled=2-D). Point estimates are approximate, nominal visual tolerance 1 intersection; no unreported SEM digitized.

## Data readable → Online database

Build `BallesterosYáñez_etal_2006_Figure3A.R` is self-locating and reads `BallesterosYáñez_etal_2006_Figure3A_snapshot.csv`; it does not embed or regenerate source values. Item name comes from the script filename; encoded public stem is resolved from `__ReadMe.xlsx`, Sheet1, by Item name. The registry workbook is not edited.

Outputs: `BallesterosYáñez_etal_2006_Figure3A.csv` (36 rows × 13 columns) and `__Public/comparative-data/10.1016%2Fj.neuroscience.2005.11.038_Figure3A.tsv`. Definitions: `reference_tables/BallesterosYáñez_etal_2006_Figure3A_definitions.csv` (fixed 10-column schema). Publication context not part of the printed table lives in item-scoped `reference_tables/*_context.csv`, where present. Printed species names are retained; species harmonisation is deferred to collection-scoped keys and not hardcoded.

36 approximate plotted mean intersections, six distances × three regions × two methods; not raw author-supplied numeric values. Existing digitizer/calibration not recorded; source visually checked on 2026-10-10. 2-D/3-D are alternative analyses of the same cells, not independent datasets.

Data role: **primary**. Method: 2-D concentric-circle Sholl and 3-D Neurolucida spheres, 25 µm steps. Measure: Count.intersections.

## QA and current status

Independent Python rebuild/check passed; R execution pending. This is not FINISHED.

Independent Python rebuild from frozen CSV passed row/column preservation, numeric-source parsing, analysis CSV/public TSV agreement, 10-column definitions, full output-column coverage and item-scoped reference-key joins where applicable. Numeric QA reports and working publication renderings stay in session scratch, never in a public comparison folder. There is no pre-existing TSV for this item in the supplied public inventory, so no cross-source comparison was invented. Exact source verification applies to text, Table1 and Figure3C labels; Figures3A/B remain approximate digitizations with the limitations above.

Rscript is not installed in this environment; repository audit → dry-run → build → validate and clean-session R/Python agreement have **not** been executed. These are outstanding, not implied by the Python check. No registry workbook, collection key or merge was edited; proposed descriptive registry updates and species-key rows are supplied separately to the owner. Secondary rows must not enter a primary-data merge.

## Figure replot and audit (2026-11-28; assistant check)

Run `Rscript --vanilla BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A_replot.R` from the repository root. The standalone base-R script reads the item CSV and saves the adjacent `_replot.png`. It retains all six area-by-method Sholl series, the six 25–150 µm distances, and the linear 0–30 intersection scale. Line segments connect extracted points only; no smoothing or fit is added. The source's small error bars were not extracted and are omitted, with their type left unstated.

Assistant compared the PNG and snapshot with source Figure 3A on printed p. 406/PDF p. 4. Series identities, first/peak/last positions and overall ordering agree at approximate eye-reading precision. Original click/calibration evidence is absent, so exact point-by-point source fidelity remains open. No values changed. Human visual signoff remains pending.

## Source audit continuation (2026-11-30; BallesterosYáñez_etal_2006_Figure3A)

Read all 36 means against the six source shape/fill series and the 25–150 µm / 0–30 axes on PDF p.4; small source uncertainty caps remain unresolved.

Still unresolved: Small unlabeled source uncertainty caps have not yielded defensible numerical endpoints. Obtain higher-resolution Figure3A or a source uncertainty table; retain the36 means and leave omitted caps explicit. Human visual signoff pending.

Audit record: `____TODO/figure_source_review_2026-11-30.csv`; read-only geometry diagnostics where applicable: `python3 ____TODO/check_figure_source_geometry.py`. This does not substitute for human review.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A.R`; `Rscript --vanilla BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

## Replot comparison for Figure3A on 2026-12-02

Restored the six black solid traces, open 3-D and filled 2-D symbols, and printed distance ticks. Whiskers use the extracted endpoints. Run `Rscript --vanilla 'BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 4.
