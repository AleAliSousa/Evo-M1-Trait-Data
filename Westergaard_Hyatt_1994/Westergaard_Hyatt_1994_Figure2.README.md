# Westergaard & Hyatt 1994 — Figure 2

Westergaard and Hyatt (1994), *Human Evolution* 9:273–279, doi:10.1007/BF02435514. The local source PDF is `Westergaard-1994-The responses of bonobos (Pan.pdf`; Figure 2 is on printed p.276/PDF p.4. Figure 2 plots the **mirror-on minus mirror-off relative-duration score** for six behaviors in nine bonobos, in percentage points. These are behavior contrasts, not mark-test outcomes.

The visible bar ends were read from a 170-dpi source-page render. `Westergaard_Hyatt_1994_Figure2_snapshot.csv` records source order, behavior labels, pixel positions, axis anchors, and significance stars. `Rscript --vanilla Westergaard_Hyatt_1994/Westergaard_Hyatt_1994_Figure2.R` writes six ordered rows, five numeric contrasts, and a missing value for Touch Body: no bar height is discernible, so zero was not invented. Results text independently gives 4.6, 28.6, and -27.3 percentage-point differences for Contingent Action, Inactive Looking, and Inactive Not Looking; the approximate plot readings are 4.6, 28.7, and -27.3. No error bars are printed. Mouth and Face values are graph readings only.

Run `Rscript --vanilla Westergaard_Hyatt_1994/Westergaard_Hyatt_1994_Figure2_replot.R` to read the extracted CSV and save `Westergaard_Hyatt_1994_Figure2_replot.png`. The replot preserves six behaviors, source order, positive and negative axis values, units, and significance marks. Touch Body is labelled `NA`; printed fill patterns are simplified to gray. The replot was inspected against the source page on 2026-11-26. This is an AI extraction and check, not human visual signoff. Keep these values separate from the archived one-row text result and from mark-test traits.

## Additional assistant check

Cross-panel identity screen (2026-11-28): `python3 ____TODO/check_figure_internal_arithmetic.py` confirms all six behavior labels/order and n=9 match Figure 1. Frequency and duration effects are distinct outcomes, so their bar heights need not match. Human visual signoff remains pending.
