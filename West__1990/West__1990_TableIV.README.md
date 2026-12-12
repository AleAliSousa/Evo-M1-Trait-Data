# West__1990_TableIV

## Status — built 2026-12-08; registration pending

Frozen source, R reader, analysis CSV, definitions and proposed species key are present. Registry rows are supplied in `West__1990_registry_rows.csv` (this folder); the item is not yet in `__ReadMe.xlsx`, so the reader withholds the public TSV until registration and Item encoded recalculation (expected Item encoded `10.1016%2FS0079-6123(08)61238-8_TableIV`). Human visual check of snapshot: **Pending human RA** (transcribed by Buddy from the rendered page image, 2026-12-08).

## Source → snapshot

West, M. J. (1990). Stereological studies of the hippocampus: A comparison of the hippocampal subdivisions of diverse species including hedgehogs, laboratory rodents, wild mice and men. In J. Storm-Mathisen, J. Zimmer, & O. P. Ottersen (Eds.), *Progress in Brain Research* (Vol. 83, pp. 13–36). Elsevier. https://doi.org/10.1016/S0079-6123(08)61238-8

Locus: **Table IV, printed p. 28**. Source PDF held in the private source repository: `West__1990/West-1990-Stereological studie.pdf` (Elsevier publisher PDF). The snapshot retains the printed layout: the five subdivision blocks (FD, Hilus, RI, RS, Subic.) in printed order, each with its N, V and T rows, the Humans and Wistar estimates in the printed scientific notation, the coefficient of variation beside each N and V estimate (T carries none in print), the printed Humans/Wistar ratio column, and the table note in full. Reader: Buddy, 2026-12-08; hand transcription from the rendered page image (300 dpi); no OCR layer was used as numerical authority.

## Snapshot → data readable

Run `West__1990_TableIV.R` in a clean R session. It reads `West__1990_TableIV_snapshot.csv`, parses the printed scientific notation, and writes `West__1990_TableIV.csv` (45 rows: 30 estimates + 15 printed ratios). It looks up Item encoded by Item name (underscores stripped) in a fresh Sheet1 read of the main registry or `__ReadMeAddON.xlsx` and writes the public TSV under `__Public/comparative-data/` only when registered.

Units: neuron numbers as counts; volumes in mm³; neuron territory T in µm³/neuron. Values are **unilateral** (table title) — one hippocampus.

## What the table is

For each of five hippocampal subdivisions (fascia dentata, hilus, regio inferior, regio superior, subiculum), the group mean number of neurons N, volume V, and neuron territory T (= V/N) in man and in the Wistar rat, with the ratio of the human to the rat value. The human estimates rest on 5 hippocampi (N and V in the same specimens; men 47–85 years, Giemsa-stained methacrylate material); the Wistar estimates on two separate groups of 5 specimens each (28-day males; chapter Table I, printed p. 18, and the Table IV note).

## Provenance and limitations

Data role: **secondary** throughout at row level. The human N and V estimates re-report West & Gundersen (1990) — verifiably so: the printed human FD neuron number, 1.54 × 10⁷, is the mean of the five individual granule-cell-layer counts in that item's Table 2 (19.5, 10.1, 18.6, 11.3, 17.7 × 10⁶; mean 15.44 × 10⁶). The Wistar N and V estimates re-report Slomianka et al. (1989) (not yet built as an item). T and the Humans/Wistar ratios are computed in this chapter from those re-reported estimates. Count each observation once, at its primary source.

Cross-table caution: twice the unilateral V printed here should equal the bilateral group means of the chapter's Table II. It does within 0.3% for nine of the ten checkable subdivision values, but the Wistar fascia dentata disagrees by 1.0% (2 × 7.88 = 15.76 here vs 15.6 in Table II). Both tables are kept as printed; the reader emits this as a warning, and the discrepancy is unresolved in print. (The chapter's Table V caption also misprints the source of its inputs as "Table III" where this table is meant; Table V was not built.)

## QA

In-reader table checks pass: 45 analysis rows; all values positive; T = V/N reproduces the printed T within printed rounding for all 10 group × subdivision combinations; the printed ratios reproduce from the printed estimates within rounding (15/15); the cross-table volume check passes 9/10 with the Wistar FD warning above. Expected analysis rows: **45**.
