# Plan: source and internal audit of text-derived items

## Text items in a paper folder

Keep the source, the frozen text representation and the analysis CSV/TSV traceable to one another. For each claim, preserve the authors’ relevant wording, qualifiers and source location in the snapshot or its keyed snapshot notes. Identify the page and passage for each part of a claim that spans Methods, Results or a caption. A short excerpt can serve several observations when the snapshot identifies all the rows it supports.

Use the item reader to produce analysis rows with the units, sample or group, measurement definition and identifiers needed to interpret the observation. Keep a link from those rows to the frozen claim, such as a claim ID or source row. The reader can combine a Methods denominator with a Results observation when the paper identifies the same sample. Cite both passages and record their roles. For a mixed item, distinguish a printed label or table cell from the prose that qualifies it.

For a worked example, the Deegan and Jacobs gibbon item uses physical row numbers to tie its ages, observations and model parameters to four passages. Its analysis table retains those row pointers alongside the numeric fields. [Snapshot notes](../Deegan_Jacobs_2001/Deegan_Jacobs_2001_TextResults_snapshot_notes.txt) · [Item README](../Deegan_Jacobs_2001/Deegan_Jacobs_2001_TextResults.README.md)

## Audit results through 2 December 2026

**The source review covers 147 live items and 2,287 claim or source-reference rows.** The [item ledger](text_snapshot_audit_ledger.csv) records the decision for each candidate. The [common claim matrix](text_snapshot_claim_matrix.csv) gives every paper the same columns. Filter its `item` column to read a single extraction in source order.

| Source-to-snapshot disposition | Items |
| --- | ---: |
| Checked at extracted scope | 145 |
| Partial source comparison | 2 |
| Source unavailable for the entire item | 0 |
| Excluded, duplicate or routed to another audit | 188 |

The 75 registry names containing “Text”, 275 registry format descriptions mentioning text or prose, and 86 filename candidates overlap. All three sets are accounted for in 335 dispositions. The live count includes prose served by a table reader, specimen descriptions, qualitative statements and mixed items with figure labels. The published cohort table for Hiwatashi supplies the sex counts. The Seelke Methods sidecar supplies the sample sizes for its Table 2.

**Two source questions remain open.**

- **Collins 2016, prefrontal cell count.** The paper and Turner's dissertation print “515 cells” for a block containing 181 million neurons. The independent arithmetic supports the million scale under the assumption that 515 is correct. None of the three published figures provides a piece-level count table, and the deposit searches returned no linked data. The analysis row flags the inferred multiplier. Verification of the exact total requires the original prefrontal piece records or an author correction. [Item evidence and arithmetic](../Collins_etal_2016/Collins_etal_2016_Table1.README.md#right-prefrontal-block-row-9-of-sheet1)
- **Heffner 2007, groundhog retinal field width.** Two archived Bath workbooks give 90.2°. Their visual-reference fields leave the historical measurement untraced. The 2007 plot supports approximately 90°, and the 2026 primary table gives 90.5°. The original 1992 abstract or retinal measurement would be needed to establish historical provenance. [Groundhog source and locations](../Heffner_etal_2007/Heffner_etal_2007_Figure6.README.md)

**Human review remains pending for 145 live items.** The registry already records Karlsen–Pakkenberg 2011 (`30102026 MJP`) and Van Essen–Drury 1997 (`09112026 AdS`). The ledger preserves those entries. Its assistant evidence identifies new source comparisons and earlier documented page-image or figure reviews. A quote match locates wording. Source scope, group, units and qualifiers are assessed separately.

### Which cited works to add next

