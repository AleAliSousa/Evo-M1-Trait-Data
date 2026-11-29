# Handoff: simple replots for previously extracted figures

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
