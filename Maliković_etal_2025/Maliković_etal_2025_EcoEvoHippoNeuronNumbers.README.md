# Maliković et al. 2025: hippocampal neuron numbers per specimen (Dryad workbook, 484 rows)

Maliković, J., Cantalapiedra, J. L., Vinciguerra, L., Schönbächler, K., Destro, A. L. F., Rodger, J., Jörimann, M., Las, L., Hörpel, S. G., Wolfer, D. P., Slomianka, L., & Amrein, I. (2025). Traces of phylogeny and ecology in hippocampal neuron numbers. *PNAS Nexus*, *4*(9), pgaf261. https://doi.org/10.1093/pnasnexus/pgaf261

Data: Dryad, https://doi.org/10.5061/dryad.kd51c5bht (CC0). The folder's `README.md` is the Dryad README.

**Registry:** `__ReadMe.xlsx` Sheet1, Item number **EcoEvoHippo Neuron Numbers** (column C holds the Dryad DOI) → Item name **`Maliković_etal_2025_EcoEvoHippoNeuronNumbers`**, Item encoded **`10.5061%2Fdryad.kd51c5bht_EcoEvoHippoNeuronNumbers`**.

## Frozen source (born-digital, no derived snapshot)
`EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx` is the untouched Dryad file (158,650 bytes, sha256 `3145ff15733bd495ec4c599c8860823b9ecea481f703a4fa2ec9adf71130dba7`), saved in this folder by the owner on 4 Dec 2026 and kept under its original name (build HOWTO §0a, form b: the data are public at the Dryad DOI). The article's Data Availability prints the name with a lower-case "numbers"; the Dryad README and the file use "Numbers". The reader reads three sheets of this file with `readxl` (`col_types = "list"`, positional) and never writes it:
- `data`: row 1 header (62 columns), rows 2-485 one specimen each; no formulas; empty cells mean "not available".
- `read_me`: column notes and units; rows 1-2 (in red) say how to replicate the paper: add RB to HIL, and use the rows with `used_for_this_study` = Yes.
- `sources_and_permits`: per species, the number of specimens, the source of the cell numbers and the source of the material or permits (used for the checks and for `reference_tables/…_references.csv`).

## What the data are
One row is one specimen (an animal or a human donor): the **unilateral** neuron numbers of five hippocampal populations estimated with the optical fractionator (GC dentate granule cells, HIL hilar neurons, CA3 and CA1 pyramidal neurons, SUB subicular neurons), the reflected blade of CA3 (RB) where it was estimated separately (61 rows, 12 labels), the coefficient of error of each estimate (m = 0 and m = 1), the full sampling scheme (xy step, counting frame, section sampling fraction, sections analysed, cells counted), and sex, age, brain weight and body weight where known.

- 79 printed labels. The paper's analyses use the 418 rows of 65 species (11 orders) with `used_for_this_study` = Yes. The other 66 rows are species with fewer than 3 specimens or not in the authors' tree (castor_fiber, felis_catus, microtus_lavernedii, mustela_erminea, myotis_mystacinus, myotis_nigricans, pipistrellus_pygmaeus, plecotus_auritus, sorex_alpinus, vespertilio_murinus) and the domestic forms used only in the Fig. 4 scatter plots (laboratory mouse strains C57B6 and DBA, oryctolagus_cuniculus_domesticus, sus_scrofa_domesticus).
- **Observation level:** specimen. Species means are left to the merge.
- **Data role: both.** 223 rows have `data_source` = `this_study` (primary). 261 rows re-report specimens published before by the same laboratory (van Dijk et al. 2016; Maliković et al. 2023; Slomianka et al. 2013) or by other groups (human: West & Gundersen 1990, West 1993, Simić et al. 1997, Harding et al. 1998, Korbo et al. 2004; macaque, chimpanzee, dog, rat, mouse, pig and harvest mouse sources). `data_role` marks each row; `reference_tables/Maliković_etal_2025_EcoEvoHippoNeuronNumbers_references.csv` gives the work behind each `data_source` code.
- **HIL is printed without RB.** The paper's analyses add RB to HIL (read_me row 1; Methods, "Definitions of neuron populations"). This table keeps both as printed; add them yourself to reproduce the paper.

