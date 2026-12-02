# Open build and source decisions — 2026-11-26

Fresh checks: `python3 _tools/audit_registry_file_balance.py`; `python3 _tools/audit_folders.py`; top-level source/build-file scan; direct `__ReadMe.xlsx` Sheet1 and `SOURCE_DISPOSITION` search. Historical queue files are not used as current counts.

## Registered source without a tabular item

| Source | Status | Next action |
|---|---|---|
| Hawrylycz et al. 2012, Sheet1 row 420 | The six-donor Julich AHBA expression matrix exists in the separate `Analysis_region_celltype_human` folder. The paper folder holds atlas, sample-count, centroid-filled-region, and methods files. No Evo-M1 trait item has been selected. | Choose a defined regional gene score or other comparative output for a separate analysis, or move this source-only row to `SOURCE_DISPOSITION` after checking its existing path consumers. This is a source-scope decision, not an unrun R build. |

## Follow-up on the three items flagged on 2026-11-26

| Source item | Files verified | Current disposition |
|---|---|---|
| Stephan et al. 1987 Table 2 | Scanned source, 45-primate snapshot, item reader, local CSV and public TSV. | Present in the live registry. Both exports rebuilt and checked on 2026-12-02. [Item README](../Stephan_etal_1987/Stephan_etal_1987.README.md) |
| Herculano-Houzel et al. 2020 Table 3 | 13-species snapshot, item reader, local CSV and public TSV. | Present in the live registry. Both exports rebuilt and checked on 2026-12-02. Human visual review remains pending. [Item README](../HerculanoHouzel_etal_2020/HerculanoHouzel_etal_2020_TABLE3.README.md) |
| Heuer et al. 2019 author `Data` | On 2026-12-02 the local reader reproduced the existing 65-case CSV byte for byte from the pinned author measurements and specimen lookup. Both original files and the measurement definitions are in the paper folder. | Owner decision on registration and public TSV release of the distinct 3-D folding item. Table 1 and S1 are registered. [Measured Data build](../Heuer_etal_2019/Heuer_etal_2019.README.md#measured-data) |

## Held source data not available locally

| Source | Status | Next action |
|---|---|---|
| González-Lagos et al. 2010, 493-species trait table | The article PDF and a built 43-reference Appendix I item are held; the underlying species table and species-to-reference map are absent. | Obtain the original dataset from the authors or archive before selecting and building a trait item. |

The exact registry-path audit reports 1,295 CSV+TSV pairs, zero CSV-only, zero TSV-only, two non-tabular tree assets, and one neither (Hawrylycz) across 1,298 populated Sheet1 rows. The top-level folder scan found one source-bearing paper folder with no top-level item CSV or R reader: Hawrylycz. Other unmatched folders in the generic folder audit are empty placeholders or a non-paper directory. The Fu et al. 2013 Table 1 disposition conflict was stale: that item is already built and registered, so the conflict was closed in `_SOURCE_DISPOSITION_REGISTER.md`.

This audit identifies source/build-file and registration gaps; it does not close the active figure-replot backfill, human source-image signoff, merge eligibility, or every possible table inside already built publications.

## Frozen inputs for the 1,297 registered tabular outputs, 2026-12-02

Every live Sheet1 row with a public TSV has a corresponding paper-folder CSV and an identifiable frozen input. The count uses the local paper and item prefixes for the 24 Sønderby, Sun and Walton rows. The two tree-only assets and the Hawrylycz source-only row fall outside this denominator. [Prefix matches](registry_tsv_only_aliases_2026-11-26.md) · [CSV and TSV check](registry_file_balance_2026-11-26.md)

Run `python3 _tools/audit_registered_frozen_inputs.py` from the repository root for a read-only check. Add `--check-exports` to compare every resolved analysis CSV with its public TSV and print differing cells for mismatches. On this inventory the export check found 1,144 literal matches, 121 missing-token differences, 12 numeric-display differences, 20 writer-quoting differences and zero mismatches. Missing, ambiguous or self-referential source paths and export mismatches return a nonzero exit status.

| How the input was located, taking the first match | Items |
| --- | ---: |
| A local `<Item>_snapshot.<ext>` data file, including native Word supplements | 1,188 |
| A further file explicitly named in Sheet1 column U | 46 |
| Several source parts or a shared input identified by the reader, README or manifest | 46 |
| An individually identified native source, including a member of a source archive | 11 |
| A separately named transcription or snapshot identified by the reader | 6 |
| **Total** | **1,297** |

For the 63 rows requiring reader-level lookup after the filename checks, the following mappings identify the sources.

| Items | Frozen evidence |
| --- | --- |
| Hayssen 1993 (21), Dickscheid 2021 (12), Hansen 2022 (1) | Hayssen uses its order and bibliography PDF slices with the transcriptions in `reference_tables/`. Dickscheid uses 122 sets of native patch files across 12 area directories under `ebrains_downloads/`. Hansen uses the 41 author tracer CSVs and region workbook under `github_hansen_receptors/`. Each paper supplies a manifest. |
| Armstrong 1979, Ebinger 1974, Hrvoj-Mihic 2026, Karlsen–Pakkenberg 2011 group means, Schleifenbaum 1973, Stephan 1970 and Terborgh 1983 (7) | Each item reader combines the specified frozen tables or workbooks. Karlsen–Pakkenberg reads the `(groupmeans)_control_snapshot.xlsx` and `(groupmeans)_DS_snapshot.xlsx` pair. |
| Herculano-Houzel 2013 Figure 2 top left and Table 1-b (2), Jorstad 2023 Table S5 items (3) | Herculano-Houzel shares the Table 1-a workbook. The three Jorstad readers select separate sheets of `Table_S5_MERFISH_snRNA_prop_EI.xlsx`. |
| Boddy 2012, de Castro 2025, de Magalhães 2024, de Sousa 2022, Haarlem 2026, Heuer 2019 S1, Jorstad 2023 S1, Olkowicz 2016, Shultz–Dunbar 2010 S1, Smaers 2018 and Upham 2019 (11) | Readers name the source-native files directly. Olkowicz reads the workbook inside `pnas.1517131113.sd01.source.zip`. Shultz–Dunbar reads `Supplementary_Information_PS.doc`. Upham reads the held MCC tree to generate its tabular tip list. |
| Iwaniuk 1999 References, Mangold-Wirz 1966 Tables I and II, Wirz 1950 Table I, Mota 2019 S1 and Young 2013a ResultsTextSurface (6) | Respectively, a References TXT, three `_source.tsv` files, a source-table XLSX and `Young_etal_2013_a_ResultsTextSurface_pdf_transcription.csv`. |

When two names coexist, use the file actually read. The Barbeito-Andrés readers select their CSV grids, Burger and Gonzalez-Voyer read the native CSVs, Chen–Wiens uses its item-named workbook copy, and the four Sønderby items use sheets in the archived publisher workbook. For Nudo 1995 Table 1, Sheet1 U describes another paper’s archive. The reader uses the held `Nudo_etal_1995_TABLE1_snapshot.xlsx`. Correct that registry description at the next workbook edit. Karlsen–Pakkenberg group means and Young ResultsTextSurface also need their column-U names aligned with the files above.

The filename counts establish input discovery. They do not certify the scientific fidelity of every extraction or execution of all readers. In particular, 71 registered items have a shared or differently named R entry point: Palomero-Gallagher 2018 (56), Dickscheid 2021 (12), Herculano-Houzel 2013 Tables 1-a/b (2), and Shultz–Dunbar 2010 Table S1 (1). Use the series builders or paper-documented filenames for those builds. Source comparisons and known omissions are recorded by item in the [table handoff](../____TODO/table_snapshot_layout_handoff.md), [figure handoff](../____TODO/figure_snapshot_audit_handoff.md) and [text audit](../____TODO/text_snapshot_audit_plan.md).

Reader and source checks restored the independent citation capture for DeCasien 2017, connected Pirlot–Kamiya to the printed Table 1 grid, and pointed Herculano-Houzel Figure 2 to the shared worksheet and its area key. [DeCasien references](../DeCasien_etal_2017/DeCasien_etal_2017_referencesbraindata.README.md) · [Pirlot Table 1](../Pirlot_Kamiya_1985/Pirlot_Kamiya_1985_Table1.README.md) · [Herculano-Houzel Figure 2](../HerculanoHouzel_etal_2013/HerculanoHouzel_etal_2013_Figure2TopLeft.README.md)

Felleman–Van Essen Table 3 now reads its full 35 × 35 frozen matrix, de Jager’s two tables rebuild from independent printed grids, and Dell Table 4 opens its workbook with the exact stored capitalization. [Felleman–Van Essen Table 3](../Felleman_VanEssen_1991/Felleman_VanEssen_1991_Table3.README.md) · [de Jager tables](../deJager_etal_2022/deJager_etal_2022.README.md) · [Dell Table 4](../Dell_etal_2016/Dell_etal_2016_Table4.README.md)
