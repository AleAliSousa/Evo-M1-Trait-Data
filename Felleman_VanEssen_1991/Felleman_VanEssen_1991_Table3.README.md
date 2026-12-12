# Felleman and Van Essen (1991), Table 3

Table 3 on printed page 10 records directed connections among 35 macaque visual
cortical areas. The sending area is on the left and the receiving area is across
the top. PIT, CIT and STP each have a target column as well as a source row.
Their target names appear on the header line above their subdivisions. The paper
summarizes anatomical evidence reported in manuscripts, abstracts and unpublished
studies. A cell is one directed area pair. Publisher paper, page 10 (held in the private source repository: `Felleman_VanEssen_1991/Felleman-1991-Distributed hierarchical process.pdf`) · [DOI](https://doi.org/10.1093/cercor/1.1.1)

## Frozen matrix and analysis

The [frozen matrix](Felleman_VanEssen_1991_Table3_snapshot.csv) retains both
axes in printed order, including shaded diagonal cells, blank cells and the two
printed sizes of plus sign. The [R reader](Felleman_VanEssen_1991_Table3.R)
reshapes the matrix in source-row order into 1,225 directed pairs and applies
the caption definitions. Local CSV and public TSV use the same eight fields.
The area labels, codes, flags and missing values are defined in the
[item dictionary](reference_tables/Felleman_VanEssen_1991_Table3_definitions.csv).

| Frozen mark | Pairs | Caption meaning and corresponding analysis fields |
| --- | ---: | --- |
| `+ (large)` | 238 | Pathway reported in at least one full-length manuscript. Presence 1 and tier `manuscript`. |
| `+ (small)` | 55 | Pathway reported only in abstracts or unpublished studies. Presence 1 and tier `abstract_or_unpublished`. |
| `.` | 367 | Explicitly tested and found absent. Presence 0. |
| Blank | 510 | Pathway was not carefully tested. Presence missing. |
| `?` | 12 | Existence uncertain because published reports conflict. Presence missing and uncertainty flag set. |
| `NR` | 2 | Absent in this direction although the reciprocal connection has been reported. Presence 0 and nonreciprocal flag set. |
| `NR?` | 6 | Qualified nonreciprocal mark. The established analysis coding sets presence 0 and both flags. |
| `(shaded)` | 35 | Intrinsic within-area circuitry. Analysis symbol `DIAG`, diagonal flag set and interareal presence missing. |

## Source check and rebuild

The capture script renders the retained publisher PDF page 10 with Poppler at
300 dpi. A strip just below the header identifies 36 vertical rules. It then
locates the horizontal and vertical rules around each cell separately to allow
for skew and curvature. The caption and a visual inspection of the marks
establish the reading rules. Excluding the gridlines, small pluses contained
150–180 dark pixels and large pluses contained 234–295 in this rendering.
Every plus could be assigned a size. A second reading used an independent
grid and connected-component measurements. The two readings agreed on all
1,225 cells, including the plus sizes, dots, question marks and NR qualifiers.
Independent human visual signoff remains pending.

From the repository root, run the reader to regenerate both analytical files.

```sh
Rscript --vanilla Felleman_VanEssen_1991/Felleman_VanEssen_1991_Table3.R
```

To repeat the source capture separately, the following command requires
`pdftoppm`, Python, NumPy and Pillow. It checks the source PDF digest before
applying the page calibration and writes the frozen matrix.

```sh
python3 Felleman_VanEssen_1991/Felleman_VanEssen_1991_Table3_snapshot.py
```

On 2026-12-02 the capture reproduced the corrected frozen matrix. In an isolated
copy the reader built both analytical files with only that matrix and the item
reader in the paper folder. The local CSV and public TSV matched cell-for-cell,
and each reproduced its saved bytes.

## Correction on 2026-12-02

The earlier reconstruction interpreted the higher-line PIT, CIT and STP labels
as headings without target columns. It assigned marks using positions from the
PDF text layer and a secondary pixel check. Inspection of the printed grid
showed that it omitted 105 target cells and misread additional marks. The
previous reader re-exported the analysis CSV as its own input.

| Comparison with the earlier 1,120 pairs | Number |
| --- | ---: |
| Retained pairs identical across all eight analysis fields | 744 |
| Retained pairs with a different symbol | 347 |
| Retained plus signs with only their evidence tier corrected | 29 |
| Added target cells, including seven pluses, one dot, 94 blanks and three shaded diagonals | 105 |

The previous output had 286 positives, including 17 with an unresolved tier.
Fifteen of those unresolved readings are now legible large pluses and two are
blank. The corrected matrix has 293 positives. Source order within the
three new columns follows their printed position. The cell-level log lists each
added or corrected directed pair with its old and new symbol and evidence tier.
[Complete correction log](reference_tables/Felleman_VanEssen_1991_Table3_source_correction_diff.csv)

Both local source catalogues record 1,225 rows and eight fields for the
corrected public TSV. The cortical-area merge reads this paper’s Table 2
for area measurements.

The prior matrix, analytical files, reader and extraction account are available
at Git commit `433871a7cf6fad6a75315ebc7d952068afbfc841`. For example, from
the repository root, inspect the former matrix with

```sh
git show 433871a7:Felleman_VanEssen_1991/Felleman_VanEssen_1991_Table3_snapshot.csv
```

<!-- errata:begin -->
## Errata

Generated from `reference_tables/Felleman_VanEssen_1991_errata.csv` by `_tools/dataset_builder/render_errata.R` -- edit the CSV, not this block. See `_tools/dataset_builder/ERRATA_CONVENTION.md`.

| id | variable | where printed | printed | repo value before | issue | proposed | status | evidence | note |
|---|---|---|---|---|---|---|---|---|---|
| Felleman_VanEssen_1991-E022 | to_area | Table 3, higher target header line | PIT, CIT and STP each head a target column | 3 target columns omitted | repo_transcription_error | PIT, CIT and STP each head a target column | confirmed | Publisher PDF p. 10; two independent image readings agree at all 1,225 cell coordinates. See Table3_source_correction_diff.csv. | Restore all 105 cells, including 3 shaded diagonals. |
| Felleman_VanEssen_1991-E023 | symbol_as_published | Table 3, retained source/target pairs | See cell-level correction diff | 347 symbols differed | repo_transcription_error | See cell-level correction diff | confirmed | Publisher PDF p. 10; two independent image readings agree at all 1,225 cell coordinates. See Table3_source_correction_diff.csv. | Read marks inside each printed row and column boundary. |
| Felleman_VanEssen_1991-E024 | evidence_tier | Table 3, plus signs and caption | Large or small plus sign | 29 retained pluses had a different or unresolved tier | repo_transcription_error | Large or small plus sign | confirmed | Publisher PDF p. 10; two independent image readings agree at all 1,225 cell coordinates. See Table3_source_correction_diff.csv. | Encode the printed plus size in the frozen matrix. |

3 recorded, 0 open (proposed), 3 confirmed, 0 withdrawn.
<!-- errata:end -->
