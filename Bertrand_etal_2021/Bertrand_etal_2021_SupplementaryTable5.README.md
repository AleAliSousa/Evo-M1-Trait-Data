# Bertrand_etal_2021_SupplementaryTable5

Bertrand, O. C., Püschel, H. P., Schwab, J. A., Silcox, M. T., & Brusatte, S. L. (2021). The impact of locomotion on the brain evolution of squirrels and close relatives. *Communications Biology*, 4, 460. https://doi.org/10.1038/s42003-021-01887-8

**Item full original title:** Supplementary Table 5. Dataset based on various studies and new specimens (see material and method section for more information).

## What this item is
Supplementary Table 5 (SI PDF p. 11) holds the species values behind the paper's analyses. It has one row for each of 38 rodent species: 13 extinct (Eocene to early Miocene ischyromyids, squirrels and aplodontiids) and 25 extant (24 squirrels and the mountain beaver), from 42 virtual endocasts. Each row gives:
- subfamily or tribe and collection number(s);
- estimated body mass (g);
- endocranial ("brain") volume (cm³) and surface (mm²);
- neocortical surface (mm²);
- petrosal lobule and olfactory bulb volumes (mm³);
- five percentages: neocortex of brain surface, and petrosal lobule and olfactory bulb of brain volume and of body mass;
- the predicted value and residual of the brain–body regression, and the PEQ;
- the locomotor category.

The caption says that PEQ comes from the PGLS of endocranial volume on body mass, and that newly generated data are printed in blue.

The analysis CSV is long, with one row per printed value: 38 × 14 = 532 rows. Columns `measure`, `unit` and `value_type` say what each value is.
- **Fossils.** The `status` column (Extinct/Extant) keeps fossil taxa separate from extant ones. It comes from the 13 extinct species named in the Methods and matches the Status column of Supplementary Table 4. `family` follows the article's grouping (Ischyromyidae, Sciuridae, Aplodontiidae).
- **Specimens per row.** `n_specimens` gives the number of endocasts behind each row. The endocranial values of *Rapamys atramontis* (2 endocasts), *Ischyromys typus* (3) and *Protosciurus rachelae* (2) are means.

## Files
| File | Role |
|---|---|
| `Bertrand_etal_2021_SupplementaryTable5_snapshot.csv` | Frozen transcription in the printed layout: 1 header row and 38 taxon rows × 18 columns. Underscores in species names and `NA` cells are kept as printed |
| `Bertrand_etal_2021_SupplementaryTable5.R` | Reader: snapshot → long CSV and public TSV `10.1038%2Fs42003-021-01887-8_SupplementaryTable5.tsv`; in-table checks in `table_checks` (not written to a file) |
| `reference_tables/Bertrand_etal_2021_SupplementaryTable5_definitions.csv` | Column definitions |
| `reference_tables/Bertrand_etal_2021_SupplementaryTable5_lookup.csv` | Outside values keyed by Species: `status` (the 13 extinct species named in the Methods, p. 11), `taxon_note` (Methods pp. 11–13 and the Supplementary Table 4 caption) and `data_role` |
| `reference_tables/Bertrand_etal_2021_SupplementaryTable5_families.csv` | The article's family grouping (Methods p. 11): printed subfamily/tribe → family |
| `reference_tables/Bertrand_etal_2021_SupplementaryTable5_measures.csv` | The 14 measures in printed column order, keyed by measure key: name, unit, value type and method text (Methods pp. 11–12) |
| `internal_checks/Bertrand_etal_2021_SupplementaryTable5_internal_check.R` | Cross-item check: Supplementary Table 5 against Supplementary Tables 1 and 4, article Table 1, the Methods, the figure legends, the SI code and the Results/Discussion |
| `internal_checks/Bertrand_etal_2021_SupplementaryTable5_internal_check.csv` | Cross-item check results, one row per check |
| `reference_tables/Bertrand_etal_2021_species_key_proposed.csv` | Proposed species-key rows (shared with Supplementary Table 4) |

