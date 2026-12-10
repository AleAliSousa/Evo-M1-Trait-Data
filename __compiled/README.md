# `__compiled/` — the one table both apps read

> **Naming convention for labels (owner, 8 December 2026).** A label names the trait, as `structure_measure_unit` (for example
> `Neocortex_Vol.mm3`, `Social_group_size (count)`), and never the source. A source and a year in a label (`_Dunn2018`,
> `_Kamilar2013`) was the convention of the retired supplementary merge (`label_policy` `distinct` in
> `_keys/supplementary_sources.csv`: a source-specific view of a secondary compilation, kept apart from the primary) and is retired
> as a naming rule. A source is a report of a label (its data points with their source rows, the `Source` and `Items` columns;
> primary or secondary, cited and counted once), not part of its name. A label that was renamed or retired stays findable:
> `label_renames.csv` lists each old label with the label that serves the trait now, and both apps resolve an old name through it
> (section *Old labels* below). `_checks/check_label_names.R` fails for a served label with a source and year tag that is not on
> `_checks/label_name_allow.csv` (the labels of the step-35 pooling groups, each due in step 35); `_checks/check_label_renames.R`
> fails for a registered old label that is still served or a target that is not.

`compiled_long.csv.gz` is the single feed from this database to the apps. The Evo-M1 app
(`__ShinyApp/app.R`) and TraitExplorer take every trait value from it. Neither app reads a
`__merging_*/..._long.csv` file for trait values any more (TraitExplorer's Region Comparison tab is
the one exception; see its README).

