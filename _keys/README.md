# `_keys` — shared identities, definitions, and comparison rules

`_keys` supports compilation and use of the project data. **The main reference for using compiled data is the shared set of species identities, anatomical concepts, variable definitions, and comparison/provenance rules.** Species source-label mappings form one logical table: filter its `collection` column to see a team's rows. The current author-named folders store parts of that table for compilation convenience; they are not separate authorities or the main way to browse the finished data.

## Start here when using compiled data

| Question | Shared reference |
| --- | --- |
| Which organism does this row represent? | `species_reference.csv` (`accepted_name` is the project identity anchor); `SPECIES_NAMING.md` explains resolution and taxonomic qualifications. |
| What brain structure or other variable was measured? | `anatomy_reference.csv`, `variable_definitions.csv`, `variable_catalog.csv`, and `glossary.csv`. Read the definition and unit, not just the column name. |
| Do differently named regions or measures represent the same thing? | `anatomy_crosswalk.csv`, `structure_boundary_basis.csv`, and the source-specific definitions. A shared name or ontology link alone does not establish equivalent boundaries. |
| May observations be combined, or do papers repeat the same data? | `source_relationships.csv`, the applicable method/pooling rules, and specimen records in `specimen_crosswalk/`. |

The compiled `__merging_*/` products carry the values and their source fields. The references here explain their identities and meanings; no single key replaces the source's methods or specimen provenance. **For users and reviewers, the normal task is to check these files against the paper and the compiled output, not edit them.** Record a suspected error with the affected row, source location, and reason. A correction can then be made in the authoritative input (or builder for a generated file) and checked in the regenerated output. For example, `variable_definitions.csv` is built from paper-local `reference_tables/*_definitions.csv` and other project inputs.

## During compilation: source-label keys

A source table preserves the paper's printed name or column. The species resolver reads all `_keys/*/species_key.csv` files, combines their rows in memory, and uses `(source_publication, variant_name)` to map printed names to `accepted_name` in `species_reference.csv`. Because these files share a schema and include `collection`, they could also be stored as one CSV without changing the logical mapping: filtering `collection` would recover the team view. `General` is the collection value for papers without a named collection assignment. See `SPECIES_NAMING.md`.

**Team-specific terminology is a special case.** Where a collection repeatedly uses its own structure codes or column conventions, filtering the mapping to that team saves repeated translation work. For example, Stephan-associated volume papers reuse and change structure codes; Herculano-Houzel-associated tables have recurring structure/measure labels. `Stephan/anatomy_key.csv`, `HerculanoHouzel/anatomy_key.csv`, and `Allman/anatomy_key.csv` currently store these mappings separately. They could form one filterable anatomy table once their differing schemas are aligned. They do not define the project's general neuroanatomy or prove that same-named measurements across papers have identical boundaries.

A paper does not need a new team folder merely because it has a new author. During a new-paper ingestion, the build/curation workflow places source-specific definitions and evidence in that paper's `reference_tables/` and maps any new labels into the shared compilation keys. Reviewers should check those results against the paper and report discrepancies; they need not edit either location. The current storage layout places active species rows in the corresponding collection file. Paper-local `*species_key_proposed.csv` files are proposals until reviewed and promoted to an active key.

## Cross-paper interpretation

`anatomy_crosswalk.csv` links concepts across data domains; `structure_boundary_basis.csv` records source-specific boundaries. `variable_definitions.csv` separates structure, measure, unit, and definition where available. `source_relationships.csv` records reprints, extensions, supersession, and independent remeasurements. These are the layers to use when comparing compiled values across publications. Draft or unreviewed links should not be treated as pooling instructions.

## Label names (step 34)

A label of `variable_domain.csv` names the trait (structure, measure, unit) and never the source (owner, 8 December 2026; the paragraph at the
top of `__compiled/README.md`). The source-tag convention (`_Dunn2018`, `_Kamilar2013`) belonged to the retired supplementary merge and is
retired as a naming rule, and with it the `distinct` value of the `label_policy` column of `supplementary_sources.csv` (432 rows `distinct`,
19 `shared`): no builder, check or app reads that column (searched in the code of the data repository, TraitExplorer and the restricted
repository on 8 December 2026; the only mention in live code is a comment in `__ShinyApp/app.R`). The rows stay for now: 251 notes of
`__compiled/item_columns.csv` cite a row of the file by position ("supplementary_sources.csv row N"; 67 of them a row after 202), so
removing a row would make them point at the wrong row; `build_variable_definitions.R` walks `variable_domain.csv` and uses `Measure`, `Units`,
`value_col` and `source_publication` of these rows only to find the source definition of a label it lists (a row whose label is not listed
is inert). Proposed for a later step, not done here: drop the `label_policy` column, and replace the position citations by item and column.
A source belongs to a label as a report (`__compiled/datapoints.csv.gz`, `source_relationships.csv`), not in its name. Renamed or retired
labels are listed in `__compiled/label_renames.csv`.

