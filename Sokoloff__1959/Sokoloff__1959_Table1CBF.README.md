# Sokoloff__1959_Table1CBF

Sokoloff, L. (1959). THE ACTION OF DRUGS ON THE CEREBRAL CIRCULATION. Pharmacological Reviews, 11, 1–85. https://doi.org/10.1016/s0031-6997(25)07388-0

## Source and observations

Table 1 on p. 8 is a review of gas-exposure studies in people. The frozen grid preserves all 26 clinical/exposure rows, five sets of control and experimental columns, study references, blank cells, caption and footnotes. A multirow experimental condition is written where the source prints it. Its blank continuation cells are filled only when constructing an analytical row. The 14 observations comprise the C and E **cerebral blood flow** means for the seven rows labelled “Young normals”, in mL blood per 100 g per minute. The review prints no variability or sample size. Each experimental CBF cell has an asterisk for p < 0.05. The primary papers describe how their comparisons were tested.

All seven pairs were matched to the primary tables. The [comparison key](reference_tables/Sokoloff__1959_Table1CBF_primary_comparisons.csv) supplies the source locator, original means, participant count and counting basis to the reader. The reader checks all 14 values. These are secondary reports of the original cohorts. Repeated periods and reused participants must be accounted for when combining results.

| Reference in review | Experiment and original evidence |
|---|---|
| 203 | Kety and Schmidt (1948), Table II, p. 486. Pooled 5% or 7% CO₂ increased CBF from 53 to 93 (six and two men respectively). High O₂ decreased CBF from 52 to 45 (six men). At 10% O₂ the means were 54 and 73 (seven men). Subject initials recur across exposures. [Primary table](https://www.jci.org/articles/view/101995/scanned-page/486) |
| 203, hyperventilation | The same table gives 52 and 34 for pooled active/passive hyperventilation. On p. 484 the authors explain the revised N₂O brain-to-blood partition coefficient of 1.0, previously 1.3. The 1946 experiment used seven young men, seven active and five passive runs, each with its own control. Its original, pre-correction means were 70/47 and 66/41. [Original Table III, p. 111](https://www.jci.org/articles/view/101680/scanned-page/111) |
| 290 | Novack et al. (1953), Table IA, p. 697. Twelve young normotensive, non-arteriosclerotic individuals contributed paired values of 53 and 74 with 5% CO₂. [Original table](https://www.jci.org/articles/view/102783/scanned-page/697) |
| 219 | Lambertsen et al. (1953), Table 1, p. 476, cerebral blood-flow row. Group III gave 57 and 43 at 3.5 atm (seven men). Group II gave 55 and 47 at 1 atm (eight men). In the primary table, the superscripts compare the changes with the normal variation under air in group I. The separately extracted oxygen-consumption rows use the same two groups. [Full original table in this repository](../Lambertsen_etal_1953/Lambertsen_etal_1953_Table1Oxygen_snapshot.csv) |

## Files and rebuild

The [snapshot](Sokoloff__1959_Table1CBF_snapshot.csv) is a transcription of the published table. Row and column numbers in the analysis are one-based positions in that grid, including the caption and headings. `source_record`, `source_column_number` and `as_printed` identify each source cell. A line break inside a quoted cell belongs to that CSV record. Empty continuation cells preserve the source headings’ span. The reader also checks the samples and means documented in the comparison key.

Run `Rscript "Sokoloff__1959/Sokoloff__1959_Table1CBF.R"` from the repository root. The [reader](Sokoloff__1959_Table1CBF.R) writes the [analysis CSV](Sokoloff__1959_Table1CBF.csv) and the [registered public TSV](../__Public/comparative-data/10.1016%252Fs0031-6997%2825%2907388-0_Table1CBF.tsv). The [measurement definitions](reference_tables/Sokoloff__1959_Table1CBF_definitions.csv) describe units and observation levels. The [reference key](reference_tables/Sokoloff__1959_Table1CBF_references.csv) identifies the original studies cited in the analyzed rows.

The source-library filename is `Sokoloff-1959-The Action of Drugs on the Cereb.pdf`. Its SHA-256 is `a3c411b08693680e358ae1e1c7e755a07083d2b00142c30f31d25533c393c801`. The transcription was checked against the rendered original page on 2 December 2026. Human visual signoff is pending.