| File | What it is |
|---|---|
| `build_compiled.R` | Builds the table. It holds the loader that used to run inside `app.R` at every start-up, moved here line for line, so the values are the ones the app has always shown. |
| `item_columns.csv` | The map of the one route: one row per source column that is served from data points (see below). Written by hand. |
| `datapoints.R` | The one route: reads the map, makes the data points, applies the rules, returns one row per species and trait. Sourced by `build_compiled.R`. |
| `region_columns.R` | The five Region Comparison columns (step 39): reads `_keys/vocabulary/region_labels.csv` and the served data points and returns `region`, `layer`, `cell_type`, `measure` and `n_printed` for every row of the table. Sourced by `build_compiled.R`; rules in its header and in *Columns* below. |
| `point_decisions.csv` | Written by hand: decisions about single data points (role, cited work, not served), each with its reason, evidence, who decided and when. |
| `trait_definitions.csv` | Definitions of traits the one route serves whose definitions lived in a merge folder (picked up by `_keys/build_variable_definitions.R` like any `*_definitions.csv`). |
| `supplementary_label_definitions.csv` | Definitions of the pooled labels of Additional published datasets (moved from `__merging_supplementary/` in step 27; found by `_keys/build_variable_definitions.R` like any `*_definitions.csv`). |
| `laterality_known.csv` | Written by hand (step 28): the route's hemisphere register: source columns a source printed as 2 x one hemisphere (`doubling` by_source; `none` for an exception), keyed by item, value column, trait and printed species; a dataset whose `_keys/hemisphere_basis.csv` row names this file takes its `Hemispheres` marks from the served data points. |
| `derived_traits.csv` | Written by hand (step 28): traits computed from other traits: a selection (rule `first`, e.g. Brain mass (measured or estimated from volume)) or a pooled trait (rule `mean`, Combined brain size: the plain mean of the members' counted reports, each times its factor; one work counts once). No new data points. |
| `brain_size_definitions.csv`, `brain_mass_estimates_definitions.csv` | Definitions of the Combined brain size and Brain mass estimate labels (moved from `__merging_brain_size/` and `__merging_brain_mass/reference_tables/` in step 28; found by `_keys/build_variable_definitions.R` like any `*_definitions.csv`). |
| `volumes_definitions.csv`, `cell_counts_isotropic_fractionator_label_definitions.csv` | Definitions of the Brain-structure volumes and Cell counts labels (moved from `__merging_volumes/` and `__merging_cell_counts_isotropic_fractionator/` in step 29; found by `_keys/build_variable_definitions.R` like any `*_definitions.csv`). |
| `derived_constants.csv` | Written by hand: the constants of values the project computes from printed numbers (fossil brain glucose, step 25), each with its kind (printed, fitted, derived, assumed), inputs and method; `_checks/check_fossil_bgu_constants.R` recomputes them. |
| `datapoints.csv.gz` | Written by every build: every data point of the one route, as printed, with its species, trait, source row and status. The provenance table. |
| `subspecies_register.csv` | Written by every build: each subspecies filed under a species, with counts, and the three-word labels that are not filed. |
| `species_names.csv` | Written by every build: every name that is served under another name (the hand-kept aliases, NCBI's homotypic synonyms, the answers of MDD, PBDB, GBIF and ITIS for names NCBI does not have, and spellings of one name), with the name it is served as and why (`basis`). Both apps read it to match their own keys, the tree and the cohorts to the table. |
| `species_name_register.csv` | Written by every build: every name the table received that NCBI does not list as current, with what was done and why (joined; not joined, and why; not in NCBI). |
| `label_vocabulary.csv` | Written by every build (step 31): one row per variable label, listing every accepted link of its terms to a published vocabulary (`_keys/vocabulary/vocabulary_links.csv`) with `relation` and `confidence`. The table carries only the single best link per kind (see *Columns*); this file carries all of them. |
| `label_renames.csv` | Written by hand (step 34; filled with `make_label_renames.py`; the build never rewrites it): every label that left the table, with the label that serves the trait now (`kind` `rename` or `folded`: `new_label`; `retired_copy`: `replaced_by`, a label or `derived: A + B`), the step, the reason and the date. Both apps and `_checks/check_label_renames.R` read it. |
| `make_label_renames.py` | Fills `label_renames.csv` from lists (the audit, a step's rename list and copies list). Standard library only; run by hand, never by the build. |
| `species_label_decisions.csv` | Written by hand (steps 36 to 38; the build never rewrites it): the register of the species-name audit, one row per printed species label the audits looked at (385 in step 36, 484 more in step 37: 869; step 38 changes the rows of the labels that lost their only served value): `action` (resolved, filed_as_subspecies, renamed_genus, removed_from_species_column, kept_as_printed, undetermined, deferred_medium_or_low), `target`, `step`, `category`, `confidence`, `reason`, `audit_track` and, for a filed name, `subspecies_value`. `_checks/check_species_labels.R` reads it against the table and the data points. |
| `compiled_long.csv.gz` | The output: one row per species × variable × dataset value. Gzip, because the plain CSV is 57.9 MB (4.3 MB zipped on 8 December 2026, before the vocabulary columns; the build prints the current sizes). UTF-8, LF line ends. |

## Old labels (renamed or retired)

A label that left the table is listed in `label_renames.csv` (one row per old label: `old_label`, `new_label`, `step`, `kind`, `reason`,
`replaced_by`, `date`). `kind` is `rename` (same data, new name), `retired_copy` (the label repeated data that another label serves; the
report stays a relay of the primary where a citation or the same item links it) or `folded` (pooled into `new_label`). For a retired copy
`replaced_by` is the label that serves the trait now, or `derived: A + B` when the trait is computed from other labels. A target may itself
be an old label of a later step: follow the rows to the end. The apps do this (an old name typed in a search box, or an address
`?label=OLD`, several labels separated by `|`, opens the label that serves the trait now and says that it was renamed). A script that
filtered on an old name does the same in a few lines:

```r
ren <- read.csv("__compiled/label_renames.csv", check.names = FALSE, na.strings = character(0))
now <- function(x) { for (i in 1:10) { j <- match(x, ren$old_label); if (is.na(j)) return(x)
                      x <- if (nzchar(ren$new_label[j])) ren$new_label[j] else ren$replaced_by[j]
                      if (startsWith(x, "derived:")) return(NA_character_) }; x }   # NA: computed from other labels
```

```python
import csv
ren = {r['old_label']: r for r in csv.DictReader(open('__compiled/label_renames.csv', encoding='utf-8'))}
def now(x):
    for _ in range(10):
        r = ren.get(x)
        if r is None: return x
        x = r['new_label'] or r['replaced_by']
        if x.startswith('derived:'): return None   # computed from other labels
    return x
```

## Columns

The 14 columns the app's `compiled` table has, in its order: `Species`, `Dataset`, `Variable`,
`Value`, `Value_num`, `Source`, `Items`, `Source_details`, `Teams`, `N_sources`, `Variable_raw`,
`Unit`, `Unit_raw`, `population_verdict`. Then two category columns, one name column, one
note column, six vocabulary columns (step 31) and five Region Comparison columns (step 39):

- `domain` and `measure_class`: the two tiers of the app's variable picker, from
  `_keys/variable_definitions.csv`. A label with no row there is `Unclassified`; a blank class is
  `other`.
- `Subspecies`: empty, or the subspecies name the value was filed under. `Species` then holds the
  species (`_keys/species_pooling.csv`, `axis = subspecies`; rule in
  `_keys/README_species_pooling.md`). By default (owner, 26 November 2026) a name that the house
  resolver files as a subspecies of another species (`species_basis` `subspecies_assign`) is filed
  under that species even where the pooling key does not list it; domestic or feral forms and
  species groups are not (they await a decision; see `subspecies_register.csv`).
- `Hemispheres`: empty, or how the value relates to the hemispheres measured:
  `2 x one hemisphere (doubled by this project)`, `2 x one hemisphere (doubled by the source)`,
  `mean of sources, one of them 2 x one hemisphere (doubled by that source)`, or
  `one hemisphere (as measured)` for the label with a one-side token (`_unilateral_`, `_left_`, `_right_`
  after the structure and before the measure word). Filled from each merge's flags
  file as listed in `_keys/hemisphere_basis.csv`; rule in `_keys/README_hemisphere_basis.md`.
- `structure_id`, `trait_id`, `cell_type_id`, `unit_id`, `measure_class_id` (the ontology term id, for
  example `UBERON:0001234`, taken from OLS) and `vocabulary_relation`. They come from
  `_keys/vocabulary/vocabulary_links.csv` through the label's terms (`vocabulary_term_labels.csv`):
  each id column holds the single best accepted link of that kind for the row's label, chosen by
  relation (`exact` > `close` > `narrow` > `broad` > `related`), then confidence (`high` > `medium` >
  `low`), then file order. A label whose term has no row, a `none` link and the rejected link give
  an empty id. `vocabulary_relation` gives the relation of each id present, as `kind:relation`
  pairs joined by `;` (for example `structure:exact;unit:close`), so a user can keep the `exact`
  and `close` links only. The ids are links, not identities: two labels with the same id are not
  thereby the same trait (`_keys/README.md`). Every accepted link, all kinds and the reason for each,
  is in `label_vocabulary.csv`. The columns are the last in the file, after `Hemispheres`; apps that
  name the columns they read are not affected by them.
- `region`, `layer`, `cell_type`, `measure` and `n_printed` (step 39; owner, 10 December 2026): the columns Region Comparison needs,
  the last five in the file, after `vocabulary_relation`. All text; a blank is an empty string. They are filled for the cells of eight
  datasets (Brain-part weights, Brain-structure volumes, Cell counts, Cell type, size & morphology, Cerebral metabolic rate, Cortical
  areas & surfaces, Cortical layer thickness, Grey-level index) and blank for every other cell; an old reader that selects columns by
  name is not affected.
    - `region`, `layer`, `cell_type`, `measure` are properties of the label, from the hand-kept key
      `_keys/vocabulary/region_labels.csv` (label, dataset, region, layer, cell_type, measure, and `source`: where each element
      comes from), found by label and dataset; the build stops if a cell of the eight datasets has no row there. `region` is the
      label's own structure as the Region Comparison tab takes it from the label today (it keeps `_left`, `_right` and the layer
      tokens of volume labels, which separate regions in the tab), so that the anatomy crosswalk join (`_keys/anatomy_crosswalk.csv`,
      `domain` and `term`: the region, or the label itself for volumes, Cell counts and cortical areas) keeps working. `layer` is a
      cortical layer or stratum where the label has one, else blank; cell morphology carries the vocabulary's words `not reported`
      and `not applicable` as they stand. `cell_type` is the class the quantity is about (for Cell counts the class counted, from the
      measure code; blank for masses, lengths and percents of mass). `measure` is the quantity (`Vol.mm3`, a Cell counts code such as
      `N.n`, `CMRgl`, `absolute thickness (newborn)`, `spine_count` ...). The key's rows for Cell type, size & morphology are
      derived from `_keys/vocabulary/cell_morphology/cell_morphology_labels.csv` by `_keys/sync_region_labels.py`; that file stays
      the one place where they are kept. `_checks/check_region_columns.R` checks the key, the columns and `n_printed`.
    - `n_printed`: the sum, over the reports that enter the served cell, of the sample sizes those reports print. A report's size is
      the sum of the printed `n` of its served data points of the cell (`datapoints.csv.gz`, status `served`, column `n`); a report
      that prints none adds nothing (a report whose points of the cell only partly print `n` adds the printed ones); where no report of the cell prints one the cell is blank (about four cells in five). Where only
      some of a cell's reports print `n` the value is the sum of those that do, so it understates the cell (`N_sources` says how many
      reports there are); the build prints how many such cells there are. A derived cell (a sum of parts, a ratio, a fill-only mass)
      has no served data point of its own and is blank. A whole number is written as an integer, any other with its decimals. It is
      not a count of animals: printed `n` counts animals, cells, neurons or hemispheres according to the source column, and two reports
      may share animals. `EVOM1_REGION_COLUMNS=off` builds the table without these five columns.

`Species` is one name per NCBI taxon (owner, 26 November 2026; see *Species names* below).
`Dataset` names the merge a row came from (28 values). Missing cells are `NA`; text is always
quoted, so an empty string stays distinct from missing (the six vocabulary columns and the five Region Comparison columns are never `NA`:
a missing id is an empty string, as in `Subspecies` and `Hemispheres`). Rows are ordered by `Species`, then
`Variable`, in byte order; ties stay in feed order.

## Input

The feeds listed in `_keys/app_feeds.csv` (rows with `evo_m1_app = TRUE`): that list is now the
builder's input list. To add, move or drop a merge output, edit its row there and, for a new kind
of table, add its loader in `build_compiled.R`. A feed the builder loads that has no row, or whose
file is missing or unreadable, stops the build and names the feed. The builder also reads six
keys (`species_display_aliases.csv`, `species_pooling.csv`,
`population_status.csv`, `variable_definitions.csv`, `label_precedence.csv`, `hemisphere_basis.csv`)
and the flags files the last one lists (for a dataset on the route, `__compiled/laterality_known.csv`),
and `__compiled/derived_traits.csv`. Since step 29 the only feed is the trait table
(`__ShinyApp/data/evom1_traits_long.csv`, written by `__ShinyApp/build_data.R`; not a merge).

## The one route: data points (since step 16, 25 November 2026)

The merge folders are being retired, trait by trait, in favour of one organization of data points
(owner, 25 November 2026). A trait whose sources are listed in `item_columns.csv` is built here, not
in a merge folder:

1. **Map** (`item_columns.csv`): one row per source column: the registered item (or a `path` for a
   table that is not registered), the species column, the value column, the trait label and unit,
   the role (a literal, or an expression over the row), the cited work (`cites`: a literal, a column
   or an expression; blank when the point names none), the hemisphere (`R`, `L`), and optionally
   specimen and n columns. Where the species column is the item builder's
   identification (a table that prints common names), `printed_col` names the column as printed; the
   data point keeps both (`species_printed`, `species_named`) and the resolver reads the second. `species_col`, `value_col` and `n_col` take a
   column name or an R expression over the table's columns; a value computed by an expression says
   so in `derived`. `label` may contain `{column}` placeholders. `dataset` keeps the old dataset name
   for now, because both apps still offer it as a filter. `value_type` is `number` (the default),
   `text` (a category such as a diet or activity class, served as words) or `interval` (a value the
   source prints as an interval or a bound, `10–20`, `>1000`: served as printed, not as a number, in
   a label whose other points may be numbers; owner, 3 December 2026). A compilation's numbered
   references are mapped to one key per work in `cites` (from its `reference_tables/*_references.csv`),
   so one work relayed by two compilations counts once.
2. **Data points** (`datapoints.csv.gz`): one row per mapped source cell that holds a value, as
   printed. Nothing is averaged at this stage.
3. **Rules**, the same for every data point, in this order:
   - *Species* from the house resolver (`_keys/resolve_species.R`, which applies the species key's
     per-source decisions); a subspecies keeps its printed name so the subspecies rule below files it.
   - *Point decisions* (`point_decisions.csv`): a role or cited work set for one point, or a point
     not served. A decision acts on the points of its item, printed species and column (and printed
     value, if given); a filled `trait` limits it to that trait (step 27b), for long tables whose one
     value column feeds several traits.
   - *Which report counts* (owner, 26 November and 3 December 2026; step 26): a row of
     `_keys/source_relationships.csv` adopted by a step (`route_step`) sets aside, in the cells its
     `route_traits` (and `route_species`, if filled) cover and where the winner offers a value, the
     report it replaces: `supersedes` the later report counts; `reprints` / `derives_from` the earlier,
     primary report; `extends_sample` the more complete later report (proposed). The reports set aside
     stay data points with status `superseded`, `reprinted`, `derived` or `extended` (`same_as` names
     the report that counts and the pair), and `Source_details` names them. A point the map already
     declares a relay of the winner (`cites`) is left to the same-data rule. A paper is matched to the
     data points by the map's `source_publication` (and to relays by `cites`).
   - *Same data* (owner, 24-25 November 2026: a copy counts once). Values agree when they are within
     0.5 % of each other. A secondary point that cites a work with a report here is `same_data` if it
     agrees with that report or one of its specimens, else `differs_from_cited_source` (not served).
     Secondary points that cite a work with no report here form one report on its behalf when they
     agree; when they differ, each relaying item is its own report, named
     `<work> via <item> (relays differ)`. A secondary point that cites nothing is `same_data` if it
     agrees with another report or one of its specimens; if it differs from every other report it is
     `differs_from_other_reports` and not served (owner, 25 November 2026). With no report here,
     compilations that agree form one report, and compilations that differ each count, named
     `<item> (source not given; compilations differ)` (owner, 26 November 2026: their mean, marked).
     Text values are the same when their words are (case and spacing aside). A number and an
     interval are the same data when the number lies in the interval (within 0.5 % of its bounds).
   - *Species value*: a report's value is the mean over its source rows of the row means (the
     hemispheres of one brain are averaged first); the served value is the **plain mean of the
     independent reports** (owner, 25 November 2026; arithmetic mean everywhere, 26 November 2026).
     A text trait is served as words: reports that agree give one value; reports that differ give
     all their values, sorted and joined by `; `, and `Source_details` says `the reports differ`
     (`the values differ` when the values come from one report) (owner, 26 November 2026). A species
     value from interval reports alone is the printed interval; with numbers from other reports every
     report's value is listed the same way (owner, 3 December 2026). `N_sources` is the number of reports.
   Every data point keeps its `status`, the `report` it belongs to and, for a copy, `same_as`.