## Table checks
**In the reader** (`table_checks`, not written to a file; Python parity, 4 Dec 2026; R run 2026-12-05): 226 of 226 pass.
- **In-table percentages: 188 of 188 pass.** Each printed percentage equals component / total × 100 within rounding (half a unit of the printed last digit plus the relative rounding of the two printed inputs). That covers neocortex % (38 rows); petrosal lobule % of brain volume and of body mass (37 rows each; *Petinomys setosus* is printed NA); and olfactory bulb % of brain volume and of body mass (38 rows each). The "% body mass" columns are 100 × volume (cm³) / body mass (g).
- **PEQ power law: 38 of 38 pass.** Every printed PEQ lies on one power law fitted to the printed rows, Ec = 0.4823 × BM^0.5303. The largest deviation is 0.0053, which is rounding (tolerance: PEQ and brain-volume rounding + 0.001).

**Cross-item check in `internal_checks/Bertrand_etal_2021_SupplementaryTable5_internal_check.R`** (writes `Bertrand_etal_2021_SupplementaryTable5_internal_check.csv`): Supplementary Table 5 against Supplementary Table 1 (SI p. 7), article Table 1 (p. 4), the Methods PEQ equation (p. 12), sample statements (Abstract, Methods p. 11, Fig. 2–3 legends, SI code), the Status of the Supplementary Table 4 snapshot, and statements of the Results and Discussion; 51 of 53 pass. R run 2026-12-05 (outputs byte-identical to the Python mirror).
- **Supplementary Table 1: 26 of 26 pass.** All Type I sums of squares of the six non-phylogenetic models (1.EB, 1.PB, 2.PE, 2.NE, 1.OB, 2.OE) were recomputed from the transcribed values as log10. They match the printed values, all to within 0.0005. This tests every body mass, volume, surface and locomotion cell.
- **Article Table 1: 4 of 4 pass.** The Fisher–Pitman χ² by locomotion was recomputed from the printed columns. Neocortex % gives 19.879, petrosal lobule % 17.39 and olfactory bulb % 11.424, the same as printed. PEQ gives 17.43 against 17.166 printed. That gap is within what the 2-decimal rounding of PEQ allows (simulated central 99% range ±0.41).
- **Sample statements: 16 of 16 pass.** These come from the Methods, the figure legends and the SI code:
  - 38 taxa; 37 petrosal lobules; 42 endocasts, 12 of them ischyromyids;
  - extant squirrels by locomotion: 7 gliding, 7 arboreal, 4 scansorial, 6 terrestrial; *Aplodontia* fossorial;
  - the locomotor categories of the fossil genera;
  - extant species by subfamily: 10 Sciurinae, 4 Callosciurinae, 1 Ratufinae, 9 Xerinae;
  - the species lists per locomotor mode in the SI code;
  - status matches Supplementary Table 4.
- **Text statements: 5 of 6 pass.** Neocortex % of the arboreal, gliding and terrestrial taxa does not overlap the fossorial range (Fig. 2c). The mountain beaver's neocortex % is below that of *Prosciurus*. Fossorial taxa have the lowest mean petrosal lobule %.
- **Mismatch 1 (PEQ equation).** The Methods (p. 12) give Ec = 0.42 × BM^0.57. That equation reproduces only 3 of the 38 printed PEQs; the printed values are 0.00–0.08 higher. The printed PEQs do reproduce the Table 1 permutation statistic, whereas the Methods equation would give χ² ≈ 20.2. So the stated equation, not the table, looks inconsistent. The values are kept as printed; see Notes.
- **Mismatch 2 (Discussion claim).** The Discussion (p. 7) says fossorial rodents have "on average absolutely and relatively smaller petrosal lobules compared to any other locomotor mode". The relative part holds. The absolute part does not: gliders have a lower mean petrosal lobule volume (84.1 vs 95.9 mm³). This concerns the authors' wording, not the transcription.

