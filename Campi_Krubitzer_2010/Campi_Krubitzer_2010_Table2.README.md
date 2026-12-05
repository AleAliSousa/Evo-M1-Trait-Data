# Campi_Krubitzer_2010_Table2

Campi, K. L., & Krubitzer, L. (2010). Comparative studies of diurnal and nocturnal rodents: Differences in lifestyle result in alterations in cortical field size and number. *Journal of Comparative Neurology*, 518(22), 4491–4512. https://doi.org/10.1002/cne.22466

**Item full original title:** TABLE 2. Brain and Body Weight Information

## What this item is
Table 2 (printed p. 4495, PDF p. 5) gives the average and range (minimum–maximum) of brain weight and body weight, in grams, for the four groups of the study. No SD or SEM is printed. The groups are (Methods, p. 4493):
- 6 laboratory Norway rats (Long Evans; *Rattus norvegicus*), 3 of them male, 3–4 months old;
- 6 wild-caught Norway rats (*Rattus norvegicus*), 3 male;
- 5 California ground squirrels (*Spermophilus beecheyi*), 2 male;
- 4 Eastern gray squirrels (*Sciurus carolinensis*), 1 male.

The wild-caught animals were judged adult by weight and size. These are the animals whose hemispheres make up Table 3.

Brain weight is a **fixed** weight. Brains were weighed after transcardial perfusion (saline, then 4% paraformaldehyde) and extraction, blocked immediately caudal to the cerebellum at the foramen magnum.

The analysis table has 8 rows, one per group × measure.

## Files
| File | Role |
|---|---|
| `Campi_Krubitzer_2010_Table2_snapshot.csv` | Frozen transcription in the printed layout: two header rows, ranges with en dashes, the row label "Easter gray squirrel" (sic) as printed |
| `Campi_Krubitzer_2010_Table2.R` | Reader: snapshot → analysis CSV and public TSV `10.1002%2Fcne.22466_Table2.tsv` |
| `reference_tables/Campi_Krubitzer_2010_Table2_definitions.csv` | Column definitions |
| `internal_checks/Campi_Krubitzer_2010_Table2_internal_check.R` | Cross-item check: Table 2 against the Methods, Table 4 and the Results text |
| `internal_checks/Campi_Krubitzer_2010_Table2_internal_check.csv` | Cross-item check results, one row per check |

## Table checks
**In the reader** (`table_checks`): none. Table 2 prints no totals, and every check of it needs a value printed elsewhere in the paper (the Methods n per group, the Table 4 df or the Results text).

**Cross-item check in `internal_checks/Campi_Krubitzer_2010_Table2_internal_check.R`** (writes `Campi_Krubitzer_2010_Table2_internal_check.csv`): Table 2 against the Methods (animals per group, p. 4493), the Table 4 df (p. 4499) and the Results (p. 4496); 18 of 19 pass. R run 2026-12-05 (outputs byte-identical to the Python mirror).
- **Average, range and n (8 of 8 pass).** If the printed extremes are two of the n animals, the average must lie between (min + max + (n − 2)·min)/n and (min + max + (n − 2)·max)/n. Every printed average does. The Eastern gray squirrel body weight is close to its limit (635 g; possible 581–644 g): the two animals between the extremes must average 657.5 g.
- **Table 4 df (2 of 3 pass).** Brain-to-body (3,17) and hemispheres-to-brain (3,17) imply 21 animals, as in the Methods. **The EQ row prints (3,18), which implies 22 animals.** This is probably a Table 4 slip; Table 4 is not built.
- **Results text, p. 4496 (8 of 8 pass, cross-check).** The text gives the means ± SEM of per-animal values; Table 2 gives only group averages. The ratio of the averages was compared, allowing 2 SEMs, because a mean of ratios is not a ratio of means.

  | Group | Brain-to-body %: from averages | Text | EQ: from averages | Text |
  |---|---|---|---|---|
  | Laboratory rats | 0.49 | 0.6 ± 0.1 | 0.81 | 0.88 ± 0.12 |
  | Wild rats | 0.85 | 0.9 ± 0.04 | 1.20 | 1.21 ± 0.04 |
  | Ground squirrels | 0.70 | 0.7 ± 0.07 | 1.37 | 1.41 ± 0.10 |
  | Gray squirrels | 1.02 | 1 ± 0.03 | 1.96 | 1.96 ± 0.06 |

  EQ is brain/(0.026 · body^0.75), with weights in g (Methods, after Herculano-Houzel 2007). The match confirms that the units and averages are consistent.

## Flags
- **Row label printed "Easter gray squirrel" (sic).** It is kept in the snapshot and in `group_as_printed`, and flagged on both rows. The paper says Eastern gray squirrel everywhere else.

## Notes
- **Source and snapshot.** The source is the Wiley journal PDF (`Campi-2010-Comparative studies.pdf`, the owner's copy, dropped at the repo root on 4 Dec 2026). The snapshot was taken from the text layer of PDF p. 5 and compared with the rendered page.
- **Precision.** The wild-rat body weight average is printed to two decimals (185.32 g); the other averages have 0–2 decimals.
- **One species.** Laboratory and wild-caught Norway rats are both *Rattus norvegicus*, kept apart by `population`. The Results report a significantly larger brain-to-body ratio in wild than in laboratory rats (0.9% vs 0.6%) and a trend for EQ (P = 0.06). Table 4's Brain-to-Body row prints the opposite ("Lab rat > wild rat").
- **Not built.** The per-animal ratios (hemispheres-to-brain weight %, brain-to-body %, EQ) are given only as group means ± SEM in the Results text (p. 4496) and in Fig. 6. See the paper README.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