4. The rows join the merge rows and get the same treatment as every other row (display aliases,
   Hemispheres, subspecies rule, population verdict, keys).

Moved so far: cerebral surface and folding (Heuer et al. 2019), cerebellar folding (Heuer et al. 2023,
Ashwell 2020), grey-level index (Palomero-Gallagher & Zilles 2018, Semendeferi et al. 1998 and 2001,
Sherwood et al. 2004, Zilles et al. 1986) in step 16; gyrification index (Zilles et al. 1989 and
2013, Manger et al. 2012, Lewitus et al. 2014 Tables S1 and S8) in step 17; cell counts in tissue
sections (Munger et al. 2022), M1 cortical layer thickness (Jacobs et al. 2015 and 2016, Johnson et al.
2016, Peruffo et al. 2019; newborn animals under their own `_newborn` labels, owner, 26 November 2026),
brain-part weights (Latimer 1942 and 1956, Herculano-Houzel et al. 2015, Kverkova et al. 2018) and
claustrum & cerebellar anatomy (Smaers et al. 2011 and 2013) in step 18; ecology (Wilman et al. 2014,
EltonTraits; Galán-Acedo et al. 2019, diel activity) and sleep & torpor (Eagleman & Vaughn 2021,
Herculano-Houzel 2015, Lyamin et al. 2008, Ruf & Geiser 2015) in step 19; postcranial anatomy, hand use and
limb function (Baker et al. 2025, Caspar et al. 2022, Dupont et al. 2026, Granatosky 2018, Heffner & Masterton
1975 and 1983, Iwaniuk et al. 1999, Wimberly et al. 2021) and cell type, size & morphology (Armstrong 1979,
Bianchi et al. 2012, Butti et al. 2009, Elston 2000, Elston et al. 2001 and 2006, Falcone et al. 2019, Hakeem
et al. 2009, Jacobs et al. 2015 and 2018, Nguyen et al. 2019, Nimchinsky et al. 1999, Nudo et al. 1995, Raghanti
et al. 2015, Sherwood et al. 2003; its vocabulary is in `_keys/vocabulary/cell_morphology/`) in step 23;
behaviour (Baker et al. 2025, Bortoff & Strick 1993, Caspar et al. 2022, Granatosky 2018, Heffner & Masterton
1975, Heldstab et al. 2016, Iwaniuk et al. 1999, ManyPrimates 2022, Medina-González 2026, Reader et al. 2011,
Schniter & Peñaherrera-Aguirre 2026, Wimberly et al. 2021), social composition, mirror tests & play (Bartlett
2003, Carnes et al. 2011, Chang et al. 2015 and 2017, Gallup 1970, Inoue-Nakamura 1997, Kerney et al. 2017,
Lindenfors et al. 2007, Mallavarapu 2001, Plotnik et al. 2006, Posada & Colell 2007, Povinelli et al. 1993, Reiss &
Marino 2001, Suarez & Gallup 1981, Suddendorf & Collier-Baker 2009) and taste performance (Laska et al. 2003,
2008 and 2009, Norlén et al. 2019, Redín-Hurtado et al. 2023, Simmen & Charlot 2003, Simmen & Hladik 1998) in
step 24; endocranial volume (Isler et al. 2008, Powell et al. 2017, Seymour et al. 2015, Caspar et al. 2022, Heldstab
et al. 2016, Weisbecker et al. 2013), cerebral metabolic rate (Kaufman 2004 and Karbowski 2007, their cited works keyed
per work; Heiss et al. 2004; the primary works Bouilleret et al. 2000, Buchsbaum et al. 1989, Chugani et al. 1987,
Heiss et al. 1985, Kennedy et al. 1978, Nemoto et al. 1994, Noda et al. 2002, Palombo et al. 1990, Passero et al.
1981), cortical areas & surfaces (Brodmann 1913, Campos & Welker 1976, Catania et al. 1999, Catania & Remple 2002,
Changizi 2001, Changizi & Shimojo 2005, Collins et al. 2010 and 2016, Demirci et al. 2023, Huffman et al. 1999,
Krubitzer & Kaas 1990, Krubitzer et al. 1997, Mota & Herculano-Houzel 2015, Mota et al. 2019, Preuss & Kaas 1996,
Sarko et al. 2011, Smaers et al. 2017, Turner et al. 2016, Van Essen & Drury 1997, Young et al. 2013), fossil brain
glucose (estimates the project computes from Seymour et al. 2017, Boyer & Harrington 2018, Kochiyama et al. 2018 and
Heiss et al. 2004; species means, the specimens kept as data points; owner, 4 December 2026) and sensory performance
(the Heffner laboratory's papers, Koay et al. 1998, Veilleux & Kirk 2014, van Haarlem et al. 2026) in step 25
(`__merging_endocranial_volume/` kept `endocranial_volume_unfiltered.csv` for Combined brain size until step 28);
body mass and basal metabolic rate (dataset Body; `__merging_body/` removed) in step 26, with the first rows of
`_keys/source_relationships.csv` (`route_step` 26: the Stephan series' body weights); brain mass (dataset Brain mass,
one label per measurement basis; `__merging_brain_mass/` removed), the selection label and Combined brain size as
derived traits (`derived_traits.csv`; `__merging_brain_size/` and `__merging_endocranial_volume/` removed) and the
route's hemisphere register (`laterality_known.csv`) in step 28; brain-structure volumes and cell counts (datasets
Brain-structure volumes and Cell counts; `__merging_volumes/` and `__merging_cell_counts_isotropic_fractionator/`
removed; their vocabularies in `_keys/vocabulary/volumes/` and `_keys/vocabulary/cell_counts_isotropic_fractionator/`),
with the derived sums, products and ratios of `derived_traits.csv` and values doubled by this project in the
hemisphere register, in step 29. No merge feeds the table after step 29.
A value the project
computes from printed values (Sherwood's supragranular and infragranular means; Kverkova's part masses,
brain mass times the printed volume fraction; milligrams printed, grams served) is marked `derived`
in the data points and in `Source_details`; the printed values it comes from are served too.

