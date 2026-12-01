# Handoff: simple replots for previously extracted figures

## 2026-12-01 common figure-matrix layout (current)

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


## 2026-11-30 ARO/source-acquisition pass

No plotted values or replot scripts changed. All 64 pairs remain; all 125 human signoffs remain pending. The alternate Koay PDF was checked at the actual Figure 7 image: its native pixels are identical to the current source, despite a different PDF hash and higher-resolution neighbouring text pages. See the current snapshot handoff and `figure_ARO_and_source_leads_2026-11-30.csv` for the pursued ARO trail and specific remaining acquisition targets.

## 2026-11-30 latest six-gap pass: Chugani abscissae corrected

Both Chugani Figure 2A and 2B–D replots now draw child x positions from `age_years_from_abscissa`, directly measured from the source, instead of inferred Table 1 slot ages. This preserves the existing 97 + 217 child glyphs, all y values, 13 adult category positions and caption-linked adult SEM encoding. Maximum x changes are 0.1482 / 0.1483 years. Ran and inspected both PNGs against native source panels A–D; per-row plotting audits and source-panel crops are in `Chugani_etal_1987/reference_tables`. No numerical CSV, snapshot or public TSV changed. Commands and continued omissions are in both item READMEs.

All six source gaps were searched again, with no additional defensible numeric readings or closures. The total remains **64 replot pairs**, and **all 125 human signoffs remain pending**. See the latest snapshot handoff and `figure_remaining6_review_2026-11-30.csv`. Earlier byte-identical Chugani PNG statements describe the prior pass and are superseded here.

## 2026-11-30 remaining-eleven corrections and retinal replot

Current total: **64 same-stem R/PNG pairs**, following addition of Heffner 2007 Figure 4. Its new contour replot reads all geometry directly from the item CSV and preserves both Ph ≥75% components, source shading, orientation and separate 1 mm scales. Editable masks, SVG, pixel-edge vertices and boundary-sensitivity diagnostics are in the paper's `reference_tables` folder. Source percentage labels, cardinal lettering and texture are omitted; source masks also require human review.

Ran and inspected all ten replots associated with updated outputs: retinal Figure 4, Heffner 2003 Figure 5, Carlo Figure 2, Koay Figures 6/7, Wu Figure 21, Feinberg Figure 1c, Ballesteros Figure 3A and Chugani Figure 2A/B–D. Chugani PNGs remain byte-identical because its new fields qualify patient identity rather than changing plotted measurements. Wu now uses the source's uncapped SEM stems; Ballesteros shows each recovered one-sided tip without reflecting its hidden opposite end. All scripts read their item CSVs directly; no extraction, merge or biological fit is invoked by a replot.

All eleven remaining source cases were reviewed: **five assistant comparisons resolved, six still partial**, giving **106 complete / 6 partial / 13 other workflows** across 125 items. All **125 human signoffs remain pending and unchanged**. See the current `figure_snapshot_audit_handoff.md`, `figure_remaining11_review_2026-11-30.csv` and each item README for corrections, commands and specific remaining gaps. Earlier sections below retain historical counts and omissions.

## 2026-11-30 further source follow-up

Reran and inspected Ballesteros Figure3A after adding two measured cap pairs
and fixing filled S2 diamonds, Heffner2020 Figure3 after three label corrections, Kaskan
Figure3 after replacing46 raster readings with56 reviewed source glyphs, and
Chugani Figure2A/B–D after adding13 caption-linked printed adult SEMs. Kaskan
now draws the previously omitted monotreme crosses and source points above the
axis end. Chugani adult symbol height equals SEM, preserving the caption's
encoding; digitized means are retained separately from printed adult means.
The five item READMEs document commands and omissions. All63 pairs remain;
all125 human signoffs are pending. Source comparison totals are101 complete,
11 partial,13 excluded/other workflow. See the current snapshot handoff and
`figure_source_followup_2026-11-30.csv` for scope and remaining source issues.

## 2026-11-30 source-audit corrections

The source audit reran and inspected four existing standalone replots after correcting their frozen inputs: Heffner2020 Figure3 (77 whole glyphs, with recovered square symbols and corrected fills), Shultz–Dunbar Figure1 (P011 and source task symbols), Norlén Figure1 (91 points after removing an unsupported Maltose circle), and Wu Figure21 (three SMA SEM endpoints). All four readers/public TSVs were rebuilt; each paper README and source-audit output-diff CSV records the changes. The applicable replot count remains63. No merge was rerun. All125 human visual signoffs remain pending. See `figure_snapshot_audit_handoff.md` for the98 complete /14 source-limited /13 other-workflow accounting.


## 2026-11-28 internal-audit continuation

All 63 numeric replot items were screened for independent arithmetic or cross-item checks in `figure_internal_check_opportunity_ledger.csv`. Changizi Figure 3's derived integer cortical-area counts were corrected in its reader, CSV and public TSV; its existing replot was rerun and inspected from the unchanged printed log coordinates. The total remains 63 same-stem script/PNG pairs. The numerical and non-replot second-pass results are summarized in `figure_snapshot_audit_handoff.md`; human visual signoff remains separate and pending.

