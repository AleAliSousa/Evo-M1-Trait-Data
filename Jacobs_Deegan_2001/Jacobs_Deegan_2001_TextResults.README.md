# Jacobs_Deegan_2001_TextResults

Jacobs, G. H., & Deegan, J. F. (2001). Photopigments and colour vision in New World monkeys from the family Atelidae. Proceedings of the Royal Society B: Biological Sciences, 268(1468), 695–702. https://doi.org/10.1098/rspb.2000.1421

The 25 snapshot records come from the Methods, Results and associated figure captions on printed pp. 695–699 (PDF pp. 1–5 of `Jacobs-2001-Photopigments and colour vision in.pdf`, held in the private source repository: `Jacobs_Deegan_2001/Jacobs-2001-Photopigments and colour vision in.pdf`). Each record identifies a cohort count, result or fitted quantity and its source location. The snapshot notes pair the source passages with physical rows in the frozen CSV. [Frozen CSV](Jacobs_Deegan_2001_TextResults_snapshot.csv) · [Snapshot notes](Jacobs_Deegan_2001_TextResults_snapshot_notes.txt)

The 47 *Ateles* include two named species and 17 animals from a hybrid colony whose species could not be assigned. The nine *Lagothrix* represent two reported subspecies. Spectral estimates retain their pooled sample identity. The snapshot records the 16-versus-17 discrepancy in the trichromat fit.

The reader retains the captured fields and adds numeric value, SD and sample-size columns. `Source_row` points to the physical CSV row, counting the header as row 1. The definitions file describes the analysis fields. [Reader](Jacobs_Deegan_2001_TextResults.R) · [Analysis CSV](Jacobs_Deegan_2001_TextResults.csv) · [Definitions](reference_tables/Jacobs_Deegan_2001_TextResults_definitions.csv)

The reader uses the item name and encoded filename from the root registry and writes the public TSV under `__Public/comparative-data/`. It accepts a staging registry through `DATASET_REGISTRY`. The extraction and machine visual check were recorded on 2026-10-21. Owner visual review is pending.