## Species names: one name per NCBI taxon (since step 20, 26 November 2026)

The house resolver (`_keys/resolve_species.R`) turns each printed name into the project's name. The
builder then serves every species under one name per NCBI taxon: a name that NCBI Taxonomy lists as a
**homotypic synonym** or as the **basionym** of a species (same type, a genus moved or a spelling) is
served under NCBI's current scientific name, e.g. *Saguinus fuscicollis* → *Leontocebus fuscicollis*
(NCBI 9487). The hand-kept `_keys/species_display_aliases.csv` applies first.

- NCBI's answers are in `_keys/ncbi_name_reports.csv` (one row per name the project uses: taxid, rank,
  current name and authority, how NCBI classes the name and the authority it gives it), written by
  `_keys/fetch_ncbi_names.py`. Nothing is looked up at build time; refresh with
  `python3 _keys/fetch_ncbi_names.py` (needs access to api.ncbi.nlm.nih.gov).
- Evidence is required, because NCBI's synonym lists contain errors (it lists *Neacomys musseri* Patton
  et al. 2000 under *Pseudohydromys musseri* (Flannery, 1989)): both authors given, the same year, and the
  same first author or the same epithet (one year apart only if both agree); where NCBI gives no
  author, the same epithet.
- **The same epithet** means the same however spelt: the variant spellings the zoological code treats as
  one name (ICZN Art. 58: ae/oe/e, ei/i/y, c/k, f/ph, aspirated or not, single or double consonant, ct/t,
  i/j, u/v, -i/-ii, -ae/-iae, -orum/-iorum, -ensis/-iensis) and the gender endings of Art. 34.2
  (-us/-a/-um, -is/-e, -er/-ra/-rum). No two valid species of MDD v2.5 (6,904), nor of NCBI's current
  species names in `_keys/ncbi_name_reports.csv` (7,065), share a genus and this key. (Until step 21 the
  comparison cut -ra and -a alike, so *Macaca maurus* was not joined to *Macaca maura*.)
