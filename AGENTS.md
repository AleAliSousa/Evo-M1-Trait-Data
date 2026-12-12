# Snapshot and analysis representations

Every dataset item follows **source → frozen representation → analysis CSV/TSV**.
Use the source's form to decide what to freeze. Use the observation to decide
how to organise the analysis table.

- **Table or structured list.** Preserve headings, row and column order, units,
  footnotes and meaningful blanks. Keep grouping and indentation when they
  show which label, qualifier or citation belongs to a value. In Hayssen’s
  species accounts, a continuation line inherits the species and topic above
  it. For a database export such as AnAge, the untouched download can serve as
  the frozen representation. Keep its field names and record IDs, and document
  the release, retrieval date and any query or filters used.
- **Figure.** Freeze the observations extracted from the specified figure.
  Keep the panel, series, source order, axis scales and units, and the evidence
  used to read values and error bars. Replot the extraction for a visual check.
- **Text.** Keep each claim or observation with its source wording, qualifiers
  and precise location. When several passages support an observation, retain
  the wording and location of each and link them to that observation.

Publisher-origin originals (article and book PDFs, publisher supplements, web captures) are not in this
repository: they are in the private repository `Evo-M1-Trait-Data-sources` under the same `<paper>/<file>` path,
listed in `_SOURCE_DISPOSITION/private_source_register.csv`. A script that needs one reads it only through
`evom1_source_file("<paper>", "<file>")` (`_helpers/source_files.R`; Python `_helpers/sources_root.py`) and stops
with `PRIVATE SOURCE NOT MOUNTED: <paper>/<file>` where that repository is absent. The frozen input of an item
(a source-native data file, a born-digital snapshot) stays beside the item.

The item reader builds the analysis CSV/TSV from the frozen evidence. Give
each observation the identifiers, fields, units and definitions needed to
interpret it, including its observation level and any stated uncertainty.
The reader may rename fields, reshape rows, convert units and add documented
metadata. Keep the route back to the source record clear through identifiers,
source labels or a reproducible mapping. In the item README, identify the
source location, frozen input, reader, outputs and any extraction omissions.

See the [snapshot guide](_skills/build-dataset-item/references/__HOWTO_make_a_snapshot.md)
and the [analysis build guide](_skills/build-dataset-item/references/__HOWTO_build_a_dataset_file.md).

# OCR misreadings in species names

The text layer of a scanned PDF misreads letters in species names: `rn` and
`ru` as `m`, `l` as `i`, `u` as `v` (Hayssen et al. 1993: *Lepus califomicus*
for *californicus*, *Aplodontia mfa* for *rufa*). Read species names from the
page image, not from the text layer. After a build, look at every name that
`__compiled/species_name_register.csv` marks "probably a typing error".

If the page prints the right name, correct it where the snapshot is made, as a
declared repair with the page; Hayssen's is `SPECIES_OCR_FIX` in
`Hayssen_etal_1993_accounts.R`. If the source itself prints the misspelling,
keep it in the snapshot. Correct the analysis name through
`_keys/species_display_aliases.csv`, noting "as printed". Known cases are in
`_keys/species_name_misspellings.csv`. The method is in the snapshot guide,
*OCR misreadings of species names*.

# Original sources in citation audits

Prioritize original sources for comparative primate brain data. When a paper
reports another study's measurement, trace it to the study that collected the
data and check the value, units and sample against the original. Link the
reporting item to the existing source item, or add a source item if the
measurement is needed and has no item yet. Count a repeated observation once.

For other traits, keep the citation, reported value and verification status in
the audit. Retrieve the original when an analysis needs the data or a
discrepancy needs investigation. If checking the original resolves the
discrepancy, record the result in the audit. Add a database item when the
source contributes data the project needs.

# Replot extracted figure data

For every new or updated figure-derived dataset, add a separate `<Item>_replot.R`
in the paper folder. Read the extracted item table directly and use the simplest
practical R plotting code (prefer base R) to reproduce the figure's shape for an
easy visual check. Preserve panel/series identity, source order, axis scale and
units; include extracted error bars when available, without inventing their type.
Do not hardcode measurements, refit/smooth the data, or rerun extraction/merges.
Save `<Item>_replot.png` beside the script, run it, inspect it against the source,
and document the command and any omissions in the item README. This supplements
source/snapshot checks; it does not constitute human visual signoff.

Past figures are an active backfill task: see
`____TODO/figure_replots_handoff.md`. Itoh Figure 2 is the worked example.

# Figure-matrix layout