## Vocabulary links (added 2026-12-08, step 31)

- **`vocabulary/`** — links from this database's own terms (canonical structures, traits, cell types,
  units, measure classes, ...) to published vocabularies (Uberon, CL, PATO, UO, ...), each with its
  `relation` (`exact`, `close`, `narrow`, `broad`, `related`, `none`), `confidence` and reason; see
  `vocabulary/README.md`. The best accepted link per kind is carried into the one table
  (`structure_id`, `trait_id`, `cell_type_id`, `unit_id`, `measure_class_id`, `vocabulary_relation`;
  `__compiled/README.md`) and all of them are listed per label in `__compiled/label_vocabulary.csv`.
  An id is a pointer to a published term, not a decision that two labels are one trait.
- **`vocabulary/region_labels.csv`** (step 39) — the label key of the table's Region Comparison columns (`region`, `layer`,
  `cell_type`, `measure`; `n_printed` comes from the data points): one row per label of the eight datasets Region Comparison reads;
  the rows of Cell type, size & morphology are derived from `vocabulary/cell_morphology/cell_morphology_labels.csv` by
  `_keys/sync_region_labels.py`. See `__compiled/README.md` (*Columns*) and `vocabulary/README.md`.

## Wild/domestic pooling keys (added 2026-10-20, read-time only)

- **`species_pooling.csv`** — wild/domestic label pairs (`Sus scrofa` / `Sus scrofa domesticus`,
  `Mustela putorius` / `Mustela putorius furo`), with basis and authority. Consumed by the app's
  `cohort_species(ch, pooling =)` and the Cytosplore builder's fourth argument; no merge reads it.
  `README_species_pooling.md`.
- **`population_status.csv`** — per (source token, label): wild / domestic / mixed / unknown, with the
  evidence from the source row. Drives the `domestic_evidence` mode. Seeded by
  `build_population_status.py`; hand edits survive a re-run. `README_population_status.md`.

## App feed list (added 2026-11-23)

- **`app_feeds.csv`** — the input list of `__compiled/build_compiled.R`, which builds the one table both
  apps read (`__compiled/compiled_long.csv.gz`; see `__compiled/README.md`). One row per merge output
  ("feed"): `feed` = the key the builder uses, `path` = repo-relative file. The rows with
  `evo_m1_app = TRUE` are loaded; a feed the builder loads that has no such row, or whose file is
  missing or unreadable, stops the build and names the feed. To move or rename a merge output, edit
  `path` here and rebuild. Since 2026-11-23 neither app reads this list: `traitexplorer`, `te_label`
  and `te_loader` are no longer used by anything, and `evo_m1_dataset_label`, `evo_m1_loader`,
  `status` and `note` remain descriptive. Also read by `__trees/build_species_universe.py`.

## Display names for source datasets (added 2026-11-24)

- **`dataset_labels.csv`** — `Dataset`, `display_label`, `note`. Read by both apps, by nothing else.
  `Dataset` in the compiled table is the merge a value came from: provenance, not a category. Where an
  app lists datasets (a filter, a legend), a dataset with a row here is shown under `display_label`,
  and `note` is the help text beside the filter. A dataset without a row is shown under its own name,
  so only the catch-all needs one. Nothing in the table, the builder or a merge reads or is changed by
  this file; variables are found by `domain` and `measure_class` (`variable_definitions.csv`).

## Cross-domain structure references (added 2026-10-07, all rows `drafted`)

Started for the Finder's Coverage tab (`__Finder/README.md`); usable by any merge.

- **`label_precedence.csv`** — which dataset is served where two datasets carry the same label for the same
  species (read by `__compiled/build_compiled.R`). One row per label and pair of datasets; owner decisions.