- **A spelling of NCBI's current name** (same genus, same epithet key) is served under it, whatever
  NCBI's label: NCBI files some -i/-ii spellings as heterotypic synonyms of the same taxon (*Callithrix
  kuhli* under *Callithrix kuhlii*, taxid 867363). Since step 21.
- Not joined, and listed in `species_name_register.csv`: heterotypic synonyms (lumps, awaiting the
  owner's decision), names NCBI holds at subspecies rank (the subspecies rule files them), names with
  more than one NCBI record, common names, the *sensu lato* concepts of
  `_keys/specimen_crosswalk/taxon_concept_registry.csv`, names `_keys/species_pooling.csv` files as a
  subspecies (the owner's key wins), and names NCBI does not have (NCBI lists only taxa with sequence
  records).
- **Names NCBI does not have** (since step 21) go down the house ladder of
  `_keys/README_navigation_taxonomy.md`: the Mammal Diversity Database (MDD), the Paleobiology Database
  (PBDB), GBIF, ITIS (`_keys/name_fallback_reports.csv`, one row per name and authority asked, written by
  `_keys/fetch_name_fallbacks.py`). The first authority with a decisive answer decides. MDD (mammals, curated
  as current taxonomy): a name of the same type (a recombination or misspelling of the valid species' own
  name) is served under MDD's valid name. PBDB, GBIF and ITIS: a name of the same type (PBDB: recombined,
  objective synonym, replacement name, misspelling; GBIF with the evidence rule above; ITIS: original or
  subsequent combination, misspelling) is joined only when it unites it with a name the project already
  uses; a single name is not renamed to their choice (their accepted names are older combinations for
  some fossils, e.g. PBDB *Macropus goliah* for *Procoptodon goliah*). Junior (subjective) synonyms, fuzzy matches and
  names with two candidate species are listed, not joined. A name the ladder serves is itself checked
  against NCBI (`asked_because = served name` in `_keys/ncbi_name_reports.csv`; only names with
  `asked_because = in use` count as names the project uses).
