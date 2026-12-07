# Brain-structure volumes vocabulary

The vocabulary of the dataset "Brain-structure volumes": the printed column names of each source table and the
standardized terms (the labels) they were read as. Moved here from `__merging_volumes/` in step 29 (7 December 2026),
when the dataset came to be served from data points: the map is `__compiled/item_columns.csv` (one row per
source column and label; its `value_col` names the printed column, or an expression over it, and its `label`
is the standardized term), and this folder keeps the words the labels were made of.

| File | What it is |
|---|---|
| `standardized_term_volumes.csv` | The combined term table of the retired merge (676 rows), as it was last written. A record; no build reads it. |
| `term_maps/` | The per-source term maps (95 files, `<item>_standardized_terms.csv`: Original_Term, Standardized_Term, ...), as hand-kept for the merge; the map rows of a source were drafted from its term map. A record; no build reads them. |

To add a source column: add its map row in `__compiled/item_columns.csv` (the label as in the term map, or a new
label with its definition in `__compiled/volumes_definitions.csv`); a term map here may be updated as the record of the reading.