## Notes
- **Source.** The table is in the Supplementary Information PDF "Supplementary Figures, Tables and Code" (journal file `42003_2021_1887_MOESM2_ESM.pdf`, CC BY). That file is not in this folder yet: download it from https://media.springernature.com/original/springer-static/esm/art%3A10.1038%2Fs42003-021-01887-8/MediaObjects/42003_2021_1887_MOESM2_ESM.pdf. The article PDF (`Bertrand-2021-The-impact-of-locomotion-on-the-.pdf`) has only statistical tables.
- **How it was transcribed.** The snapshot comes from the PDF text layer as returned by a web fetch on 4 Dec 2026; no PDF viewer was available.
  - In six rows the text layer runs neighbouring cells together. In *Reithroparamys* `856.236.43` and `550.88148.86206.31`; in *Prosciurus* `845.90251.1632.08` and `34.0029.693.35`. In *Xerus*, *Marmota*, *Cynomys* and *Urocitellus* the collection number runs into the body mass (e.g. `AMNH 179092353.90`) and the last percentage runs into the predicted value.
  - These were split using the printed 2-decimal format and the specimen numbers printed in Supplementary Tables 3–4. Every split row passes the checks above.
  - Superscripts in the headings appear as cm3, mm2 and mm3.
- **Blue cells.** The caption says newly generated data are in blue, but the colour is not in the text layer. `taxon_note` records what the Methods say is new:
  - endocasts presented for the first time: *Marmota marmota*, *Cynomys ludovicianus*, *Urocitellus richardsonii*;
  - olfactory bulb, petrosal lobule and neocortex values given for the first time: *Xerus rutilus*;
  - a re-segmented rostral endocast: *Reithroparamys delicatissimus*;
  - a new neocortex estimate: *Prosciurus relictus*.

  Confirm the blue cells during the visual check. `data_role` is `primary` for the three new species and `both` for the others, whose endocasts were published earlier (article refs 22, 26, 46, 65, 86, 87).
- **PEQ.** The printed PEQ is consistent with Ec ≈ 0.48 × BM^0.53, the PGLS actually used. It is not consistent with the equation printed in the Methods. Prefer the measured columns (brain and body mass) to build your own encephalization index.
- **Predicted and Residuals.** These are outputs of the authors' brain–body regression; SI Fig. 2a calls the residuals "Residuals from the regression Log Endocranial volume against Body mass". The model and scale are not stated: the predicted values (2.37–3.13) are not log10 of the endocranial volume in cm³ or mm³. They cannot be recomputed from the table, so they are kept as printed and not checked.
- **Duplicate specimen number.** USNM 294865 is printed for both *Funisciurus pyrropus* and *Callosciurus* sp. in Supplementary Tables 3, 4 and 5. Table 3 gives different scan settings for the two, so they are different specimens and one number is probably a slip. Both are kept as printed and flagged.
- **Names.**
  - *Protosciurus rachelae* is "Protosciurus cf. rachelae" in Supplementary Tables 3–4.
  - *Tamias minimus* is "Eutamias_minimus" in Supplementary Table 6.
  - *Callosciurus* sp. is a genus-level record.
  - The 13 fossil species are not in the species key. Proposed rows are flagged FOSSIL with their Supplementary Table 6 age bin, and ncbi_taxid is left blank.
- **Independent data file.** The authors' GitHub repository (https://github.com/Bertrand-Ornella/Brain-evolution-Sciuroidea) holds `squirrels_PEQ_res.csv`, the analysis input: 38 taxa, likely unrounded. It could not be fetched here, so it was not compared.
- **Outside values frozen with the item (2026-12-05).** The Extinct/Extant split, the taxon notes and the data roles, the family grouping (all Methods p. 11) and the per-measure method texts (Methods pp. 11–12) are not in the snapshot; they are frozen as data in the three `reference_tables/` files above and the reader joins them from there instead of typing them in. Re-run after the freeze: outputs byte-identical, table checks still 226 of 226 pass.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
