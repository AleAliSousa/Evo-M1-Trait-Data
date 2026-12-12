# Heiss_etal_1984_TABLE4

**Item name** `Heiss_etal_1984_TABLE4` · **Item number** `Table 4` · **Item encoded** `10.1038%2Fjcbfm.1984.30_TABLE4` — *derived, awaiting registration*
(the item is not yet in `__ReadMe.xlsx`; the code was derived as the registry formula would build it,
DOI with `/` percent-encoded + `_` + item locus. Apply `registry_changes_heiss1984.csv` with
`_tools/registry_apply.R`, run `_tools/file_list.R`, and rename the TSV if the registry resolves a different code.)

Heiss, W.-D., Pawlik, G., Herholz, K., Wagner, R., Goldner, H., & Wienhard, K. (1984). Regional kinetic constants and cerebral metabolic rate for glucose in normal human volunteers determined by dynamic positron emission tomography of [18F]-2-fluoro-2-deoxy-D-glucose. *Journal of Cerebral Blood Flow and Metabolism*, 4(2), 212-223. <https://doi.org/10.1038/jcbfm.1984.30>

**Item full original title:** TABLE 4. Regional cerebral metabolic rates for glucose (CMRglu) in normal human subjects. Comparison of autoradiographic CMRglu values from present study with those in the literature, p. 221.

## Source

PDF held in the private source repository: `Heiss_etal_1984/Heiss_etal_1984_article.pdf`, copied from the EndNote library.

## Pipeline

```
Source (PDF)
  -> Heiss_etal_1984_TABLE4_snapshot.R   writes the frozen snapshot
  -> Heiss_etal_1984_TABLE4_snapshot.csv   FROZEN: 26 rows x 11 cols
  -> Heiss_etal_1984_TABLE4.R   clean + parse
  -> Heiss_etal_1984_TABLE4.csv   105 rows x 14 cols  ("use this")
  -> __Public/comparative-data/10.1038%2Fjcbfm.1984.30_TABLE4.tsv
  -> reference_tables/Heiss_etal_1984_TABLE4_definitions.csv
```

## Who read the values, when, and how it was checked

**Hand transcription** (HOWTO method 5) by an AI assistant (Buddy) on 2026-12-06 from a 300-dpi render of PDF page 10, typed as a verbatim printed-layout block into `Heiss_etal_1984_TABLE4_snapshot.R`, which freezes it and refuses to overwrite a differing frozen copy. The PDF text layer was read afterwards as a second reading and agreed on every legible value. After the first freeze, an independent cell-by-cell comparison of the snapshot against a separately typed cell map caught four rows whose values sat one column to the left (a separator count slip in the typed block); the block was corrected and re-frozen before any build, and the comparison then passed on all 105 cells. The build script reads the frozen file and contains no table values; run with `Rscript` (R 4.3.3) from a clean session on 2026-12-06.

### Structure of the snapshot and of the analysis CSV

* One snapshot row per printed row: title, caption, header, 22 region rows, footnote. Cells are kept exactly as printed ("mean/CV" strings). Blank cells — the study did not report that region — stay blank and make no analysis row.
* Two printed non-values are kept verbatim: Reivich et al. (1979) prints an em dash for the CV of Cerebellar cortex and Temporal cortex, and Alavi et al. (1981) prints "?" for every CV it reports. Both parse to `cv_numeric` NA and are noted on the row.
* The analysis CSV is **long**: one row per non-blank printed cell (105), with the study in `study_as_published` / `study_id`, the mean in `CMRglc.umol_100g_min` and the CV in `cv_numeric`.
* **Observation level: printed study-level group means per region.** The nine literature columns were recalculated by Heiss et al. from the published data (Results p. 218); they are re-reports, not the original studies' own tables.

## Table checks

The table carries no relation inside itself that a check could recompute (HOWTO §7a: none is invented). Its one checkable relation is cross-item: the Present study column against TABLE 3's autoradiographic columns, in `internal_checks/Heiss_etal_1984_TABLE4_internal_check.R` — **44 pass, 0 mismatch of 44** (22 means + 22 CVs, tolerance 0.05).

## Data role

**secondary.** Nine of the ten columns re-report earlier studies (Reivich et al. 1979; Kuhl et al. 1980; Alavi et al. 1981; Mazziotta et al. 1981; Kuhl et al. 1982; Hawkins et al. 1983; Rapoport et al. 1983; Rougemont et al. 1983; Schwartz et al. 1983) and must not be pooled as new primary data. The Present study column is the authors' own autoradiographic CMRglu, identical to TABLE 3's (see the internal check); the merge takes it from TABLE 3, not from here.

## Species names

The table prints no species; `species_as_published` carries the paper's own wording (normal human subjects). No species harmonisation has been applied and **no `_keys/` file was edited**. Proposed rows are in `reference_tables/Heiss_etal_1984_species_key_proposed.csv`.

## Human visual check of snapshot

Pending human RA. The AI-assistant reading and checks are described above. A person still needs to
lay the snapshot beside the page, read a few rows **across** (including mid-table rows), and record
`DDMMYYYY_initials` in the `Human visual check of snapshot` column.

<!-- errata:begin -->
<!-- errata:end -->
