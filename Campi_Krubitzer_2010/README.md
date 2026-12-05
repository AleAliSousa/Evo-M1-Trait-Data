# Campi & Krubitzer (2010)

Campi, K. L., & Krubitzer, L. (2010). Comparative studies of diurnal and nocturnal rodents: Differences in lifestyle result in alterations in cortical field size and number. *Journal of Comparative Neurology*, 518(22), 4491–4512. https://doi.org/10.1002/cne.22466 (open copy: PMC3432265).

**Source:** the Wiley journal PDF `Campi-2010-Comparative studies.pdf` (22 pages; the owner's copy). It was dropped at the repo root on 4 Dec 2026 and is to be moved into this folder. Table 2 is on printed p. 4495 (PDF p. 5) and Table 3 on p. 4498 (PDF p. 8).

**Species** (binomials as in the Methods):
- laboratory Norway rats (Long Evans) and wild-caught Norway rats, both *Rattus norvegicus*;
- California ground squirrel, *Spermophilus beecheyi* (now *Otospermophilus beecheyi*);
- Eastern gray squirrel, *Sciurus carolinensis*.

## Items (built 2026-12-04; primary-data candidate I04)
| Item | Source | Rows | Content |
|---|---|---|---|
| `Campi_Krubitzer_2010_Table2` | Table 2, p. 4495 | 8 | Brain weight (fixed) and body weight, group average and range (6, 6, 5, 4 animals) |
| `Campi_Krubitzer_2010_Table3` | Table 3, p. 4498 | 379 | % of dorsolateral cortex occupied by areas 17, 18/18a, 19 (OT), TP, M1, S1, S2/PV, A1 + AAF (R) and TA in each of 41 hemispheres (12 + 12 + 9 + 8), with the printed group Mean and SEM |

The candidate note asked for Table 3, the "percentage of dorsolateral cortex occupied by areas 17, 18, 19, S1, S2, PV, A1+AAF and TA". The printed table also has TP and M1, and gives every hemisphere (case) as well as the group means, so the per-case values behind the means are in the same item. Table 2 is built as its own item because it holds the species-level brain and body weights.

Both items are **R NOT RUN**: their CSVs, checks and public TSVs were written by a Python parity of the R scripts (`parity.py`).

**Checks.**
- Table 3: 68 of 68 in-table checks pass in the reader (`table_checks`); the internal check passes 104 of 115.
  - All 89 in-table and sample-size checks pass (68 in the reader, 21 in the internal check): every printed Mean and SEM reproduces from the hemisphere values, and the hemisphere counts match the Methods and the Table 4 df.
  - The 11 mismatches are Results-text values and one Table 4 F; see the item README.
- Table 2: no in-table checks in the reader; the internal check passes 18 of 19. The mismatch is the Table 4 EQ df, which imply 22 animals instead of 21.

**Internal checks** (`internal_checks/`):
- `Campi_Krubitzer_2010_Table2_internal_check.R` writes `Campi_Krubitzer_2010_Table2_internal_check.csv` (Table 2 against the Methods, the Table 4 df and the Results text).
- `Campi_Krubitzer_2010_Table3_internal_check.R` writes `Campi_Krubitzer_2010_Table3_internal_check.csv` (Table 3 against the Methods, Table 4 and the Results text).

## Not built
- **Table 1** (lifestyle information by rodent group): habitat, diel pattern, mating pattern, gestation, weaning, sexual maturity, lifespan and diet. These are background descriptors with no sources cited, not measured in this study, and the laboratory-rat habitat cell is blank. The dataset already holds activity pattern and life history from compilations.
- **Table 4** (one-way ANOVA F values, significance and Tukey group differences): statistics. Its df and F values are used as cross-checks:
  - 12 of 13 F values recompute from Table 3 within 0.25%; Auditory Cortex does not (18.90 vs 18.079);
  - the EQ df (3,18) imply 22 animals.

  If it is ever built, note three things:
  - its "Gray squirrel" means the California *ground* squirrel (for example "Gray squirrel < tree squirrel" for area 17);
  - its Brain-to-Body row prints "Lab rat > wild rat", opposite to the Results (wild 0.9% > lab 0.6%);
  - the EQ "Lab rat < wild rat" is only a trend (P = 0.06) in the text.
- **Results text, p. 4496** (group mean ± SEM of per-animal ratios): brain-to-body ratio (%), cortical hemispheres-to-brain weight (%: 28, 31, 30, 28) and EQ. Per-animal values are not printed. These are used as cross-checks for Table 2. Build them as `Campi_Krubitzer_2010_ResultsText` if wanted; hemispheres-to-brain weight is not in Table 2.
- **Results text, pp. 4500–4507:** means ± SEM of areas and area sums. They repeat or derive from Table 3 and are used as cross-checks.
- **Figures 1–12:** photographs, the rodent phylogeny (Fig. 2, after Huchon et al. and Steppan et al.), section reconstructions and histograms. Fig. 6 plots the Results-text ratios and Fig. 7 plots the Table 3 group means.

## Open checks
- [ ] **Human visual check of both snapshots** against the PDF: Table 3 on p. 4498 (PDF p. 8) and Table 2 on p. 4495 (PDF p. 5). For Table 3, check especially:
  - the 0.00 in 06–134 LM, 19 (OT);
  - the 14 N/A cells;
  - the empty 19 (OT) column for both rat groups.
- [ ] **Move the PDF.** Move `Campi-2010-Comparative studies.pdf` from the repo root into `Campi_Krubitzer_2010/`.
- [ ] **Register the items.** Paste `Campi_Krubitzer_2010_registry_rows.csv` into `__ReadMe.xlsx` (Item encoded = `10.1002%2Fcne.22466_Table3` and `10.1002%2Fcne.22466_Table2`). The R scripts stop without it.
- [ ] **Run the R scripts.** Run `Campi_Krubitzer_2010_Table3.R` and `Campi_Krubitzer_2010_Table2.R`, then `_tools/file_list.R`.
- [ ] **Decide: the 06–134 LM, 19 (OT) "0.00".** It is read here as not measured (NA; a flagged correction in R). The printed mean (4.81), SEM (0.44) and Table 4 df (1,7) all leave it out. To keep 0 instead, add `corrections <- corrections[0, ]` after the `corrections` table in the R script and in `internal_checks/Campi_Krubitzer_2010_Table3_internal_check.R`; the OT mean, SEM and df checks will then mismatch.
- [ ] **Decide: laboratory vs wild-caught Norway rats.** Both are *Rattus norvegicus*; the `population` column keeps them apart. Decide whether the compile pools them or keeps them as two populations. They differ in S1 and A1 + AAF size and in brain-to-body ratio.
- [ ] **Measure term.** Keep "% of dorsolateral cortex" as its own term, as the candidate note asks.
  - It cannot be converted to mm², because the dorsolateral cortex area is not printed.
  - Its denominator is not "% of total neocortex" (e.g. Krubitzer_Kaas_1990_Table1).
  - Squirrel area 17 may be underestimated, because the medial wall was not reflected.
- [ ] **Species key: no proposed rows written.** All three binomials are already in `species_key.csv` as variants. *Spermophilus beecheyi* maps to *Otospermophilus beecheyi* (synonym:NCBI, rows from other papers). Add Campi_Krubitzer_2010 rows only if the key needs one row per paper.
- [ ] **Results-text inconsistencies** (reported only; Table 3 itself is consistent):
  - wild-rat TP is quoted as 1.8% (table 1.65);
  - lab-rat auditory cortex is quoted as 7.2 ± 0.72% (table 8.03 ± 0.29), and the Table 4 auditory F does not reproduce;
  - the 17 + 18 SEMs do not reproduce;
  - 3 of the 4 sensory/motor SEMs do not reproduce;
  - the sensory/motor aggregate is said to include 19 and 3a, but its means equal the sums without them.

  Decide whether a note is wanted in the compiled trait definitions.
- [ ] **Optional:** build the Results-text ratios (hemispheres-to-brain %, brain-to-body %, EQ; p. 4496) as `Campi_Krubitzer_2010_ResultsText`.
- [ ] Run `internal_checks/Campi_Krubitzer_2010_Table2_internal_check.R` (R NOT RUN).
- [ ] Run `internal_checks/Campi_Krubitzer_2010_Table3_internal_check.R` (R NOT RUN).
- [ ] Delete the superseded `reference_tables/Campi_Krubitzer_2010_Table2_checks.csv` (checks are no longer written to the paper folder).
- [ ] Delete the superseded `reference_tables/Campi_Krubitzer_2010_Table3_checks.csv` (checks are no longer written to the paper folder).
