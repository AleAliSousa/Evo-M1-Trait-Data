# Hemispheres: one rule for every dataset

Owner rule of 2026-11-23: *"serve both hemisphere in the comparison but make it clear it is doubled;
and also offer single. There are many cases where a hemisphere is doubled, we should just always do
it the same way unless there is a specific note that it is a different kind of value."*

## The rule

1. The unit of comparison for a paired brain structure or region is **both hemispheres**.
2. Where a source measured **one hemisphere**, the value is served twice:
   - under the plain label, as **2 x the measured value**, marked as doubled by this project;
   - under the label with a one-side token after the structure and before the measure word (`_unilateral_`,
     `_left_`, `_right_`; for example `Neocortex_unilateral_N.n` or `Amygdala_unilateral_neuron_number (count)`), **as
     measured**. The builder reads the token delimited by underscores anywhere after the label's first segment
     (a label that only starts with `Left_` or `Right_` is not a one-side label).
3. Where the source itself published 2 x one hemisphere, the value is served as published, marked as
   doubled by the source, and never doubled again.
4. **A different kind of value is not doubled**: densities, percentages, ratios, thickness and other
   values that do not grow with the amount of tissue. They keep one plain label, and their definition
   says which hemisphere was measured.
5. Anything else needs a written note in the merge README and a row in the table below.

## Where it is recorded

| What | Where |
|---|---|
| Which source columns are one-sided, and who doubled | the merge's laterality register (`laterality_known.csv` format: Reference, Original_Term, side, doubling, required_suffix, note) |
| Which served values are doubled | the merge's flags file (Species, Variable, flag, detail); flag `estimated_bilateral_from_unilateral` (this project) or `published_bilateral_estimate` (the source) |
| Which datasets follow the rule | `_keys/hemisphere_basis.csv`: dataset label, flags file, one-side tokens (column `one_side_suffixes`) |
| What a user sees | column `Hemispheres` of `__compiled/compiled_long.csv.gz`, filled by `__compiled/build_compiled.R` from the two files above |

Values of `Hemispheres`:

| Value | Meaning |
|---|---|
| *(empty)* | nothing recorded: both hemispheres or a whole structure as published, or not applicable |
| `2 x one hemisphere (doubled by this project)` | rule 2, plain label |
| `2 x one hemisphere (doubled by the source)` | rule 3 |
| `mean of sources, one of them 2 x one hemisphere (doubled by that source)` | rule 3, where the merge averaged several sources |
| `mean of sources, one of them 2 x one hemisphere (doubled by this project)` | rule 2, where the route averaged several reports, one of them doubled here (step 29) |
| `one hemisphere (as measured)` | rule 2, one-side label |

## Datasets

