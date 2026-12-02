# Dataset Builder

Repository-level tooling for Evo-M1-Trait-Data.

## Purpose

- audit a dataset item against the 4-file convention before building
- run the item's build script in an isolated environment
- validate all 7 hard invariants after the build

## Entry point

Source the single loader from any working directory:

```r
source("_tools/dataset_builder/load_dataset_builder.R")
```

The loader resolves its own path and loads the shared file-selection rules,
audit, builder and validator. These tools use `readxl` for the registry,
`stringi` for Unicode filename matching and `fs` for physical file identity.

```r
root <- repo_root()   # walks up from getwd() to the __ReadMe.xlsx sentinel
```

## Workflow

```
source("_tools/dataset_builder/load_dataset_builder.R")

audit_dataset_item(item_dir, item_name = item_name)
    ↓
build_dataset_item(item_dir, item_name, dry_run = TRUE)
    ↓
build_dataset_item(item_dir, item_name, dry_run = FALSE)
    ↓
# validate_dataset_item() is called automatically inside build_dataset_item();
# it can also be called directly for spot-checks.
```

## Pre-build audit

Use `audit_dataset_item(item_dir, item_name = item_name)` to check one item.
The frozen input can be a conventional `<Item>_snapshot.*` or the file
specified in the registry’s snapshot-filename column. A declared relative path
selects that file within the paper folder. A bare filename must be unambiguous.
The item CSV, frozen input and registered public TSV each have a distinct
role. Two independent files can contain identical bytes.

The returned `files` table identifies the paths counted as `frozen_source`
and `analysis_csv`. The `source_status` entry explains a missing or ambiguous
input, a multiple-file declaration or an input that resolves to an analysis
output. These checks locate files. Source fidelity, extraction provenance,
observation level, units and definitions require comparison with the evidence,
item reader and dictionary.

The existing `audit_dataset_item(item_dir)` call summarizes the paper folder.
Its counts can combine several items. Alongside registered items, it can
identify conventional snapshots and top-level item readers with matching CSVs.
Supply `registry_file` for a registry stored elsewhere. Without a registry,
a native file under an arbitrary name may require manual identification.
Local TSVs matching registered public filenames are flagged as possible export
copies. A declared frozen TSV is recorded as evidence. Other local TSVs are
listed under `review_tsv` for their role to be checked in the item README.

## Hard invariants checked (validate_dataset_item)

1. **csv** — analysis CSV exists inside the paper folder
2. **tsv** — public TSV exists in `__Public/comparative-data/`
3. **readme** — README.md (or *.README.md) exists inside the paper folder
4. **definitions** — `reference_tables/*_definitions.csv` exists
5. **frozen_source** — the supplied frozen representation exists as a file
   distinct from the local CSV and public TSV, including through symbolic and hard links.
   A born-digital author download can keep its original filename and bytes.
6. **registry_row** — item is found in `__ReadMe.xlsx` by `Item name` (never row number)
7. **tsv_name_match** — TSV file name equals `paste0(Item encoded, ".tsv")`
   - includes **no_trailing_underscore** guard: an `Item encoded` ending with `_`
     indicates a blank source column in the registry (empty-col-D failure mode)

Optional invariants return `SKIP` when the corresponding argument is not supplied.

## Errata (invariant 8)

A paper folder may carry `reference_tables/<Paper>_errata.csv` — one row per
discrepancy between our transcription, the print, or two publications
(`ERRATA_CONVENTION.md`). `validate_dataset_item()` fails on a malformed file
(`errata_file_valid`; `SKIP` when absent). After editing the file run
`render_errata(paper_dir)` to regenerate the README `## Errata` block and the
definitions-file notes; never edit those renderings by hand. Repo
transcription errors are fixed in the build `.R`, not the CSV, and logged as an
errata row.

## Table checks (reported by the item's reader)

