# Schlenska_1974_Table1

## Status — built and registered 2026-12-08

Frozen source, R reader, analysis CSV, definitions and proposed species key are present. Registered in `__ReadMe.xlsx` Sheet1 (row 1426); Item encoded `10.1159%2F000118718_Table1` — see the stem note under QA. Human visual check of snapshot: **Pending human RA** (transcribed by Buddy from the rendered page images of the publisher scan, 2026-12-08).

## Source → snapshot

Schlenska, G. (1974). Volumen- und Oberflächenmessungen an Gehirnen verschiedener Säugetiere im Vergleich zu einem errechneten Modell. Journal für Hirnforschung, 15(5–6), 401–408. ISSN 0021-8359. No DOI (pre-DOI journal).

Locus: **Table 1, p. 402**. Source PDF held in the private source repository: `Schlenska__1974/Schlenska-1974-Volumen-und oberflachenmessunge.pdf` (RapidILL scan supplied via the University of Bath library, lender Penn State University). The snapshot retains the printed layout: all 13 specimens with their right (r), left (l) and whole-brain (g) rows, the fixed prosencephalon weights, brain length/height, section direction, section counts, section thickness and evaluations per section, with decimal commas as printed. Reader: Buddy, 2026-12-08; hand transcription from the rendered page image; no OCR layer was used as numerical authority.

## Snapshot → data readable

Run `Schlenska_1974_Table1.R` in a clean R session. It reads `Schlenska_1974_Table1_snapshot.csv`, keeps the whole-brain (g) rows, and writes `Schlenska_1974_Table1.csv` (13 rows). It looks up Item encoded by exact Item name in a fresh Sheet1 read of the main registry or `__ReadMeAddON.xlsx` and writes the public TSV under `__Public/comparative-data/` only when registered.

Units: grams as printed (no conversion).

## What the table is

Table 1 lists the 13 adult cerebra Schlenska measured (material from W. Lange, Hamburg): one specimen each of rat, rabbit, a Callithrix (species not determined, "spez. ?"), a Dolichotis (species not determined), Saimiri sciureus, cat, fox, Cercopithecus aethiops, sheep, Macaca mulatta (printed "Macacca"), domestic pig, domestic cattle ("Bos dom. ?") and horse, with the weight of the formalin-fixed prosencephalon per hemisphere and in total.

## Provenance and limitations

Data role: **primary** — Schlenska's own weighings. Two cautions: (1) the weights are of formalin-fixed tissue (rat and rabbit brains were paraffin-embedded for sectioning, and their starred weights were recomputed from the known fresh weight after Bauchot 1967 and Leibnitz 1967, per the printed footnote) — do not pool with fresh brain-mass values; (2) two specimens are identified only to genus in print, so their rows stay genus-level in the proposed key. The hemisphere weights and the sectioning metadata stay in the frozen snapshot; the analysis CSV carries the whole-brain weights only.

## QA

In-reader table checks pass: 13 whole-brain rows, all weights positive, Hapale total 9.50 g and horse total 504.80 g as printed. Expected analysis rows: **13**.
