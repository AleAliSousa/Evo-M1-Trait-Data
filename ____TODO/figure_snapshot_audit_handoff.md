# Handoff: extend the source/snapshot audit to figures

Status on 2026-11-28: **figure snapshot audit not yet started as a systematic
project-wide pass**. The table/matrix audit is documented in
`table_snapshot_layout_handoff.md`; it deliberately excluded figure and prose
snapshots. Existing figure replots are a separate, partly completed backfill in
`figure_replots_handoff.md`. Do not carry table audit statuses or human visual
signoff over to figures.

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