## 2026-11-28 cross-figure checks

Additional reproducible numerical diagnostics were added for Titova Figures 1–3 and Heffner 1985/2003 figure groups, with results and commands in their item READMEs and `figure_snapshot_audit_handoff.md`. No replot or extracted measurement changed. The Figure 5 `Aj` marker in Heffner 2003 remains offset from the printed Results and needs independent source review; a replot alone cannot settle it. All human visual signoffs remain pending.

## 2026-11-28 uncertainty continuation

The total remains 63 applicable replot pairs. Four existing pairs were rerun with newly extracted source whiskers: Hutsler Figure 6 and Huttenlocher Figures 4–6. Hutsler has 18 upper endpoints of unspecified type; Huttenlocher has two ±1 SD cap pairs per figure. The source pixel records, item readers, public TSVs, PNGs, commands and remaining scope limits are in the item folders. Human visual signoff remains pending. The new `figure_uncertainty_audit_ledger.csv` classifies the source uncertainty status and next action for all 63 numeric items. Clipperton-Allen Figure 1 was also rerun with only its source-visible upper SEM whiskers; its 12 SEM magnitudes were already present in the item CSV. Four items retain source uncertainty that cannot yet be fully recovered at the available resolution or encoding (BallesterosYáñez 3A, Chugani 2A/2B–D, Wu 21).


## 2026-11-28 Barks/Kochiyama whisker follow-up

The total remains 63 applicable replot script/PNG pairs. Five existing pairs
were updated and rerun: Barks Figures 4A/5A, Kochiyama Figure 3A/3B, and
Kochiyama Extended Data Figure 4. Each now reads plotted upper SD endpoints
from its item CSV. Barks source captions specify +1 SD; the Kochiyama captions
identify SD, and their source plots show upper whiskers only. The Kochiyama
supplementary `Oc SM` panel uses a 0.9–1.2 axis; its replot now matches.
Commands, source calibration and omissions are in the item READMEs. Human
visual signoff remains pending.

## 2026-11-28 continuation

The figure audit ledger now contains 63 run and inspected same-stem replot
scripts and PNGs (21 after the first batch, 42 added in the 125-row
continuation). This covers all 63 currently classified live numeric plot or
author-supplied figure-data items in the ledger. The 62 other ledger rows have
item-specific reasons that a numeric replot does not apply. New scripts read
their adjacent item CSVs directly. Huttenlocher Figures 3–6 retain their
piecewise age axes; Heffner 2014 Figures 9–11 retain vertical scale bars;
Kochiyama Extended Data Figure 4 retains 13 panels. Hutsler Figure 3 has a
deliberately partial replot because its item table has total, II/III and V/VI
measures but not all five source layers. These scope limits, omitted source
curves/SD whiskers, commands and assistant source-shape reviews are recorded
in each item README and the audit ledger. Human source signoff remains pending
for all items.

## Historical discovery baseline (superseded by the continuation above)

The broader source-to-snapshot figure audit is specified in
`figure_snapshot_audit_handoff.md`. Keep its source comparison status separate
from the replot shape check tracked here. A 2026-11-28 filename scan found 112
figure-named snapshot candidates, 20 with same-stem replot script and PNG;
these are discovery counts, not reviewed-item totals.

2026-11-28 update: the figure audit ledger now lists 125 snapshot discovery
rows, with 21 same-stem replot scripts and PNGs after adding Barks Figure 5A.
The seven-item first priority batch is logged separately in
`figure_snapshot_audit_ledger.csv`; replot review and source comparison have
distinct fields there. The older 112/20 scan remains the pre-batch baseline.

Requested by AAdS on 2026-11-20. Status: **open backfill; three-item pilot complete**;
Itoh Figure 2 is the worked example. The request is to leave a small, readable R script in each paper
folder so the extracted data can be plotted again and their shape checked easily.
The standing rule is in `AGENTS.md`, the constructed-snapshot HOWTO, and the
dataset-build done checklist.

## Completed example

- `Itoh_etal_2001/Itoh_etal_2001_Figure2_replot.R` reads the existing item CSV;
  the adjacent `_replot.png` shows all 19 regions and three genotypes with the
  extracted upper error endpoints. Its item README documents how to run it and
  which source annotations are omitted. Use its approach, not its bar-chart
  geometry, for other figure types.

## Next action: identify and work through past figure items

Start with the registry's source-format field and the item READMEs to distinguish
actual extracted figure data from author-supplied figure-data tables, figure
legends, crosschecks, derived summaries, or archived copies. A filename-only
scan on 2026-11-20 found **107 candidate CSVs in 58 paper folders**, including
Itoh and false positives; this is a discovery count, not a verified backlog.
Figures can also have names that do not contain `Fig`, so the registry/README
pass is required for completeness. Do not count `_snapshot.csv`, reference tables,
public duplicates, merges, backups, or archives as separate live items.

Reproduce the initial candidate list from the repo root:

```python
from pathlib import Path
import re
for p in sorted(Path('.').glob('*/*.csv')):
    if (not p.parts[0].startswith('_')
            and re.search(r'fig(?:ure)?s?\d', p.stem, re.I)
            and not p.stem.endswith('_snapshot')):
        print(p)
```

