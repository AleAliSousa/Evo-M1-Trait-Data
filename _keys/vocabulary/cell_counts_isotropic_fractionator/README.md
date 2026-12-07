# Cell counts (isotropic fractionator) vocabulary

The vocabulary of the dataset "Cell counts": the printed column names of each source table and the
standardized terms (the labels) they were read as. Moved here from `__merging_cell_counts_isotropic_fractionator/` in step 29 (7 December 2026),
when the dataset came to be served from data points: the map is `__compiled/item_columns.csv` (one row per
source column and label; its `value_col` names the printed column, or an expression over it, and its `label`
is the standardized term), and this folder keeps the words the labels were made of.

| File | What it is |
|---|---|
| `standardized_term_cell_counts_isotropic_fractionator.csv` | The combined term table of the retired merge (1195 rows), as it was last written. A record; no build reads it. |
| `term_maps/` | The per-source term maps (35 files, `<item>_standardized_terms.csv`: Original_Term, Standardized_Term, ...), as hand-kept for the merge; the map rows of a source were drafted from its term map. A record; `HerculanoHouzel_etal_2015/internal_checks/run_internal_checks.R` (check 5b) reads the Herculano-Houzel et al. 2015 maps. |

To add a source column: add its map row in `__compiled/item_columns.csv` (the label as in the term map, or a new
label with its definition in `__compiled/cell_counts_isotropic_fractionator_label_definitions.csv`); a term map here may be updated as the record of the reading.
