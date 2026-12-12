# Heiss_etal_1984_TABLE1

**Item name** `Heiss_etal_1984_TABLE1` · **Item number** `Table 1` · **Item encoded** `10.1038%2Fjcbfm.1984.30_TABLE1` — *derived, awaiting registration*
(the item is not yet in `__ReadMe.xlsx`; the code was derived as the registry formula would build it,
DOI with `/` percent-encoded + `_` + item locus, the Mink_etal_1981 convention. Apply
`registry_changes_heiss1984.csv` with `_tools/registry_apply.R`, run `_tools/file_list.R`, and rename the TSV if the registry resolves a different code.)

Heiss, W.-D., Pawlik, G., Herholz, K., Wagner, R., Goldner, H., & Wienhard, K. (1984). Regional kinetic constants and cerebral metabolic rate for glucose in normal human volunteers determined by dynamic positron emission tomography of [18F]-2-fluoro-2-deoxy-D-glucose. *Journal of Cerebral Blood Flow and Metabolism*, 4(2), 212-223. <https://doi.org/10.1038/jcbfm.1984.30>

**Item full original title:** TABLE 1. Regional rate constants of Sokoloff model in normal human subjects, pp. 216-217.

## Source

PDF held in the private source repository: `Heiss_etal_1984/Heiss_etal_1984_article.pdf`, copied from the EndNote library (Alexandra de Sousa's library; the file the reference-PDF programme filed in this paper's folder; now held in the private source repository: `Heiss_etal_1984/Heiss_etal_1984_article.pdf`). The paper's anatomical scope is assessed in `ANATOMICAL_MATCHING.md`: the thalamus is a broad sampled region, not an identified nucleus or a complete modern mask; midbrain and lentiform nucleus are composite territories; original anatomical labels are kept.

## Pipeline

```
Source (PDF)
  -> Heiss_etal_1984_TABLE1_snapshot.R   writes the frozen snapshot
  -> Heiss_etal_1984_TABLE1_snapshot.csv   FROZEN: 49 rows x 17 cols
  -> Heiss_etal_1984_TABLE1.R   clean + parse + table checks
  -> Heiss_etal_1984_TABLE1.csv   390 rows x 19 cols  ("use this")
  -> __Public/comparative-data/10.1038%2Fjcbfm.1984.30_TABLE1.tsv
  -> reference_tables/Heiss_etal_1984_TABLE1_definitions.csv
```

## Who read the values, when, and how it was checked

**Hand transcription** (HOWTO method 5) by an AI assistant (Buddy) on 2026-12-06 from 300-dpi renders of PDF pages 5-6, typed as a verbatim printed-layout block into `Heiss_etal_1984_TABLE1_snapshot.R`, which freezes it and refuses to overwrite a differing frozen copy. Ambiguous cells were re-read at 600 dpi. The PDF's text layer was read only afterwards, as a second reading: it agreed on every TABLE 1 value. The build script `Heiss_etal_1984_TABLE1.R` reads the frozen file and contains no table values; it was run with `Rscript` (R 4.3.3) from a clean session on 2026-12-06.

### Structure of the snapshot and of the analysis CSV

* TABLE 1 is printed across two pages: p. 216 carries the k1 block plus k2's Mean ± SD and Mean of both sides; p. 217 carries k2's remaining columns and the whole k3 block. The snapshot joins both pages into one 17-column grid in printed order (Region, Side, then five columns per rate constant).
* One snapshot row per printed row: 4 header rows + 43 region rows (21 bilateral regions × R/L + the midline Vermis) + 2 footnote rows. The region's "(n)" stays inside the Region cell on its own printed line. Statistics spanning the R and L lines sit on the region's first (R) row.
* The analysis CSV is **long**: one row per printed cell (region × constant × statistic), in printed order. `cell_as_printed` keeps the cell verbatim; `mean_printed` / `dispersion_printed` keep the exact printed lexemes; CL bounds are parsed into `cl_low_numeric` / `cl_high_numeric`.
* **Observation level: printed group means per region and side (7 volunteers), not species means.** The per-side and both-sides rows describe the same measurements; do not pool them as independent observations.

### Printed anomalies kept as printed

* Cerebellar cortex, k2, L side: SD printed **0.1277**, ten times the R side's 0.01375 — presumably a misprint for 0.01277. Noted on the row.
* Occipital white matter, k3, 95% CL printed **"0.0381 ± 0.0490"** with a plus-minus sign where every other CL cell prints a range dash; bounds not parsed. Noted on the row.
* Primary visual cortex, k3: the printed Mean of both sides (0.0647) is not the mean of the two printed side means (0.0684, 0.0613 → 0.06485); see the table checks. Noted on the row.

## Table checks

Result of an actual R run (2026-12-06): **65 pass, 1 mismatch, 0 not evaluable**, of 66 checks.

The relation: for every region and constant, the printed Mean of both sides is recomputed as the mean of the two printed side means (the Vermis: identity with its single M value), tolerance half a unit of the fourth printed decimal (0.00005).

| check | basis | observed | printed | difference | tolerance | status |
|---|---|---|---|---|---|---|
| `mean_both_sides_Primary_visual_cortex_k3` | Primary visual cortex k3: Mean of both sides vs mean of the printed R and L side means | 0.06485 | 0.0647 | 0.00015 | 0.00005 | mismatch |

The mismatch is the paper's own arithmetic, not a transcription slip (all three values re-read at 600 dpi): the both-sides mean was pooled over the underlying regions of interest, whose counts differ by side, not averaged from the two rounded side means. Kept as printed.

Cross-item checks (Abstract ranges, the printed correlation coefficients, and TABLE 2's cluster mean vectors) live in `internal_checks/Heiss_etal_1984_TABLE1_internal_check.R`: **25 pass, 1 mismatch of 26** — the mismatch is the Abstract's k3 maximum (0.0823 for the caudate nucleus) against TABLE 1's printed both-sides mean (0.0822), one unit of the last decimal, presumably computed from unrounded pooled data. All six printed correlations (r = 0.79, 0.59, 0.33, 0.88, 0.90, 0.56) and all twelve TABLE 2 cluster centroids reproduce from the tables' both-sides means within tolerance.

## Data role

**primary** (the authors' own FDG-PET measurements in 7 healthy male volunteers aged 28-38).

## Species names

The table prints no species; `species_as_published` carries the paper's own wording (normal human subjects). No species harmonisation has been applied and **no `_keys/` file was edited**. Proposed rows are in `reference_tables/Heiss_etal_1984_species_key_proposed.csv` (7-column `_keys/General/species_key.csv` schema).

## Human visual check of snapshot

Pending human RA. The AI-assistant reading and checks are described above. A person still needs to
lay the snapshot beside the page, read a few rows **across** (including mid-table rows), and record
`DDMMYYYY_initials` in the `Human visual check of snapshot` column.

<!-- errata:begin -->
<!-- errata:end -->
