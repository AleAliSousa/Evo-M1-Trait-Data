# Bertrand et al. (2021)

Bertrand, O. C., Püschel, H. P., Schwab, J. A., Silcox, M. T., & Brusatte, S. L. (2021). The impact of locomotion on the brain evolution of squirrels and close relatives. *Communications Biology*, 4, 460. https://doi.org/10.1038/s42003-021-01887-8 (open access, CC BY; PMC8042109).

This is a new folder. There are no other Bertrand 2021 items, so the folder has no sequence letter.

## Source files
- **Article PDF:** `Bertrand-2021-The-impact-of-locomotion-on-the-.pdf`, the owner's copy (held in the private source repository: `Bertrand_etal_2021/Bertrand-2021-The-impact-of-locomotion-on-the-.pdf`). Its Tables 1–3 hold statistics only (permutation tests, PGLS, post-hoc P values).
- **Supplementary Information PDF:** "Supplementary Figures, Tables and Code", journal file `42003_2021_1887_MOESM2_ESM.pdf`. It has 13 pages of figures and tables followed by the R code with its output. **The species values are here, not in the article.** The file is not in the repo yet; download it into this folder from https://media.springernature.com/original/springer-static/esm/art%3A10.1038%2Fs42003-021-01887-8/MediaObjects/42003_2021_1887_MOESM2_ESM.pdf
- **Also available, not used:**
  - the endocast meshes, on MorphoSource project 83;
  - the authors' analysis files, at https://github.com/Bertrand-Ornella/Brain-evolution-Sciuroidea. `squirrels_PEQ_res.csv` there is the 38-taxon input; it could not be fetched here.

## Items (built 2026-12-04; primary-data candidate G03)
| Item | Source | Rows | Content |
|---|---|---|---|
| `Bertrand_etal_2021_SupplementaryTable4` | Supplementary Table 4, SI p. 10 | 38 | Sample: specimen numbers (42), Extinct/Extant status, estimated body mass, locomotor category and its SI references |
| `Bertrand_etal_2021_SupplementaryTable5` | Supplementary Table 5, SI p. 11 | 532 (38 taxa × 14 values) | Body mass; endocranial volume and surface; neocortical surface; petrosal lobule and olfactory bulb volumes; 5 percentages; brain–body predicted value and residual; PEQ; locomotion |

The candidate asked for the species values of the virtual endocasts (brain, olfactory bulbs, petrosal lobules, neocortex surface) for the 38 taxa. Those are in Supplementary Table 5. Supplementary Table 1 is the ANOVA output and Supplementary Table 2 the node reconstructions.

Both items keep fossil taxa separable: the `status` column marks 13 Extinct and 25 Extant species. Both are **R run 2026-12-05**: their CSVs, checks and public TSVs were written by a Python parity of the R scripts (`parity.py`).

Checks:
- **Supplementary Table 4:** no in-table checks in the reader; the internal check passes 23 of 23.
- **Supplementary Table 5:** 226 of 226 in-table checks pass in the reader (`table_checks`); the internal check passes 51 of 53. All 188 printed percentages check. The values also reproduce the 26 sums of squares of Supplementary Table 1 and the χ² values of article Table 1. The two mismatches are explained in the item README:
  - the Methods PEQ equation does not give the printed PEQs;
  - a Discussion claim about absolute petrosal lobule size fails for gliders.

**Internal checks** (`internal_checks/`):
- `Bertrand_etal_2021_SupplementaryTable4_internal_check.R` writes `Bertrand_etal_2021_SupplementaryTable4_internal_check.csv` (Supplementary Table 4 against the Abstract and Methods, its caption, the SI reference list and Supplementary Table 5).
- `Bertrand_etal_2021_SupplementaryTable5_internal_check.R` writes `Bertrand_etal_2021_SupplementaryTable5_internal_check.csv` (Supplementary Table 5 against Supplementary Tables 1 and 4, article Table 1, the Methods, the figure legends, the SI code and the Results/Discussion).

