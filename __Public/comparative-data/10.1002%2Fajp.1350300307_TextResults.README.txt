# Jacobs_Deegan_1993_TextResults

Jacobs, G. H., & Deegan, J. F. (1993). Photopigments underlying color vision in ringtail lemurs (Lemur catta) and brown lemurs (Eulemur fulvus). American Journal of Primatology, 30(3), 243–256. https://doi.org/10.1002/ajp.1350300307

The nine snapshot records come from Results, Discussion and the associated figure captions on printed pp. 248–252 (PDF pp. 6–10 of `jacobs_deegan_1993.pdf`, held in the private source repository: `Jacobs_Deegan_1993/jacobs_deegan_1993.pdf`). Each record identifies a reported pigment estimate or model parameter and its source location. The snapshot notes pair the source passages with physical rows in the frozen CSV. [Frozen CSV](Jacobs_Deegan_1993_TextResults_snapshot.csv) · [Snapshot notes](Jacobs_Deegan_1993_TextResults_snapshot_notes.txt)

The ERG estimates include species-specific curves and one pooled SWS result. The two black-lemur observations are secondary measurements attributed to Bowmaker’s 1991 chapter, *Visual pigments and colour vision in primates*.

The reader retains the captured fields and adds numeric value, SD, sample size and a reference key. The paper folder also contains the cited source key in `reference_tables/Jacobs_Deegan_1993_TextResults_references.csv`. `Source_row` points to the physical CSV row, counting the header as row 1. The definitions file describes the analysis fields. [Reader](Jacobs_Deegan_1993_TextResults.R) · [Analysis CSV](Jacobs_Deegan_1993_TextResults.csv) · [Definitions](reference_tables/Jacobs_Deegan_1993_TextResults_definitions.csv)

The reader uses the item name and encoded filename from the root registry and writes the public TSV under `__Public/comparative-data/`. It accepts a staging registry through `DATASET_REGISTRY`. The extraction and machine visual check were recorded on 2026-10-21. Owner visual review is pending.
