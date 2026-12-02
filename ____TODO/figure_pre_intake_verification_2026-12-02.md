# Figure verification across the 2 December 2026 registry intake

## Verification after the Felleman and Van Essen citation audit

The 46 primary-source items added for Table 5 brought Sheet1 to 1,357 named items and 1,354 matching public TSVs. Figure discovery returned 125 ledger entries. The metadata index contains 130 items, including 127 registered items. All 127 local figure tables matched their public exports. In 126 cases the cells were identical. The Aschoff 1971 pair used equivalent missing-value notation.

The source geometry check reproduced 2,075 diagnostics from 86 inputs. The matrix check passed for 128 matrices and all 64 analytical CSV/TSV pairs. The snapshot audit found 106 figures complete at the extracted precision, six partial and 13 excluded. It checked 64 replot pairs. Human signoff remains pending on all 125 ledger entries. The supplement diagnostic used its verified publisher ZIP because the existing loose XLS differs from that copy. [Snapshot audit](figure_snapshot_audit_verification.json) · [Matrix audit](figure_matrix_format_verification.json) · [Metadata audit](figure_metadata_verification.json)

The workbook SHA-256 after these checks was `6c6e767f30a73d5b788fe8e1ec8e13349ba1d4d02e66a7aa58320c040780b2f3`. The figure ledger, geometry diagnostics, geometry input manifest, metadata index and its four tabular diagnostics matched their pre-run bytes.

## Verification after the initial 11 items

Both figure discovery and the metadata index now read Sheet1 of the live workbook. At that stage Sheet1 had 1,311 named entries, including 1,308 tabular registrations and three upstream or tree-only entries. There are 125 source-review ledger items, of which 123 have registrations. The metadata index contains 130 items and 127 have registrations. The three additional materials outside the registry are the historical Kochiyama Figure 3 composite, the Kowiański Figure 7 morphotype snapshot and the Kuzawa Figure S1b/c comparison.

All 127 registered local analysis files and their registry-named public TSVs passed comparison. Of these, 126 agree literally and Aschoff 1971 differs only in missing-value notation. All 64 common analytical figure tables match their TSVs literally. The format check covered 128 matrices, the geometry check produced 2,075 diagnostics from 86 inputs, and the source audit found 106 complete at extracted precision, six partial and 13 excluded. All 125 human signoffs remain pending. Reading directly from the workbook supplied registry metadata for 11 already-indexed figures whose fields were incomplete in the older CSV cache.

The verifier checks the identities, folders, DOI or alternative identifiers, encoded public keys, source formats, snapshot declarations and human-review fields of the [previously reviewed registrations](reference_captures/figure_registry_before_intake/figure_registrations.csv). It screens current item names and source formats for figure candidates, checks figure metadata and exports against Sheet1, and compares workbook bytes at the beginning and end of the run to detect modification during validation. Original whole-file digests are checked against the historical workbook revision recorded below.

| New 2 December registrations | Extraction evidence |
| --- | --- |
| Perry and Cowey 1985 Table 1; Lambertsen et al. 1953 Table 1; Sokoloff 1959 Table 1; Norberg and Siesjö 1974 Table III; Watanabe et al. 1970 Table 4; Altenburg et al. 1969 Table 2; Michenfelder and Theye 1968 Table 1 | The seven snapshots transcribe cells under the printed table titles. |
| Wong-Riley and Carroll 1984, puff dimensions | The p. 263 Results passage prints the two dimensions. The Figure 3a caption identifies the section and layer. |
| Douglas et al. 2005, optomotor acuity | The p. 680 Results paragraph prints the mouse and rat estimates and cites Figure 2C. The Figure 2 caption supplies cohort sizes and the criterion. |
| Fisher et al. 1969, corticospinal distribution | The Discussion on p. 358 states the contrasts. |
| Kavanagh and Kelly 1987, midline thresholds | The prose reports thresholds and means on pp. 1754, 1757 and 1762. Figures 12A and 13 clarify the behavioral task. |

The [paper-by-paper intake review](source_snapshot_analysis_intake_2026-12-02.md) traces these seven table and four text registrations through their readers and exports. They add zero graphical measurements. The standard commands are `python3 ____TODO/build_figure_snapshot_audit_ledger.py`, `python3 ____TODO/audit_figure_metadata.py`, `python3 ____TODO/check_figure_source_geometry.py`, `python3 ____TODO/verify_figure_snapshot_audit.py`, `python3 ____TODO/verify_figure_matrix_format.py`, and `python3 ____TODO/verify_figure_metadata.py`. Geometry requires an environment with the documented PDF and image dependencies.

## Historical check immediately after intake

The separate intake appended 11 Sheet1 records. Registered local/public analysis pairs rose from 1,297 to 1,308. It also refreshed the automatic TSV filename sheet, adding 13 names. The pre-existing rows on both sheets and the source-disposition sheet were preserved. The updated live text audit covers 147 items and 2,287 claims, and the live export audit found zero mismatches across the 1,308 pairs. See the [source review](remaining_source_checks_2026-12-02.md).

At that point, the historical figure checks required the registry workbook to match its recorded bytes or Git baseline. The post-intake workbook had SHA-256 `17473472f8422db50b0e479f4b25e023dbaf27ccff73eed7800140038e89fa74`. A separate temporary workspace combined the current figure inputs, readers, READMEs, exports and verification code with the intake's saved pre-edit workbook, SHA-256 `c6bc9e7f0e8fecec38c6e30ae52a1633b5fc2ecfd34f6061110a0ebeaf73e169`. This workbook matches the repository at revision `433871a7cf6fad6a75315ebc7d952068afbfc841`. The projection above uses its cached Sheet1 values for the 127 reviewed items and the eight named fields shown in the CSV header. Only the temporary registry copy was substituted. The validation used a separate Git index and left all baseline checks enabled.

| Check run in the isolated workspace | Result |
| --- | --- |
| `check_figure_source_geometry.py` | 2,075 diagnostics, 86 hashed inputs. The diagnostic CSV and input manifest match the live versions byte for byte. |
| `verify_figure_snapshot_audit.py` | 125 ledger items, including 106 complete at extracted precision, six partial and 13 excluded. All 64 registered replot pairs passed. All 125 human signoffs remain pending. |
| `verify_figure_matrix_format.py` | 128 matrices, including 120 still cell-exact at the format-stage values and eight with separately verified source updates. All 64 analytical CSV/public TSV pairs matched. |
| `audit_figure_metadata.py` and `verify_figure_metadata.py` | 130 entries, 121 source-specific inputs and 64 complete analytical dictionaries. The regenerated index matches the live index byte for byte. |
| `verify_figure_temporal_ring.py` | Chugani Figure 2A preserves 101 previous records and adds one separately resolved marker with an unassigned patient, for 102 records. |

The aggregate, matrix and metadata verification JSON files also matched the live reports byte for byte. The supplement check reproduced its diagnostic from the verified publisher ZIP and reported the existing loose XLS checksum difference.
