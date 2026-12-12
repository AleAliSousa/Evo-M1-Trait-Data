# AvelinodeSouza_etal_2026_TABLE2

**Citation:** Avelino-de-Souza, K., Fernandez, I., Tha, K. K., Mynssen, H., Parks, A. N., Bryant, K. L., Watanabe, A., Kobayashi, M., Matsushima, T., Manger, P. R., & Patzke, N. (2026). Anatomical and Volumetric Description of the Baird's Beaked Whale (Berardius bairdii) Brain from Magnetic Resonance Imaging. *Brain Behav Evol*, 95(3). Published online May 29, 2026. https://doi.org/10.1159/000552752

**Species:** *Berardius bairdii* (Baird's beaked whale) — two specimens, BB1 and BB2, both adult males, obtained during the November 2017 whaling season in Abashiri, Hokkaido, Japan; total body length approx. 10 m each; body mass not measured.

**Main trait:** brain structure size — whole-brain dimensions and mass, and MRI volumes of telencephalon, cerebellum, ventricular system, hippocampus, amygdala and inferior colliculi (with left/right splits), plus the corpus callosum midsagittal area.

## Source

Journal PDF (publisher's version, downloaded from Karger 6 December 2026; the file the owner added to the repo root as `Avelino-de-Souz-2026-Anatomical and Volumetric.pdf`, kept under the same name (held in the private source repository: `AvelinodeSouza_etal_2026/Avelino-de-Souz-2026-Anatomical and Volumetric.pdf`)). Table 2 is on journal p. 5 (PDF page 6).

## Snapshot

Hand transcription (snapshot HOWTO method 5): the printed table typed verbatim, in printed layout, into the snapshot script and frozen as the snapshot CSV with a freeze-guard. Transcribed from the rendered page image at 200 dpi by an AI assistant (Buddy) on 2026-12-07; every one of the 25 rows cross-checked against the PDF text layer, which agreed throughout. Human visual check of snapshot: **Pending human RA**.

- `AvelinodeSouza_etal_2026_TABLE2_snapshot.R` — transcription script (writes only the snapshot)
- `AvelinodeSouza_etal_2026_TABLE2.R` — item reader (reads the snapshot only; holds no table values)
- `AvelinodeSouza_etal_2026_TABLE2_snapshot.csv` — frozen snapshot (24 printed data rows)

## Data readable

- `AvelinodeSouza_etal_2026_TABLE2.csv` <-- USE THIS (long format: one row per specimen × measure, 48 rows; values in the printed units — cm, g, cm3, cm2, %)

## Table checks (§7a)

The reader recomputes, in memory, every relation the table itself supplies: each "% of the brain" sub-row from the printed volumes (12 checks) and each Left + Right against its printed total (6 checks). **Result: 17 pass, 1 mismatch — kept as printed:**

- **BB2 telencephalon "% of the brain" (printed 78.69).** The table's own BB2 volumes give 3,926.46 / 4,834.98 = **81.21%**. The printed 78.69 is exactly BB2's telencephalon volume divided by **BB1's** brain volume (3,926.46 / 4,989.86 = 78.69) — an apparent wrong-denominator slip in the paper, repeated in the running text (p. 4: "4,092.20 cm3 (BB1) and 3,926.46 cm3 (BB2), occupying 82.01% and 78.69%"). The analysis CSV carries the printed percentage with this note in the definitions file; the volumes themselves are unaffected.
- Everything else reconciles, including the ventricular percentages (BB1 1.14%, BB2 1.17% — so the text's "1.17% for both specimens" is imprecise) and all Left + Right sums (BB2 hippocampus 1.01 + 0.97 = 1.98 against a printed total of 1.97 passes only within the rounding tolerance of the one-decimal parts).

## Kept as printed (not corrected)

- **Amygdala, text vs table:** the running text (journal p. 5) prints amygdala volumes of 3.27 (BB1) and 4.31 (BB2) cm3; Table 2 prints 4.55 and 4.16. This item carries the table values; the text passage is frozen as a conflict record in the TEXT item's snapshot and contributes no data rows anywhere.
- **Inferior colliculi BB2:** text (p. 11) prints 8.34 cm3, the table 8.33; the table's own Left + Right (3.94 + 4.39) sums to 8.33. Table value kept.
- **Brain mass includes the meninges** ("fresh total brain masses … including the surrounding meninges", p. 4) — recorded in the definitions and the row note, not adjusted.
- **Brain volume** is the MRI estimate (text rounds it to 4,990 / 4,835 cm3); the table's two-decimal values are carried.

## Omissions

- Table 1 (cerebellar nomenclature) is a terminology crosswalk with no measurements — not an item.
- The supplementary Table S1 (the cross-species regression compilation behind Fig. 5) is not part of this item; the paper's data are not publicly available (Data Availability Statement), and S1 re-reports other studies' data.

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1159%2F000552752_TABLE2.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `AvelinodeSouza_etal_2026_TABLE2` → Item encoded `10.1159%2F000552752_TABLE2`).
