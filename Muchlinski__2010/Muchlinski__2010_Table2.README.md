# Muchlinski__2010_Table2

## Status — built 2026-12-09; registration pending

**Validation note (2026-12-09):** the reader runs clean and its in-reader table checks pass with the documented warnings (see QA). `validate_dataset_item()` was run against the staged files via the repo clone's `_tools/dataset_builder/load_dataset_builder.R`: csv / readme / definitions / frozen_source PASS; tsv FAIL (the public TSV is withheld until registration — the expected pre-registration profile); registry_row SKIP (no registry supplied to the build-stage call; the item is not yet registered); tsv_name_match and no_trailing_underscore PASS against the proposed Item encoded `10.1016%2Fj.jhevol.2010.01.012_Table2`; errata_file_valid SKIP (no errata file).

## Source → snapshot

Muchlinski, M. N. (2010). A comparative analysis of vibrissa count and infraorbital foramen area in primates and other mammals. *Journal of Human Evolution*, *58*(6), 447–473. https://doi.org/10.1016/j.jhevol.2010.01.012

Locus: **Table 2, printed pp. 460–464**. Source PDF held in the private source repository: `Muchlinski__2010/Muchlinski-2010-A comparative analysis of vibr.pdf` (Elsevier publisher PDF, 27 pp. = printed pp. 447–473, complete; identity verified against the candidates sheet's citation from the title page before building — the sheet's M02 ask, vibrissa counts and infraorbital foramen area from museum specimens, is this paper's Tables 1 and 2; this item is the Table 2 half). The snapshot retains the printed layout: caption (including the table's own footnote: a value of zero indicates no vibrissae were present, and a dash indicates no data could be collected for that specimen), the ten printed columns (Species name; n; Macro-vibrissae Mean / Min / Max / SD; Micro-vibrissae Mean / Min / Max / SD), all printed group headings in printed position, all 237 printed species rows in printed order, and dashes and blanks as printed. Reader: Buddy, 2026-12-09; hand transcription from rendered page images (220 dpi); no OCR/text layer was used as numerical authority. The text layer was used only as a cross-check on the species-name set, to confirm no printed row was missed.

## Snapshot → data readable

Reader `Muchlinski__2010_Table2.R` reshapes the snapshot into one analysis row per species × printed statistic (macro-vibrissa count mean / minimum / maximum / SD; micro-vibrissa count mean / minimum / maximum / SD), carrying the printed n as `n_specimens` and a sequential `individual_id` in printed order. Cells blank or dashed in print produce no row; printed zeros are real values and are built. The reader asserts the as-printed structure (237 species rows; printed n summing to 637; the dashed macro-vibrissa blocks of *Ursus arctos* and *Isoodon obesulus*; the hominid macro-vibrissa zeros; the absence of *Homo sapiens* and *Myrmecophaga tridactyla*; the single-specimen pattern mean = min = max with no SD) and runs the consistency checks described under QA as warnings, never failures. Species names are carried as printed in `species_as_published` and harmonised in `species` per the proposed species key (two names differ: see Anomalies). The public TSV is withheld until registration (see the folder README).

## What the table is

For each species, the table gives the number of fluid-preserved cadaver specimens (n) and the mean, minimum, maximum and standard deviation of the macro-vibrissa count and of the micro-vibrissa count. Macro-vibrissae are the long, laterally oriented mystacial vibrissae; micro-vibrissae are the short hairs just above the upper lip (Results, printed p. 464). Counts were made under a dissection microscope on **one side of the face only** (left or right), and a rete ridge collar was counted as a surrogate when the vibrissa itself had fallen out (Materials and methods, printed p. 449). Specimens were adults and sub-adults pooled; sexes are pooled and not stated per species. *Homo sapiens* and *Myrmecophaga tridactyla* are not in the table: the text (printed p. 464) says they had no macro- or micro-vibrissae and were excluded from the analyses.