## Build
`Maliković_etal_2025_EcoEvoHippoNeuronNumbers.R` (run: `Rscript Maliković_etal_2025/Maliković_etal_2025_EcoEvoHippoNeuronNumbers.R`, or Source it in RStudio) reads the frozen workbook and writes:
- `Maliković_etal_2025_EcoEvoHippoNeuronNumbers.csv`: 484 rows x 72 columns.
- the public TSV `__Public/comparative-data/10.5061%2Fdryad.kd51c5bht_EcoEvoHippoNeuronNumbers.tsv` (Item encoded looked up by Item name in `__ReadMe.xlsx`).

Definitions: `reference_tables/Maliković_etal_2025_EcoEvoHippoNeuronNumbers_definitions.csv` (72 columns + 9 `Method:` rows).

**R run 2026-12-05 (outputs byte-identical to the Python mirror).** There is no R in the build sandbox. The CSV and TSV of 4 Dec 2026 were written by a Python mirror of the script (same reads, cleaning, flags, checks and `write.csv` / `write.table` formatting). Run the R script once to confirm the files and to run `validate_dataset_item()`.

**Cleaning.** Text is trimmed and runs of white space collapsed; empty-string cells become blank; nothing else changes (labels, codes and IDs verbatim, e.g. `Siwak-Tapp _et_al_2008` with its space). The 62 printed columns keep their names, except `ID` → `specimen_id`, `age` → `age_months` and the weights, which carry their unit: `brain_weight_g`, `brain_weight_plus_estimates_g`, `body_weight_g`, `body_weight_plus_estimates_g`. Project unit added: `brain_weight_mg` and `brain_weight_plus_estimates_mg` (g x 1000). Neuron numbers are never doubled. Added columns: `source_row`, `data_role`, `brain_weight_plus_estimates_is_estimate` and `body_weight_plus_estimates_is_estimate` (TRUE where the measured weight is blank), `hemisphere`, `possible_same_specimen_as`, `observation_level`, `source_locator`.

**Species.** `species_as_published` keeps every printed label. Accepted names are proposed, not applied, in `reference_tables/Maliković_etal_2025_species_key_proposed.csv` (79 rows in the `_keys/General/species_key.csv` schema, shared with the ecological-factor item): strains → *Mus musculus*, `canis_familiaris` → *Canis lupus familiaris*, `sus_scrofa_domesticus` → *Sus scrofa domesticus*, trinomials rolled to species. Seven accepted names are not yet in `_keys/species_reference.csv` (their NCBI taxids are left blank).

**Counting method.** Proposed rows for `_keys/cell_count_methods/source_methods.csv`: primary rows `STEREO_OPTICAL_FRACTIONATOR` → histology counts, include; secondary rows `COMPILATION`, queued until their original items are built or linked (count each specimen once).

