# Baron et al. 1996 — Table 10

## Source and scope

Baron, G., Stephan, H., & Frahm, H. D. (1996). *Comparative Neurobiology in
Chiroptera: Macromorphology, Brain Structures, Tables, and Atlases*. Birkhäuser.
ISBN **978-3-7643-5370-4**. Registry item `Baron_etal_1996_Table10`.

Table 10 prints species-level volumes (mm³) of the five fundamental brain parts
for 272 chiropteran rows: medulla oblongata, mesencephalon, cerebellum,
diencephalon, and telencephalon. The printed `n` is retained; seven rows have no
printed `n` and remain missing rather than being inferred.

## Reproducible pipeline

1. `baron_etal_1996 book Comparative Neurobiology.pdf`, PDF pages 56–63, is the
   printed source.
2. `Baron_etal_1996_Table10_snapshot.R` (R port, 2026-11-12, of the retired `Baron_etal_1996_Table10_snapshot.py.retired`; run in a temp dir it regenerates the frozen snapshot byte-for-byte) reads the PDF text layer and writes
   `Baron_etal_1996_Table10_snapshot.csv`. Its small, literal OCR-repair table is
   documented in code and was checked against rendered page images.
3. `Baron_etal_1996_Table10.R` reads only the frozen snapshot and writes the
   local analysis CSV plus `ISBN%3A9783764353704_Table10.tsv` in `__Public`.

The source's species wording, abbreviations, addendum marker (§), and row order
are preserved in `Species_Baron1996`; current taxonomy is intentionally deferred
to the paper-scoped species crosswalk. All printed volumes are already in project
units (mm³), so no unit conversion is applied. Size indices in Tables 11–12 are
derived and are not transcribed.

## Checks

- exactly 272 rows, from *Eidolon helvum* through *Cheiromeles torquatus*;
- five non-missing volume fields on every row;
- the first and final table pages were visually checked, and every malformed
  numeric OCR token is listed explicitly in the extraction script;
- the Table 32 component-sum audit has a median absolute difference of 0.06 mm³
  from Table 10 telencephalon (rounding scale). Two much larger differences are
  visibly printed source inconsistencies, documented in the comparison report;
- the 272-row taxonomy/overlap audit is complete and reproducible in
  `Baron_etal_1996_overlap_taxonomy_audit.R`; it finds zero current core overlap. Merge wiring
  remains on hold for seven historical taxon concepts and for explicit averaging of source rows
  that collapse to the same species.

## Source-layout correction (2026-11-27)

The snapshot now follows printed Table 10 across PDF pp. 56–63,
with the caption, source-order species and taxonomic headings, repeated
page headers, and page breaks. `is_header`, `source_pdf_page`, and
`species_row` are derived by `_read_baron_multpage.R`. The printed abbreviation and note definitions are now transcribed in the
first-page note block of the frozen grid. `Rscript --vanilla Baron_etal_1996_Table10.R` reproduced the prior
272-row analysis CSV cell for cell; `Rscript --vanilla
Baron_etal_1996_Table10_snapshot.R` passed the source-grid regression.
This is an assistant layout check, not human visual signoff.


Update 2026-11-28: the first-page source note block was completed from the book PDF. `Rscript --vanilla Baron_etal_1996/Baron_etal_1996_Table10.R` rebuilt the analysis CSV byte for byte.
