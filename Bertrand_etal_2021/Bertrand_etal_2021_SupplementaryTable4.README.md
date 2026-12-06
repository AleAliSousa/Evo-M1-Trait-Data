# Bertrand_etal_2021_SupplementaryTable4

Bertrand, O. C., Püschel, H. P., Schwab, J. A., Silcox, M. T., & Brusatte, S. L. (2021). The impact of locomotion on the brain evolution of squirrels and close relatives. *Communications Biology*, 4, 460. https://doi.org/10.1038/s42003-021-01887-8

**Item full original title:** Supplementary Table 4. Sample of rodents used for the different analyses with associated body mass based on cranial length, status and locomotor behaviour.

## What this item is
Supplementary Table 4 (SI PDF p. 10) is the sample table: one row for each of the 38 species. Each row gives:
- subfamily and species;
- the specimen numbers (42 crania in all);
- status, printed as Extinct (13) or Extant (25);
- estimated body mass (g);
- locomotor category;
- the numbers of the SI references (SI p. 13) that support the category.

The caption names the specimen whose cranial length gave the body mass for each of the three taxa with several endocasts: AMNH 128706 for *Rapamys atramontis*, ROMV 1007 for *Ischyromys typus* and YPM 14736 for *Protosciurus* cf. *rachelae*. The analysis CSV has one row per printed row (38). It adds:
- `n_specimens`;
- `body_mass_specimen`;
- `body_mass_method`: cranial length, or cheek-tooth area for *Paramys copei*;
- `locomotion_references`: short citations from the SI reference list.

## Files
| File | Role |
|---|---|
| `Bertrand_etal_2021_SupplementaryTable4_snapshot.csv` | Frozen transcription: 1 header row and 38 rows × 7 columns |
| `Bertrand_etal_2021_SupplementaryTable4.R` | Reader: snapshot → CSV and public TSV `10.1038%2Fs42003-021-01887-8_SupplementaryTable4.tsv` |
| `reference_tables/Bertrand_etal_2021_SupplementaryTable4_definitions.csv` | Column definitions |
| `reference_tables/Bertrand_etal_2021_SupplementaryTable4_references.csv` | The SI reference list (SI p. 13), frozen: printed reference number → the short citation joined into `locomotion_references` |
| `reference_tables/Bertrand_etal_2021_SupplementaryTable4_lookup.csv` | Outside values keyed by Species: the body-mass specimen named in the caption (3 taxa; blank where the caption names none) and each taxon's body-mass method (Methods p. 11) |
| `reference_tables/Bertrand_etal_2021_SupplementaryTable4_families.csv` | The article's family grouping (Methods p. 11): printed subfamily → family |
| `reference_tables/Bertrand_etal_2021_SupplementaryTable4_method.csv` | The `method` text carried by every row (Methods p. 11) |
| `internal_checks/Bertrand_etal_2021_SupplementaryTable4_internal_check.R` | Cross-item check: Supplementary Table 4 against the Abstract and Methods, its caption, the SI reference list and Supplementary Table 5 |
| `internal_checks/Bertrand_etal_2021_SupplementaryTable4_internal_check.csv` | Cross-item check results, one row per check |
| `reference_tables/Bertrand_etal_2021_species_key_proposed.csv` | Proposed species-key rows (shared with Supplementary Table 5) |

## Table checks
**In the reader** (`table_checks`): none. The table prints no totals and its caption is not in the snapshot, so every check needs something printed elsewhere in the paper (the Abstract and Methods, the caption, the SI reference list or Supplementary Table 5).

**Cross-item check in `internal_checks/Bertrand_etal_2021_SupplementaryTable4_internal_check.R`** (writes `Bertrand_etal_2021_SupplementaryTable4_internal_check.csv`): Supplementary Table 4 against the Abstract and Methods (p. 11), its caption (SI p. 10), the SI reference list (SI p. 13) and the Supplementary Table 5 snapshot; 23 of 23 pass. R run 2026-12-05 (outputs byte-identical to the Python mirror).
- **Methods (p. 11):**
  - 38 taxa, 13 Extinct and 25 Extant. The extinct rows are the 13 fossil species named in the Methods.
  - 42 specimens, 12 of them ischyromyids. The Methods N values match: *Rapamys* 2, *Ischyromys* 3, *Protosciurus* 2.
  - Extant squirrels by locomotion: 7 gliding, 7 arboreal, 4 scansorial and 6 terrestrial. *Aplodontia* is fossorial.
  - Each fossil genus has the locomotor category the Methods give it.
- **Caption:** the specimen named for each body mass is listed first in its row (3 of 3).
- **References:** every printed reference number is in the SI reference list (refs 2–17).
- **Cross-table with Supplementary Table 5:** the same 38 taxa appear in the same order. Body mass and locomotion are identical in all 38 rows, and so are the specimen numbers when spaces are ignored.

## Notes
- **Source.** Supplementary Information PDF "Supplementary Figures, Tables and Code" (journal file `42003_2021_1887_MOESM2_ESM.pdf`). It is not in this folder yet: download it from the URL in the registry row.
- **How it was transcribed.** The snapshot comes from the PDF text layer as returned by a web fetch (4 Dec 2026; no PDF viewer). The text layer drops spaces at column and font boundaries, giving `ParamyinaeParamys copei`, `Scansorial2` and `Protosciuruscf.rachelae`.
  - The snapshot restores the cell boundaries. It writes "Protosciurus cf. rachelae", which is how Supplementary Table 3 spells it.
  - The reference numbers are read as their own column ("References (locomotion)"); check whether they are printed as superscripts.
- **Kept as printed:**
  - "AMNH F: AM 144638" (Supplementary Table 5 prints "AMNH F:AM 144638");
  - "AMNH114522" (no space; the same in Supplementary Tables 3 and 5 and in the Supplementary Fig. 3 caption);
  - USNM 294865, printed for both *Funisciurus pyrropus* and *Callosciurus* sp. This is probably a slip and is flagged.
- **Body masses** are estimates from cranial dimensions (equations of Bertrand et al. 2016, article ref. 85), not weighed animals. For the averaged taxa the body mass comes from one specimen, while the endocranial values in Supplementary Table 5 are means over all of them.
- **Locomotion.**
  - Fossil categories come from postcranial and semicircular-canal evidence.
  - Extant categories come from natural-history sources (refs 8–16).
  - "Terrestrial" means semi-fossorial in the sense of Samuels & Van Valkenburgh (Methods p. 11).
- **Outside values frozen with the item (2026-12-05).** The caption's body-mass specimens, the body-mass methods and the row method text (Methods p. 11), the family grouping (Methods p. 11) and the short citations of the SI reference list (SI p. 13) are not in the snapshot; they are frozen as data in the four `reference_tables/` files above and the reader joins them from there instead of typing them in. Re-run after the freeze: outputs byte-identical.
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
