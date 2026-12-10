# Baron et al. 1996 <e2><80><94> Table13

## Source and scope

Baron, G., Stephan, H., & Frahm, H. D. (1996). *Comparative Neurobiology in
Chiroptera: Macromorphology, Brain Structures, Tables, and Atlases*. Birkh<c3><a4>user.
ISBN **978-3-7643-5370-4**. Registry item `Baron_etal_1996_Table13`.

volumes of the sensory trigeminal complex and of the tractus solitarii and funicular nuclei of the medulla oblongata.

Printed on PDF pages 74-78; 150 rows, matching the species count the book gives for
these structures in its own Table 1 key (PDF pp. 264-265). Columns carried:
`trigeminal_sensory_complex_mm3`, `nucleus_tractus_solitarii_mm3`, `funicular_nuclei_mm3`, `nucleus_fascicularis_gracilis_mm3`, `nucleus_fascicularis_cuneatus_medialis_mm3`, `nucleus_fascicularis_cuneatus_externus_mm3`.

## Reproducible pipeline

1. `baron_etal_1996 book Comparative Neurobiology.pdf`, pages 74-78, is the printed source.
2. `Baron_etal_1996_Table13_snapshot.R` reads the PDF **word coordinates**
   (`pdftools::pdf_data`) and writes `Baron_etal_1996_Table13_snapshot.csv`. The book
   sets several tables in a staircase in which a row's values sit a half-line
   above its species name, so line-based parsing is not reliable; species names
   are the non-numeric tokens, data columns are recovered by clustering the right
   edges of the numeric tokens, and values are attached to species by a per-page
   vertical offset chosen to make the assignment injective.
3. `Baron_etal_1996_Table13.R` reads only the frozen snapshot and writes this local
   CSV plus `ISBN%3A9783764353704_Table13.tsv` in `__Public`.

The source's species wording, abbreviations and row order are preserved in
`Species_Baron1996`; current taxonomy is deferred to the paper-scoped species
crosswalk. All printed values are already in project units, so no unit
conversion is applied. The corresponding size-index and average-size-index
tables (Table14-15) are derived and are deliberately not transcribed.

## Checks

- exactly 150 rows, from *Eidolon helvum* through *Cheiromeles torquatus*;
- 0 empty measurement cells (printed gaps in the source, not extraction losses);
- the extractor re-derives the frozen Table 10 and Table 32 snapshots on every
  run and stops unless every species string and every value matches exactly;
- OCR letterform repairs are explicit and listed in the extractor;
- wired into the one route in step 40 (owner, 10 December 2026: the whole-source hold recorded in
  `Baron_etal_1996_overlap_taxonomy_audit.md` is lifted): `__compiled/item_columns.csv` rows, point decisions and
  species-key rows for the OCR-damaged names; rows that resolve to one species are averaged by the route; the seven
  historical taxon concepts stay unserved until the owner decides.


## Source-layout correction (2026-11-27)

The snapshot now follows printed Table 13 across PDF pp. 74–78:
caption, source-order species and family/subfamily rows, repeated page headers,
and page breaks. Metadata columns `is_header`, `source_pdf_page`, and
`species_row` are derived in `_read_baron_multpage.R`, rather than stored in
the source grid. The printed abbreviation and note definitions are now transcribed in the
first-page note block of the frozen grid. `Rscript --vanilla Baron_etal_1996_Table13.R`
reproduced the prior 150-row analysis CSV cell for cell, and
`Rscript --vanilla Baron_etal_1996_Table13_snapshot.R` confirmed that the
source extraction still matches every frozen species measurement. This is
an assistant source-layout check, not human visual signoff.


Update 2026-11-28: the first-page source note block was completed from the book PDF. `Rscript --vanilla Baron_etal_1996/Baron_etal_1996_Table13.R` rebuilt the analysis CSV byte for byte.