For constructed figure snapshots and their analysis CSV/TSV tables, follow
`_keys/README_figure_matrix_format.md`: common row metadata and column blocks,
consistent metadata names, explicit coordinate units, and measurement-specific
uncertainty. Preserve scientific values, source order and observation levels.
Printed-table and source-native author snapshots retain their own source layout.
Keep the field mapping and item reader reproducible; run
`python3 ____TODO/verify_figure_matrix_format.py` after format changes. A layout
check does not grant human scientific/visual signoff.

# Missing taxonomic orders

NCBI is the first lookup because it is quick and genome-linked, not a requirement
for recognizing a taxon. **An NCBI miss must proceed to another database.**
For living/recently extinct mammals use the Mammal Diversity Database (MDD),
including its synonyms; then GBIF and ITIS. Use the Paleobiology Database for
older fossils and taxonomic literature/source-paper evidence when needed.
Follow `_keys/README_navigation_taxonomy.md` and the executable lookup ladder.

Do not close a genuine animal's missing Order as "not in NCBI". Record database
attempts, resolve synonyms/spelling from evidence, and preserve the source label.
An unresolved scientific name remains an active curation task with a specific
next action. Distinguish non-taxon text, unspecified animal labels, API errors,
ambiguous matches, and taxonomic conflicts. An API outage is not a no-match.

These navigation classifications do not authorize changing species identity,
pooling measurements, inventing an NCBI taxid, or assigning order to anatomical
or clinical text accidentally occupying a Species field.

# File size and GitHub

Both repositories are pushed to GitHub with Git. GitHub refuses a push that
carries a file over 100 MiB. Git warns about a file over 50 MiB but pushes
it, and a file added through the GitHub website can be at most 25 MiB.
**Keep every file Git tracks at or below 100 MiB.** Files of 50–100 MiB are
allowed; the push only warns. Before a commit, run
`python3 _checks/check_file_sizes.py` (give it the restricted repo's path to
check that one too).

For a file over 100 MiB, use the first of these that fits:

1. **Slice it into meaningful parts**, with a slice map giving each part's
   range, size and SHA-256. Hayssen et al. 1993 is cut into one PDF per order
   (`pdf_by_order/`, held in the private source repository and read with
   `evom1_source_file()`; `Hayssen_etal_1993_pdf_slices.csv` stays here) and built as one item
   per order.
2. **Keep it whole outside Git** in the OneDrive large-file folder
   `Evo-M1-Trait-Data-large`, beside `Evo-M1-Trait-Data-restricted` in the
   owner's OneDrive, at the same path (`Evo-M1-Trait-Data-large/<repo>/<path>`).
   In the repo, leave `<file>.OUTSIDE_REPO.txt` with the location, size,
   SHA-256, date and how to rebuild or re-obtain the file, and say the same in
   the item README. Scripts find the folder through `EVOM1_LARGE` (set in
   `~/.Renviron`), else beside the restricted repo. The private source repository
   `Evo-M1-Trait-Data-sources` is found the same way, through `EVOM1_SOURCES`, else beside the
   restricted repo (marker file `_SOURCES_ROOT.md`); scripts reach it only through
   `evom1_source_file()`. Use this when a file must
   stay whole, such as a database download. Files already kept elsewhere in
   OneDrive stay where they are: Hawrylycz et al. 2012's 118 MB expression
   matrix (`Analysis_region_celltype_human/abagen_julich_v31/`) and Hayssen's
   whole-book PDF.
3. **Split it into byte parts** only when the whole file must travel with the
   repo: `<file>.part_NN`, `<file>.sha256` and a README with the reassembly
   commands, with the reassembled file git-ignored. The restricted repo's
   `DeCasien_Higham_2019/.../pgls_fit_objects_split/` does this (20 MiB parts).

Do not commit an intermediate that a script can rebuild. Git-ignore it and name
the command that rebuilds it. A script whose output size is unknown before it
runs, such as an API download, checks each file it writes and applies rule 2
itself, as `Ascoli_etal_2007/Ascoli_etal_2007_database_snapshot.R` and its
reader do. A public TSV belongs on GitHub, so slice that item rather than keep
its TSV outside Git.

Git keeps every committed version of a file, so a large file that is rebuilt
often makes the repository grow each time. GitHub recommends repositories
under 1 GB and strongly recommends under 5 GB. A file kept only in OneDrive has
no Git history: keep its SHA-256 in the repo and do not delete it from
OneDrive. `.gitignore` does not untrack a file Git already tracks. A file over
100 MiB in an unpushed commit blocks the push until that commit is rewritten.
Ask the owner before rewriting history or adopting Git LFS.