Initial candidates to inspect include Babushina_etal_1991 Figures 1–3,
BallesterosYáñez_etal_2006 Figure 3A–C, Barks_etal_2014 Figures 4A and 5A,
Bartlett__2003 Figures 4–5, Chang_etal_2015 Figures 2 and 4,
Heffner_etal_2013 Figure 2, and Hevner_etal_1995 Figures 31–32.
Re-check disk state before working: other sessions may be adding papers.

## Per-item work and completion criteria

1. Read the source figure/caption, item README, and extracted CSV. Identify
   original axes (including log axes), units, series, panels, category order,
   and whether uncertainty endpoints were actually extracted.
2. Add `<Item>_replot.R` beside `<Item>.csv`. Prefer base R and direct column
   selection plus only the reshaping/unit conversion needed to reproduce the
   source's shape. Read measurements from the extracted table; do not embed them
   in code, aggregate away observations, interpolate, refit, or smooth.
3. Preserve distinctions between panels, species, cohorts and series. Draw
   extracted uncertainty if available; do not invent uncertainty or call it
   SEM/SD without source evidence. Label missing panels/series/error bars and
   document deliberate presentation simplifications.
4. Save `<Item>_replot.png` in the paper folder. Run from a clean R session,
   inspect beside the source, and check shape, axes, ordering and labels.
   Keep scripts standalone and simple; no registry lookup, network access,
   digitization rerun, merge pipeline or new plotting framework is needed.
5. Add the run command, input/output filenames, omissions, and dated review
   result to the item README. Record a discrepancy as an open issue; do not
   adjust extracted values to make the plot look right. Do not mark human
   visual signoff on the strength of an assistant's inspection.
6. Track each verified item below, with script path, review result and any
   blocker/next action. Mark excluded candidates with the reason. The backfill
   is complete only after the registry/README sweep, every applicable live
   figure has a runnable script and inspected output, and gaps are explicit.

| Item | Status | Script / review / next action |
| --- | --- | --- |
| Itoh_etal_2001_Figure2 | Complete replot | `Itoh_etal_2001/Itoh_etal_2001_Figure2_replot.R`; human source signoff remains pending. |
| Babushina_etal_1991_Figure1 | Pilot replot complete | `Babushina_etal_1991/Babushina_etal_1991_Figure1_replot.R`; 12 extracted curve-1 points; source log10-kHz axis retained; source smooth curve and other species not extracted. No new shape discrepancy. |
| Bartlett__2003_Figure5 | Pilot replot complete | `Bartlett__2003/Bartlett__2003_Figure5_replot.R`; 12 monthly stacks, Groom below Play, February–January. No new shape discrepancy. |
| Barks_etal_2014_Fig4A | Replot rerun; targeted correction complete | `Barks_etal_2014/Barks_etal_2014_Fig4A_replot.R`; four frontal-GM assignments corrected after 300-dpi source comparison on 2026-11-28. Full 52-bar check and human signoff remain open (see paper README and audit ledger). |
| Barks_etal_2014_Fig5A | Replot complete; source review partial | `Barks_etal_2014/Barks_etal_2014_Fig5A_replot.R`; run and inspected 2026-11-28 against adult-only source panel A. Exact bar tops and human signoff remain open. |
| Chang_etal_2015_Figure2 | Excluded from numeric shape pilot | README and CSV contain seven categorical pass/fail outcomes constructed from prose; bar heights were not extracted. Do not invent numeric heights to mimic the source. Any future numeric figure extraction is separate work. |
| Koay_etal_1998_a_Figure6 | Complete replot | `Koay_etal_1998_a/Koay_etal_1998_a_Figure6_replot.R`; 67 numeric points on log axes, source shape checked; two nonnumeric rows omitted, published fit omitted. Human signoff pending. |
| Koay_etal_1998_a_Figure7 | Complete replot | `Koay_etal_1998_a/Koay_etal_1998_a_Figure7_replot.R`; 58 points on log axes, source shape checked; published fits and shading omitted. Human signoff pending. |
| Other past figures | Open | Complete inventory against registry and READMEs, then add and inspect replots item by item. |

## Pilot outcome (2026-11-20)

The three selected items were checked against the live registry, item READMEs,
extracted CSVs and local source PDFs. Each script uses base R only, reads its own
CSV, and writes only the adjacent `_replot.png`. Each was run with both
`Rscript --vanilla` and `source()` in a clean session; the PNGs were inspected
against the published figures. Review notes and omissions are recorded in the
paper READMEs (Barks uses its existing shared `FigVolumes_README.md`).

The pilot covers points on an already-logarithmic axis, stacked bars and grouped
bars. It shows why a completed replot and a passed extraction review must remain
separate statuses: Barks now has a usable visual check plus a specific open
source-review action. Measurements were not adjusted. The Chang exclusion also
confirms that a `Figure` filename need not contain numeric figure data. No full
backlog count or human visual signoff is claimed.

This handoff does not request a rebuild of the source datasets, registry,
public TSVs or merges. Retain existing extraction evidence and measurements.
