# `_checks/` — passive reporting

**The rule: a check reads and reports. It never changes the repo.**

Writing its own report into this folder is not "changing the repo" — that is the
output. What a check must not do is touch `__ReadMe.xlsx`, a paper folder, a
`__Public/` TSV, or a merge output. If you find yourself wanting to fix something
from in here, the fix belongs in [`_tools/`](../_tools/README.md) and the check
should name the tool in its output instead.

Consequences of the rule, and why it is worth keeping:

- **Safe to run at any time**, in any order, without a backup.
- **Runs in the sweep.** `run_all_scripts_v2.R` picks up every `.R` here, so a
  check is exercised on every full run without anyone remembering it exists.
- **Exit status is the signal.** Non-zero means "something is wrong", which puts
  the check in `script_failures_only.csv` where it will be seen.

## What is here

| Script | Reports on |
|---|---|
| `check_item_name_resolution.R` | every item name a merge asks for resolves to a TSV that exists; orphaned TSVs; rows added without running `_tools/file_list.R` |
| `registry_snapshot.R` | writes a plain-text copy of `__ReadMe.xlsx` Sheet1 and names any row that has vanished since the last run |
| `find_csv_tsv_creators.R` | which script creates each CSV/TSV, and which data files have no creator |
| `find_orphan_R_scripts.R` | scripts with no data input or output |
| `check_compiled_current.R` | `__compiled/compiled_long.csv.gz`, the one table both apps read, is what the merges and keys produce today: rebuilds it into a temporary folder and fails if the committed file differs |
| `check_label_renames.R` | `__compiled/label_renames.csv`, the register of renamed and retired labels, agrees with the table: no registered old label is served (nor a trait of `datapoints.csv.gz`), every target is served, no two renames give one name, no loop (`--before=FOLDER`: a rename's new name was not already served before the step) |
| `check_label_names.R` | the naming convention (a label names the trait, never the source): no served label carries a source and year tag (`_Dunn2018`, `_deCastro2025`) unless `label_name_allow.csv` lists it (today the labels of the step-35 pooling groups, each with a reason and a due step); `--exclude=FILE` leaves out labels that another hook of the same step still fixes; `--list` shows every tagged label |
| `check_region_columns.R` | the five Region Comparison columns of the table (step 39): every served cell of the eight datasets has a region and a measure, none outside them has a value; `_keys/vocabulary/region_labels.csv` covers every served label under its table dataset and its cell-morphology rows equal `cell_morphology_labels.csv` (else run `python3 _keys/sync_region_labels.py`); the columns equal the key row by row (layer and cell type blank only where the key says so); `region` is what the Region Comparison tab takes as the label's structure; `n_printed` equals the recomputation from `datapoints.csv.gz`. Reads only |
| `check_species_labels.R` | `__compiled/species_label_decisions.csv`, the register of the step-36, step-37 and step-38 species-name audits (869 labels; step 38 changes the rows of the labels that lost their only served value), agrees with the table and the data points: no label it moved is still a Species label, every target is a Species label of the table or of `species_reference.csv` (a filed name: a Subspecies value), no two entries collide, a removed label has data points and none served, a renamed label keeps its printed name in the data points. |
| `check_cell_count_methods.R` | the counting-method tables in `_keys/cell_count_methods/`: ids resolve, values are in the vocabulary, accepted rows cite accepted reviews, exclusions carry a reason and evidence |
| `shiny_taxonomy_sources.py` | traces every remaining Shiny Unknown label to its publication, extracted source table and original column; writes a full CSV and a paper-grouped HTML list without changing source data |
| `check_file_sizes.py` | files Git tracks, or `git add -A` would add, that are over 100 MiB, which GitHub refuses in a push. It lists files over 50 MiB as allowed (Git warns), and the `.OUTSIDE_REPO.txt` notes of files kept in the OneDrive large-file folder (`AGENTS.md`, "File size and GitHub"). `--history` adds large files already in a commit. Give it the restricted repo's path to check that one. Python, so run it yourself before a commit; it writes nothing |
| `check_no_publisher_files.py` | no publisher-origin file is in the public repository (step 42): no tracked or addable `.pdf` except the two deposit PDFs it lists; no path of `_SOURCE_DISPOSITION/private_source_register.csv` is present; the register is well formed; the root `.gitignore` keeps PDFs out (also tested with `git check-ignore`); no tracked file is matched by an ignore rule (a forced add); warns about publisher-style names that are not on `_SOURCE_DISPOSITION/public_source_native_allowlist.csv`. `--private DIR` also checks every register row against the private sources repository (size and SHA-256); `--abs-paths` lists public text files that name an absolute `/Users/` path. Python, standard library only; exit 1 on a failure; wired into `_run_all_scripts_v3.py` |

Committed outputs worth knowing about:

- `registry_snapshot.csv` — Sheet1 as text, sorted by Item name. This is the
  point of the whole exercise: `__ReadMe.xlsx` is binary, so a lost row shows up
  in git as "file changed". Here it shows up as a deleted line. Commit it.
- `registry_snapshot_changes.csv` — what moved on the last run.
- `script_execution_log.csv`, `script_failures_only.csv` — written by
  `run_all_scripts_v2.R` at the repo root, not by anything in here.
- `R_vs_python_builders.{md,csv}` — the record of the 2026-08-07 decision to
  retire the Python builders (a `.py` goes only once its R twin is proven
  equal) — now in [`../_archive/script_repairs/`](../_archive/script_repairs/README.md).

## What belongs here — and what does not

`_checks/` holds **only checks that will run again, and the latest output of
each run** (overwritten every time). Two other kinds of file land here by
default and should not stay:

- **One-off investigations** (a search for papers, an intake batch, an
  inventory, a dated audit). While the work is live, its report can sit here.
  When it is finished or superseded, move its scripts and reports together into
  [`../_archive/YYYY-MM_<topic>/`](../_archive/README.md) with a short README.
  The sweep skips `_archive/`, so archived scripts stop being re-run.
- **Files about one paper or merge** go to that folder (e.g. Püschel worklists
  in `Püschel_etal_2026/`, the body-ecology name-repair table in
  `__merging_body_ecology/`).

Tool state that a `_tools/` script reads or appends to stays where the tool
expects it, even though it is not a check output. That covers
`paper_citations.csv`, `paper_pdf_provenance.csv`, `registry_pending.csv` and
`snapshot_freeze/`.

## Known duplication, deliberately not fixed yet

Nine places in the merge and check layer implement "resolve an item name to a
TSV", and **they do not agree**. The three `__merging_volumes` scripts match
case-insensitively with `enc_override` fallbacks; `__merging_gyrification` and
`__merging_cortical_areas` match exactly with none; `__merging_sleep` warns and
skips where the others stop. So the same registry drift breaks some merges and
not others, which is how a lost row went unnoticed until it happened to hit a
script with strict matching.

The right fix is one sourced helper in `_tools/`. It is not done because it
touches six merge scripts, and the reason it is written down here is so the next
person does not add a tenth implementation by copy-paste.

Note that the ~220 *paper* build scripts also each resolve their own encoding.
That duplication is deliberate — it is what lets one folder be run on its own,
which the RA fork workflow depends on. Leave it alone.
