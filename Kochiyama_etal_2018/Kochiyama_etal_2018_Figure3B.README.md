# Kochiyama_etal_2018_Figure3B

Source: Kochiyama et al. (2018), PDF p. 4, Figure 3b. The active snapshot holds approximate absolute left/right cerebellar bar means in cc for anterior (Ce A) and posterior (Ce P) regions, NT/EH/MH in printed order. The source displays means ± SD; upper whisker endpoints were added in the follow-up below. The item reader `Kochiyama_etal_2018_Figure3B.R` writes the 12-row item CSV and DOI-coded public TSV.

## Source correction, 2026-11-28

The assistant re-read the bar tops on an enlarged PDF crop, using the printed axis ticks (Ce A: 5.2–6.8 cc in 0.4 increments; Ce P: 40–65 cc in 5 increments). The prior snapshot overstated several EH/MH posterior bars and understated the NT right anterior bar. Eleven of 12 values changed; Ce P NT left remained 55.0 cc. The corrected source readings, in NT/EH/MH × left/right order, are Ce A `6.3/6.1, 6.3/6.3, 6.3/6.3` cc and Ce P `55.0/51.5, 55.5/57.0, 57.0/56.5` cc. The readings are approximate to roughly 0.1 cc anterior and 0.5 cc posterior; the source has no printed bar values. SD whiskers were absent at this correction stage.

Ran `Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3B.R` and `Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3B_replot.R` from the repository root. The rebuilt item CSV and public TSV carry the 11 corrected means. The separate replot reads the item CSV, saves `Kochiyama_etal_2018_Figure3B_replot.png`, and was inspected against PDF p. 4; group, side and bar-height pattern now agree. Source significance brackets, SD whiskers and gray/black texture details were omitted at this stage. The inactive composite `Figure3_snapshot.csv` was left as historical input and is not read by this item. Independent human visual signoff is pending.

## Vector-source SD and internal check (2026-11-28; assistant check)

The original PDF's vector paths give 12 upper whisker caps. The active snapshot
now carries `Left_upper_1SD_cc` and `Right_upper_1SD_cc`; the item CSV carries
`Upper_1SD_cc` per side. Values are upper cap coordinates, rounded to 0.1 cc,
not invented lower endpoints. All 12 source-vector bar means agree with the
corrected snapshot within 0.25 cc. The source vector readings are in
`reference_tables/Kochiyama_etal_2018_Figure3_vector_barcheck.csv`.

Ran from the repository root:

```sh
Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3B.R
Rscript --vanilla Kochiyama_etal_2018/Kochiyama_etal_2018_Figure3B_replot.R
python3 Kochiyama_etal_2018/Kochiyama_etal_2018_internal_check.py
```

The regenerated item CSV and public TSV carry the upper caps; the replot was
inspected against the source panels, scales, group/side order and whiskers.
Summing left and right within each group and dividing by the panel's MH sum
gives NT/EH ratios of 0.9841/1.0000 for Ce A and 0.9383/0.9912 for Ce P.
Those differ from Figure 3A's corresponding relative bars by at most 0.0059.
The caption's MH absolute Ce A mean is not an equality target for this
size-adjusted hemispheric panel. Source significance brackets remain omitted;
human visual signoff remains pending.
