# Povinelli_etal_1993_Table5

Source: https://doi.org/10.1037/0735-7036.107.4.347 — Table 5, printed p.362.

Table5

Frozen source: `Povinelli_etal_1993_Table5_snapshot.csv`. The reader preserves printed labels and raw numeric strings, parses numbers without treating blanks as zero, and writes 30 analysis rows plus the public TSV.

30 subject rows. Section headings transcribed into columns; displayed group means are summaries of these subjects, not extra subjects. T=touch, R=rub. Prior SR group is not the outcome of this mark test. Image checked to correct the text-layer artifacts in Kirk, Baccus and Wendy.

Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript Povinelli_etal_1993/Povinelli_etal_1993_Table5.R`.

Layout audit (2026-11-28): compared Table 5 on printed p. 362 of the original PDF in the restricted source library. An initial comparison used `pdftotext -layout`; a subsequent rendered-page inspection confirmed the grid and prompted positioning the centered section headings in the middle columns. The snapshot retains the caption, printed column tiers, positive/negative/ambiguous self-recognition sections, Passed/Not passed rows, four displayed `M` summary rows, and the note. The R reader derives the two grouping fields from those rows and selects the 30 subjects. Subject values match the previous output; only `source_row` changed to point into the restored grid. The source PDF stays in the restricted library. This assistant check is separate from human visual signoff.


Build: frozen source → analysis CSV → registry-coded public TSV. Numeric source cells, intervals, censoring, missingness and printed species labels are retained.

Source inspection: assistant checked; no human visual sign-off claimed.

Rebuild: `Rscript Povinelli_etal_1993/Povinelli_etal_1993_Table5.R`.
