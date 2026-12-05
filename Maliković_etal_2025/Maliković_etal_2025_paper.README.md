# Maliković et al. 2025 (PNAS Nexus 4:pgaf261): paper folder notes

Maliković, J., Cantalapiedra, J. L., Vinciguerra, L., Schönbächler, K., Destro, A. L. F., Rodger, J., Jörimann, M., Las, L., Hörpel, S. G., Wolfer, D. P., Slomianka, L., & Amrein, I. (2025). Traces of phylogeny and ecology in hippocampal neuron numbers. *PNAS Nexus*, *4*(9), pgaf261. https://doi.org/10.1093/pnasnexus/pgaf261 — data: https://doi.org/10.5061/dryad.kd51c5bht (CC0)

`README.md` in this folder is the Dryad README of the data deposit (source documentation, kept as downloaded). This file holds the repo's notes for the paper.

## What is here
| File | What it is |
|---|---|
| `Malikovic-2025-Traces of phylogeny and ecology.pdf` | the article (12 pages; no data tables in the main text) |
| `EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx` | Dryad workbook, frozen input of `Maliković_etal_2025_EcoEvoHippoNeuronNumbers` |
| `EcoEvoHippo_Ecological_Factors.xlsx` | Dryad workbook, frozen input of `Maliković_etal_2025_EcoEvoHippoEcologicalFactors` |
| `Maliković_etal_2025_EcoEvoHippoNeuronNumbers.*` | per-specimen hippocampal neuron numbers: R reader, CSV (484 rows), README |
| `Maliković_etal_2025_EcoEvoHippoEcologicalFactors.*` | ecological factors of the 65 analysed species: R reader (needs tidyxl), CSV (65 rows), README |
| `internal_checks/Maliković_etal_2025_EcoEvoHippoNeuronNumbers_internal_check.R` (+ `.csv`) | the neuron-number workbook vs the article text: sample sizes, Methods grand mean, Results correlations (13/13) |
| `internal_checks/Maliković_etal_2025_EcoEvoHippoEcologicalFactors_internal_check.R` (+ `.csv`) | the two workbooks agree on the 65 species, orders and families (133/133); the ecological workbook vs the article text: species, orders, home-range sets, diet-breadth range (5/5) |
| `reference_tables/` | definitions, reference lookups, proposed species-key rows |
| `Maliković_etal_2025_registry_rows.csv` | the manual registry fields set on 4 Dec 2026 (rows already in `__ReadMe.xlsx`) |

Built 4 Dec 2026 by the AI assistant (Copilot); R run 2026-12-05 (outputs byte-identical to the Python mirror). Registry rows: "EcoEvoHippo Neuron Numbers" and "EcoEvoHippo Ecological Factors".

Not built: the article's Supplementary Tables S1-S5 (phylogenetic signal, model fits, ancestral state, species distances, PGLS outcomes: model statistics, not trait data); the Dryad interactive 3D graphs and R code (not downloaded).

## Open checks (owner)
- [ ] Run both R scripts on the Mac (`install.packages("tidyxl")` first), then `_tools/file_list.R`; the public TSV match (column L) shows notfound until then.
- [ ] Run `internal_checks/Maliković_etal_2025_EcoEvoHippoNeuronNumbers_internal_check.R` (R NOT RUN; new 5 Dec: the article-text checks moved from the reader; expected 13/13).
- [ ] Run `internal_checks/Maliković_etal_2025_EcoEvoHippoEcologicalFactors_internal_check.R` (R NOT RUN; 5 article-text checks moved from the reader and appended 5 Dec; expected 138/138).
- [ ] **Re-reported specimens.** 261 of the 484 rows re-report specimens published before (`data_role` = secondary). Proposed in `_keys/cell_count_methods/source_methods.csv`: primary rows included in the histology cell counts; secondary rows queued until their original items are built or linked. In the repo already: `West_Gundersen_1990` (5 donors, matches 34/35) and `Slomianka_etal_2013` (8 sengis; group means). Originals not yet built include West 1990 (candidate H04) and West, Slomianka & Gundersen 1991 (rat).
- [ ] **Same specimen twice?** Rows 163 and 164 (*Epomophorus wahlbergi* `Uc`, `uc`) carry identical neuron numbers. `West_et_al_1993` rows 250, 262 and 264 look like West & Gundersen (1990) donors (rows 266, 268, 269). Flagged in `possible_same_specimen_as`.
- [ ] **Values to confirm:** brain weights `Dr02` 0.5 vs 1 g and `Dr03` 0.4 vs 0.8 g (*Desmodus rotundus*), `Sl03` 0.26 vs 0.32 g (*Sturnira lilium*) between `brain_weight` and `brain_weight_plus_estimates`; West & Gundersen donor 1 brain weight 1556 g (1,559 g in 1990); the 2025 granule-cell numbers of the 8 sengis do not reproduce Slomianka et al. (2013) Table 2 (HIL to SUB do); *Glis glis* home range 0.029775 vs 0.29775 km² in the two home-range columns.
- [ ] **Citations in sheet `sources_and_permits`:** the *Macaca mulatta* rows (`Keuker_et_al_2003`) cite the tree-shrew paper (Keuker et al. 2004); the rhesus study is Keuker, Luiten & Fuchs (2003) Neurobiol Aging 24:157. `Fitting_et_al_2010` has no entry. `West_et_al_1990` codes two works.
- [ ] **PanTHERIA changes not marked:** 5 uncoloured values differ from PanTHERIA (home ranges of the two *Apodemus*, *Canis aureus* and the house mouse; habitat breadth of *Meles meles*) - restricted cross-check.
- [ ] **Species key:** adopt `reference_tables/Maliković_etal_2025_species_key_proposed.csv` into `_keys/General/species_key.csv` (7 accepted names have no hub row yet).
- [ ] **Anatomy key:** RB uses the structure name `CA3_reflected_blade`, not yet in `_keys/anatomy_reference.csv`.
