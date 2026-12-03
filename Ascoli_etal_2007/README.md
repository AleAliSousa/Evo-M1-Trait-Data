# Ascoli_etal_2007 — NeuroMorpho.Org (paper-folder notes)

The folder holds one item, `Ascoli_etal_2007_database`: the NeuroMorpho.Org Jacobs archive, one row per neuron, downloaded through the NeuroMorpho.Org API. Ascoli et al. (2007) is cited as the resource paper; there is no PDF table to build. Registry row 1370. The item was moved from the primary-data candidates list (D07) on 3 Dec 2026, and the candidates list marks D07 as Partly built.

The item README is `Ascoli_etal_2007_database.README.md`; the column definitions are in `reference_tables/Ascoli_etal_2007_database_definitions.csv`.

## Files
| File | What it is | State on 3 Dec 2026 |
|---|---|---|
| `Ascoli_etal_2007_database_snapshot.R` | Downloads the Jacobs archive (metadata and morphometry) into the frozen snapshot; it never overwrites the snapshot | written, not run |
| `Ascoli_etal_2007_database.R` | Reader: snapshot → analysis CSV and public TSV, with 14 table checks | written, not run |
| `Ascoli_etal_2007_database.README.md` | Item README | written |
| `reference_tables/Ascoli_etal_2007_database_definitions.csv` | One definition per column (83 columns) | written |
| `Ascoli_etal_2007_database_snapshot.csv`, `.csv`, public TSV | Data | **not yet: download pending** |

## Still to do (owner, on the Mac)
- [ ] **Optional test.** Set `test_n <- 5L` in the snapshot script and source it. Look at `..._snapshot_TEST.csv`, delete it, and set `test_n` back to `NA_integer_`.
- [ ] **Download.** Source the snapshot script and answer `y`, or run `Rscript Ascoli_etal_2007/Ascoli_etal_2007_database_snapshot.R --download`. Expect about an hour; if it stops, run it again and it resumes.
- [ ] **Build.** Run `Ascoli_etal_2007_database.R` (or the sweep for `Ascoli_etal_2007`). Note the printed table checks and any columns left out.
- [ ] **Cross-check.** Run the cross-check in the restricted repo: `restricted_checks/_cross_table/Ascoli_etal_2007_database_vs_Jang__2026/`.
- [ ] **Registry.** Run `_tools/file_list.R` (column L), then set S (download date) and T (`Frozen`) in row 1370.
- [ ] **Candidates list.** Move D07 to Trimmed.

## To check
- [ ] **Licence.** NeuroMorpho.Org downloads are listed as CC BY 4.0 by INCF, but the site's Terms of Use page could not be opened from Copilot. Confirm the terms before pushing the data to GitHub.
- [ ] **`region_label_m1`.** Check which labels the flag catches; it should match the 821 primary-motor neurons of Jang Table S2.
- [ ] **Double counting.** These neurons are the tracings behind the Jacobs-laboratory summary tables already in the repo and behind `Jang__2026`. Decide how the merge uses neurons rather than summaries; `original_article_doi` is the join key.
- [ ] **Species key.** Propose `_keys` rows for NeuroMorpho.Org species names after the download.
- [ ] **Scope.** Decide whether other archives are wanted, each as a separate item.
