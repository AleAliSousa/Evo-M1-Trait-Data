# Cell morphology vocabulary

The vocabulary of the dataset "Cell type, size & morphology": which region, layer, cell type,
measure and method each served label stands for. Moved here from `__merging_cell_morphology/`
in step 23 (3 December 2026), when the dataset came to be served from data points: the map is
`__compiled/item_columns.csv` (one row per source column and label), and this folder keeps the
words the labels are made of.

| File | What it is |
|---|---|
| `cell_morphology_labels.csv` | One row per served label (270): region, layer, cell type, measure, unit, method class, and the items that report it. Read by `_keys/build_cell_morphology_domain.py`, which stops if the map's labels for the dataset are not exactly these. Add a row here when a map row adds a label, then run `python3 _keys/sync_region_labels.py` (since step 39 this file is also the source of the dataset's rows of `../region_labels.csv`, the key of the table's Region Comparison columns). |
| `cell_morphology_definitions.csv` | The 27 measures: definition, unit, what they apply to. Read by the domain builder (glossary terms). |
| `region_crosswalk.csv` | Printed region names to the region codes of the labels; the canonical rows name the region (frontal pole is not area 10: owner, 4 November 2026). Read by the domain builder. |
| `cell_type_crosswalk.csv`, `cell_type_definitions.csv` | Printed cell-type names to the cell-type codes, and what each code means. |
| `term_maps/` | The per-source term maps the labels were first drafted from: every column of each source table, with the region, cell type, layer, statistic and unit it was read as, and a note on columns left out (for example Armstrong 1979 volumes and counts, which belong to other datasets). A record; no script reads them. |
| `source_inventory.csv` | The sources considered for the dataset (42), with role, dependency and whether each was taken in. A record of the screening; no script reads it. |

Taxon fixes are in the species key (`_keys/General/species_key.csv`), not here: the 14 rows for Elston
2000, 2001 and 2006, Bianchi et al. 2012 and Jacobs et al. 2015 came from the retired merge's
`species_aliases_draft.csv`. Values that are not served are in `__compiled/point_decisions.csv`.