Where a table prints its own totals, the item's build script checks the table
against them and leaves a `table_checks` data frame (build HOWTO §7a).
`build_dataset_item()` attaches it to the report as
`attr(report, "table_checks")` and, in verbose mode, prints the checks that did
not pass. It never changes data or the invariant statuses; a build script with
no `table_checks` is simply not assessed (most tables have nothing to check).

## Reference documents

- `reference_chains/README.md` — `resolve_reference_chains.py`: paper-level citation graph
  (C → B → A) over every item's reference list, resolved to root references; its
  `findings/REVIEW_QUEUE.csv` (queues R / M / K) feeds the errata workflow like a `*_refs_check` queue.

Step-by-step procedures are in:

```
_skills/build-dataset-item/references/__HOWTO_build_a_dataset_file.md
_skills/build-dataset-item/references/__HOWTO_make_a_snapshot.md
```

## File roles

| File | Role |
|------|------|
| `load_dataset_builder.R` | Entry point — source this |
| `validate_dataset_item.R` | 7-invariant checker (called by build) |
| `audit_dataset_item.R` | Item preflight and folder file-role inventory |
| `dataset_item_paths.R` | Registry paths, frozen-input selection and output identity checks |
| `build_dataset_item.R` | Runs the item build script then calls validate |
| `render_errata.R` | Errata schema check + renderer: `<Paper>_errata.csv` -> README `## Errata` block + definitions notes (see `ERRATA_CONVENTION.md`) |
| `ERRATA_CONVENTION.md` | The one-source / three-renderings errata convention |
| `source_match.R` | `build_source_match(paper_dir, item)` / `source_match_all(root)`: joins `reference_tables/<Item>_references.csv` back onto the item's cells → `<Item>_source_match.csv` (row × variable × individual ref), `_summary.csv` (ref × variable, species), `_issues.csv`; proposes `<Item>_reference_columns.csv` (see `SOURCE_MATCH_CONVENTION.md`) |
| `SOURCE_MATCH_CONVENTION.md` | The source → variable match convention for secondary-data items (reference list, key-column declaration, outputs, vocabularies) |
| `COMPILER_DECISIONS_CONTRACT.md` | Stage-11 contract for the `*_refs_check` pipelines: the five compiler-decision tables (coverage inverse, error taxonomy, averaging tests, source priority, discoveries) |
| `compiler_decisions_helpers.R` | Shared R functions for stage 11 (`cd_coverage_inverse`, `cd_learn_colmap`, `cd_error_taxonomy`, `cd_averaging_tests`, `cd_source_priority`, `cd_discovery`, `cd_md_table`); sourced by the pipelines via `EVOM1_ROOT` |
| `COMPILATION_LESSONS.md` | Cross-pipeline rules for the next compilation, each traced to a stage-11 finding and to the `__merging_*` rule that encodes it |

## Notes

- `__ReadMe.xlsx` is resolved by walking up from `item_dir` to the nearest
  ancestor containing that file (same logic as `run_all_scripts_v2.R`).
  `cwd` does not need to be the repo root.
- The build-script picker requires exactly one `<Item name>.R`; snapshot makers,
  comparison scripts, and other items' builders cannot be selected by accident.
  The analysis CSV and frozen input are also matched to the requested item, or
  to its explicitly named registry source. Ambiguous paths stop the build.
  Definitions and README selection uses the requested item or a paper-named
  shared file; unrelated items' files are not used as fallbacks. Other shared
  definitions scopes require explicit modeling.
- Exact selection does not guarantee that a builder can run through this wrapper.
  The real Catania and Falcone builders currently fail when sourced in the wrapper's
  isolated environment; changing that environment alone leaves their script-path
  detection pointing at the wrapper. Test actual builders in isolated copies before
  using this helper as a migration gate. Some registered items use shared or
  differently named builders; exact-name selection intentionally stops for those
  until an explicit reviewed mapping is available.
- Public TSVs belong in `__Public/comparative-data/`. Paper folders can also
  contain native TSV evidence and support tables. Inspect their declared role
  before moving a file.