- **Spellings of one name among the names in use** (since step 21): after the joins above, two served
  names of one genus with the same epithet key are one name spelt two ways (*Lagothrix lagothricha* of
  MDD and *Lagothrix lagotricha* of NCBI; *Alouatta palliatus* and *Alouatta palliata*). A name NCBI has
  no record of is served under the one NCBI current name of its spelling or, where NCBI has none, under
  the one MDD valid name. A name NCBI has a record of keeps NCBI's answer; two NCBI current names, or two
  MDD valid names, are never joined.
- **Probable typing errors** are listed, not joined: a name that no authority has, one or two letters
  from an NCBI current name of its genus that the project uses (*Capra hirous*, *Lepus califomicus*), is
  marked in `species_name_register.csv` with the name it probably means; a correction goes into
  `_keys/species_display_aliases.csv` once the source is checked.
- Data points are renamed before the rules, so two reports of one species under two names are compared
  as one species (`species_resolved` in `datapoints.csv.gz` keeps the resolver's name). Rows of a merge
  are renamed as they are; where a merge served both names, both rows stay until that merge moves to
  data points. Hemisphere flags stay on the row of the name the merge flagged.

**Genus-level labels, non-taxa and the register (step 36, owner, 9 December 2026).** A printed name that is a bare genus ("Calanus", "Acartia"; deCastro 2025 and Crile & Quiring 1940, 42 labels) is served in the house form `Genus sp.` through one row per printed name in `_keys/General/species_key.csv` (basis `unspecified_in_source`, or `spelling` for the misspelt Undinulla and cyclosalpa); the printed name stays in `species_printed` and `species_named` of `datapoints.csv.gz`, and where the form already is a label (`Placus sp.`, `Peromyscus sp.`) the values meet by the route's rules. A printed name that is not a taxon (a family, a larval stage, "Unknown", a group of species, genus-level states; 12 labels) leaves the Species column: its data points stay in `datapoints.csv.gz` with their printed name and the status `not_served: not a species-level taxon: ...`, set by rows of `point_decisions.csv` (`serve` no), so a derived or pooled label does not count them either. `species_label_decisions.csv` lists all 385 labels of the audit with what was decided (applied: the audit's high-confidence resolutions and filings, the owner's decisions on domestic and feral forms, the genus form and the removals; not applied and listed: the medium and low calls, the undetermined labels and the labels kept as printed), and `_checks/check_species_labels.R` fails if a label the register moved is still served as a Species label, if a target is not a Species label of the table or a name of `_keys/species_reference.csv` (for a filed name: a Subspecies value of the target's rows), if two entries collide, or if a removed label has a served data point.