Apply the [project guidance on original sources](../AGENTS.md#original-sources-in-citation-audits) when deciding which citations to pursue. Of the twelve outstanding requests, Schlenska (1974), pp. 401–408, Table 2, is the first priority for its primate brain measurements. Check the original taxon, number of animals and measurement basis for the 11.5 cm³ *Callithrix* value credited to it in Hofman (1985), Table I, reference 9. This value also matches [Changizi’s plotted Marmoset](../Changizi__2001/Changizi__2001_Figure3.README.md#marmoset-brain-volume).

The four December 2 intake items preserve 27 separately located excerpts for 20 observations. Wong-Riley and Carroll report one approximate dimension pair. Douglas reports two strain-specific acuities. Fisher reports five qualitative lesion-series findings. Kavanagh and Kelly report repeated individual thresholds, preoperative thresholds and two means for the same three lesioned animals. Figure captions supply context for some of these items. All extracted measurements come from printed prose. Each item README links its main frozen records to the supporting passages.

The reconciliation checked all 27 excerpts against the supplied PDFs. The four readers reproduced the 20 audited values or qualitative findings in both exports. The claim matrix links each observation to the printed and PDF pages for its supporting passages. Human signoff remains pending for all four items.

### Reading the common matrix

Each row has a stable `claim_id`, a measure or state, taxon and sample context, units, uncertainty, qualifiers and a source locator. `snapshot_record` is the one-based **physical row** of the named CSV or workbook sheet, including headers when counting. The Barks specimen links point to the mapping CSV and identify the corresponding MOESM3 Excel row separately. Three Barks cohort statements instead point directly to the paper’s abstract.

- Use `value_or_state` with `unit`, `range_low`, `range_high`, `uncertainty` and `uncertainty_type`. `value_as_captured`, `source_field` and `source_field_basis` show how the expression was represented. A source that gives a range, bound or pair of best frequencies can retain that expression in one cell. Blank optional fields mean the audit has no structured entry for that field. Zeros, negative responses, approximate values and explicit statements of unavailable data retain their source meaning.
- Read `taxon`, `taxon_in_methods`, `subject_group`, `age_sex`, `structure`, `method_or_condition`, `sample_size` and `sample_size_basis` together. A month, blob pair, hemisphere, animal and species each represent different sampling units.
- Follow `observation_use` and `authoritative_claim` before counting measurements. An exact restatement can refer to another row. Source phrases, preparation defaults, shared group summaries, citations, model fits and plotted labels can describe the same underlying sample. Distinct claim IDs alone do not establish biological independence.
- Read `source_wording` and `source_locator` alongside `source_note`, `comparison_method`, `assistant_evidence` and any `next_source_action`. Every row has a locator. After the December 2 Collins and Heffner comparisons, the wording field is empty on 1,099 of 2,287 rows across 82 items. These rows include transcripts of figure labels, specimen links and supplement cells. For a prose claim with a blank field, check the named snapshot and its notes for the actual wording, then use the locator to recover any missing excerpt. A completed source comparison alone does not establish wording coverage in the paper folder.

The audit used page-image OCR as a second way to locate text on rendered pages. The claim-level evidence identifies where a quantitative or qualitative decision relied on an earlier documented original-page comparison.

### Checks and corrections

The [arithmetic checks](text_snapshot_internal_checks.csv) give the observed value, comparator, tolerance and sample basis for 73 checks across 27 items. Seventy agree at the stated tolerance. The published discrepancies are *Eidolon helvum* bandwidth (4.82 octaves versus 4.893), *Phyllotis darwinii* bandwidth (5.5 versus 5.567), and juvenile grasshopper-mouse PMBSF (approximately 5% versus 2.45% from area means). Existing paper-specific checks, including the three Hevner figure/text differences, remain identified in each ledger row.

| Reader | Change verified in the analysis CSV and public TSV |
| --- | --- |
| Heffner 1994b, Figure 3 | Restored four complete rat labels, figure keys and citations after R misparsed the unquoted strain commas. The albino 76 kHz upper endpoint is explicitly estimated. The extracted numbers are printed in prose. |
| Sarko 2011, ResultsText | Corrected the denominator for adult areas to adult total neocortex, 58.31 mm². The rebuilt adult percentages are 100%, 14.53% and 5.11%. |
| Gillette 1973, ResultsText | Repaired import of the unquoted comma in the two-page locator and parsed tested and sensitive hearing ranges directly from the abstract. Both output files are byte-identical to their pre-audit versions. |
| Heffner 2007, Figure 6 (December 2) | Updated the groundhog source annotation in the snapshot and both exports. All six widths were reproduced. |
| Collins 2016, Table1 (December 2) | Added the inference and its uncertainty to the right prefrontal row's analysis note. All measurements and other rows reproduce the prior exports. |

The [output diff](text_snapshot_output_diff.csv) gives the previous and rebuilt cells and file hashes. The [figure crosswalk](text_snapshot_figure_crosswalk.csv) connects the two audits, including cases without a historical standalone figure-ledger row. The figure ledger points back through `text_audit_items`. Each listed reader rebuilt its local and public exports from its frozen inputs.

The restricted project holds `restricted_checks/_cross_table/text_snapshot_cited_primary_audit.csv` with 161 citation entries across 46 items. The audit records 56 direct value comparisons, 64 partial value or attribution comparisons, 14 contextual or derived claims, and 15 references to the reporting study itself. Values remain unverified for 12 entries. The restricted companion file `text_snapshot_source_requests.csv` lists 12 distinct publications or excerpts. The eleven supplied publications now have registered items covering the cited tables or passages. Sokoloff (1959) compiles earlier studies, and Norberg and Siesjö (1974) identify a previously reported Wistar group. The audit links both Michenfelder and Theye comparisons to one item. The restricted audit records unresolved pooling and attribution questions. The companion bath_interlibrary_loan_requests.md contains individual document-supply requests. The public ledger summarizes these dispositions by item.

### Reproducing the verification

Run the following from the repository root. The first command checks live registry and filename coverage, snapshot hashes, claim IDs and pointers, human signoffs, arithmetic, rebuilt output hashes, and analysis/public parity. The second writes one item to standard output in the shared format.

```sh
python3 ____TODO/verify_text_snapshot_audit.py
python3 ____TODO/verify_text_snapshot_audit.py --item Sarko_etal_2011_ResultsText
```

To list matrix rows whose wording needs checking against the paper folder, add `--missing-wording` to an item export or use it alone to list candidates across all items. Each output row includes the claim ID, snapshot row and source locator.

## Original handoff, 28 November 2026

Prepared 2026-11-28 after the 125-row figure pass. This is a plan for the next audit, not a claim that text snapshots have been checked. Keep assistant evidence and human source/snapshot signoff in separate fields.

## Discovery and boundary

1. Build a **live-item ledger** from `__ReadMe.xlsx` item names and source-format descriptions, active item folders, readers, and frozen snapshots. A filename scan currently finds 86 `*text*_snapshot` CSV/XLSX candidates (79 top-level, seven in `reference_tables/`); the registry has 75 item names containing `Text`. These are overlapping discovery counts, **not** an audit denominator. The registry's 271 source-format mentions of `text`/`prose` include many tables whose PDF *text layer* is merely the extraction method; classify those by actual item content instead of counting them as prose items.
2. Include Results, Abstract, Methods, Discussion, chapter/specimen prose, quoted numerical statements, and qualitative state coding even if the item name lacks `Text`. Route printed tables to the table audit, plotted coordinates to the figure audit, and context-only reference snapshots to their parent item. Record mixed figure/prose cases in both ledgers with one authoritative measurement row, not two independent observations.
3. Preserve the frozen source snapshot. Do not treat a text-layer match as proof for a scanned page; use a rendered page when OCR is ambiguous. Do not infer a missing unit, sample size, uncertainty type, or species identity.

## Ledger fields and each item check

Create `____TODO/text_snapshot_audit_ledger.csv` with item, snapshot, live/duplicate classification, source file and exact page/paragraph, source access, row/claim count, source comparison status, internal-check status, cited-primary status, correction, output diff, assistant evidence, human signoff, and next action.

For each claim:

1. Locate its sentence, caption or annotation in the original. Compare the exact number or qualitative state, direction/sign, group/species, age/sex, structure, sample size, unit, error type, and whether it is a direct observation, a summary, or an author's interpretation. Preserve qualifying words such as “approximately,” “estimated,” and “not significant.”
2. Check snapshot organization. Keep one source claim per row where practical, retain source order, and record the relevant wording and a precise locator. A keyed snapshot note can carry the passage shared by several rows. Distinguish missing values from explicit zero, negative results and unmeasured traits.
3. Run defensible internal checks: repeated values within the paper; arithmetic ratios, sums, ranges and log/unit conversions; stated `n` versus enumerated subjects; confidence interval versus point estimate; and text versus figure/table anchors for the **same cohort, measure, and definition**. Report discrepancies at source precision. Do not pool cohorts or count later compilations as independent confirmations.
4. For cited secondary values, trace the cited original. Place cross-paper comparison artifacts in `Evo-M1-Trait-Data-restricted` where private material or cross-publication lineage belongs, recording exact source, sample grain and whether the values share the same underlying animals. First reuse existing restricted checks.
5. Correct clear transcription/reader errors, rerun only the affected item reader and public output, inspect their diff, and update the item README and ledger. A replot is needed only if a figure-derived dataset changes under `AGENTS.md`. Do not rerun merges as part of this audit.

## Work order

1. **Priority batch:** text items already tied to figure discrepancies or uncertain source readings: Heffner/Koay ResultsText (60-dB limits, localization, interaural values), Barks/DeCasien specimen and cohort statements, Hevner figure/text anchors, Dom's seven OCR-limited passages, and Preuss qualitative states. Resolve source-to-snapshot differences before broad arithmetic checks.
2. **Scanned or mixed items:** old physiological and anatomical papers, theses/chapter specimen statements, figure-and-prose constructed snapshots, and qualitative codes. Render each cited page and inspect source wording and label scope.
3. **Remaining live text items:** compare all claims against born-digital source text and spot-check page images for typography, superscripts, decimal points, and symbols; perform only relevant internal/cited-primary checks.
4. Reconcile the ledger against the registry and file inventory so every live text item has a disposition. Publish counts by checked-at-extracted-scope, partial, source unavailable, excluded/duplicate, and human signoff pending. Do not collapse these into a single “complete” status.

## Completion evidence

The text audit is ready for human review when every live item has a source locator, a claim-level assistant comparison or explicit unresolved-source reason, documented internal-check applicability, any correction and rebuilt-output diff, and a specific human signoff task. Human signoff is recorded only after a person compares the original with the snapshot.
