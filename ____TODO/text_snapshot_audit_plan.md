# Plan: source and internal audit of text-derived items

Prepared 2026-11-28 after the 125-row figure pass. This is a plan for the next audit, not a claim that text snapshots have been checked. Keep assistant evidence and human source/snapshot signoff in separate fields.

## Discovery and boundary

1. Build a **live-item ledger** from `__ReadMe.xlsx` item names and source-format descriptions, active item folders, readers, and frozen snapshots. A filename scan currently finds 86 `*text*_snapshot` CSV/XLSX candidates (79 top-level, seven in `reference_tables/`); the registry has 75 item names containing `Text`. These are overlapping discovery counts, **not** an audit denominator. The registry's 271 source-format mentions of `text`/`prose` include many tables whose PDF *text layer* is merely the extraction method; classify those by actual item content instead of counting them as prose items.
2. Include Results, Abstract, Methods, Discussion, chapter/specimen prose, quoted numerical statements, and qualitative state coding even if the item name lacks `Text`. Route printed tables to the table audit, plotted coordinates to the figure audit, and context-only reference snapshots to their parent item. Record mixed figure/prose cases in both ledgers with one authoritative measurement row, not two independent observations.
3. Preserve the frozen source snapshot. Do not treat a text-layer match as proof for a scanned page; use a rendered page when OCR is ambiguous. Do not infer a missing unit, sample size, uncertainty type, or species identity.

## Ledger fields and each item check

Create `____TODO/text_snapshot_audit_ledger.csv` with item, snapshot, live/duplicate classification, source file and exact page/paragraph, source access, row/claim count, source comparison status, internal-check status, cited-primary status, correction, output diff, assistant evidence, human signoff, and next action.

For each claim:

1. Locate its sentence, caption or annotation in the original. Compare the exact number or qualitative state, direction/sign, group/species, age/sex, structure, sample size, unit, error type, and whether it is a direct observation, a summary, or an author's interpretation. Preserve qualifying words such as “approximately,” “estimated,” and “not significant.”
2. Check snapshot organization: one source claim per row where practical, source order/page retained, original wording or a precise locator available, and missing values distinguished from explicit zero, negative results and unmeasured traits.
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
