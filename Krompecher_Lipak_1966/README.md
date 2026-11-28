# Krompecher_Lipak_1966

Build target: Table 2 spinal-cord weight, with body weight, brain weight, and the published brain/spinal-cord quotient retained for context. Names and values are preserved as printed. Rows credited to Ziehen or Latimer are marked secondary; Krompecher rows are marked primary. The quotient is a source-derived value and is not silently replaced by recalculation.

## Layout audit, 2026-11-28

The former eight-column snapshot had appended `source_location` and `data_role`
to the printed data. The snapshot now has the six printed columns, caption,
header and unit rows, both two-row rabbit entries, and the closing key. The
R reader adds the provenance and data-role columns, fills the empty rabbit
name cells, and parses the printed number formatting. Run
`Rscript Krompecher_Lipak_1966/Krompecher_Lipak_1966_Table2.R` from the
repository root.

The source image on PDF p. 5 also makes several earlier OCR/row-association
errors clear. The second white-rat body weight is **211 g** (formerly 21);
the 1,734.9 g Latimer row belongs to Rabbit Race X, the 1,340 g row is a
Krompecher hen, and the 2,498.2 g Latimer row belongs to Rabbit Race III.
The corrected analysis CSV has 39 source rows. The paper itself prints
`0.3` g brain weight with `4.2` g spinal-cord weight and a quotient of `2.2`
for the second Rabbit Race X row. This internal inconsistency is retained
as printed pending independent source review.
