# AvelinodeSouza_etal_2024_TABLE1

**Citation:** Avelino-de-Souza, K., Mynssen, H., Chaim, K., Parks, A. N., Ikeda, J. M. P., Cunha, H. A., Mota, B., & Patzke, N. (2024). Anatomical and volumetric description of the Guiana dolphin (Sotalia guianensis) brain from an ultra-high-field magnetic resonance imaging. *Brain Structure and Function*, 229, 1889–1911. https://doi.org/10.1007/s00429-024-02789-1

**Species:** *Sotalia guianensis* (Guiana dolphin) — ONE specimen, an adult female, 174 cm long, 45.5 kg, stranded at Baía de Sepetiba, Rio de Janeiro, Brazil; brain collected under SISBIO permit No 50104 / ABIO No 755/2016 and immersion-fixed in 4% paraformaldehyde.

**Main trait:** brain structure size — whole-brain dimensions, MRI total volume and volume-derived mass, cortical gray- and white-matter volumes, and MRI volumes of hippocampus, amygdala, thalamus, cerebellum, ventricular system, brainstem and superior/inferior colliculi (with fractions of total brain volume and left/right splits), plus the corpus callosum midsagittal (cross-sectional) area.

**Why this item exists:** this paper is reference [44] in Avelino-de-Souza et al. 2026 — the heaviest single feeder of that paper's Fig. 5. Its *Sotalia* points supply panel a (GI, in the TEXT item), panel b (corpus callosum area, this item), panel c (hippocampal volume, this item), panel d (amygdala volume, this item) and panel f (cerebellum volume, this item).

## Source

Journal PDF (publisher's version; the file the owner added to the repo as `Avelino-de-Souz-2024-Anatomical and volumetric.pdf`, kept under the same name (held in the private source repository: `AvelinodeSouza_etal_2024/Avelino-de-Souz-2024-Anatomical and volumetric.pdf`)). Table 1 is on journal p. 1895 (PDF page 7). MRI: 7T ultra-high-field scanner, ex-situ fixed brain; structures delineated manually in OsiriX MD; cortical surfaces by the geometric approximation of Ribeiro et al. (2013).

## Snapshot

Hand transcription (snapshot HOWTO method 5): the printed table typed verbatim, in printed layout, into the snapshot script and frozen as the snapshot CSV with a freeze-guard. The ROI group labels are printed once per group (spanning their rows) and are typed on each group's first row. Transcribed from the rendered page image at 200 dpi by an AI assistant (Buddy) on 2026-12-07; every one of the 34 rows cross-checked against the PDF text layer, which agreed throughout. Human visual check of snapshot: **Pending human RA**.

- `AvelinodeSouza_etal_2024_TABLE1_snapshot.R` — transcription script (writes only the snapshot)
- `AvelinodeSouza_etal_2024_TABLE1.R` — item reader (reads the snapshot only; holds no table values)
- `AvelinodeSouza_etal_2024_TABLE1_snapshot.csv` — frozen snapshot (34 printed data rows)

## Data readable

- `AvelinodeSouza_etal_2024_TABLE1.csv` <-- USE THIS (long format: one row per measure of the single specimen, 34 rows; values in the printed units — cm, g, cm3, cm2, %)

## Table checks (§7a)

The reader recomputes, in memory, every relation the table itself supplies: each "Fraction of total brain volume" row from the printed volumes (8 checks), each Left + Right against its printed total (5 checks), and the Mass row against the table footnote's conversion (total volume × 1.036 g/cm³). **Result: 12 pass, 2 mismatch — kept as printed:**

- **Superior colliculi:** Left + Right = 0.276 + 0.263 = **0.539 cm³** against the printed total of **0.512 cm³**. The running text (Brainstem section) repeats both the total and the two sides, so the inconsistency is the paper's own, not a transcription slip.
- **Inferior colliculi:** Left + Right = 1.352 + 1.211 = **2.563 cm³** against the printed total of **2.68 cm³**. Same situation: the text repeats both figures.
- Everything else reconciles, including the thalamus sides (7.27 + 7.76 = 15.03 against a printed total of 15.04 — rounding) and the inferior-colliculi fraction (recomputed 0.41% against the printed 0.40% — within the rounding tolerance).

## Kept as printed (not corrected)

- **The table's "Mass" (682.78 g) is a derived mass, not a weighing.** The table footnote states it is the MRI total volume × 1.036 g/cm³ (Stephan et al. 1981). The actual fresh brain mass, including meninges, is **716.4 g**, printed only in the running text and carried in the TEXT item. Do not pool the two as the same measurement.
- **Brainstem, text vs table:** the running text (journal p. 1901) prints the brainstem volume as 25.01 cm³; Table 1 prints 25.02. This item carries the table value; the text passage is frozen as a conflict record in the TEXT item's snapshot and contributes no data rows anywhere.
- **Brain volume** is the MRI estimate; the text prints it at higher precision (659.052 cm³) — the table's 659.05 cm³ is carried here.
- The cerebellum text passage loosely calls the 17.27% share a fraction "of its total brain mass"; it is the volume fraction printed in the table.

## Omissions

- Table 1 is the paper's only data table. The abbreviation list (pp. 1889–1890) is nomenclature, not data.
- Fig. 7 plots this specimen against OTHER studies' data (Tarpley & Ridgway 1994; Manger et al. 2010, 2012; Patzke et al. 2015; Stephan et al. 1981; Baron et al. 1996; Marino et al. 2000; Maseko et al. 2012; Schwerdtfeger et al. 1984; Pirlot & Nelson 1978; Reep et al. 2007; Montie et al. 2008; McFarland 1969) — a cross-species compilation presented as a figure, not built here (compilation rule); those data belong to their own source papers' items.
- The supplementary material is unlabelled MRI images (no data table) — not an item.
- The corpus callosum area/brain mass ratios (Tarpley & Ridgway and Manger equations, Methods) are computed by the paper for its Fig. 7 regressions but no numeric ratio value for this specimen is printed — nothing to emit.

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1007%2Fs00429-024-02789-1_TABLE1.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `AvelinodeSouza_etal_2024_TABLE1` → Item encoded `10.1007%2Fs00429-024-02789-1_TABLE1`).
