# Common layout for figure-derived matrices

Constructed figure snapshots and their analysis CSV/TSV tables use the same
layout conventions. A graph supplies the measurements and their meaning; its
extraction matrix is our design. This policy applies to constructed figure
matrices. A printed table or a source-native author download keeps its original
snapshot layout and bytes.

## Metadata index and missing information

`figure_metadata.json` provides the same metadata envelope for all 125 items in
the figure audit ledger, the independent Kuzawa reference, and four additional
figure-named printed/source-native datasets. It links source identities and
locators, item documentation, dictionaries, table roles, row units, taxon/series
fields, units, uncertainty, source coordinates, calibration, axis scales,
reading precision, biological sample-size evidence, and scientific review status.
The extra filename candidates are classified from their existing READMEs:
Demirci is printed figure labels; Herculano-Houzel uses printed Table 1 and an
existing derivation; Mayer uses Results text; Smaers uses author source data.
Their inclusion does not turn them into graph digitizations.

Every one of the 64 common analysis tables has a dictionary entry for every
column. `figure_metadata_annotations.json` records reviewed analysis-row units
and scope/axis declarations from existing readers, replots and documentation.
Snapshot field names and reversible original headers remain indexed separately;
a descriptive header is not automatically a complete scientific definition.

Metadata statuses distinguish a recorded field, a documentation pointer, an
explicit declaration, an inapplicable topic, a source-specific layout, and
information not yet indexed. A pointer means that relevant documentation was
located; it does not establish that every row is complete or settle conflicting
historical text. `____TODO/figure_metadata_empty_fields.csv` separately counts
empty metadata cells in `data` rows. Those blanks may be intentional (anonymous
glyph, unresolved identity, missing endpoint, unspecified sample size); they
must not be filled by copying a neighboring row or guessing from appearance.
`____TODO/figure_metadata_gaps.csv` keeps a concrete next action for unindexed
topics. These metadata follow-ups are separate from the six scientific source
gaps in the figure ledger and from human scientific/visual signoff.

Retain the distinction between biological n, the number of plotted observations,
and a local row count. An unspecified error bar stays unspecified, and reading
precision stays separate from biological uncertainty. Existing source order,
taxon assertions, units, numeric text and real zeros remain authoritative.
Pixel/PDF-point centers use the common coordinate names; bar edges, label
positions, contour vertices and calibration anchors retain their distinct roles.

The reviewed metadata-only repairs are reproducible with
`python3 ____TODO/standardize_figure_metadata.py --apply`. The formatter retains
explicit `row_type_overrides` for source captions/notes so a reader rerun cannot
silently turn them back into observations. Original source cells remain available
through the compatibility mapping. Rebuild the metadata indexes with
`python3 ____TODO/audit_figure_metadata.py` and verify exact scientific-cell
preservation with `python3 ____TODO/verify_figure_metadata.py`. The immutable
start-of-pass inputs are listed in `____TODO/figure_metadata_before_inputs.csv`.

## Rows and columns

Keep one record per extracted unit at the item's declared observation level.
Retain source row, panel and series order. Preserve existing wide records when
several measurements belong to the same source unit; do not split a species
mean or join individuals simply to make two papers rectangular in the same way.
For new captures, prefer one point, bar, bin or labelled observation per row,
with panel, series and condition in columns rather than stacked header blocks.

Every formatted matrix begins with:

| Field | Meaning |
| --- | --- |
| `record_id` | Local row identifier, `r0001`, `r0002`, etc., in retained item order. It is not a subject/specimen identity and is not a cross-item join key. |
| `row_type` | Record role. `data` identifies extracted data records. Existing source-context roles such as `caption`, `section`, `method`, `units`, `error_bars`, `note` and `blank` remain explicit. |

The remaining columns follow these blocks, omitting fields that do not apply:

1. Original point/marker identifiers and source ordering fields.
2. Taxon names and their source labels.
3. Panel, series, condition, anatomy and other record labels.
4. Measurements and extracted uncertainty. Explicitly named matching 1-SD
   endpoints sit beside their own means. Keep uncertainty type, confidence
   level and endpoint/length distinction explicit; an unspecified bar stays
   unspecified.
5. Source pixel/page coordinates and calibration fields.
6. Reading limits, assignment caveats, quality flags, provenance and notes.

Constructed snapshot headers use lower-case `snake_case`. Equivalent centre
coordinates use `source_x_px` / `source_y_px`; PDF-point coordinates use `_pt`
and remain distinct from pixels. Series labels use `series_as_printed` and
marker symbols use `plot_symbol` where those meanings apply. Keep source image
resolution, crop and calibration in the item documentation. Renaming a
coordinate does not put different source images into a common coordinate frame.

Analysis tables use the same identifier and block conventions. Unambiguous
metadata synonyms are harmonized, including `source_panel` → `panel`,
`series_as_published` → `series_as_printed`, and `species_as_printed` →
`species_as_published`. Existing scientific measurement codes, units and
canonical project fields such as `Species` remain available. They carry
established meanings in the merge/catalog; no unit conversion or taxon
reassignment is part of formatting.

Use one header row, no anonymous index column, UTF-8, LF line endings and
proper CSV/TSV quoting. Empty fields represent missing analysis values;
known legacy `NA` missing tokens are normalized explicitly, not by guessing
from arbitrary labels. Real zeros, printed missing symbols in snapshots,
source precision and genuine text labels remain distinct. Do not add decimal
places to imply greater extraction precision.

## Reproducibility and existing readers

`figure_matrix_layout.json` records each item's field order, reversible header
mapping, retained source-context preamble and the explicitly normalized missing
cells. It contains format metadata, not replacement measurement arrays.
The current snapshot remains the item's scientific input. Historical files in
`____TODO/reference_captures/figure_format_before/` are audit captures only.

Existing item calculations and standalone replots use
`_helpers/figure_matrix_format.R` to read the current canonical matrices through
their recorded former calculation names. This also retains positional-reader
semantics. Each item reader calls `format_figure_outputs()` after its original
source calculations, writing the common CSV and the matching registered public
TSV. New readers can use canonical column names directly. Replots still only
read the extracted item table; they never extract, merge or fit data.

The migration covers 63 constructed numeric snapshots, 64 registered analysis
tables and the independent Kuzawa 2014 reference table. Baldoni Figure 2's
source-native author matrix is preserved. Caption/prose-only records,
published figure-adjacent tables and inactive exports keep their source
representations; they do not receive invented point/marker matrices.

Field-by-field names and positions are listed in
`____TODO/figure_matrix_format_column_map.csv`. Update the layout declaration,
item dictionary and reader when adding fields or a new extracted item. Keep
formatting changes separate from measurement corrections and capture their
before state. Do not rerun extraction to perform a layout change.

## Checks

Run the item's reader and standalone replot, then:

```
python3 ____TODO/verify_figure_matrix_format.py
python3 ____TODO/verify_figure_snapshot_audit.py
```

The format check compares every former local cell and row position through the
reversible mapping at the frozen format-only end state, verifies current common
fields and missing tokens, and checks all64 CSV/public-TSV pairs. Subsequent
scientific corrections need their own before captures and exact source-update
checks; do not overwrite the formatting baseline. The Chugani242→244 infant
update is checked independently by `____TODO/verify_figure_infant_followup.py`;
126 other matrices still match the original formatting baseline directly. The source audit retains its scientific source checks
and unresolved gaps. Neither check grants human visual/scientific signoff.
