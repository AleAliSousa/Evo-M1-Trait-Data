# Schlenska_1974_Table2

## Status — built and registered 2026-12-08

Frozen source, R reader, analysis CSV, definitions and proposed species key are present. Registered in `__ReadMe.xlsx` Sheet1 (row 1427); Item encoded `10.1159%2F000118718_Table2` — see the stem note under QA. Human visual check of snapshot: **Pending human RA** (transcribed by Buddy from the rendered page images of the publisher scan, 2026-12-08).

## Source → snapshot

Schlenska, G. (1974). Volumen- und Oberflächenmessungen an Gehirnen verschiedener Säugetiere im Vergleich zu einem errechneten Modell. Journal für Hirnforschung, 15(5–6), 401–408. ISSN 0021-8359. No DOI (pre-DOI journal).

Locus: **Table 2, p. 404** (landscape table). Source PDF held in the private source repository: `Schlenska__1974/Schlenska-1974-Volumen-und oberflachenmessunge.pdf`. The snapshot retains the printed layout: all 13 animals with right (r), left (l) and whole-brain (g) rows; total and visible cortical surface (cm², each ± 3σM), cortex and Album volumes (cm³, each ± 3σM) with their percentages, Rest %, Faltungsindex and mean cortex thickness (cm), with decimal commas as printed. Reader: Buddy, 2026-12-08; hand transcription from the rendered page image (the page was rotated and read in two halves at 300 dpi); no OCR layer was used as numerical authority.

## Snapshot → data readable

Run `Schlenska_1974_Table2.R` in a clean R session. It reads `Schlenska_1974_Table2_snapshot.csv`, keeps the whole-brain (g) rows, converts units, and writes `Schlenska_1974_Table2.csv` (13 rows). It writes the public TSV under `__Public/comparative-data/` only when the item is registered (Item encoded lookup in the main registry or `__ReadMeAddON.xlsx`).

Units: surfaces cm² → mm² (×100); volumes cm³ → mm³ (×1000); cortex thickness cm → mm (×10); percentages, Rest % and the folding index as printed. The printed ± 3σM measurement errors are carried in companion columns (converted with their values); the errors on the percentage columns are not carried.

## What the table is

Schlenska's own stereological measurements on the 13 cerebra listed in his Table 1: cortical surface by the Henning (1956) intersection method, cortex and Album (cerebral white matter) volumes by point counting (Haug 1955; Weibel & Elias 1967). The Faltungsindex is his ratio of total to visible cortical surface; the Cortexdicke is a derived mean (cortex volume / total surface), not a direct measurement.

## Provenance and limitations

Data role: **primary** throughout. Gaps as printed: the rat (specimen 1) has surfaces and a folding index only — no volumes, percentages or thickness; the squirrel monkey (specimen 5) has surfaces and a folding index only. The Faltungsindex is a 3-D surface-area ratio: it is **not** the Zilles gyrification index (2-D contour ratio) and not the Mota & Herculano-Houzel folding index, and must not be pooled with either. Hemisphere (r/l) values stay in the frozen snapshot; the analysis CSV carries the whole-brain values only.

## QA

In-reader table checks pass: 13 whole-brain rows; horse cortex volume 281,660 mm³; rat folding index 1.28; printed percentages (cortex + Album + Rest) sum to 100 within 0.15 on every row that prints them; the printed folding index equals total/visible surface within 0.02 on 12 of 13 rows. **Printed inconsistency kept as printed:** for the rhesus monkey (specimen 10) the printed Faltungsindex is 1.63, but the printed surfaces give 250.41 / 147.13 = 1.70; the hemisphere rows give 1.65 (r) and 1.74 (l), so no reading reconciles the three — one of the printed figures is wrong in the original and all are carried verbatim. Expected analysis rows: **13**.

## Registration stem note (2026-12-08)

Schlenska (1974) has no DOI of its own (Journal für Hirnforschung, pre-DOI). The registry derives the Item encoded stem from the citation's DOI, so the two Schlenska rows carry the DOI of Hofman (1985), 10.1159/000118718, in the "DOI if different from article or doi Alt" cell — Hofman (1985) Table I is the compilation through which these values previously entered the literature, and its key 9 is Schlenska (1974). The stems `10.1159%2F000118718_Table1` / `_Table2` do not collide with Hofman's own stem (`10.1159%2F000118718_TableI`, roman numeral). If the owner prefers a different stem convention for DOI-less papers, these two rows are the ones to change.

## Cross-check against Hofman (1985)

A value-by-value comparison against Hofman (1985) Table I (which cites Schlenska 1974 as its key 9) is kept in the restricted repo (`restricted_checks/_cross_table/Schlenska_1974_vs_Hofman_1985/`). Result: for the three ungulates (pig, cattle, horse) Hofman's values reproduce Schlenska's Table 2 exactly (his rounding to whole numbers aside) — those rows were already in the database via Hofman, as secondary copies. For the other nine species Hofman's rows do NOT match Schlenska's printed values (his per-species values differ, in the primate block grossly), so Schlenska's own values for those species are new to the database even where a Hofman row exists.