## Table checks
Reader and internal check edited 2026-12-05 (the checks against the article text moved from the reader to a new internal check; the reader's CSV/TSV unchanged; the internal-check CSV written by a Python mirror; R NOT RUN).

**(1) In the reader** (`table_checks`, not written to a file): section 4 runs 685 checks: 678 pass, 7 mismatch; values are kept as printed.
- **Specimens per species (80 checks, all pass):** the rows of every label equal the "# of specimens" printed in sheet `sources_and_permits` (79/79; that sheet prints `C57BL6` for the `C57B6` rows), and every label of sheet `data` is listed there. Exact (tolerance 0).
- **Analysed flag (1 check, pass):** `used_for_this_study` is constant within each species.
- **Weights "plus estimates" (600 checks, 597 pass):** where the measured weight is printed, the `_plus_estimates` column equals it within half a unit of its last printed decimal (the measured column is often rounded: 0.93 printed, 0.925 in the plus column). 3 mismatches in brain weight: row 141 *Desmodus rotundus* `Dr02` 0.5 g vs 1 g; row 142 `Dr03` 0.4 vs 0.8 (both doubled); row 452 *Sturnira lilium* `Sl03` 0.26 vs 0.32. Body weights: 281 of 281.
- **One specimen per row (4 mismatches):** rows 163 and 164 (*Epomophorus wahlbergi*, IDs `Uc` and `uc`) carry identical neuron numbers (brain weight 2.2 vs 2 g; adult vs young). Three human donors look reported twice: `West_et_al_1993` rows 250, 262 and 264 have the age, sex and HIL, CA3 or SUB of the West & Gundersen (1990) donors in rows 266, 268 and 269, with a re-estimated GC. Flagged in `possible_same_specimen_as`; the paper's human n = 73 counts them twice. (Rule: all five numbers identical, or same species, age and sex with at least 4 of the 5 numbers within 2%.)

**(2) Cross-item check in `internal_checks/Maliković_etal_2025_EcoEvoHippoNeuronNumbers_internal_check.R` (writes `Maliković_etal_2025_EcoEvoHippoNeuronNumbers_internal_check.csv`):** this workbook against the article text, 13 checks, all pass (formerly the reader's sections 4b-4d; same check_ids, bases, tolerances and notes, and the same results). The printed values are typed in the script as constants with their locus.
- **Article statements (6 checks, all pass):** 65 species, 418 specimens and 11 orders with `used_for_this_study` = Yes; minimum 3 specimens per species; mean 5.4 excluding humans (5.39); humans n = 73. Exact (tolerance 0).
- **Methods grand mean (pass):** the across-species mean of the log-transformed data, printed 5.5548, is reproduced as 5.554816 from the species means with **HIL + RB**; without RB it would be 5.5446 (tolerance: half a unit of the 4th decimal). The "across-species mean SD of centered data (0.4966)" of the same sentence is not reproduced (its definition is not given).
- **Results, log-linear correlations (6 checks, all pass):** r² of log10 species-mean neuron number on log10 species-mean brain weight (`brain_weight_plus_estimates`, 65 species, HIL + RB) is 0.753 (GC), 0.814 (HIL), 0.791 (CA3), 0.829 (CA1) and 0.866 (SUB), all within the printed 0.74-0.87; the CA3 slope (0.320) is the lowest (next: CA1 0.450).

R run 2026-12-05 (outputs byte-identical to the Python mirror).

Cross-publication checks are in the restricted repo, `restricted_checks/_cross_table/Maliković_etal_2025_EcoEvoHippoNeuronNumbers_vs_earlier_publications/` (run 4 Dec 2026): the 5 West & Gundersen (1990) donors match the repo's `West_Gundersen_1990` item in 34 of 35 values (donor 1 brain weight 1556 g here, 1,559 g printed in 1990); the 8 sengis reproduce Slomianka et al. (2013) Table 2 for HIL, CA3, CA1 and SUB but not for GC (0.5-4% off); the fruit-bat granule cells are different estimates from Gatome et al. (2010c).

## Printed-data observations (reported, not corrected)
- Sheet `sources_and_permits` cites the tree-shrew paper (Keuker et al. 2004, J Comp Neurol 468:509) for the *Macaca mulatta* rows coded `Keuker_et_al_2003`; the rhesus study is Keuker, Luiten & Fuchs (2003), Neurobiol Aging 24:157 (owner to confirm).
- `Fitting_et_al_2010` (5 rat rows) has no entry in `sources_and_permits`; `West_et_al_2004` is listed there for humans but no row carries it. `West_et_al_1990` stands for two works (human: West & Gundersen 1990; harvest mouse: West 1990, Prog Brain Res 83). Printed years differ from the codes for Harding (1999 vs 1998) and Korbo (2004 vs 2003).
- 7 bat rows coded `this_study` (all not analysed) are credited in `sources_and_permits` to Maliković et al. (2025), Front. Neuroanat., doi:10.3389/fnana.2025.1641787.
- CE m = 0 is meant to be the conservative estimate, yet it is lower than CE m = 1 in 36 of 1,777 pairs; 109 estimates have only a CE m = 0. Information only.

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 4 Dec 2026; R run 2026-12-05 (outputs byte-identical) to confirm.
