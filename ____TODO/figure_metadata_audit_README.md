# Figure metadata audit — 2026-12-01

The metadata pass inventories 130 items/candidates: all 125 figure-ledger items,
the independent Kuzawa Figure S1b/c reference, and four additional figure-named
datasets with printed or author-native numeric sources. It checks the 128 common
matrices and their 64 public TSV counterparts, and indexes source-specific
analysis records while retaining their original layouts. Original author files,
registry workbooks, taxon assignments, scientific values and source order are
preserved. All 125 existing human signoffs remain pending.

The [2 December current-registry verification](figure_pre_intake_verification_2026-12-02.md) checks updated entries against Sheet1 and records the scope of the 11 new registrations.

## Changes

- Harmonized eight remaining coordinate/error-bar header aliases in five
  matrices, their field mappings/dictionaries and applicable public TSVs.
- Corrected four added bookkeeping row roles: Burkart's trailing caption,
  Jacobs's trailing caption, Wu's trailing note, and Koay Figure 6's beluga
  caption-only roster row. The beluga's absent Figure 6 values and blank
  value-origin label remain absent. None of these records is an added point.
- Created 11 missing item analysis dictionaries, added nine missing field
  definitions to existing dictionaries, and harmonized six dictionary aliases.
  All 64 common analysis tables now have full field-definition coverage.
- Replaced 16 superseded dictionary description/note cells using current
  source-review evidence. In particular, Kaskan's current 56-vector-glyph
  capture replaces the earlier 46-row raster description; Heffner 2003 has
  70 recovered glyphs; Koay point 13 is already recovered. These repairs do not
  change the underlying observations or taxon/identity caveats. Obsolete comments
  in two readers were also corrected; parsed R expressions are unchanged.
- Added the common metadata envelope, explicit analysis-row units, field
  inventory, empty-cell inventory, and topic-level follow-up queue. Unknown
  biological n and unspecified uncertainty remain unknown. Documentation
  coverage is not source verification or human approval.

## Files and interpretation

- `_keys/figure_metadata.json`: per-item metadata envelope with evidence paths,
  topic statuses, table roles, source scope and pending signoff.
- `_keys/figure_metadata_annotations.json`: reviewed row-unit and scope/axis
  declarations; edit these declarations when better evidence becomes available.
- `figure_metadata_audit.csv`: compact per-item coverage summary.
- `figure_metadata_fields.csv`: indexed fields, including the common
  constructed matrices and readable source-specific analysis tables. Original
  header names and dictionary links are retained. `source_field_name_only`
  explicitly distinguishes an indexed header from a separately defined field.
- `figure_metadata_empty_fields.csv`: empty metadata cells in common `data`
  records. This is an absence inventory, not a list of values to impute.
- `figure_metadata_gaps.csv`: metadata topics still lacking an indexed field,
  declaration or documentation pointer, each with a next action. Sample-size
  evidence is often unavailable for secondary comparative glyphs; row counts
  must not substitute for biological n. Older caption/qualitative/source-native
  records keep their own layouts. These indexing follow-ups are distinct from
  the six remaining whole scientific source cases.
- `figure_metadata_verification.json`: exact preservation and coverage results,
  current follow-up counts, and any pre-existing source-integrity issue.
- `figure_metadata_changes.csv`, `figure_metadata_dictionary_changes.csv`, and
  `figure_metadata_description_changes.csv`: explicit metadata-only change logs.

The index follows the established figure ledger and current local documentation.
It does not silently resolve conflicts in historical README sections. Metadata
topic pointers are discovery aids, not claims that every optional field applies
or is available for every observation. Source-native and printed tables are not
forced into constructed point/bar schemas.

## Reproduction and checks

Run from the repository root:

```sh
python3 ____TODO/standardize_figure_metadata.py --apply
python3 ____TODO/audit_figure_metadata.py
python3 ____TODO/verify_figure_metadata.py
python3 ____TODO/verify_figure_matrix_format.py
python3 ____TODO/check_figure_internal_arithmetic.py
```

`standardize_figure_metadata.py` only applies the declared metadata edits and
dictionary repairs. It reads the frozen before state for reproducible change
logs; it does not extract figures, fit models, convert units, or run merges.
The 372 original inputs in `figure_metadata_before_inputs.csv` are immutable
audit captures. The separate verifier compares every original common-matrix
scientific/context cell exactly, without numeric tolerances or row reordering.
It also checks source-specific input bytes, dictionary coverage, public parity,
pre-existing work preservation and pending signoffs. The before-state records
include both exact audit-start working hashes and original committed hashes for
unrelated pre-existing edits. Scientific-input verification accepts only those recorded states;
unrelated untracked files may be absent in a clean checkout. The separate text
audit's `text_audit_items` cross-link column is outside the scientific ledger
comparison. Source observations and human signoff fields remain checked. Later
changes to unrelated pre-existing notes/scripts are reported separately rather
than adopted into this audit or allowed to block its scientific-input checks.

The metadata commit excludes unrelated working edits. Its field inventory and
geometry-input hashes use the original committed versions of those inputs.
Regenerating the inventory in a folder with those unrelated edits can therefore
produce additional field entries/counts; those derived differences belong with
the other edits. Neither version grants scientific approval.

All nine affected standalone replots ran, with item readers where applicable;
Kuzawa's extractor was not run. The nine PNGs are byte-identical to their
pre-metadata versions. The assistant inspected them against preserved original
source pages/images: panels, source order, symbols, scales, relative shapes and
available error bars retain the documented scope. Commands and retained
omissions are recorded in each affected item README and in
`figure_metadata_replot_checks.json`. This does not grant human signoff.

The source-geometry check also passed: 2,060 diagnostics, with no new source
geometry flag. Its input hashes were refreshed for the metadata headers/helpers.

## Pre-existing source-integrity issue

In the audit-start working folder, the complete source audit stopped at the Benavides-Piccione supplement
XLS integrity assertion. That local XLS already differed from the preserved
original ZIP member and source-file metadata when this task began. Its local
bytes are unchanged by this pass, excluded from the metadata commit, and recorded in
`figure_metadata_preexisting_inputs.json`. Review the local XLS against the
preserved original ZIP before replacing either. The metadata pass does not
weaken that source assertion, restore someone else's edit, or promote a source
or human signoff. The metadata/layout/preservation checks pass independently.