**Step 37 (owner, 9 December 2026): the species labels no authority files.** The 484 labels the register of names marked as unknown to every authority, as a probable typing error or near spelling, as a GBIF synonym without evidence, as a name with another NCBI author, or as not a binomial, and the older `Genus sp.` labels, were read by five audit tracks. Applied: the 200 high-confidence resolutions (one row per printed name and source in `_keys/General/species_key.csv`, `_keys/Stephan/species_key.csv`, `_keys/HerculanoHouzel/species_key.csv` and `_keys/Ashwell/species_key.csv`, the same mechanism as step 36; the note of each new row starts with `step 37`; Microtus fortis has one alias row in `_keys/species_display_aliases.csv` so that Alexandromys fortis keeps its tree tip), the 12 labels that belong to no species (the deCastro larvae and groups, Orchid Bee, Chiroptera sp., Hylobatidae sp., Soricidae sp.: rows of `point_decisions.csv`, same status text as in step 36, which now names exactly the labels that leave the column) and the two genus forms `Bufo sp.` and `Pipistrellus sp.`. Not applied and listed in the register: 76 medium or low calls (`deferred_medium_or_low`, among them 43 genus form variants such as `Alouatta spp`), 32 undetermined labels, and the labels kept as printed, among them `Pan sp.`, `Homo spDenisova` and `PeroryctinaeGen spA`, whose values are inferred or stand-in values (left to step 38). Readers of species names: both apps (`species_names.csv`, `_keys/species_taxonomy.csv`), `_keys/build_species_taxonomy.py`, `__trees/` (`species_universe.csv` and the tip tables, not rebuilt) and the restricted repository's files that name the labels.