**Methods/table mismatch, documented:** the Materials and methods (printed p. 449) state that species **median** macro- and micro-vibrissa counts were calculated and that a total vibrissa count was defined as median macro + median micro. The table prints Mean / Min / Max / SD and no total column. The build follows the table as printed; no medians or totals are built, because none are printed.

## Provenance and limitations

All 1,819 rows are primary: the counts were made for this study and are first published here; no value is attributed to an earlier publication. Limitations: (1) counts are unilateral — doubling them for a whole-face total would be an inference, not the paper's data. (2) The statistics are species summaries over small samples (most n = 3); individual counts are not printed. (3) The companion Table 1 sample (adult skulls) is a different set of specimens, so Table 1 and Table 2 statistics for the same species are not paired measurements.

## Anomalies (all values kept as printed)

1. **Caption counts do not match the table.** The caption claims 238 species and the Materials and methods (printed p. 449) claim 634 cadavers of 238 species; the table as printed carries 237 species rows and the printed n values sum to 637. No heading in the table lacks species rows and the two species the text names as excluded are indeed absent, so the discrepancy is the paper's own; the build follows the table.
2. ***Cebus apella*'s micro-vibrissa mean (32) falls outside its printed range (19–26).**
3. **Implied-middle inconsistencies are widespread:** for 24 macro and 27 micro species rows, the printed mean, min, max and n (n ≥ 3) imply a middle value outside the printed range, beyond any rounding allowance. The extreme case is *Lagothrix lagotricha* (macro mean 33 over 11–34 and micro mean 31 over 8–31 at n = 3; the implied third value is 54 in both); *Alouatta palliata* prints macro mean = max = 29 with min 23 at n = 3, and *Ochotona princeps* macro 21 over 20–27 at n = 3. The reader warnings enumerate every case.
4. **13 printed SDs exceed the largest SD mathematically possible for the printed n and range** (4 macro, 9 micro), grossly for *Jaculus jaculus* micro (SD 4.93 over 53–54), *Vombatus ursinus* micro (SD 9.39 over 48–53) and *Macaca fascicularis* micro (SD 3.62 over 52–55).
5. **Dashes vs zeros:** the whole macro-vibrissa block is dashed (no data collectable) for *Ursus arctos* and *Isoodon obesulus* — built as absent. The hominids *Gorilla gorilla*, *Pan troglodytes* and *Pongo pygmaeus* print macro-vibrissa 0 / 0 / 0 with SD 0.00 — true zeros, built, matching the text. *Oryctolagus cuniculus* (micro) and *Cercopithecus talapoin* (micro) print n and macro statistics but no micro values at all.
6. **Fractional means as printed:** *Sus barbatus* macro 13.5 and micro 51.5; *Lemur catta* micro 9.5.
7. **Spelling as printed in this table:** "*Cynocephalus volan*" and "*Galeopterus variegates*" (Table 1 prints *volans* / *variegatus*), and the dasyuromorphian family heading is printed "**Dasypodidae**" (Table 1 prints Dasyuridae). All are kept in the snapshot; the two species names are harmonised in `species` and recorded in the proposed species key.

## Overlap

No Muchlinski__2010 item is registered and no values from this paper are held in the compiled dataset (checked 2026-12-09: the only Muchlinski hits in the repo are to Muchlinski & Rybak 1978 and Muchlinski 1988, different works). Nothing here double-counts.

## QA

- Reader run on the VM (Rscript, R 4.3.3): completes; all structural assertions pass; 1,819 analysis rows written.
- In-reader consistency checks (warnings only, values kept as printed): macro-vibrissa counts — 4 SD-bound violations, 24 implied-middle inconsistencies; micro-vibrissa counts — 1 mean outside its printed range (*Cebus apella*), 9 SD-bound violations, 27 implied-middle inconsistencies. The reader warnings name every species.
- Counts: 237 printed species rows asserted; sum of printed n = 637 asserted; 77 blank or dashed printed cells produce no rows (237 × 8 − 1,819).
- `validate_dataset_item()`: see the Status note above.
- Human visual check of snapshot: **Pending human RA**.
