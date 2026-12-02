# Handoff: extend the source/snapshot audit to figures

## Source comparisons on 2026-12-02

The [source-check report](remaining_source_checks_2026-12-02.md) records the six figure comparisons, revised observations and evidence still needed for each item. The [current-registry verification](figure_pre_intake_verification_2026-12-02.md) covers all 127 registered figure-related analysis/export pairs. Earlier dated sections describe their own review stage.

## 2026-12-01 metadata consistency pass (current metadata note)

Audited all125 figure-ledger items, the independent Kuzawa reference, and four
additional figure-named printed/source-native datasets. The common metadata
index is `_keys/figure_metadata.json`; workflow and exact validation details are
in `____TODO/figure_metadata_audit_README.md`.

Harmonized8 metadata header aliases and4 caption/note row roles, completed all64
common analysis dictionaries, and replaced superseded extraction descriptions.
All57,480 original non-format cells across128 common matrices are exact; all64
CSV/public-TSV pairs agree. All9 affected replots ran, were inspected against
preserved sources, and remain byte-identical. Scientific values, source order,
identity caveats and all125 human signoffs (pending) are unchanged. The six
whole scientific source gaps remain partial. Metadata-only follow-ups and
intentionally empty fields are separately indexed; unknown sample sizes or
uncertainty types are not inferred.

The 2026-12-02 figure source check verifies the original Benavides-Piccione XLS
inside the publisher ZIP. The diagnostic reproduces its 18 mean and seven cap
comparisons from that member. The verifier reports the previously recorded
loose-workbook checksum difference and rejects unrecognized changes.
See the [Figure 3A item README](../BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A.README.md).

## 2026-12-01 user-provided Heffner Wayback collections (current acquisition note)

Indexed both user-provided archive roots in `figure_wayback_sources_2026-12-01.json`.
The first contains downloaded author PDFs that now fail on the live Toledo site;
the second also preserves species-page HTML and a2007-labeled ASA presentation.
Added **Heffner_Masterton_1980** as a source-only paper folder, and preserved
archived copies under the existing1985,2001,1998 and2007 paper folders. No
registry entry, taxon identity, public export or original measurement was changed.

Inspected primary2001 chipmunk Results: **39Hz–52kHz at60dB SPL**. The1980
primary discussion gives kangaroo-rat42Hz;1985 Table1 gives **42Hz–52kHz**,
with the low limit explicitly **extrapolated**. These corroborate the relevant
audiogram lineage but do not locate the two touching Figure7 centres. The
chipmunk's approximate original43.4Hz differs by11.3% from the reported39Hz;
retain that discrepancy. Saved a separate two-row comparison and inspected
base-R zoom replot; original24/32 measurements/low-confidence flags remain.

Inspected conference slides8-10 after converting an unchanged local PPS copy.
Slide9 has dog/gerbil/pig retinal maps; slide10 shows the vision/localization
graph but supplies no explicit groundhog90.2° statement or specimen provenance.
The supplied manifest attributes it to capture2010-08-02, but the local PPS
SHA1 differs from the manifest CDX digest, so that exact attribution is
unverified. Four archived PDFs match their CDX digests exactly. Filename/OLE
2007 dates alone are not independent proof of presentation/publication date. The sole embedded
OLE object is on high-frequency-hearing slide4, not the vision plot. Exact historical
groundhog provenance remains pending; no2026 value was substituted.

The HTML collection has seven table variants covering five taxa, with no local
chipmunk, groundhog or kangaroo-rat table. All3 actual external links were followed: **recovered April2005 author tables**
for chipmunk, groundhog and kangaroo rat, all matching their CDX digests.
Preserved native HTML and15 literal SPL-range rows under
`reference_sources/heffner_wayback_2005/`. At60dB these give0.039–52,
0.040–27.5 and0.042–52kHz respectively. The latter page mixes1972/1980
threshold sources and prints a2-vs20µN/m² pressure-header discrepancy; original
text is preserved. Source absence in one host collection was not a global
Wayback no-match. Link acquisition is recorded in
`figure_wayback_additional_table_links.csv`. Its existing seven-table parameter check was inspected as
context; no supplied script or attached-document instruction was executed.

Two-case review: `figure_wayback_source_review_2026-12-01.csv`.
Comparison command is in the Koay Figure7 README. Source copies are byte-hashed;
all20 prior scientific/registry inputs remain unchanged. The six whole source
gaps remain partial and **all125 human signoffs remain pending**. Earlier
supplement and native-glyph work below remains current at its stated scope.

## 2026-12-01 recovered Benavides-Piccione supplement (current)

**Retrieved the official supplement ZIP**, containing the48-page PDF and original
3-sheet XLS. It contains90 cell-level records and156 morphological variables,
including540 Sholl counts at six radii. The source-native files are preserved
unchanged under `BallesterosYáñez_etal_2006/reference_tables/` with ZIP-member and
SHA-256 checks. The archived2007 index gave stale separate file routes; the live
publisher page exposed the working version2 ZIP. No login or CAPTCHA was needed.

Reproduced all18 source summary means from30 cells per area. The18 existing
Ballesteros3D approximate means differ by at most0.5334 intersections. Seven
already-extracted3D cap tips differ from companion mean±cell-SEM predictions by
at most0.1301 intersections /1.548 native pixels; three exceed nominal1-pixel
reading precision. This is strong numeric consistency evidence, not proof of
the original figure's statistic or an explicit original-cell crosswalk. No
missing endpoint was assigned and the original uncertainty remains unspecified.
The workbook's misleading `temporal` key for cells61-90 is retained verbatim
and reconciled to S2 through all30 article-linked NeuroMorpho records. Its25mm
header is retained alongside the25µm definition in the PDF and primary Methods.

Saved reproducible18-mean and7-cap diagnostics and a separate inspected
comparison replot. Commands are in the Ballesteros Figure3A README. The plot
reads its check table directly and shows calculated companion-cell SEM; it
omits the unavailable2D observations and original unspecified bars. The original
36 means/13 tips and all other six-case scientific tables remain unchanged.
The59 missing endpoint directions and thesis full text remain unresolved.

The Docta full-title search now rendered31 broad matches, but the author query
stalled on loading placeholders. This is not a no-match. Located thesis copies
remain OCLC1025299143, T29057 / T591.48BALcel; search-indexed Teseo O130912 is a
new catalog lead awaiting original-record verification. No request was sent.

Reviewed local Chugani1998 Figure4: a traced A-only regraph retaining merged
outlines;1991 cat and2001 orphan data do not supply the missing human regional
points. Pursued Koay24/32 original audiogram references; no new source centre
was established. No distinct29th Feinberg circle was recovered. The2026
retinal paper credits Conesa and historical audiogram subjects, so earlier
wording that its groundhog90.5° observation was independent of the historical
project is withdrawn; exact specimen/value lineage to90.2° remains unverified.
Both numbers remain separate. The original Bath workbook is still dataless.

**All six whole cases remain partial; all125 human signoffs remain pending.**
Registered replot pairs remain64, plus the earlier2014 reference plot and this
new supplementary comparison plot. Current Chugani B-D remains244 rows;
45 A-D cohort cells remain unrepresented. Formatting and scientific inputs
are unchanged in this pass. Checks cover20 pre-pass scientific/registry hashes,
all64 public pairs, supplement provenance and diagnostics; original source
geometry remains2,060 diagnostics. Source/format checks do not grant signoff.

Current six-case review: `figure_supplement_and_thesis_leads_2026-12-01.csv`.
Source manifest: `figure_supplement_source_retrievals_2026-12-01.json`.
Check: `python3 ____TODO/verify_figure_supplement_followup.py`.
The prior pass below records the earlier242→244 Chugani change.

## 2026-12-01 infant and thesis source follow-up (prior stage)

Recovered **two additional native anterior-cingulate open rings in Chugani B**,
at source pixels (633,1906) and (677,1829). The first is one ring divided by
the y-axis, not two observations. Figure 2B–D now has **244 rows:
B112 / C83 / D49**. All 242 prior measured coordinates, measured ages and
uptake values are preserved. Five provisional infant slot labels shifted down
one ordinal position; source patient identities remain unknown. The new centres
have approximately ±1 native-pixel reading limits and no invented NCC scores.
The anterior-cingulate birth-bin mean is now 20.42 versus printed 20.53, checked
after choosing the source centres. Six of 45 reader group checks remain flagged,
including infant thalamus in C. No replacement C centre is justified by its
ambiguous overlapping ink.

The cohort-slot manifest now has **345 represented / 45 unrepresented cells**:
19 A and 26 B–D (B8/C7/D11). These are bookkeeping ceilings, not evidence of
45 independently drawn missing observations. The standalone reader and replot
were run and the PNG inspected against the original source; measured x positions,
panel/series identity, source legend order and adult SEM symbol-height encoding
are retained. Unresolved glyphs and clinical annotations remain omitted.

