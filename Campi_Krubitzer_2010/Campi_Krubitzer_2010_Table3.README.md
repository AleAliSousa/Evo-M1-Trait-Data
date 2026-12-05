# Campi_Krubitzer_2010_Table3

Campi, K. L., & Krubitzer, L. (2010). Comparative studies of diurnal and nocturnal rodents: Differences in lifestyle result in alterations in cortical field size and number. *Journal of Comparative Neurology*, 518(22), 4491–4512. https://doi.org/10.1002/cne.22466

**Item full original title:** TABLE 3. Cortical Area Percentages by Hemisphere and Case

## What this item is
Table 3 (printed p. 4498, PDF p. 8) gives the size of nine cortical fields in each flattened hemisphere, as a percentage of the dorsolateral cortex: areas 17, 18/18a, 19 (OT; squirrels only), TP, M1, S1, S2/PV, A1 + AAF (A1 + R in squirrels) and TA. There are four groups (Methods, p. 4493):
- 12 hemispheres of 6 laboratory Norway rats (Long Evans; *Rattus norvegicus*);
- 12 hemispheres of 6 wild-caught Norway rats (*Rattus norvegicus*);
- 9 hemispheres of 5 California ground squirrels (*Spermophilus beecheyi*);
- 8 hemispheres of 4 Eastern gray squirrels (*Sciurus carolinensis*).

Each block ends with the printed group Mean and SEM over hemispheres. Borders were drawn on Gallyas myelin (and CO) series of flattened cortex cut tangentially at 40 µm, combined into one reconstruction per hemisphere and measured in Adobe Illustrator. The dorsolateral surface excludes the pyriform cortex, olfactory bulb and medial wall.

The analysis table is long, with one row per printed cell (379 rows; `row_type` tells them apart):
- 345 hemisphere × area rows (`data`), 14 of which print N/A;
- 34 group Means, each with its SEM (`group_mean`).

Rats have no area 19 values (it is not identified in rats), so those blank cells have no rows.

**This is percent of dorsolateral cortex, not absolute area. Keep it as its own measure** (candidate note). The paper does not print the dorsolateral cortex area, so the values cannot be converted to mm².

## Files
| File | Role |
|---|---|
| `Campi_Krubitzer_2010_Table3_snapshot.csv` | Frozen transcription in the printed layout: header row, group heading rows, "Mean %"/"Mean" and SEM rows, en dashes in case numbers, N/A and blank cells as printed |
| `Campi_Krubitzer_2010_Table3.R` | Reader: snapshot → analysis CSV and public TSV `10.1002%2Fcne.22466_Table3.tsv`; in-table checks in `table_checks` (not written to a file) |
| `reference_tables/Campi_Krubitzer_2010_Table3_definitions.csv` | Column definitions |
| `internal_checks/Campi_Krubitzer_2010_Table3_internal_check.R` | Cross-item check: Table 3 against the Methods, Table 4 and the Results text |
| `internal_checks/Campi_Krubitzer_2010_Table3_internal_check.csv` | Cross-item check results, one row per check |

## Table checks
**In the reader** (`table_checks`, not written to a file; Python parity, 4 Dec 2026; R run 2026-12-05): 68 of 68 pass.
- All 34 printed group Means equal the mean of the block's hemisphere values within 0.01. The largest difference is 0.006 (lab-rat A1 + AAF).
- All 34 printed SEMs equal SD/√n of the same values within 0.005 plus rounding. The largest difference is 0.005.

**Cross-item check in `internal_checks/Campi_Krubitzer_2010_Table3_internal_check.R`** (writes `Campi_Krubitzer_2010_Table3_internal_check.csv`): Table 3 against the Methods (hemispheres and animals per group, p. 4493), Table 4 (df and F, p. 4499) and the Results text (pp. 4500–4507); 104 of 115 pass. R run 2026-12-05 (outputs byte-identical to the Python mirror).

**Sample sizes and Table 4 df: 21 of 21 pass.**
- The hemisphere rows (12, 12, 9, 8) and distinct case numbers (6, 6, 5, 4) match the Methods.
- For all 13 ANOVAs in Table 4, the number of hemispheres with every area of the measure matches the printed df. For example, OT has 5 + 4 = 9 hemispheres for df (1,7), and the four visual areas together have 12 + 12 + 5 + 4 = 33 for df (3,29).

**Table 4 F values: 12 of 13 pass.** F was recomputed from the hemisphere values (one-way ANOVA over hemispheres, as in the paper).
- Twelve match the printed F within 0.25%, which is the effect of the values being rounded to 0.01.
- **Auditory Cortex (A1 + AAF + TA): 18.90 recomputed vs 18.079 printed (4.5%).**