- **`anatomy_crosswalk.csv`** — one row per concept × domain × term (domains: `volumes`, `cellcounts`,
  `cortical_areas`, `CMR`, `GLI`, `cortical_layers`). `relation` says how the term relates to the concept
  (`same`, `contains`, `part_of`, `overlaps`, …); `link_class` is `direct` or `proxy`; `boundary_basis`
  names how the term's boundary was drawn.
  **2026-10-31:** 47 rows added (domain `weights` introduced; new concepts `Olfactory_bulb`,
  `Medulla_oblongata`, `Mesencephalon`, `Pons`, `Tectum`, `Tegmentum`, `Striatum`, `Diencephalon`,
  `Telencephalon`, `Spinal_cord`, `Rest_of_brain`, `Olfactory_cortex`, `Corpus_callosum`, `Mammillary_body`)
  so that TraitExplorer's Region Comparison can pair cell counts, brain-part weights, volumes and CMR
  on the same structure. All `status = drafted`; proxy rows (`CerebralCortex` -> Neocortex,
  `Palaeocortex` -> Olfactory_cortex, `DiencephalonStriatum` -> Diencephalon) need an owner check.
  Pre-change copy: `specimen_crosswalk/audit/anatomy_crosswalk_backup_2026-10-31.csv`.
- **`structure_boundary_basis.csv`** — one row per paper × column, in the pattern of `brain_size_basis.csv`:
  dimension (2D surface / 3D volume / rate / index), boundary basis, source role, and what must never be
  pooled with it. Separates the four Smaers products (2017 Brodmann surfaces; 2017 compiled volumes;
  2011 whole-lobe volumes; 2011/2017 section-block prefrontal and frontal-motor volumes).
- **`coverage_targets.csv`** — named acquisition targets (`planned`) and unsourced gaps (`wanted`).

## Cell-count methods (added 2026-11-04)

- **`cell_count_methods/`** — how each cell number, density and ratio was counted (`methods.csv`); each
  source's method, target merge, treatment and flag (`source_methods.csv`); when methods may be combined
  in the opt-in pooled product (`pooling_rules.csv`); and the log through which experts propose changes
  (`expert_reviews.csv`). Read by both cell-count merges; checked by `_checks/check_cell_count_methods.R`.
  Summary and update procedure in its `README.md`.

## Historical origins

Some shared references began with Stephan volume keys and isotropic-fractionator cell-count mappings. They now serve a wider set of papers and data domains; their current scope should be read from the tables and build scripts rather than inferred from those origins.

## NCBI reconciliation and temporal grade (2026-10-22)

**Missing Orders continue beyond NCBI.** Follow
[`README_navigation_taxonomy.md`](README_navigation_taxonomy.md): NCBI → MDD
(mammals, including synonyms) → GBIF → ITIS → PBDB for fossils → source/specialist
literature. An NCBI miss is not a terminal classification outcome. The updater
implements this handoff and records provider attempts and source references.

The shared species reference and source-label keys carry reconciled taxids. `taxon_name` and `temporal_grade`
are separate identity attributes, returned by the R and Python species resolvers
along with NCBI name, rank, and mapping basis. Early and archaic H. sapiens
retain their project concept anchors while carrying 9606; the archaic mapping
is explicitly a published source hypothesis. Grade and specimen evidence
control aggregation, not taxid alone. See `SPECIES_NAMING.md` for the contract.

`python3 _keys/sync_ncbi_taxids.py` checks consistency against the checked-in
NCBI snapshot; `--apply` reconciles keys and records changed taxids. The
snapshot includes source URLs and the checked date. `species_grade_key.csv`
contains paper-specific grade annotations, with specimen evidence taking
precedence. `test_taxon_attributes.py` checks grade preservation, redirects,
rank corrections, R/Python agreement, and fossil merge annotations.

`ncbi_name_reports.csv` holds NCBI's name report for every species name the table and the tree use
(taxid, rank, current name and authority, the class and authority NCBI gives the name), and for every
name served for another (`asked_because`: `in use` or `served name`);
`python3 _keys/fetch_ncbi_names.py` refreshes it (`--missing` asks only about names it lacks). The table builder uses it to serve one name per NCBI
taxon (see `__compiled/README.md`, *Species names*). For names NCBI does not have,
`name_fallback_reports.csv` holds the answers of MDD, PBDB, GBIF and ITIS, one row per name and authority
(`python3 _keys/fetch_name_fallbacks.py`).
`species_name_misspellings.csv` lists the misspelt species names found in sources and transcriptions
(OCR in our transcription, printed so by the source, or in the authors' file), with the evidence and
what was done (`SPECIES_NAMING.md`).
