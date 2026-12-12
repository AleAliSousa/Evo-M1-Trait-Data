# Keogh_Ridgway_2008_TABLE1

**Citation:** Keogh, M. J., & Ridgway, S. H. (2008). Neuronal fiber composition of the corpus callosum within some odontocetes. *The Anatomical Record*, *291*, 781–789. https://doi.org/10.1002/ar.20701

**Species:** *Orcinus orca* (1 adult male, OoA), *Inia geoffrensis* (1 adult male, IgB) and *Tursiops truncatus* (8 specimens: 6 adults, 3 male / 3 female; 2 immature, TtI female and TtJ male) — ten specimens in all, brains collected opportunistically at necropsy.

**Main trait:** corpus callosum size — per-specimen midsagittal corpus callosum area (CCA) and the CCA-to-brain-mass ratio, with body length and brain mass. This paper is ref. [45] behind Fig. 5 of Avelino-de-Souza et al. 2026; its panel b (corpus callosum area) draws on these per-specimen CCA measurements.

## Source

Journal PDF (publisher's version, downloaded from Wiley Online Library; kept as `Keogh-2008-Neuronal fiber composition of the c.pdf`, held in the private source repository: `Keogh_Ridgway_2008/Keogh-2008-Neuronal fiber composition of the c.pdf`, the filename it carries on main). Table 1 is on journal p. 782 (PDF page 2).

## Snapshot

Hand transcription (snapshot HOWTO method 5): the printed table typed verbatim, in printed layout — species names as group header rows above their specimens, exactly as printed — into the snapshot script and frozen as the snapshot CSV with a freeze-guard. Transcribed from the PDF text layer and verified cell by cell against the rendered page image at 300 dpi by an AI assistant (Buddy) on 2026-12-07; the two agreed on all 10 specimen rows. Human visual check of snapshot: **Pending human RA**.

- `Keogh_Ridgway_2008_TABLE1_snapshot.R` — transcription script (writes only the snapshot)
- `Keogh_Ridgway_2008_TABLE1.R` — item reader (reads the snapshot only; holds no table values)
- `Keogh_Ridgway_2008_TABLE1_snapshot.csv` — frozen snapshot (13 rows: 3 species header rows + 10 specimen rows)

## Data readable

- `Keogh_Ridgway_2008_TABLE1.csv` <-- USE THIS (long format: one row per specimen × measure, 37 rows; values in the printed units — cm, g, mm2, ratio)

## Table checks (§7a)

The reader recomputes, in memory, the one relation the table itself supplies: CCA ÷ brain mass against the printed CCA:BM column, for all 10 specimens. **Result: 10 pass, 0 mismatch.** The closest call is TtD: 190.87 / 1397.5 = 0.13658, which rounds to 0.137, but the paper prints 0.136 — the printed value is the truncation, within the check's rounding tolerance, and is kept as printed.

## Kept as printed (not corrected)

- **Missing body lengths:** OoA and IgB print an en dash and TtG a hyphen in the body-length column; the marks are typed into the snapshot exactly as printed, and no body-length row is emitted for those three specimens.
- **Brain mass of IgB (630.0 g)** is the pre-fixation weight; the brain was then fixed whole for four years and changed mass by 1.62% before sectioning (that figure is in the TEXT item). The CCA of IgB was measured after that fixation.

## Omissions

- **Figures 4, 7 and 8 are not items.** Figure 4 plots the five callosal subregion areas per species and Figures 7–8 plot fiber densities per locus and diameter class; the values exist only as figure graphics, with no printed numbers. Figure digitisation is a separate item type and is not attempted here; the only fiber-composition numbers the paper prints in prose are in the TEXT item.
- The paper has no other data table: Table 1 is its only table.

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1002%2Far.20701_TABLE1.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `Keogh_Ridgway_2008_TABLE1` → Item encoded `10.1002%2Far.20701_TABLE1`).