Pursued all six source gaps. The Ballesteros-Yáñez legacy thesis routes inferred
from verified UCM call T29057 timed out; Dialnet explicitly has no full text,
and an exact-URL Wayback query had no capture. These outcomes do not establish
that a digital thesis does not exist. Retrieved the related primary
Benavides-Piccione 2006 paper (DOI10.1093/cercor/bhj041): its Figure3K explicitly
uses mean±SEM, but exact sample/data identity with Ballesteros Figure3A is not
established and some means visibly differ. No SEM or endpoints were transferred;
59 endpoint directions remain unresolved. The publisher lists supplementary
data, but its article route is inaccessible; Supplementary Table1 remains a
specific lead alongside the located thesis copies. No library/author request sent.

Inspected Skoyles2008, Chugani/Phelps1991 and Chugani2004 review charts at their
actual scope. They supply no defensible B/C additions or distinct29th Feinberg
ring; the Dana A reprint is only370×256 pixels. The historical groundhog90.2°
primary statement remains unverified. Full/range requests for the incomplete
Koay archive PDF returned429, so no authentic missing tail was obtained;
24/32 source centres remain low-confidence. All **six whole cases remain
partial and all125 human scientific/visual signoffs remain pending**.

Current six-case review: `figure_infant_thesis_and_source_leads_2026-12-01.csv`.
Retrievals and PDF hashes: `figure_infant_source_retrievals_2026-12-01.json`;
reviewed source PDFs/pages: `reference_sources/figure_infant_followup_2026-12-01/`.
Native infant sheets, coordinate rationale and per-cell diffs are in
`Chugani_etal_1987/reference_tables/*infant*`. Before inputs are frozen in
`figure_infant_before_inputs.csv`. Prior format-only and scientific stages below
are historical; current checks independently validate the242→244 update.
The common layout still covers128 matrices /64 public pairs (now4,332 total
rows);126 matrices remain cell-exact to the format baseline and the two updated
Chugani matrices are verified against their own before captures.

Validation: affected reader/replot completed; all64 CSV/public pairs equal;
2,060 geometry diagnostics have no inspection flags;332 child replot abscissae
use measured x values. Stage/cell checks, ledger rebuild and arithmetic screens
passed. Assistant checks do not constitute human signoff.

## 2026-12-01 common figure-matrix layout (prior format-only stage)

Standardized **63 constructed numeric figure snapshots, 64 registered analysis
CSV/public-TSV pairs and the separate Kuzawa 2014 reference CSV**. These are
128 local matrices with 4,328 retained rows across snapshots and outputs. The
Baldoni Figure 2 source-native author matrix is preserved; its analysis output
uses the common layout. Caption/prose records, literal published tables and
inactive exports retain their source representations.

Matrices now start with `record_id` and `row_type`, followed by original
identifiers/source labels, measurements and uncertainty, source coordinates,
and reading/provenance fields. Snapshot headers use `snake_case`; equivalent
pixel coordinates and plot symbols have common names. Unambiguous analysis
metadata aliases are aligned in 14 items, and Shultz's accidental `note.x` /
`note.y` suffixes now have explicit digitization/identity names. Existing
measurement codes, units, precision, observation levels and row order are
preserved. Explicitly named matching 1-SD endpoints are beside their means.
197 documented legacy analysis `NA` tokens in four items use empty fields;
real zeros and printed source missing symbols remain distinct.

**No local scientific measurement changed.** Both Python and R reconstruct all
128 former local matrices exactly, cell for cell, through the explicit layout
mapping, including source-context rows, notes and missing-value representation.
The current item snapshot remains the only scientific input; old captures are
verification evidence. The compatibility adapters contain header/layout
metadata, not replacement measurement arrays. All 64 readers ran successfully;
all 65 registered/reference replots ran with pixels identical to their prior,
source-reviewed PNGs. Prior scientific source comparisons and omissions carry
forward; this is not a new human visual signoff.

Six older public TSVs differed from local CSVs. They now match their unchanged
local scientific data: Ballesteros Figure 3B had integer/decimal spelling
differences; Hevner Figures 31/32 had missing-token differences; Koay 1998b
Figures 8/9 had quote escaping in notes; Kochiyama Figure 3A lacked three
existing upper-1SD columns and had decimal spelling differences. These are
logged in `figure_format_public_parity_repairs.csv`; pre-format inputs are
indexed in `figure_format_before_inputs.csv` (192 byte-hashed captures).

Conventions and future-entry instructions: `_keys/README_figure_matrix_format.md`.
The 2,017-field map is `figure_matrix_format_column_map.csv`; the executable
mapping is `_keys/figure_matrix_layout.json`. Each affected item README records
the reader/replot commands and retained limits. `AGENTS.md` and the constructed-
snapshot HOWTO now point to the same convention.

Run `python3 ____TODO/verify_figure_matrix_format.py` and
`python3 ____TODO/verify_figure_snapshot_audit.py`. Format checks cover all 128
local matrices and all 64 public pairs. Source diagnostics remain at 2,058;
the geometry input manifest also hashes the format declaration and adapters.
The source audit remains **106 complete at extracted precision / 6 partial /
13 other workflows**. **All 125 human signoffs remain pending and unchanged;
registry workbooks are unchanged.** No extraction, fit or merge was rerun to
change a measurement; the separate 2014 frozen-reference writer was checked
for idempotence after applying the layout adapter.

Earlier sections retain historical field names, counts and access states.
Use this section and the column map for the current format; the B/C and source-
lead section immediately below remains the current scientific finding.


## 2026-12-01 Chugani B/C corrections and located thesis holdings (scientific source follow-up)

**Ten additional native Chugani B/C glyphs recovered; four series classifications and 24 other provisional slot assignments corrected.** Figure 2B–D now contains **242 rows: B 110 / C 83 / D 49**. All 232 earlier measured abscissae and uptake values remain unchanged. Exposed square corners, ring interiors, semicircles and triangle bases support the readings; partial edges retain approximately ±2-source-pixel limits. The standalone replot was run and inspected against the source. Patient identities remain unresolved and synthetic slots remain bookkeeping.

The reader's flagged group comparisons decreased from ten to **six of 45 checks**. Remaining flags are B calcarine 1–2 and 3–8 years; B sensorimotor birth–1 and 1–2 years; B transverse temporal birth–1 year; and C thalamus birth–1 year. No coordinate was chosen to force a printed mean. Ambiguous infant marks, a possible merged circle and the middle B 7.2-year square remain unmeasured. Native review sheets, reading limits and deferred candidates are in `Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2BC_*`. The exact output diff contains 121 changed metadata cells across 28 existing rows plus ten added glyph rows in `Chugani_etal_1987_Figure2B-D_BC_thesis_output_diff.csv`. Exact pre-pass captures are indexed in `figure_BC_thesis_before_inputs.csv`; earlier PET2014 and D-recovery stages remain independently verifiable.

**Coverage-map repair:** repeated Table 1 continuation/column headers had shifted the P22–P29 age labels. Filtering the 29 genuine patient rows corrected **104 age labels** across 13 series. All 13 adult cells are explicitly published adult groups. The 390-cell manifest now records **343 captured / 47 unrepresented** cells: 19 in A and 28 in B–D (B 10 / C 7 / D 11). These counts do not establish regional availability or prove hidden observations. Neither the source Table 1 snapshot nor Figure 2A measurements changed. All 47 later-paper D points still have distinct original counterparts.

