# Registry file balance — 2026-11-26

The 55 naming mismatches identified earlier have been corrected in the registry
formulas and paper files. No alias/path-exception columns remain in
`__ReadMe.xlsx` Sheet1.

| Exact registry path status | Rows |
|---|---:|
| Both CSV and TSV | 1,295 |
| CSV only | 0 |
| TSV only | 0 |
| Non-tabular tree asset | 2 |
| Neither (active source/build task) | 1 |

The 22 Schenker, Sun, and Walton item names now retain meaningful underscores
in the registry. The other 33 mismatches were corrected in paper folder/item
names: 29 source-year, same-year suffix, accent, or folder spellings and four
item descriptor names. The `registry_name_renames_2026-11-26.csv` log records
all 157 path changes. Paper citations and distinct same-year identities were
preserved. All 55 corrected rows now have an exact-name R reader and matching
CSV/TSV cells. Existing readers were run after renaming; five that still
consulted staged/old registry entries were repaired. Five regenerated tables
changed only their `source` label to include the correct `_a` paper suffix;
measurement fields were unchanged.

Run `python3 _tools/audit_registry_file_balance.py` to regenerate
`registry_file_balance_2026-11-26.csv`. The original 36 rows have now been
reviewed individually; see `neither_36_resolution_2026-11-26.md` for all
decisions and named next actions. Three more older duplicate registry pairs
outside that set were merged into their completed rows. The two tree rows
have existing NEXUS files, so the audit reports them separately from missing
CSV/TSV items. `__ReadMe.xlsx` opened successfully after the update, its
formula and public-file cache rebuilt, and no orphan public TSVs remain.

The next pass built González-Lagos Appendix I as a bibliography, Stensaas Tables 1–4 as human V1 area summaries, and Terborgh Chapter 7 Tables 7.1–7.5 from the institutional book reader. The underlying González-Lagos 493-species trait table remains unavailable. Nunn 2001 and Krubitzer et al. 1995 moved to source disposition after citation and text-area review; they have no separate Evo-M1 trait item. Hawrylycz 2012 is the one remaining first-sheet row without a CSV/TSV: it is upstream AHBA provenance for Castrillon 2023, while a separate Julich-derived trait item has not been specified. See [`three_unbuilt_sources_2026-11-26.md`](three_unbuilt_sources_2026-11-26.md). Substitute QC, recording-site, or swelling-case tables were deliberately not registered. This count is file presence, not merge approval or human visual signoff. `python3 _tools/check_readme_integrity.py` passed with 1,295 public TSVs listed.

## Analysis CSV and public TSV parity, 2026-12-02

Run `python3 _tools/audit_registered_frozen_inputs.py --check-exports` from
the repository root. It reads the live registry and both analysis files,
checks record widths and reports differences in headers, records or fields.
Numeric rounding is accepted only for the reviewed measurement fields.

Compared 1,297 live Sheet1 items with both exports, including the 24 resolved
paper-folder paths in the [alias check](registry_tsv_only_aliases_2026-11-26.md).
The initial comparison found identical column headings throughout and 156 pairs
with at least one difference under a literal, default-delimiter-reader comparison.
Four required reader or output corrections.

| Item | Finding and verified outcome |
| --- | --- |
| Burger 2019, Supplementary Data SD1 | The local CSV lacked 231 `species_sci` labels present in the public TSV. The reader now uses the release mappings from the frozen supplement to the approved analysis names. Both files reproduce all 1,552 released labels in order. |
| Frost 2000, Table 1 | In 21 records the TSV pointed to rows of a superseded snapshot. The reader now writes the active snapshot locators (3, 5, 7, 9) to both files. The 28 analysis records agree, including all areas and percentages. |
| Heesy 2004, Table 1 | Only the public dog note reported that Heesy used a mean. Printed p. 1106, footnote a, supports that statement. The marker and wording were restored to the snapshot and the reader writes the note to both exports. All 27 observations match across 12 fields, including the 78–116° range and the calculated 97° midpoint. |
| MacLeod 2000, Appendix I | Unquoted embedded line breaks made the public TSV parse as 106 data rows. The reader now quotes text fields and doubles embedded quotes. The rebuilt TSV reproduces all 47 specimen rows and all 34 fields of the existing CSV, including 47 multiline cells. |

Of the 1,297 pairs after rebuilding, **1,144** agree literally cell for cell
under standard CSV and quoted-TSV parsing. The remaining **153** fall into
the following mutually exclusive groups.

| Items | Reconciliation |
| ---: | --- |
| 121 | Every differing cell uses an empty field in one export and an `NA` missing-value token in the other. Source-text fields were retained in the comparison. For example, Salvesen Table 1 preserves the quoted, printed `NA` in both exports. |
| 12 | Numeric display differs, sometimes alongside missing-value spelling. Decimal comparison identified equivalent notation and rounding of computed numeric fields. The largest relative rounding difference was 4.43 × 10⁻¹⁵ or less. |
| 20 | Reading the TSV in its writer's quoting dialect restores cell alignment and text. Nineteen use R-style backslash-escaped quotes, including one with differing missing-value spelling. Weigl's OCR text also contains literal backslashes, which were preserved. Baron 1996 Table 25 uses unquoted fields and contains a source label starting with a literal double quote. |

After accounting for these conventions, all compared headers, record counts,
row order and field contents reconcile at the reported numeric precision.
This comparison tests the two representations of the analysis data. The
table, figure and text source audits track extraction evidence separately.