## What is not served

A label that `_keys/variable_definitions.csv` marks `is_measurement = False` is a note about the data
(for example the species name as printed, or the basis on which a name was resolved), not a
variable. Its rows are not served; they stay on record in the file they came from.

## One value per label and species

Where two datasets carry the same label for the same species, `_keys/label_precedence.csv` says
which one is served: one row per label and pair of datasets. The yielding dataset keeps the species
the winner lacks. A row naming a label or dataset that is not served stops the build.

## Building

```bash
Rscript __compiled/build_compiled.R            # writes __compiled/compiled_long.csv.gz
Rscript __compiled/build_compiled.R . /tmp/x   # same table into /tmp/x, repo untouched
```

- `__ShinyApp/build_data.R` runs it as its last step, so the updater (`__shinyapp_update.R`)
  regenerates the file before every push; with `--no-build` the updater runs the builder alone.
- The sweep (`_run_all_scripts_v2.R`) runs it after the merges.
- `_checks/check_compiled_current.R` rebuilds into a temporary folder and fails if the committed
  table or data points differ. Run it before a push made by hand.

The apps read the file from GitHub, so a change to a merge or a key reaches them only when the
rebuilt file is pushed. The output does not depend on the session locale; two runs on the same
inputs give the same bytes.

Two blocks in the builder are marked "copy of app.R" (species aliases and the pooling key, which
the app still needs for its cohort views). If you change one, change the other.

`label_decisions.csv` (step 30) holds the owner's decisions on pairs of labels: two separate traits
(`keep_separate`) or one structure under two names (`structure_alias`); 16 rows from the retired
`_keys/variable_canonical.csv`. The builder does not read it; both apps show it in the Decision column of the
trait reconciliation tab. A supersede is no longer a key row: map the column under its compiled label, or add a
fill-only derived trait (`derived_traits.csv`, rule first, fill yes).
