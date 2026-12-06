# Butti_etal_2015_Table1

Butti, C., Janeway, C. M., Townshend, C., Wicinski, B. A., Reidenberg, J. S., Ridgway, S. H., Sherwood, C. C., Hof, P. R., & Jacobs, B. (2015). The neocortex of cetartiodactyls: I. A comparative Golgi analysis of neuronal morphology in the bottlenose dolphin (*Tursiops truncatus*), the minke whale (*Balaenoptera acutorostrata*), and the humpback whale (*Megaptera novaeangliae*). *Brain Structure and Function*, 220(6), 3339–3368. https://doi.org/10.1007/s00429-014-0860-3

**Item full original title:** Table 1 Summary statistics for cetacean neurons

## What this item is
Table 1, printed pp. 3348–3349 (PDF pp. 10–11). The table is printed landscape over two pages, the second headed "Table 1 continued". It gives Golgi-traced neurons grouped by spiny/aspiny, species, cortical region and neuron type. Each printed row has n traced plus 8 measures:
- dendritic volume (Vol, µm³)
- total dendritic length (TDL, µm)
- mean segment length (MSL, µm)
- dendritic segment count (DSC)
- dendritic spine number (DSN)
- spine density (DSD, spines/µm)
- soma size (µm²)
- soma depth (µm)

Values print as mean ± a dispersion. The table does not say whether that is SD or SEM; the paper's figures use SEM.

There is one brain per species (Methods p. 3341):
- Bottlenose dolphin: 39-year-old male, 1,385 g brain.
- Minke whale: young female, 1,810 g brain.
- Humpback whale: about 2-year-old male, 3,603 g brain.

Regions are visual cortex (all three), anterior temporal (dolphin, humpback), motor (minke) and frontal and posterior temporal (humpback). The analysis table has 360 rows (45 printed rows × 8 measures).

## Files
| File | Role |
|---|---|
| `Butti_etal_2015_Table1_snapshot.csv` | Frozen snapshot, written by `Butti_etal_2015_Table1_snapshot.R` from the PDF text layer. It keeps every printed row in order: heading rows, the page-break header and footnotes a–h |
| `Butti_etal_2015_Table1_snapshot.R` | Freezes the snapshot from the PDF text layer (pdftools). Run only to rebuild the snapshot; if a rebuild differs from the frozen copy it is diverted to a `_NEW.csv` file and the run stops |
| `Butti_etal_2015_Table1.R` | Reader: reads the frozen snapshot → long CSV, table checks (`table_checks`) and public TSV `10.1007%2Fs00429-014-0860-3_Table1.tsv`. If the snapshot is missing the reader stops and names `Butti_etal_2015_Table1_snapshot.R` to run first |
| `internal_checks/Butti_etal_2015_Table1_internal_check.R` | Cross-item check: Table 1 n sums vs the neurons traced in the Methods and the Abstract |
| `internal_checks/Butti_etal_2015_Table1_internal_check.csv` | Its result, one row per check |
| `reference_tables/Butti_etal_2015_Table1_definitions.csv` | Column definitions |
| `reference_tables/Butti_etal_2015_species_key_proposed.csv` | Proposed species-key rows |

## Table checks
**In the reader** (`table_checks`, not written to a file): 26 checks, 24 pass, 2 mismatch (Python parity, 3 Dec 2026; R execution pending). The 2 flags are printed inconsistencies, kept as printed.
- **Pass: single-neuron rows.** All 12 rows with n = 1 are internally consistent (24 checks): TDL/DSC equals MSL (tolerance 1), and DSN/TDL equals DSD (tolerance 0.006).
- **Flag: duplicated row** (`duplicate_rows`, 2 rows vs 0 expected). The dolphin visual aspiny "Multipolar" row repeats the dolphin visual spiny "Multiapical" row exactly. A multipolar aspiny cell with 1,231 spines is implausible, so this is probably a typesetting copy error. It is kept as printed; do not use it as an interneuron value.
- **Flag: dispersions larger than the mean** (`dispersion_gt_mean`, 2 cells vs 0 expected). Dolphin visual Flattened DSD prints "0.26 ± 0.4" and minke motor Flattened DSD prints "0.57 ± 103". Both are kept as printed.

**Cross-item check in `internal_checks/Butti_etal_2015_Table1_internal_check.R` (writes `Butti_etal_2015_Table1_internal_check.csv`):** 12 checks, 4 pass, 8 mismatch. It compares the Table 1 n sums (spiny + aspiny) with the neurons traced per region and per species in the Methods (printed p. 3342) and with the 210 neurons of the Abstract and Methods; tolerance 0.
- **Pass: counts for 3 of 8 regions and the minke total.** These match the Methods: minke visual 39 and motor 21 (60 in total), and dolphin anterior temporal 18.
- **Flag: n does not sum to 210.** Table 1 sums to 192 neurons; the Methods and Abstract say 210. The missing 18 are short in dolphin visual (33 vs 35) and in all four humpback regions (81 vs 97). The 8 mismatches: dolphin visual 33 vs 35, humpback visual 25 vs 28, frontal 24 vs 27, anterior temporal 19 vs 26 and posterior temporal 13 vs 16; dolphin 51 vs 53, humpback 81 vs 97 and all neurons 192 vs 210.
  - Cross-check against the NeuroMorpho snapshot (`Ascoli_etal_2007_database`; 209 neurons carry this DOI): every spiny count in Table 1 matches NeuroMorpho except humpback visual (25 vs 24).
  - The gap is aspiny interneurons. NeuroMorpho holds 3 for dolphin visual (Table 1 lists 1) and 16 for the humpback (Table 1 lists none).
  - So Table 1 appears to leave out 18 aspiny interneurons. Their measurements are only in NeuroMorpho.
- R run 2026-12-05 (outputs byte-identical to the Python mirror).

## Notes
- **Count each neuron once.** NeuroMorpho holds the same neurons one by one (join on `original_article_doi` = 10.1007/s00429-014-0860-3). Do not pool these summaries with those neurons. NeuroMorpho labels the minke motor block "frontal".
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). The snapshot script uses pdftools in R; the Python version used the same pattern on the same text layer. **Human visual check of the snapshot: pending.**
- **Snapshot split, 2026-12-05:** the snapshot-building step moved out of the reader into `Butti_etal_2015_Table1_snapshot.R` (decision (e) of the internal-checks handoff); the parsing is unchanged, and the reader now stops with a clear message naming that script when the snapshot is missing.