**Ballesteros-Yáñez thesis:** inspected the live UCM catalog record [OCLC 1025299143](https://ucm.on.worldcat.org/search/detail/1025299143), identifying the 2006 thesis in print/CD-ROM formats and two available holdings: Biblioteca de Ciencias Biológicas, **T591.48BALcel**; Servicio de Tesis Doctorales y Publicaciones académicas, **T 29057**. The abstract supports normal-mouse cortical comparisons, but the full thesis and its exact Figure 3A correspondence were not inspected. No downloadable text was exposed in the record; Docta search/API attempts timed out. These are access failures, not evidence of absence. No reservation or interlibrary request was sent. Check the normal-mouse/Sholl chapter and source-specific uncertainty definition in the actual copy; 59 potential endpoint directions and the Figure 3 statistic remain unresolved. Catalog pagination is inconsistent (149-page description versus bibliography pp. 141–152), so check the copy itself. Holding evidence: `BallesterosYáñez_etal_2006/reference_tables/BallesterosYáñez_etal_2006_thesis_holdings_2026-12-01.json`.

**Other four cases revisited:** Chugani A remains at 101 glyphs with 19 unrepresented cohort cells; later cerebral aggregates cannot replace its four regional series. Feinberg's additional publisher GIF endpoint returned 404; 28 independently visible circles remain, with no defensible 29th centre. A valid archived Koay author PDF has another low-resolution Figure 7 with the same 24/32 label occlusions; its sharper neighboring page is Figure 6, and a second archive payload fails PDF parsing. Retain both low-confidence centres. The primary NLM serial record confirms the ARO series identity but supplies neither the 1992 abstract body nor the historical groundhog 90.2° statement; keep the separate 2026 90.5° result separate. Specific acquisition/artwork leads remain active in the six-case review.

Current case findings and next actions: `figure_BC_thesis_and_source_leads_2026-12-01.csv`; 15 bounded retrieval/observation records: `figure_BC_thesis_source_retrievals_2026-12-01.csv`. All six whole cases remain partial. Totals remain **106 complete at extracted precision / 6 partial / 13 other workflows**, with **64 registered replot pairs plus one separate 2014 reference pair**. **All 125 human signoffs remain pending and unchanged; registry workbooks are unchanged.**

Validation passed: all 16 CSV/public-TSV pairs equal, 2,058 source diagnostics with no inspection flags, 330 measured child replot abscissae, all preserved-stage hashes and earlier measurements verified, byte-identical ledger rebuild, and arithmetic screens completed. Ink proximity alone does not establish marker identity, completeness or human signoff. Machine-readable checks: `figure_snapshot_audit_verification.json`.

Commit reproducibility: `.gitattributes` preserves exact bytes for the audited CSV inputs and frozen capture tree. This prevents Git line-ending conversion from invalidating recorded SHA-256 hashes; any additional existing CSV changes for this purpose preserve the same parsed content. The unrelated Iwaniuk Table 4 workbook is excluded from this audit commit.

Earlier sections below retain historical counts, access states and results; this section supersedes their current-status claims.


## 2026-12-01 unmatched Chugani points resolved; all six cases revisited (historical)

**Resolved all seven unmatched 2014 points and the flagged Chugani infant capture.** The flag and S1b_02 refer to the same physical square. Original native 1987 corners/arcs independently support **six omitted glyphs**; the flag was a square misclassified as brainstem and is now cerebellar cortex. Nine other synthetic infant/toddler slots were shifted and are corrected. All 226 previous measured abscissae and uptake values are preserved. No later-paper coordinate was copied. The recovered partial arcs retain explicit approximate ±2-source-pixel limits; the S1c_05 infant circle is low confidence and remains a human-review target.

Chugani Figure 2B–D now has **232 rows**. D has **49 glyphs: 28 cerebellar child squares, 19 brainstem child circles and two adult means**. Every one of the 47 later-paper circles has a unique nearby original capture; the previous 40-matched/7-unmatched count is historical. Both infant means now agree with printed Table 2 within 0.12 uptake units without being forced to match. The normal reader retains **10 flagged group comparisons**, all in B/C. The 390-cell cohort-slot manifest has 333 recorded / **57 unrepresented** cells overall (19 in A, 38 in B–D). The B–D count comprises 27 B/C cells and 11 D cohort cells without distinct markers in either source; these are not automatically missing observations. Regional availability and patient identity still require source data.

Evidence: `Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2D_unmatched_review.csv`, `_unmatched_native_review.png`, `_unmatched_metadata.json`; 40 changed metadata cells across ten existing rows plus six added glyphs in `Chugani_etal_1987_Figure2B-D_unmatched_output_diff.csv`. Exact pre-pass CSVs/snapshots are under `reference_captures/chugani_unmatched_before/`, indexed by `figure_unmatched_before_inputs.csv`. The earlier four-row PET2014 pass remains verifiable against its own preserved end state. Fresh PDF extraction confirmed identical native pixels to the reviewed bitmap. Reader and replot ran; the PNG was inspected against the source. The separate 2014 reference table/replot remains unchanged.

**Other source leads pursued:** Sterner et al. 2013, DOI 10.1002/ajhb.22394, provides normalized schematic human/macaque curves, confirmed by inspecting the actual author-uploaded Figure 1. Its Dryad DOI 10.5061/dryad.fj8dm lists five gene-analysis files; the inventory, not workbook contents, was inspected and lists no PET table. This cannot currently fill Chugani A or Feinberg's hidden observation. Elsevier XML endpoints returned bibliographic core metadata rather than figure/data bodies. Ballesteros-Yáñez's 2006 UCM thesis is now identified precisely (Dialnet 194687; defense 30 March 2006; DeFelipe/Ambrosio), but full text was not recovered and its overlap with this experiment is unverified. HathiTrust/OpenLibrary/Internet Archive bounded queries yielded no usable 1992 ARO scan; they do not establish universal unavailability. The official Koay URL redirects to university HTML, and a rate-limited metadata call is retained as an access failure. No other scientific value changed and no external request was sent.

**Current totals: 106 complete at extracted precision / 6 partial / 13 other workflows; 64 registered replot pairs plus one separate 2014 reference pair. All 125 human signoffs remain pending and unchanged.** No whole case was closed; D's visible-glyph subcomparison is now complete at documented partial-edge precision. Prioritize original Chugani B/C and A artwork/observations, the actual 1990 frontal data, the 2006 thesis/artwork, the 1992 abstract/retinal annotation and better Koay 24/32 artwork. Current case-specific findings/next actions: `figure_unmatched_and_source_leads_2026-12-01.csv`; 19 retrieval records: `figure_unmatched_source_retrievals_2026-12-01.csv`. Final verification passed: 125 audit rows, 64 registered replot pairs, all 16 CSV/public-TSV pairs equal, 2,048 source diagnostics, 320 measured child replot abscissae, 47 distinct cross-source matches, historical capture hashes valid, byte-identical ledger rebuild and clean diff whitespace. Registry workbooks and all 125 human signoff fields are unchanged. Machine-readable results: `figure_snapshot_audit_verification.json`.


## 2026-11-30 official PET supplement and remaining source leads (historical)

Retrieved and inspected the official **15-page Kuzawa–Chugani 2014 supplement**, saved with its SHA256 in `Kuzawa_etal_2014/`. Figure S1 contains individual PET circles, explicitly attributed to Chugani et al. 1987. Its aggregate cerebrum panel cannot fill separate cortical series; its tables contain predictions/volume weights rather than raw patient observations.

**Resolved four Chugani Figure2D assignment rows:** the original native square at measured age8.617, uptake34.92 is cerebellar cortex, previously misclassified as brainstem. Three adjacent synthetic8.4/8.5-year slots were shifted and are corrected. All measured abscissae, pixel centres and uptake values are unchanged; the obsolete circle-template NCC is cleared. Reader and standalone replot ran; assistant inspected B–D and the enlarged original glyphs. CSV/public TSV match. Exact pre-pass inputs and16-cell output diff retained. Synthetic slots remain non-identifying.

The later source has **28 visible cerebellum and19 visible brainstem circles**, retained in a separate47-point reference table, with six adult mean/95%CI lines and its own standalone inspected replot. This is unregistered reference evidence, outside the125-item audit and64 registered replot pairs. Forty later circles have one nearby captured1987 glyph;7 have none. `D_P02_Brnstm` has no later match and remains a specific source-review flag. No later-paper coordinate was copied into1987. The old270 expected B–D count is now a **cohort-slot ceiling**, not proof of270 distinct drawn markers;44 cells remain unrepresented without assuming that all are hidden observations. The390-cell slot manifest remains bookkeeping, not a patient crosswalk.

Other leads: inspected publisher Figure5 in the2010 Feinberg–Campbell reprint (normalized fitted curves only; cannot expose the29th circle); rechecked the UC Davis author bibliography, ResearchGate access and official CSIC metadata; no improved source for the remaining figure gaps. Official Toledo CVs cite the same1992 chinchilla abstract as143 and50, supporting the inference that groundhog146/51 are abstract-number/printed-page locators. The groundhog abstract body and historical90.2-degree provenance remain unavailable;2026 90.5 is separate.

Current totals remain **106 complete at extracted precision /6 partial /13 other workflows**. **All125 human signoffs remain pending and unchanged.** No registry workbook, fit or merge changed. Case-by-case limits and next actions: `figure_PET2014_and_source_leads_2026-11-30.csv`;21 retrieval records: `figure_PET2014_source_retrievals_2026-11-30.csv`. Both Chugani source-item READMEs and the new reference README distinguish current findings from older history below. Historical unchanged-input hashes are checked against preserved captures for the two legitimately revised B–D files; the other10 still match current files. Verification passed:125 registered rows,64 registered replot pairs plus one independent reference pair,16 CSV/public-TSV pairs equal,2042 geometry diagnostics,47 reference points reproduced exactly, and all125 human signoffs unchanged. The reader retains11 flagged group comparisons; these remain source/availability/assignment diagnostics rather than repaired biological values.


## 2026-11-30 ARO trail pursued: online abstract limitation established

Followed the 1992 groundhog lead through archived ARO entries, the older membership archive, the NLM serial catalog and the local reference library. **Historical 90.2° remains unverified; no further numerical source gap was closed.** Current totals remain **106 complete at extracted precision / 6 partial / 13 other workflows**, **64 replot pairs**, with **all 125 human signoffs pending and unchanged**.

The groundhog trail is now specific enough for a print/author-copy acquisition:

- The old ARO archive path survives in Wayback as individual 1992 records. Entries **035** and **470** explicitly state that abstract bodies are unavailable before 1994; these are metadata records, not scans of the 1992 book. Candidate 146, 051/51 and year-index requests did not recover the target. Two broader index requests timed out; these were recorded as access failures.
- The [NLM serial record](https://www.ncbi.nlm.nih.gov/nlmcatalog/?term=0742-3152) identifies **NLM ID 8916568, OCLC 10319377, ISSN 0742-3152**. Its former ARO `AbstractArchives` link was followed in a browser and leads to a website-not-configured result. The record identifies the serial; it does **not** establish that a particular library currently holds the 1992 volume.
- A local primary Conesa et al. **1991** scan was found and inspected: **abstract 83, printed page 24, PDF page 2**. It is the earlier groundhog hearing/audiogram study and contains no retinal-width statement. It must not be confused with Conesa, Koay & R. S. Heffner’s **1992 localization** abstract. The private library-supplied scan was inspected in place and not copied into this repository.
- The 2007 vector Figure 6 explicitly identifies groundhog as **glyph 7**. Corrected the reader header’s old description of comparison points as unlabelled. A caption citation to the localization abstract does not by itself verify a numerical retinal width. **90.2° stays secondary and unverified; the separate 2026 primary 90.5° result is not substituted.**

**Next source acquisition:** the actual 1992 15th ARO Midwinter abstract book or an author copy, located using the Conesa/Koay/R. S. Heffner title. Check **locator 146** from the 2007 reference and **page 51** from the author CV; abstract-number/page conventions remain unconfirmed until the book is seen. Check whether the text actually reports retinal width or only sound localization. If the latter, pursue the original retinal annotation or a hydrated Bath compilation source note. Bibliographic identifiers above are ready for library discovery. No external request was sent.

Other source leads were pursued as well:

| Case | New finding | Remaining route |
|---|---|---|
| Chugani 2A and 2B–D | Located the primary Kuzawa–Chugani 2014 reanalysis, DOI **10.1073/pnas.1323099111**. Its methods reuse PET observations and model cerebrum, brainstem and cerebellum; supplementary Fig. S1 is a specific lineage lead. The linked PDF did not arrive by HTTP, browser navigation reached a reCAPTCHA challenge, and the publisher request returned 403. **The supplement was not inspected.** The local 1987 EndNote PDF is byte-identical to the working source. | Obtain readable `pnas.1323099111.sapp.pdf`; determine whether it supplies points or only fits/aggregates, then reconcile the cohort, ages and region definitions before using it. It cannot presently fill the 19/44 unresolved glyphs or establish patient identity. |
| Koay Figure 7 | The alternate Egyptian-fruit-bat EndNote PDF has a different file hash, but its **1238×1650 Figure 7 pixels are exactly identical** to the current source. Its higher-resolution neighbouring image is a bibliography page. The other Koay 1998 file is a different paper. Public paper-location metadata supplies no new PDF. | A genuinely different original Figure 7 image is needed for 24/32; do not repeat the same pixels under a different PDF wrapper. |
| Feinberg Figure 1c | Local EndNote PDF is byte-identical to the working source; public paper-location metadata supplies no new PDF. Later curve reprints do not supply individual CMR coordinates. | A different author original/artwork or the actual 29 observations; retain 28 drawable rings and the source-count limitation. |
| Ballesteros Figure 3A | Checked the coauthor’s Columbia publication page and DeFelipe publication trail. No original 2006 artwork/data download was exposed. Local EndNote PDF is byte-identical; related studies are different experiments. | Original Sholl artwork/table and a statistic definition for this experiment. Preserve the 13 measured tips and 59 unresolved potential directions. |

Current six-case findings and next actions: `figure_ARO_and_source_leads_2026-11-30.csv`. The **37 retrieval/browser checks**, including response type, available hashes and failures, are in `figure_ARO_and_source_retrievals_2026-11-30.csv`. Groundhog evidence is in `Heffner_etal_2007/reference_tables/Heffner_etal_2007_Figure6_ARO_source_trail.csv` and `_ARO_archive_limit_evidence.json`. Twelve item CSV/snapshot hashes are preserved in `figure_ARO_followup_unchanged_inputs.csv`.

No scientific data, figure coordinates, replot, merge, fit or human-signoff field changed in this pass. Only source documentation, reader comments and audit checks changed. Final verification passed: 12 item CSV/snapshot hashes unchanged, 16 CSV/TSV pairs equal, 2,042 source diagnostics, 64 replot pairs and all 125 human-signoff fields unchanged. Older sections below retain earlier search states. Verification results are in `figure_snapshot_audit_verification.json`.

## 2026-11-30 six-gap follow-up: all searched; source gaps remain open

All six outstanding cases were revisited. No additional source gap can be closed from the evidence retrieved. Counts remain **106 complete at extracted precision / 6 partial / 13 other workflows**, with **64 replot pairs** and **all 125 human signoffs pending and unchanged**. This pass corrected a Chugani plotting issue while preserving every numerical item CSV, snapshot and public TSV.

- **Chugani Figure 2A and 2B–D:** Wiley retrieval remained blocked (403), and the primary scans remain the best available artwork. The replots previously used inferred Table 1 slot ages rather than the measured abscissae already carried in the item CSV. Both now use `age_years_from_abscissa` for all **314 child glyphs** (97 + 217); maximum x changes are **0.1482 / 0.1483 years**. The 13 adult categories and caption-linked SEMs are retained. Ran both scripts and inspected their PNGs against all four native panels. Definitions now distinguish inferred slot ages from measured plot coordinates. All 63 unresolved expected glyph slots (19 + 44), patient associations and bin discrepancies remain explicit.
- **Ballesteros Figure 3A:** newly located DIGITAL.CSIC record [10261/12841](https://digital.csic.es/handle/10261/12841) has the correct title/DOI but no downloadable artwork/data bitstream. A larger publisher-image probe returned 404. Re-reading the full primary paper confirms Table 1's SEM definition concerns spine morphometry, without defining the Figure 3 Sholl bars. Re-inspected all six source columns; no additional assignable tip was recovered. A complete **72-direction inventory** records 13 measured tips and 59 unresolved directions, without interpreting hidden tips as absent. Original means and existing measured endpoints remain unchanged.
- **Feinberg Figure 1c:** an author-uploaded ResearchGate record was located, but direct retrieval returned 403; publisher-image probes returned 404. Native infant/peak arcs still support 28 drawable circles, with model N=29. The caption/table do not identify an extra individual coordinate. No fitted-curve value or cross-paper coordinate was substituted.
- **Koay Figure 7:** the author PDF URL again returned HTTP 200 HTML rather than a PDF. The newly located CiteSeer record `10.1.1.604.2097` returned 404 at its PDF endpoint; the USF record is bibliographic. The native 24/32 discs still run into label text; no independent centres were invented. Earlier 14/19/54 corrections and the source-shared 8/57 glyph remain.
- **Heffner 2007 Figure 6:** narrowed the historical groundhog trail to Conesa, Koay & R. S. Heffner's **1992 ARO volume 15** abstract, locator **146** in the 2007 reference and **page 51** in the author CV. These may be abstract-number/page conventions; neither verifies a retinal width. The current ARO archive page reaches 2003; its media search for 1992 was empty, which does not prove the older book is unavailable elsewhere. Both original Bath workbook candidates are dataless cloud placeholders; a bounded read of the second also failed with **TimeoutError / Errno 60**, without exposing workbook contents. Keep historical **90.2° unverified/secondary** and the separate 2026 primary **90.5°** result distinct. Next: inspect the actual 1992 abstract and/or a hydrated original annotation, checking whether it reports retinal width or only sound localization.

Current case results and precise next actions: `figure_remaining6_review_2026-11-30.csv`. The 18 logged HTTP/discovery/cloud attempts, including response types and available content hashes, are in `figure_remaining6_source_attempts_2026-11-30.csv`. Endpoint probes and access failures are explicitly distinguished from located usable sources. New source-detail crops and Chugani row-level abscissa audits are in the paper reference folders. The four pre-pass Chugani data hashes are preserved in `figure_remaining6_unchanged_inputs.csv`.

Verification passed after a byte-identical ledger rebuild and refreshed source-input hashes: 125 ledger rows; 64 replot pairs; 16 CSV/TSV pairs equal; 2,042 source diagnostics; all four pre-pass Chugani CSV/snapshot hashes unchanged; 314 child abscissae audited; all 125 human signoffs unchanged. The source gaps still require original artwork, individual observations or provenance documents. Human review remains separately pending. No merge, fit, invented observation, or new statistical uncertainty type was introduced. The commands below remain applicable; machine-readable results are in `figure_snapshot_audit_verification.json`.

## 2026-11-30 remaining eleven: all reviewed, five assistant comparisons resolved

Current counts: **106 complete at extracted precision, 6 partial, 13 exclusions/other workflows**. There are **64 standalone replot script/PNG pairs** and 61 non-replot items. **All 125 human signoffs remain pending and unchanged.** The item-by-item results and next actions are in `figure_remaining11_review_2026-11-30.csv`. Earlier sections below are historical and retain their earlier counts.

The retinal-mask omission was addressed first. The following five assistant source comparisons are now complete at their documented extraction precision:

- **Heffner 2007 Figure 4:** rebuilt complete native-pixel density masks, including the omitted inferior Ph ≥75% patch, label holes and explicit optic-disc exclusions. Both Ph components are preserved; ≥75% areas are now **0.439 mm² (Ph) / 0.289 mm² (Cp)**. Every dependent area, percentage and extent was regenerated from the frozen masks. Deposited editable SVG, every pixel-edge vertex, indexed mask, source overlays and a read-only mask/trace checker. One-pixel boundary sensitivity replaces the unsupported blanket ±3% assertion; it is a geometric diagnostic, not statistical uncertainty. Added and inspected a standalone contour replot reading geometry directly from the item CSV.
- **Heffner 2003 Figure 5:** recovered eight source circles from visible native ring arcs, including two additional rhesus-cluster rings. All **70 glyphs** are present (59 open circles, 8 filled circles, 3 triangles); prior coordinates were retained. Anonymous points stay anonymous. Aj retains its plotted coordinate and the explicitly documented figure/Results discrepancy.
- **Carlo–Stevens Figure 2:** the overlapping mouse circle and monkey diamond have offset centres. Independent native arcs/vertices support three corrections: mouse 7 A **135.3→136.8 thousand**, monkey 6 B **94.0→92.1**, C **42.2→42.9**. Confirmed the two line-covered B diamonds. All 24 rows and previous thickness estimates remain; A−B−C residual is at most 0.6 thousand without forcing equality. The local one-page supplement contains histology/specimen metadata, no raw point table. Removed diagnostic regression refits from the normal reader.
- **Koay 1998 Figure 6:** recovered point 13 from its native circle lobe and label. There are **68 numeric source points**; the separate Figure-7-only beluga row 61 remains blank. All 68 label-neighbourhood crops were inspected, and the other 67 measurements retained.
- **Wu Figure 21:** the source has uncapped SEM stems. Native M1 tips support approximate upper endpoints **13/13/16 µA**, giving SEMs **2/1/3 µA** from independently rounded means. All 20 endpoints are now present; previous SMA corrections remain. The replot now draws uncapped stems. Small M1 SEMs retain explicit pixel/rounding limitations.

The other six cases were also worked on; their specific evidence gaps remain active:

| Item | Resolved this pass | Remaining evidence needed |
|---|---|---|
| Ballesteros Figure 3A | Added nine independently visible one-sided tips: **13 endpoints across 11 marker rows**, including the earlier two pairs. All 36 means unchanged; replot preserves one-sided readings. | Original artwork or numeric endpoints for covered tips, plus a source definition of the uncertainty statistic. No missing opposite end was reflected. |
| Chugani Figure 2A | Preserved 101 glyphs and four printed adult mean/SEM pairs; deposited a full slot-coverage manifest and qualified synthetic patient IDs. | **19** expected child glyphs remain unresolved; source does not label patient identities. Obtain original regional observations or source annotations. |
| Chugani Figure 2B–D | Preserved 226 glyphs and nine printed adult mean/SEM pairs; added the same identity qualifications. | **44** expected child glyphs remain unresolved, plus patient associations and existing age-bin discrepancies. |
| Feinberg Figure 1c | Removed a false detection on curve ink, recovered a separate peak-cluster ring and corrected another centre. Removed forced age-rank allocation to source bins. | **28 visible rings versus model N=29**: original artwork/observations needed for the overprinted or omitted observation. No coordinate borrowed from another paper. |
| Heffner 2007 Figure 6 | Rechecked historical groundhog provenance; kept the newer 2026 primary 90.5° observation separate. | Historical **90.2°** primary provenance remains unverified. A candidate original cloud workbook timed out; this is unavailable evidence, not corruption or a no-match. Inspect a hydrated compilation/source annotation or pre-2007 primary record. |
| Koay 1998 Figure 7 | Separated and corrected 14/19/54. The two arrows for 8/57 lead to one source glyph, retained as shared. | Individual centres for **24/32** remain inseparable from touching text. Their existing measurements retain explicit low-confidence flags; seek original artwork/values. |

Chugani's combined coverage manifest has 390 region/age slots and explicitly lists all 63 unresolved slots. Synthetic Pnn labels are abscissa-based bookkeeping and must not be joined across regions as known individuals. No child measurement or age was changed to force agreement with printed group statistics.

Ten readers rebuilt local CSV and registered public TSV outputs, with separate `*_remaining11_output_diff.csv` records and preserved pre-pass captures. Their ten standalone replots were run and inspected (Chugani PNGs remain byte-identical); item READMEs record commands, source references and omissions. No merge or biological fit was run. Registry workbooks were unchanged.

Verification passed: **125 ledger rows, 64 replot pairs, all 16 checked CSV/TSV pairs equal, 82 hashed source/check inputs, and 2,042 source-geometry diagnostics** (564 matched, 18 within reading tolerance, 1,459 ink-support-only checks, one resolved retinal omission). Ink support is a diagnostic, not proof of point identity. Retinal mask/trace/SVG round-trips and one-pixel sensitivity checks pass. Koay's 57 shared high limits retain median absolute difference 0.85%, maximum 3.05%; all 20 Wu endpoint arithmetic checks close. Human visual review is still required for every item.

Commands from the repository root (the geometry checker requires numpy, Pillow and pdfplumber; verification also requires openpyxl; the mask checker uses numpy, Pillow and scikit-image):

```sh
python3 ____TODO/build_figure_snapshot_audit_ledger.py
/Users/crossmodal/.cache/codex-runtimes/codex-primary-runtime/dependencies/python/bin/python3 ____TODO/check_figure_source_geometry.py
python3 Heffner_etal_2007/reference_tables/Heffner_etal_2007_Figure4_mask_review.py
python3 Koay_etal_1998_a/reference_tables/Koay_etal_1998_a_Figures6_7_crosscheck.py
python3 ____TODO/check_figure_internal_arithmetic.py
python3 ____TODO/verify_figure_snapshot_audit.py
```

Machine-readable verification: `figure_snapshot_audit_verification.json`. Continue with the six evidence gaps above; keep human signoffs pending.

## 2026-11-30 further source search: 3 of the 14 cases resolved

Current assistant comparison counts are **101 complete at the extracted scope,
11 partial, and 13 exclusions/other workflows**. All **125 human signoffs remain
pending and unchanged**; all **63 replot pairs** remain present. The prior pass
below is retained as history. The 14-case results and explicit next actions are in
`figure_source_followup_2026-11-30.csv`; URL, content-type, dimension and hash
records are in `figure_source_assets_followup_2026-11-30.csv`.

- Buchanan red panda: removed unsupported `superior_triangular=yes`; it is now
  unassigned, with the species-specific enlarged club-shaped head recorded. This
  does not assert absence. The categorical source comparison is complete.
- Heffner 2020 Figure3: the publisher image and original vector crop identify
  **Alpaca=m069, Pig=m068, Reindeer=m070**. The two previously suspected alpaca
  circles are unlabeled. All77 glyphs remain; label assignments and outputs were
  corrected and the replot rerun/inspected.
- Kaskan Figure3: original PDF vectors provide **56 whole glyphs** (27/29 in a/b),
  replacing46 coarse raster readings. Source object IDs, tick calibrations and
  the prior46-row capture are preserved. All8 diurnal circles and2 crosses per
  panel are present; square counts are17/19, versus the caption's20. This is a
  source availability discrepancy, not permission to invent four observations.
  Four arrows and their unique same-group cross-panel x matches were reviewed,
  including Saimiri. Replot symbols and above-axis points were fixed.
- Ballesteros Figure3A: the larger publisher image supports two separate M2 3-D
  cap pairs at75/100µm: lower–upper25.8–27.6 and22.4–24.2 intersections. Frozen
  cap pixels and calibration are preserved; all36 means stay unchanged. The cap
  statistic remains unspecified and other caps remain unresolved. Filled S2
  diamond replot coding was also fixed.
- Chugani Figure2A/B–D: all **13 adult means/SEMs** are printed in caption-linked
  Table2. They are now separate fields alongside the unchanged digitized values.
  Replots show adult symbol height=SEM at the printed mean, as the caption states,
  without inventing separate whisker tips. The19/44 unresolved child glyphs and
  existing complete-bin discrepancies remain active.
- Heffner 2007 Figure6: three comparison widths now have primary numeric support,
  including **chinchilla144° in the 1994 Results p252**. The new 2026 primary
  Table2 reports **groundhog90.5°**, whereas this historical item carries90.2°.
  Both are documented; the older value is not silently replaced.
- Heffner 2007 Figure4: independent source-component checking confirms a
  **260-pixel inferior ≥75% black patch omitted** by the old size threshold.
  Source main+inferior pixels total2201 versus1940 frozen (including one edge
  pixel difference). Full contour masks, text holes and optic-disc treatment
  need review before all dependent areas can be corrected; numeric totals were
  not patched in isolation. Annotated source evidence and seeds/counts are saved.

The remaining eleven cases have source-specific blockers: merged Ballesteros
caps despite a larger969x1683 publisher image; Carlo concentric/line-covered
markers; Chugani child overlaps (two items); Feinberg's superimposed point;
Heffner2003 merged circles plus a source figure/Results discrepancy; the retinal
mask issue; historical groundhog provenance; dense Koay6/7 labels (two items);
and three Wu M1 SEM tips. **Koay61 is Figure7-only, not a missing Figure6
measurement; point13 is the genuine missing Figure6 reading.** Publisher/PMC
renditions that were smaller than the local native artwork were not treated as
improvements. The former Toledo PDF URL now returns university HTML, and another
EndNote Koay1998 PDF is a different paper; neither supplies missing values.

Seven item readers rebuilt their CSV/public TSV outputs. Each has a separate
`*_followup_output_diff.csv`; old correction diffs are retained. Five existing
replots were rerun and inspected (Ballesteros, Heffner2020, Kaskan, Chugani A and B–D).
No merge or biological fit was run. Source calibration uses only printed ticks.
Human visual signoff is still required for every item.

Run with Python containing numpy, Pillow, pdfplumber and openpyxl, plus Poppler:

```sh
python3 ____TODO/build_figure_snapshot_audit_ledger.py
python3 ____TODO/check_figure_source_geometry.py
python3 ____TODO/check_figure_internal_arithmetic.py
python3 ____TODO/verify_figure_snapshot_audit.py
```

The geometry report explicitly includes the known retinal omission; a successful
verification checks that it remains documented and partial, not that it vanished. Final verification
passed with1,992 diagnostics,69 hashed inputs,10 checked CSV/TSV pairs and an
unchanged discovery rebuild. Existing child-point/group discrepancies remain open.


## 2026-11-30 available-source assistant pass finished

The 53 previously partial entries received a further source/evidence review, recorded
individually in `figure_source_review_2026-11-30.csv`. The main ledger now has
**98 comparisons complete at extracted precision, 14 partial with specific source
limitations, and 13 exclusions/other workflows**. All 125 entries remain classified;
all **63 applicable replot script/PNG pairs** are present. These are scoped assistant
results, not an unqualified verification of every biological interpretation.
All **125 human visual signoffs remain pending and unchanged**.

Four datasets were corrected, their item CSV/public TSV outputs rebuilt, and their
separate replots run and inspected against the originals:

- **Heffner 2020 Figure 3:** 79 size-filtered PDF path candidates became **77 complete
  source glyphs** (55 circles, 11 squares, six triangles, three diamonds, two stars).
  The old method omitted all rectangle-based squares, counted separate diamond edges,
  included arrowheads/masking paths, and merged two overlapping circles. Fourteen old
  path rows were removed and twelve glyph rows added. The reviewed source-object map,
  corrected label assignments and source shape/fill fields are preserved in the paper's
  `reference_tables/`. The extractor validates the frozen table against that map without
  overwriting it; the old automatic label heuristic preserves curated assignments.
- **Shultz–Dunbar Figure 1:** isolated Detour plus P011 was at source row 1223.5,
  not 1162. Ability changes from 0.630263393305677 to 0.579628254588108. Other
  scientific values and genus hypotheses are unchanged; replot task symbols were fixed.
- **Norlén Figure 1:** removed one unsupported Maltose-circle coordinate at (1129,792),
  leaving **91 points**. Other scientific values are unchanged; later source/point
  order fields shift. No SD was inferred from the caption's wording.
- **Wu Figure 21:** three SMA upper SEM tips move from rows 546/533/541 to
  554/538/548. Upper endpoints change 41/49/44 to 36/46/40 µA; all means are unchanged.
  The frozen source-coordinate reference and snapshot agree. Three tiny M1 SEMs stay blank.

Each corrected paper has a cell/row-level `*_source_audit_output_diff.csv` and an
updated README with commands and omissions. No merge or model fit was run. Corrections used specifically inspected source
evidence and frozen coordinate references; original digitizers were not rerun to replace their outputs. Read-only source checks now compare original PDF primitives,
native raster coordinates, source bar/cap records and independent renders:

```sh
python3 ____TODO/check_figure_source_geometry.py
python3 ____TODO/check_figure_internal_arithmetic.py
python3 ____TODO/verify_figure_snapshot_audit.py
python3 ____TODO/build_figure_snapshot_audit_ledger.py
```

The discovery rebuild now normalizes item/path keys to Unicode NFC: decomposed
macOS accented filenames no longer erase saved review fields. Two consecutive
rebuilds were byte-identical.

The geometry checker requires numpy, Pillow, pdfplumber and Poppler `pdfimages`.
It writes `figure_source_geometry_checks.csv` and a SHA-256 input manifest.
Optional `--views /path/to/temp` recreates temporary source overlays and point-crop
contact sheets; those are source-comparison aids, not replots or human signoff.
Nearness to source ink is explicitly a diagnostic, not marker-identity proof.

Final verification passed: 1,917 source diagnostics (1,435 ink-support diagnostics,
464 primitive/whole-glyph matches, 18 edge-neighborhood checks), 58 hashed inputs,
125 ledger entries, 63 replot pairs, matching CSV/TSV contents for all four
corrected items, and unchanged registry workbooks/human signoffs. The machine-readable
result is `figure_snapshot_audit_verification.json`. Passing these diagnostics does
not close the 14 source/interpretation limitations below.

The remaining 14 partials are **specific unresolved readings**, not a general
request to repeat the shape pass: small Ballesteros uncertainty caps; a red-panda
triangular-versus-club-shaped coding question; Carlo occlusions; Chugani overlaps and
glyph-size SEM (two items); Feinberg's overlapping 29th marker; eight merged Heffner
2003 circles/Aj discrepancy; Heffner 2007 segmentation masks and two unlocated primary
comparison widths (two items); two Heffner 2020 label ambiguities; missing Kaskan
calibration/overprinted markers; missing/dense Koay 1998a Figure 6 readings; shared
Koay Figure 7 clusters; and three unreadable Wu M1 SEMs. The main ledger and dated
review CSV specify the needed source, annotation or adjudication for each.

Non-replot follow-up closes Dom's seven OCR exceptions and the Preuss 1999/2002
diagram/photo-mark rows at their recorded scope. Winkler now has an explicit
67-row `Figure1_tip_audit.csv`: all Table 1 taxa located (four wrapped scientific
names checked), 66 Figure 1 tips plus the table-only domestic ferret, matching
colour codes and seven diamonds. The paper's prose N=65 versus its 67 listed taxa
and 66 tips remains a publication bookkeeping discrepancy; no roster row was dropped.

## 2026-11-28 all-figure internal-opportunity and non-replot second pass

`figure_internal_check_opportunity_ledger.csv` now records a relationship decision for all 63 numeric/replotted items. Fifteen reproducible arithmetic/identity screens are in `figure_internal_arithmetic_checks.csv` (`python3 ____TODO/check_figure_internal_arithmetic.py`). These add Babushina log-frequency/pressure-reference checks; Heffner 1985 A/B-versus-mean and Heffner 2014 individual-versus-summary checks; Itoh printed percentage checks; Wu and Sheridan uncertainty-endpoint checks; Braitenberg calibration checks; and Westergaard panel-label alignment. The Heffner 1985 64-kHz mean differs from the digitized A/B average by 2.7 dB and remains a source-glyph review item. Three Braitenberg displayed half-integer rounding boundaries are precision flags, not source corrections. Existing checks in Barks, Kochiyama, Hevner, Koay, Heffner and other families were retained without duplicating extraction. The remaining items have a stated reason a direct equation is unavailable (different cohorts, constructs, regions or missing denominator).

The Changizi Figure 3 reader had used `trunc(10^log_n_areas)` for a discrete count, biasing four counts downward. It now rounds the count (star-nosed mole 4, quoll 11, marmoset 22, cat 24), with printed log values and frozen snapshot unchanged. Its item CSV/public TSV were rebuilt and replot rerun/inspected. No merge was rerun.

In the actual `Evo-M1-Trait-Data-restricted` repository, a new `restricted_checks/_cross_table/Heffner_2003_Figure5_vs_cited_primaries/` script and CSV compare seven later-figure values with the named Koay 2002/2003 Results, the earlier Koay 1998 compilation, and the paper's own Results. `Cp` and `Ph` high limits agree within 0.6%; `Nl` within 0.1%; `Ra` is 4.87% below its earlier plotted high limit, and `Aj` is 4.60% above its own printed high limit. These are same-lineage measurements and plot readings, not independent biological replication. The restricted repository's pre-existing Heffner Lab website and Koay/2020 checks remain separate; no private input was copied into the public repo.

`figure_nonreplot_second_pass.csv` covers all 62 entries without numeric replots: 27 printed endpoint/prose, 16 caption/annotation, 13 table/author-data/inactive, three qualitative/map, and three diagram/cladogram. Most already had source wording checks; this second pass rechecked classification and remaining risks. Direct rendered-page assistant review examined Preuss/Coleman 2002 Fig. 11, Preuss et al. 1999 Fig. 6, Dom 1971 Fig. 2, and Winkler/Bryant 2021 Fig. 1. Their main terminal codes/branch labels and Dom's motor-map key appear consistent at the reviewed scope. All 67 Winkler workbook scientific names were found in the paper's Table 1 text (four wrapped across lines), and the seven figure diamonds match. A 220-dpi assistant scan found no conspicuous color mismatch; an exact per-tip color log and the paper's N=65 versus 67-row bookkeeping remain open. Buchanan's frozen snapshot and item output both have **26** species rows; the previous ledger claim of 27 was corrected. No qualitative state or figure coordinate was changed on this pass.

The next audit has a separate plan at `text_snapshot_audit_plan.md`. Its 86 filename hits are discovery only; it specifies registry reconciliation and claim-level source checks. All **125 human visual signoffs remain pending**, including the second-pass rows. Remaining assistant tasks are specific source coordinate/label reconciliation in the main ledger and the unresolved non-replot cases in the second-pass ledger.

## 2026-11-28 additional internal checks

New read-only crosschecks cover Titova Figures 1–3, Heffner & Heffner 1985 Figure 6, and Heffner et al. 2003 Figures 4–5. The scripts and output CSVs are in each paper's `reference_tables/`, with run commands and scope limits in the item READMEs. Titova's three forest plots have the same eight study labels/order, printed weights summing to 99.99–100.01%, every effect within its printed CI, and rounded weighted study means within 0.0070 of the printed pooled effects. This is a plausibility check, not a reproduction of the meta-analysis. The 1985 least-weasel Figure 6 marker differs from its Results limits by +7.25% at the low end and −1.79% at the high end; these are approximate figure coordinates. In the 2003 paper, Figure 4's Artibeus 60-dB crossings agree with the Results at the printed precision, while the Figure 5 `Aj` marker is +4.60% in high-frequency limit and −3.76% in functional interaural distance relative to the printed results. The source overlay supports the marker label; independent scale/placement review remains open. No extracted values were changed. The ledgers record these as assistant diagnostics; human visual signoff remains pending.

## 2026-11-28 uncertainty and cross-item continuation

Hutsler Figure 6 now has all 18 visible upper whisker cap pixels in its frozen snapshot and converted endpoints in its item CSV/public TSV; the replot draws them. The source does not define their statistic, so the type remains unspecified. Huttenlocher Figures 4–6 now each contain the two adult/aged ±1 SD cap pairs from the native page bitmap; their readers, public outputs and replots were updated. All four PNGs were rerun and compared with the source at this scope. Existing means were not changed, and human signoff remains pending. Small source caps and independent marker-level reconciliation remain open.

A new `figure_uncertainty_audit_ledger.csv` covers all 63 numeric replot items. Each source figure was classified for plotted uncertainty, including explicit absence, recorded endpoints, or a specific unresolved encoding. Four items retain unextracted source uncertainty: BallesterosYáñez Figure 3A (small unlabeled caps), Chugani Figure 2A and 2B–D (adult SEM shown by marker size), and Wu Figure 21 (three tiny M1 caps). Norlén Figure 1 has a caption saying mean ± SD but plots three individual traces without discernible SD bars. It does not treat a shape replot as extraction proof. An age-matched Figure 3/4/5 Huttenlocher crosscheck compares synaptic density / neuronal density with the derived synapses-per-neuron item for seven ages; differences range −5.6% to +13.1%, with scope limits in the Figure 5 README. The reader's pre-existing prose mismatches in Figures 4 and 6 remain open. Further reproducible checks compare Clipperton-Allen Figure 1 total against gray+white volume (four groups, residual 0.93–1.94%), Morrogh-Bernard Figure 8.1/8.2 stack closure (45 groups within 0.1 source units), Koay 1998 Figures 6/7 shared high-frequency limits (57 labels, maximum absolute 3.05%), and Heffner 2014 Figures 9/10 shared localization thresholds (21 labels, maximum absolute 4.08%). Koay 1998 Figures 8/9 retain the previously documented ferret-label conflict. Hutsler Figure 3 layer/total ratios were compared with its independently digitized proportions (28 pairs; median absolute 0.49 and maximum 2.24 percentage points), with larger mouse/capybara/rat differences open. None of these checks replaces source values or human signoff.


## 2026-11-28 Barks/Kochiyama follow-up

Barks Figures 4A and 5A now contain all 52 source upper +1 SD cap readings per
panel and rerun replots. A 200-ppi source-image pass corrected one additional
4A mean (western temporal GM left) and 33 adult-only 5A means, then rebuilt
their item CSVs/public TSVs and derived aggregates. Tiny raster bars remain
approximate and still need independent human review. The old Barks README
claim that every aggregate agreed with the later DeCasien data within ±1.8%
was corrected: DeCasien has 33 individual records, not the same complete
cohorts as the Barks figures. A reproducible cross-item CSV checks their
available means and confirms all 33 specimen whole-brain values against Barks
Table 1 within 0.05 cc. No merge was rerun.

Kochiyama Figure 3A and 3B now include 39 and 12 upper SD caps extracted from
the main PDF vectors; Extended Data Figure 4 includes 39 upper caps from its
220-ppi raster. Their item readers, public outputs and replots were updated.
The `Oc SM` supplementary replot axis lower bound was corrected to 0.9.
Cross-item checks show the 13 main-figure MH SD lengths agree with caption CVs
within 0.0005 relative units, Figure 3B cerebellar L+R ratios agree with
Figure 3A within 0.0059, and supplementary means differ from Figure 3A by at
most 0.02. Human visual signoff remains pending for all 125 rows.

Current ledger source-comparison counts are **59 complete at extracted scope**,
**53 partial**, and **13 excluded/other workflow**. The numeric replot count
remains 63; this follow-up updated five existing replots.

## 2026-11-28 continuation: 125-row batch

The ledger now classifies all 125 discovery rows and contains 63 same-stem
`_replot.R`/PNG pairs, covering every currently classified live numeric figure
item (including the deposited-data Baldoni item and three printed forest
plots). This continuation added 42 pairs after the 21-pair first batch; each
new script was run from the item CSV and its PNG inspected against the original
source at the documented scope. The 62 rows without a replot are explicitly
classified as printed text/endpoints, legends, qualitative/diagram material,
contour summaries, a cladogram, or inactive/table exclusions. The ledger holds
the per-item command, source locator, omissions and next action. There are no
remaining provisional `live figure-derived` classifications.

Assistant source comparison was **complete at the extracted scope for 58 rows**,
**partial for 54**, with **13 excluded or assigned to the separate table
workflow**. These are distinct from replot runs. All **125 human visual
signoffs remain pending**. In particular, a broad shape
match on dense plots does not close marker-by-marker calibration or label
reconciliation; the ledger records those actions. The `candidate on disk`
source label now remains only for the 13 excluded/other-workflow rows. Seven
previously missing local papers were found as online primary sources; their
printed outcomes were checked without adding PDFs to the repository, and the
source links are in the ledger.

Two targeted source-to-snapshot corrections have been made across the two
batches: Barks Figure 4A (four frontal-GM assignments, prior batch) and
Kochiyama Figure 3B (11 of 12 cerebellar bar means, this continuation). The
active item readers regenerated the affected CSV/public TSV outputs; their
README and ledger entries describe the data differences. The inactive
Kochiyama Figure 3 composite is preserved as a historical duplicate and is
explicitly distinguished from the corrected active 3A/3B snapshots.

Next work at that stage was the 54 partial source checks, especially independent coordinate
or endpoint reconciliation on dense numeric figures, plus the 13 excluded
rows in their existing table/author-data workflows as appropriate. Keep the human
signoff column untouched until a human compares the source and snapshot.

## Historical discovery baseline (superseded by the continuation above)

Initial status on 2026-11-28: **figure snapshot audit had not yet started as a
systematic project-wide pass**. The table/matrix audit is documented in
`table_snapshot_layout_handoff.md`; it deliberately excluded figure and prose
snapshots. Existing figure replots are a separate, partly completed backfill in
`figure_replots_handoff.md`. Do not carry table audit statuses or human visual
signoff over to figures.

## Progress on 2026-11-28

The discovery ledger is now `figure_snapshot_audit_ledger.csv`, rebuilt with
`python3 ____TODO/build_figure_snapshot_audit_ledger.py`. It combines the 112
figure-named snapshot candidates with 13 additional registry-identified
snapshots, for 125 rows. Classification remains provisional outside the first
batch: 12 rows are flagged as figure-adjacent or author-supplied tables, 14 as
caption/legend text, two as figure diagrams/annotations, and 90 as
figure-derived numeric candidates (seven reviewed in the first batch). Two
are qualitative, one mixes figure and prose values, and four need source
classification. No duplicate/archived snapshot was identified by this scan.
A source-file candidate is on disk for 117 rows; eight require
a wider source search. These are discovery counts, not completed comparisons.

First priority batch: Barks Figures 4A/5A, Itoh Figure 2, Babushina Figure 1,
Bartlett Figure 5, and Koay Figures 6/7. The Barks Figure 4A frontal-GM
species/hemisphere reversal was confirmed on the source and corrected at the
existing eye-reading precision. Its item CSV and public TSV were regenerated,
and the differences are recorded in the ledger and item README. The companion
Figure 5A now has a run and inspected replot. Itoh, Babushina and Bartlett have
assistant comparisons at their extracted scope; Koay and Barks Figure 5A retain
point-level source checks. All seven human visual signoffs remain pending.

The ledger has separate columns for classification, source availability and
locator, source/snapshot comparison, replot review, correction, output diff,
human signoff, and next action. The rebuild script retains those review fields
when discovery is refreshed. Do not read a `candidate on disk` source label or
`live figure-derived (provisional)` class as a confirmed source match.

## Objective and boundary

Compare each active figure-derived snapshot with the original figure and caption.
Check that the captured observations, labels, and geometry are attributable to
the correct source panel, series, category, and axis. Correct clear transcription
or extraction errors, and keep analysis transformations in the item R reader.
For a digitized figure the snapshot is necessarily a **constructed table**, not
a literal copy of the graphic; preserve the source organization and extraction
evidence so a reviewer can trace a point or bar back to its visual location.
Do not impose the printed-table row/column rule on a plot that has no such grid.

This audit concerns source-to-snapshot fidelity. A replot checks the resulting
shape, but cannot by itself establish that a value, species, or bar was read
correctly. The independent human source comparison remains separate. Never set
`Human visual check of snapshot` merely because an assistant inspected a figure.

## Discovery state

A 2026-11-28 **filename-only** scan of top-level paper folders found **112
figure-named `_snapshot` files in 62 folders** (111 CSV, one XLSX). All 112
stems are distinct; 20 have a same-stem `_replot.R` and `_replot.png` present.
File presence does not prove the replot ran or was compared to the source. The
count includes potential legends, constructed summaries, and other false
positives, and misses figure-derived items without `Fig` in the name. The older
107-CSV count in `figure_replots_handoff.md` used a different search for analysis
CSVs and is not a current audit denominator.

To regenerate this candidate scan from the repository root:

```sh
python3 - <<'PY'
from pathlib import Path
import re
exts = {'.csv', '.tsv', '.xlsx', '.xls', '.docx', '.doc'}
for folder in sorted(Path('.').iterdir()):
    if not folder.is_dir() or folder.name.startswith('_'):
        continue
    for path in sorted(folder.iterdir()):
        if (path.is_file() and path.suffix.lower() in exts
                and 'snapshot' in path.stem.lower()
                and re.search(r'fig(?:ure)?s?\s*\d', path.stem, re.I)):
            print(path)
PY
```

Build the authoritative figure ledger by combining that list with the registry's
`Source format (table, figure, text; legibility notes)` field, item READMEs,
item R inputs, and source manifests. Classify author-supplied figure-data tables,
caption/legend text, figure-adjacent printed tables, duplicate or archived
snapshots, and live digitizations explicitly. Do not count public TSVs, cleaned
item CSVs, reference tables, extraction sidecars, or replots as separate
snapshots. Recheck disk state because new source files may be added.

## Per-item audit

1. Locate the original source file and exact figure, panel, and page; read the
   caption and extraction README. If the original is unavailable, record the
   missing file and next retrieval action, leaving source comparison pending.
2. Compare source and snapshot together: panel and series identity; species,
   subject, region, and category labels; source order; axis direction, linear/log
   scale, zero/baseline and units; number and placement of points/bars; error
   endpoints and their stated meaning; symbols, legend keys, meaningful gaps,
   and any printed values or annotations used in the extraction. Check first,
   last, middle, and boundary observations for shifted assignments. Record
   which visible elements were deliberately not extracted.
3. Inspect the extraction evidence and calibration where applicable (pixel or
   vector coordinates, tick calibration, overlays, digitizer files, manual
   transcription notes). A replot's approximate shape is a useful second check,
   especially for order or panel reversals, but compare values and identities
   directly against the source evidence as well.
4. If a clear **snapshot transcription/extraction** error is found, correct the
   frozen snapshot and its extraction script if one exists, then run the item R
   reader. Compare regenerated analysis CSV/public TSV with the pre-edit output,
   list real data or metadata changes, and update the item README. Preserve the
   published figure as printed; a suspected **publication** error goes in the
   errata record rather than silently changing the snapshot. Keep ambiguous
   readings open with a specific check. Do not change values merely to make the
   replot resemble the source.
5. Follow `AGENTS.md`: for every new or updated figure-derived dataset, add and
   run a separate `<Item>_replot.R` reading the extracted item table directly;
   save `<Item>_replot.png` beside it. Preserve source panels/series, order,
   axes and units, and extracted error bars without inventing their type. Use
   simple plotting code; do not hardcode measurements, fit/smooth curves, or
   rerun digitization or merges. Inspect the PNG against the source, and record
   the command, result, and omissions in the item README. Backfill existing
   figure items under `figure_replots_handoff.md`.
6. In the figure ledger, keep separate fields for **source/snapshot comparison**,
   **replot run and shape review**, **data/metadata correction**, **source
   availability**, and **human visual signoff**. Log source page/panel, evidence,
   commands, output comparison, unresolved ambiguity, and the next action.

## First work queue

- **Barks et al. 2014 Fig. 4A:** the existing replot exposed a possible reversal
  of four small frontal-GM species contrasts. Independently re-digitize those
  four bars and verify species/hemisphere assignments before changing values.
  See `Barks_etal_2014/FigVolumes_README.md` and `figure_replots_handoff.md`.
- **Existing replot examples:** Itoh 2001 Figure 2, Babushina 1991 Figure 1,
  Bartlett 2003 Figure 5, Koay 1998a Figures 6–7, and Barks Fig. 4A already
  have documented shape checks. Use them to define ledger fields, then audit
  source-to-snapshot fidelity independently; do not inherit a pass status.
- **Remaining live figure items:** sweep the registry/READMEs, build the ledger,
  then work through figure snapshots in reproducible batches. Prioritize those
  with a known replot discrepancy, missing source/calibration evidence, or
  absent replot; do not infer that the 92 filename candidates without a
  same-stem replot are all valid figure-derived items.

Completion means every active figure-derived item is classified; each available
source has a documented source/snapshot comparison; corrected items have
reproducible readers and output-difference notes; every applicable item has a
run, inspected replot or a specific blocker; and outstanding human signoff is
still clearly marked as such. This handoff does not claim those checks are done.
