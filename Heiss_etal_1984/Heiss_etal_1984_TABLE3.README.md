# Heiss_etal_1984_TABLE3

**Item name** `Heiss_etal_1984_TABLE3` · **Item number** `Table 3` · **Item encoded** `10.1038%2Fjcbfm.1984.30_TABLE3` — *derived, awaiting registration*
(the item is not yet in `__ReadMe.xlsx`; the code was derived as the registry formula would build it,
DOI with `/` percent-encoded + `_` + item locus. Apply `registry_changes_heiss1984.csv` with
`_tools/registry_apply.R`, run `_tools/file_list.R`, and rename the TSV if the registry resolves a different code.)

Heiss, W.-D., Pawlik, G., Herholz, K., Wagner, R., Goldner, H., & Wienhard, K. (1984). Regional kinetic constants and cerebral metabolic rate for glucose in normal human volunteers determined by dynamic positron emission tomography of [18F]-2-fluoro-2-deoxy-D-glucose. *Journal of Cerebral Blood Flow and Metabolism*, 4(2), 212-223. <https://doi.org/10.1038/jcbfm.1984.30>

**Item full original title:** TABLE 3. Regional cerebral metabolic rates for glucose (CMRglu) in normal human subjects — kinetic approach, p. 220.

## Source

PDF held in the private source repository: `Heiss_etal_1984/Heiss_etal_1984_article.pdf`, copied from the EndNote library. Anatomical scope: see `ANATOMICAL_MATCHING.md`. In particular the **Size column is the sampled region-of-interest size, not the volume of the whole anatomical structure** (the sampled thalamic volume is about 4.0 cm3); it is carried as printed, given no volume measure code, and must not be pooled as a structure volume.

## Pipeline

```
Source (PDF)
  -> Heiss_etal_1984_TABLE3_snapshot.R   writes the frozen snapshot
  -> Heiss_etal_1984_TABLE3_snapshot.csv   FROZEN: 48 rows x 13 cols
  -> Heiss_etal_1984_TABLE3.R   clean + parse + table checks
  -> Heiss_etal_1984_TABLE3.csv   240 rows x 20 cols  ("use this")
  -> __Public/comparative-data/10.1038%2Fjcbfm.1984.30_TABLE3.tsv
  -> reference_tables/Heiss_etal_1984_TABLE3_definitions.csv
```

## Who read the values, when, and how it was checked

**Hand transcription** (HOWTO method 5) by an AI assistant (Buddy) on 2026-12-06 from a 300-dpi render of PDF page 9, typed as a verbatim printed-layout block into `Heiss_etal_1984_TABLE3_snapshot.R`, which freezes it and refuses to overwrite a differing frozen copy. The significance columns were re-read at 600 dpi. The PDF's text layer garbles much of this table (rotated and substituted glyphs) and served only as a partial second reading where legible. The build script reads the frozen file and contains no table values; run with `Rscript` (R 4.3.3) from a clean session on 2026-12-06.

### Structure of the snapshot and of the analysis CSV

* One snapshot row per printed row: 4 header rows + 43 region rows + 1 footnote row. Region-level cells sit on the region's first (R) row, as printed.
* The analysis CSV is **long**: one row per printed cell — the sampled size, the kinetic CMRglu per side and for both sides with its 95% CL, Av. CV and Av. difference between sides, the autoradiographic CMRglu (mean) with its Av. CV, and the two significance columns kept verbatim as p-value statements.
* **Observation level: printed group means per region and side (7 volunteers), not species means.** The kinetic and autoradiographic values are two computations on the same scans, not independent samples.
* The significance columns print three forms, all kept verbatim: "(>0.1)" for a tendency, "<0.05"-style bounds, two exact values in parentheses ("(=0.066)", "(=0.079)"), and "much less than" printed with a doubled less-than glyph, written `<<0.001` (Occipital white matter, Frontolateral cortex and Occipital cortex, Variances column) where other cells print a single "<0.001".

## Table checks

Result of an actual R run (2026-12-06): **22 pass, 0 mismatch, 0 not evaluable**, of 22 checks.

The relation: for every region, the printed kinetic Both sides (mean) is recomputed as the mean of the two printed Either side means (the Vermis: identity with its single M value), tolerance half a unit of the one printed decimal (0.05). All 22 regions pass.

Cross-item: TABLE 4's Present study column is checked against this table's autoradiographic columns in `internal_checks/Heiss_etal_1984_TABLE4_internal_check.R` (**44 pass of 44**), and the Abstract's kinetic CMRglu range (17.0 occipital white matter to 41.1 frontolateral cortex) in `internal_checks/Heiss_etal_1984_TABLE1_internal_check.R` (both pass).

## Data role

**primary** (the authors' own FDG-PET measurements, computed two ways). This is the item the `__merging_cerebral_metabolic_rate` merge should take this paper's regional CMRglu from; TABLE 4's Present study column is the same autoradiographic data and adds nothing.

## Species names

The table prints no species; `species_as_published` carries the paper's own wording (normal human subjects). No species harmonisation has been applied and **no `_keys/` file was edited**. Proposed rows are in `reference_tables/Heiss_etal_1984_species_key_proposed.csv`.

## Human visual check of snapshot

Pending human RA. The AI-assistant reading and checks are described above. A person still needs to
lay the snapshot beside the page, read a few rows **across** (including mid-table rows), and record
`DDMMYYYY_initials` in the `Human visual check of snapshot` column.

<!-- errata:begin -->
<!-- errata:end -->