## Not built
- **Article Tables 1–3** (pp. 4–7). These are statistics. The Table 1 χ² values are used as cross-checks.
- **Supplementary Table 1** (SI p. 7). This is the ANOVA (RRPP) output. All 26 of its sums of squares are reproduced from Supplementary Table 5 and used as cross-checks.
- **Supplementary Table 2** (SI p. 8). These are ancestral-state reconstructions at 37 internal nodes: model estimates, not taxa.
- **Supplementary Table 3** (SI p. 9). This gives the CT scanner settings for the 42 endocasts: source–object distance, kV, µA, and slice and pixel spacing. It is method metadata, not traits, and lists the same 42 specimens as Supplementary Table 4. It can be built on request. Seen while reading it:
  - *Lariscus insignis* µA is printed 980.0; other 150-kV USNM scans use 98.0.
  - *Funisciurus pyrropus* kV is 255.0; other 55-µA scans use 225.0.
  - *Xerus rutilus* µA is 0.1.
  - The *Ratufa affinis* endocast slice distance is 0.07400, not 2 × 0.03689.
  - The caption reads "the tree new scans", yet all 42 scans are listed.
- **Supplementary Table 6** (SI p. 12). These are the time-scaling matrices for the tree: 10 time bins with start and end ages, and the first and last bin of each taxon. The fossil age bins are quoted in the species-key notes. All extant species are set to the Pleistocene bin by design. The table prints "Eutamias_minimus". It can be built on request, as tree-dating input.
- **Supplementary Figs. 1–5 and the code section** (R output).

## Open checks
- [ ] Download the SI PDF into this folder (`42003_2021_1887_MOESM2_ESM.pdf`, URL above) and move the article PDF here from the repo root.
- [ ] Human visual check of both snapshots against SI pp. 10–11. They were transcribed from the text layer, not from a rendered page. Check especially:
  - the six Supplementary Table 5 rows whose run-together cells were split: *Reithroparamys*, *Xerus*, *Marmota*, *Cynomys*, *Urocitellus* and *Prosciurus*;
  - the header wording;
  - the spelling "Protosciurus cf. rachelae";
  - whether the Supplementary Table 4 reference numbers are printed as superscripts;
  - the SI page numbers.
- [ ] Mark which Supplementary Table 5 values are printed in blue (newly generated). The text layer has no colour; `taxon_note` lists what the Methods call new.
- [ ] PEQ: the printed values follow Ec = 0.482 × BM^0.530, not the Methods equation Ec = 0.42 × BM^0.57. They are kept as printed. Decide whether to note this anywhere else.
- [ ] USNM 294865 is printed for both *Funisciurus pyrropus* and *Callosciurus* sp. Leave it flagged, or look up the right numbers on MorphoSource project 83.
- [ ] Data role: AJ is set to `both` in both registry rows, because the dataset mixes previously published endocasts with new ones. Supplementary Table 5 also has a per-row `primary`/`both` column. The registry default is `primary`; change AJ if you prefer.
- [ ] Run both readers in R, then run `_tools/file_list.R`.
- [ ] Paste the registry rows from `Bertrand_etal_2021_registry_rows.csv`. Item encoded = `10.1038%2Fs42003-021-01887-8_SupplementaryTable4` and `10.1038%2Fs42003-021-01887-8_SupplementaryTable5`.
- [ ] Add the species-key rows from `reference_tables/Bertrand_etal_2021_species_key_proposed.csv`: 60 rows, 27 of them flagged FOSSIL. Decide between *Tamias minimus* and *Neotamias minimus*.
- [ ] Specimen overlap: most endocasts were published in the authors' earlier papers (2016–2019). Check before pooling with any of those if they are added later.
- [ ] Optional: compare with the authors' `squirrels_PEQ_res.csv` (GitHub), and build Supplementary Tables 3 and 6 if wanted.
- [x] Run `internal_checks/Bertrand_etal_2021_SupplementaryTable4_internal_check.R` (R run 2026-12-05).
- [x] Run `internal_checks/Bertrand_etal_2021_SupplementaryTable5_internal_check.R` (R run 2026-12-05).
- [ ] Delete the superseded `reference_tables/Bertrand_etal_2021_SupplementaryTable4_checks.csv` (checks are no longer written to the paper folder).
- [ ] Delete the superseded `reference_tables/Bertrand_etal_2021_SupplementaryTable5_checks.csv` (checks are no longer written to the paper folder).
