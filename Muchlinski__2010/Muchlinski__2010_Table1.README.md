# Muchlinski__2010_Table1

## Status — built 2026-12-09; registration pending

**Validation note (2026-12-09):** the reader runs clean and its in-reader table checks pass with the documented warnings (see QA). `validate_dataset_item()` was run against the staged files via the repo clone's `_tools/dataset_builder/load_dataset_builder.R`: csv / readme / definitions / frozen_source PASS; tsv FAIL (the public TSV is withheld until registration — the expected pre-registration profile); registry_row SKIP (no registry supplied to the build-stage call; the item is not yet registered); tsv_name_match and no_trailing_underscore PASS against the proposed Item encoded `10.1016%2Fj.jhevol.2010.01.012_Table1`; errata_file_valid SKIP (no errata file).

## Source → snapshot

Muchlinski, M. N. (2010). A comparative analysis of vibrissa count and infraorbital foramen area in primates and other mammals. *Journal of Human Evolution*, *58*(6), 447–473. https://doi.org/10.1016/j.jhevol.2010.01.012

Locus: **Table 1, printed pp. 450–459**. Source PDF held in the private source repository: `Muchlinski__2010/Muchlinski-2010-A comparative analysis of vibr.pdf` (Elsevier publisher PDF, 27 pp. = printed pp. 447–473, complete; identity verified against the candidates sheet's citation from the title page before building — the sheet's M02 ask, vibrissa counts and infraorbital foramen area from museum specimens, is this paper's Tables 1 and 2; this item is the Table 1 half). The snapshot retains the printed layout: caption, the ten printed columns (Species name; n; IOF Mean / Min / Max / SD; GM Mean / Min / Max / SD), all printed group headings (superorder, order, family) in printed position, all 523 printed species rows in printed order, and meaningful blanks (blank cells are blank in print). Reader: Buddy, 2026-12-09; hand transcription from rendered page images (220 dpi); no OCR/text layer was used as numerical authority. The text layer was used only as a cross-check on the species-name set, to confirm no printed row was missed.

## Snapshot → data readable

Reader `Muchlinski__2010_Table1.R` reshapes the snapshot into one analysis row per species × printed statistic (IOF area mean / minimum / maximum / SD; GM mean / minimum / maximum / SD), carrying the printed n as `n_specimens` and a sequential `individual_id` in printed order. Cells blank in print produce no row. The reader asserts the as-printed structure (523 species rows; printed n summing to 3,476; the duplicated *Cricetomys emini*; the blank-cell patterns of *Emballonura atrata*, *Peropteryx kappleri* and *Saguinus oedipus*; the single-specimen pattern mean = min = max with no SD) and runs the consistency checks described under QA as warnings, never failures. Species names are carried as printed in `species_as_published` and harmonised in `species` per the proposed species key (two names differ: see Anomalies). The public TSV is withheld until registration (see the folder README).

## What the table is

For each species, the table gives the number of adult osteological museum specimens (n) and the species mean, minimum, maximum and standard deviation of (a) the cross-sectional area of the infraorbital foramen (IOF area, mm²) and (b) the cranial geometric mean GM = √(cranial length × maximum bizygomatic width), in mm (Materials and methods, printed p. 449). The foramen was moulded, the mould sectioned and photographed, and the area measured following the protocols of the author's companion methods paper. GM is the paper's body-size proxy (it correlates with body mass at r = 0.97 in the paper's validation sample of 45 specimens of 15 species). Sexes are pooled; no per-species sex or individual data are printed. The table spans 25 orders (8 metatherian, 17 eutherian).

## Provenance and limitations

All 4,103 rows are primary: the measurements were made for this study and are first published here; no value is attributed to an earlier publication. Limitations: (1) IOF area is a proxy for the innervation of the whole maxillary region, not of the vibrissae alone (the paper's Abstract says so), and in hystricomorphous and myomorphous rodents part of the masseter muscle passes through the foramen, so those rodents' IOF areas are not directly comparable (printed p. 449). (2) The statistics are species summaries over small samples (most n ≤ 8); individual values are not printed. (3) The companion Table 2 sample (fluid-preserved cadavers) is a different set of specimens, so Table 1 and Table 2 statistics for the same species are not paired measurements.

## Anomalies (all values kept as printed)

1. **Caption counts do not match the table.** The caption claims 527 species and the Materials and methods (printed p. 449) claim 3,488 specimens of 527 species; the table as printed carries 523 species rows and the printed n values sum to 3,476. No heading in the table lacks species rows and no species named in the text is absent, so the shortfall is the paper's own; the build follows the table.
2. ***Cricetomys emini* is printed twice** — under Muridae (n = 4) and again under Nesomyidae (n = 1) — with different values. Both printings are built as separate samples (distinguished by `individual_id` and by the family named in each row's provenance); they are not a duplicated row and are not merged.
3. **Three printed means fall outside their printed [min, max]:** *Cebus albifrons* IOF area (mean 3.12, max 3.10), *Cercocebus albigena* GM (mean 89.07, min 93.64), *Solenodon paradoxus* IOF area (mean 7.22, max 5.17).
4. **62 printed SDs exceed the largest SD mathematically possible for the printed n and range** (25 for IOF area, 37 for GM), grossly for *Otonycteris hemprichii* IOF (SD 1.13 over 0.53–0.82), *Cynocephalus volans* IOF (SD 1.13 over 0.90–1.62) and *Tapirus indicus* IOF (SD 20.31 over 162.56–182.32). Spot values were re-verified against the page images (e.g. *Antilope cervicapra* GM SD 0.63; *Bubalus bubalis* GM SD 22.64); they are as printed. The pattern suggests the SDs were computed on a different basis from the printed min/max, but the paper does not say so.
5. **Blank cells as printed:** *Emballonura atrata* (n = 6) and *Peropteryx kappleri* (n = 8) print GM statistics only, no IOF values; *Saguinus oedipus* is listed with n = 3 but all eight value cells blank. Blanks are built as absent.
6. **Rows with n > 1 but mean = min = max and no SD** (e.g. *Monophyllus redmani* n = 4, *Atelerix algirus* n = 6, *Hylobates agilis* n = 4, *Lepus americanus* IOF at n = 8), as if one specimen contributed to that measure; the printed n is carried as printed.
7. **Extreme GM minima** against their own means, kept as printed: *Ateles geoffroyi* 27.48 (mean 72.97), *Callosciurus caniceps* 14.45 (mean 36.82), *Phacochoerus aethiopicus* 83.07 (mean 258.10).
8. **Printed layout quirks kept in the snapshot:** the order heading "Artiodactyla" appears twice (again before Camelidae), and "Macropodidae" + "Diprotodontia" are repeated before *Wallabia bicolor*; Macroscelididae and Didelphidae appear with no order heading.
9. **Spelling as printed:** the blue wildebeest is printed "*Connochaete taurinus*" (no final s) and the giant panda "*Ailuropoda Melanoleuca*" (capital M). Both are kept in the snapshot and in `species_as_published`, harmonised in `species` and recorded in the proposed species key.

## Overlap

No Muchlinski__2010 item is registered and no values from this paper are held in the compiled dataset (checked 2026-12-09: the only Muchlinski hits in the repo are to Muchlinski & Rybak 1978 and Muchlinski 1988, different works). Nothing here double-counts.

## QA

- Reader run on the VM (Rscript, R 4.3.3): completes; all structural assertions pass; 4,103 analysis rows written.
- In-reader consistency checks (warnings only, values kept as printed): IOF area — 2 means outside their printed ranges (*Cebus albifrons*, *Solenodon paradoxus*), 25 SD-bound violations, 4 implied-middle inconsistencies (*Panthera leo*, *Cebus albifrons*, *Solenodon paradoxus*, *Spilocuscus maculatus*); GM — 1 mean outside its printed range (*Cercocebus albigena*), 37 SD-bound violations, 2 implied-middle inconsistencies (*Carollia brevicauda*, *Cercocebus albigena*).
- Counts: 523 printed species rows asserted; sum of printed n = 3,476 asserted; 81 blank printed cells produce no rows (523 × 8 − 4,103).
- `validate_dataset_item()`: see the Status note above.
- Human visual check of snapshot: **Pending human RA**.