| Dataset | Status |
|---|---|
| Brain-structure volumes | Under the rule, on the one route since step 29: the register `__compiled/laterality_known.csv` (replaces `__merging_volumes/laterality_known.csv` and `volumes_flags.csv`); the flags come from the served data points and the derived labels (`__compiled/derived_traits.csv`: the insula sums of left and right, one side only doubled by this project; the vestibular nuclei 2 x one side where no both-sides value exists). One-side values: labels with `_left_`, `_right_`, `_unilateral_` (as measured). Step 33 (8 December 2026): the three brainstem motor nuclei of Sherwood et al. 2005 Table 1 (left side only) are also served as 2 x the measured value under the plain labels `Trigeminal_motor_nucleus_Vol.mm3`, `Facial_motor_nucleus_Vol.mm3`, `Hypoglossal_nucleus_Vol.mm3` (doubled by this project); the Dunn et al. 2018 copies of the same values are retired. |
| Cell counts | Under the rule, on the one route since step 29: the register `__compiled/laterality_known.csv` (replaces `__merging_cell_counts_isotropic_fractionator/laterality_known.csv`, its exceptions file and `cell_counts_isotropic_fractionator_flags.csv`): rows `by_source` (the bat neuron numbers and brain masses of Herculano-Houzel et al. 2020; *Chaerephon pumilus*, measured on both sides, a `none` row) and `by_project` (the map's 2 x one hemisphere of the one-hemisphere sources: Seelke et al. 2014, Herculano-Houzel et al. 2013, Young et al. 2013, Collins et al. 2010 and 2016, Jardim-Messeder et al. 2017). |
| Brain mass | Under the rule, on the one route since step 28: the register `__compiled/laterality_known.csv` (item, value column, trait, printed species, doubling; replaces `__merging_brain_mass/laterality_known.csv`, its exceptions file and `brain_mass_flags.csv`); the flags come from the served data points. Nothing is doubled by this project; it marks what a source doubled. So far one source: the brain masses of the 12 one-hemisphere bats of Herculano-Houzel et al. 2020 (the same values and the same evidence as in the cell-count register; *Chaerephon pumilus*, measured on both sides, is the register's exception row). Other sources have not yet been read for one-hemisphere weights. |
| Cortical areas & surfaces | Written exception: cortical surface areas are served per one hemisphere (each label's basis in `__compiled/trait_definitions.csv`, column `Hemisphere_basis`; Demirci et al. 2023 print both hemispheres and are halved in `__compiled/item_columns.csv`; data points since step 25). |
| Additional published datasets | Under the rule, since step 32: the register `__compiled/laterality_known.csv` (6 row(s) for this dataset). Step 32 (8 December 2026), as it stands after step 33: 5 labels doubled by this project (Barger et al. 2012 amygdala neuron numbers), 1 marked as doubled by the source (Herculano-Houzel et al. 2016, M1 neurons), 6 labels undetermined (undetermined_review_list.csv), the other 18 reviewed: both hemispheres or whole as published. Step 33 (8 December 2026): the Trigeminal, Facial and Hypoglossal nucleus volumes of Dunn et al. 2018 (doubled in step 32) are not served in this dataset: they are copies of Sherwood et al. 2005 Table 1, which measured the left side only and is the primary (dataset Brain-structure volumes). 6 label(s) undetermined (see undetermined_review_list.csv). |
| Cell type, size & morphology | Reviewed: no one-hemisphere source (step 32). Step 32: Hakeem et al. 2009 FI neuron count (both hemispheres printed separately, served as their mean: owner decision pending) and Falcone et al. 2019 (per cell, rule 4). |
| Cerebral surface & folding (MRI) | Reviewed: no one-hemisphere source (step 32). Step 32: Heuer et al. 2019, whole cerebrum. |
| Claustrum & cerebellar anatomy | Reviewed: no one-hemisphere source (step 32). Step 32: three cerebellar volumes of both sides (Smaers et al. 2011, 2018); the left and right PCH volumes of Smaers et al. 2013 are separate one-side labels (owner decision pending on a derived both-sides label). |
| Combined brain size | whole brain by definition (step 32). Whole brain by definition; data points not reviewed. |
| Endocranial volume | whole brain by definition (step 32). Skull cavity (whole brain) by definition; data points not reviewed. |
| Every dataset not listed above | Not yet reviewed against the rule. |

A doubled value carries its mark in every dataset that serves it: when one publication feeds two
merges (the bat brain masses reach the table through Brain mass and through Cell counts), each
merge's register has its own row for it.

A dataset on the one route (step 28) needs no flags file: rows in `__compiled/laterality_known.csv` mark the
data points, and its row in `_keys/hemisphere_basis.csv` names that register as `flags_file`. Since step 29 a
register row may also say `by_project` (the map row's value column is this project's 2 x one side), and a derived
label (`__compiled/derived_traits.csv`) marks the doubling it makes (member `doubling` by_project; rule `sum` with
`one_side` double).

To bring a dataset under the rule: give its merge a register and a flags file as above, then add
one row to `_keys/hemisphere_basis.csv`. The builder stops if a listed flags file is missing.
