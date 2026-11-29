# Handoff: extend the source/snapshot audit to figures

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
