# Source review of the 11 items registered on 2 December 2026

## The 11 newly registered items

The eleven additions to Sheet1 of `__ReadMe.xlsx` contribute 108 analysis rows. Seven tables supply 88 rows. Four prose extractions supply 20. A comparison with the intake exports confirmed the same 103 numerical values, units and reported uncertainty values in source order. Fisher contributes the other five rows, all qualitative. The revisions identify the cells or passages behind each row and clarify how to interpret measurements from the same animal, cohort or study.

### Printed tables

Each frozen CSV now includes the complete source table, with the printed headings, grouped columns, units, row order, meaningful blanks and notes. The reader selects the registered measurements from that grid. Each item README links the snapshot and reader and gives the original page, rebuild command and scope.

| Paper and printed page | Analysis rows | What the source check established |
| --- | ---: | --- |
| [Perry and Cowey 1985, Table 1](../Perry_Cowey_1985/Perry_Cowey_1985_Table1.README.md), p. 1801 | 29 | Ten retinal entries give density and shrinkage. The repeated label `Mf AR` occurs twice in print with different values. Three species means reproduce at printed precision. Each species has two mean-spacing estimates, one for square packing and one for hexagonal packing. |
| [Lambertsen et al. 1953, Table 1](../Lambertsen_etal_1953/Lambertsen_etal_1953_Table1Oxygen.README.md), p. 476 | 9 | The source grid contains 27 measurement rows. The oxygen-consumption row gives two means and their difference for each group of 8, 8 and 7 men. The same men were measured in both periods within each group. All three differences reproduce. |
| [Sokoloff 1959, Table 1](../Sokoloff__1959/Sokoloff__1959_Table1CBF.README.md), p. 8 | 14 | The review table covers 26 exposure or clinical rows. All seven control/experimental blood-flow pairs from the young-normal rows match the cited primary papers. The hyperventilation pair covers seven men across twelve runs. Two oxygen-exposure groups also appear in the Lambertsen item, which measures oxygen consumption. |
| [Norberg and Siesjö 1974, Table III](../Norberg_Siesjö_1974/Norberg_Siesjö_1974_TableIII.README.md), p. 159 | 9 | Three outcomes per group share the same animals. The three Wistar means and SEMs match the earlier Eklöf et al. cohort. The remaining six means belong to the 1974 study. The starved group's printed oxygen-content difference is 7.13. |
| [Watanabe et al. 1970, Table 4](../Watanabe_etal_1970/Watanabe_etal_1970_Table4Oxygen.README.md), p. 1575 | 5 | The post-reduction oxygen-consumption mean carries **‡** (P < 0.1). **†** appears on the standard-perfusion header. The first two means and SDs describe the same four cat brains before and after flow reduction. The three standard-perfusion groups contain 3, 3 and 6 cats. |
| [Altenburg et al. 1969, Tables 1 and 2](../Altenburg_etal_1969/Altenburg_etal_1969_Table2CMRO2.README.md), p. 444 | 9 | Table 2 gives repeated cerebral oxygen-consumption means and SEs. Table 1 supplies the thiopental schedule and five dogs per group. The frozen tables preserve the paired and unpaired comparison symbols and the two blank sagittal-sinus oxygen cells one minute after injection. |
| [Michenfelder and Theye 1968, Table 1](../Michenfelder_Theye_1968/Michenfelder_Theye_1968_Table1CMRO2.README.md), p. 1108 | 13 | Ten dog-level values reproduce the temperature-corrected 37 °C mean of 4.48, SD of 0.50 and SE of 0.16. Table 3 on p. 1110 gives an observed normothermic mean of 4.56 for the same dogs. The analysis identifies which rows are individual dogs and which summarize them. |

### Text observations

Eleven frozen records link to 27 keyed passages across these four papers. The passage keys preserve the authors’ wording, qualifiers and page locations when Methods, Results or a caption support different parts of an observation.

| Paper and location | Analysis rows | What the source check established |
| --- | ---: | --- |
| [Wong-Riley and Carroll 1984, pp. 262–263](../WongRiley_Carroll_1984/WongRiley_Carroll_1984_PuffDimensions.README.md) | 2 | The prose gives one approximate pair, 262 × 377 µm, for normal macaque striate-cortex puffs. The two components share a source ID. The Figure 3a caption identifies layers II–III. The authors leave axis names, a puff count and species-specific values unspecified. |
| [Douglas et al. 2005, p. 680](../Douglas_etal_2005/Douglas_etal_2005_OptomotorAcuity.README.md) | 2 | The Results give optomotor acuities of 0.39 and 0.54 cycles/degree for six mice and six rats, respectively. Both carry a printed ±0.0013. The passage does not specify the error statistic. The caption assigns SEM specifically to panel A. |
| [Fisher et al. 1969, pp. 347–348 and 358](../Fisher_etal_1969/Fisher_etal_1969_CSTDistribution.README.md) | 5 | The rows preserve the authors’ statements about projection origins, extent and predominant distributions. The lamina IX finding records non-detection after cortical removals. The nine selected animals and lesion subgroup counts describe the series. The paper gives no per-finding denominator. |
| [Kavanagh and Kelly 1987, pp. 1748, 1754–1757 and 1762](../Kavanagh_Kelly_1987/Kavanagh_Kelly_1987_MidlineThresholds.README.md) | 11 | Four test/retest thresholds belong to two ferrets. Five preoperative thresholds belong to five identified ferrets. The group means of 10.3° and 20.7° describe a separate group of three ferrets measured before and after surgery. The prose supplies every threshold. |

### Rebuild and export checks

All eleven items were rebuilt in a temporary copy using the live workbook, the frozen inputs and each paper's reader, starting with empty output locations. The repository dataset builder produced all 22 local CSVs and public TSVs byte-for-byte as delivered. Rerunning each standalone reader reproduced the same files. The two source manifests now include all eleven items with their current export dimensions. The full export check covered all 1,308 registered tabular pairs with zero mismatches. The text check passed for 147 live items and 2,287 claims. [Printed-table inventory](table_snapshot_layout_inventory.csv) · [Text review ledger](text_snapshot_audit_ledger.csv)

## Figure checks against the current registry

Figure discovery and validation read the updated workbook directly. None of the eleven additions takes a measurement from graphical coordinates. Figure captions supply supporting context for some of the text extractions.

All 127 registered figure-related local/public pairs passed. Of these, 126 match cell text literally and the Aschoff pair uses different missing-value notation. All 64 common analytical figure tables matched their public TSVs literally. The run checked 128 matrices and produced 2,075 geometry diagnostics from 86 inputs. Of 125 source-review entries, 106 are complete at extracted precision, six retain documented source limitations, and 13 are excluded. Human visual signoff remains pending. The figure report records the commands, the limits of the six partial extractions and the historical comparison. [Current-registry figure verification](figure_pre_intake_verification_2026-12-02.md) · [Outstanding source limitations](remaining_source_checks_2026-12-02.md)