**Results text: 71 of 81 pass.** The means and SEMs quoted for areas 17, 18, TP, OT, M1 and A1 + AAF equal the printed Means and SEMs, except wild-rat TP. The sums of areas were compared with per-hemisphere sums. The S1 ordering stated in the text (lab rat > wild rat > ground squirrel > tree squirrel) holds. The 10 mismatches:
- **Wild-rat TP (1 mismatch).** The text gives 1.8% ± 0.10%; Table 3 gives 1.65 ± 0.10. The 1.8 is the wild-rat area 18 mean (1.84). This is flagged on the group_mean row.
- **Areas 17 + 18, SEMs (4 mismatches).** The means match (10.2, 9.7, 16.3, 18.9). The printed SEMs (0.45, 0.38, 0.88, 0.99) are not those of the per-hemisphere sums (0.40, 0.31, 0.81, 0.71). The two rat SEMs equal those of the four-area visual sums (0.45, 0.38).
- **Lab-rat auditory cortex, A1 + AAF + TA (2 mismatches).**
  - The text gives 7.2% ± 0.72%; the 11 complete hemispheres give 8.03 ± 0.29.
  - Counting the N/A of 08–27 LM as 0 gives 7.36 ± 0.72: the SEM then matches, the mean does not.
  - The Table 4 auditory F is also off. Wild rats and both squirrel groups match.
- **Sensory/motor aggregate, SEMs (3 mismatches).**
  - The text says the aggregate covers 17, 18, 19, TP, S1, S2/PV, M1, 3a, A1 + AAF (R) and TA.
  - The printed means (61.39, 58.32, 53.99, 50.72) are those of the complete-hemisphere sums of the 8 Table 3 areas **without** 19; 3a is not in Table 3.
  - The SEMs match only for wild rats (1.06). The others differ: lab rats 1.18 vs 0.75, ground squirrels 1.0 vs 1.31, gray squirrels 2.1 vs 1.15.

None of these mismatches involves a Table 3 value: the table passes every in-table check. They are reported, not corrected.

## Flags
- **06–134 LM, area 19 (OT), printed 0.00.** This is read as not measured: `value` is NA, `value_as_printed` keeps "0.00", and the R script makes a flagged correction. Three things show the authors left it out:
  - the printed ground-squirrel mean of 4.81 and SEM of 0.44 are those of the other five hemispheres (with the 0.00 they would be 4.005 and 0.880);
  - the Table 4 df (1,7) count 5 + 4 squirrel hemispheres;
  - the visual-cortex df (3,29) do the same.

  Owner to confirm.
- **Wild-rat TP mean 1.65.** Kept as printed; flagged because the Results quote 1.8%.

## Notes
- **Source and snapshot.**
  - The source is the Wiley journal PDF (`Campi-2010-Comparative studies.pdf`, the owner's copy). It was dropped at the repo root on 4 Dec 2026 and will be moved into this folder.
  - The snapshot was taken from the text layer of PDF p. 8, with each cell placed by its printed column. The rendered page was then re-read by OCR: all 49 value rows are identical.
  - The open PMC copy (PMC3432265) was not compared.
- **Layout as printed.**
  - The first block's mean row reads "Mean %"; the others read "Mean".
  - The last heading is singular ("Eastern Gray Squirrel").
  - Case numbers carry en dashes; `case_id` repeats them with an ASCII hyphen.
  - In the "Hemi" codes LM and RM, L and R are left and right. The trailing M is not defined in the paper.
- **Areas.**
  - "A1 + AAF" is A1 + R in squirrels (Methods; Fig. 7C is labelled "A1+AAF(A1+R)"), hence the code `A1+AAF(R)`.
  - "18/18a" is the strip lateral to area 17 (area 18a in rats).
  - S2 and PV are combined because their border was not always visible in rats.
  - Area 3a (squirrels) was delineated but not measured.
  - Area 19 is the whole of OT (rostral and caudal parts), in squirrels only.
- **Unit of analysis.** The paper's means, SEMs and ANOVAs treat hemispheres as the unit, and left and right did not differ. The two hemispheres of one animal are not independent; `n_animals` gives the number of animals.
- **Laboratory and wild-caught Norway rats are one species.** The `population` column keeps them apart. Do not pool them without a decision: they differ in S1 and A1 + AAF (Table 4).
- **Squirrel area 17 may be underestimated.** The medial wall was not reflected (Methods).
- **Figure 7** plots these group means (not built).
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
