# Deegan_Jacobs_2001_TextResults

Deegan, J. F., & Jacobs, G. H. (2001). Spectral Sensitivity of Gibbons: Implications for Photopigments and Color Vision. Folia Primatologica, 72(1), 26–29. https://doi.org/10.1159/000049915

The 10 snapshot records come from Materials and Methods and Results on printed p. 27 and the Figure 2 caption on p. 28 (PDF pp. 2–3 of `Deegan Ii-2001-Spectral Sensitivity of Gibbons.pdf`, held in the private source repository: `Deegan_Jacobs_2001/Deegan Ii-2001-Spectral Sensitivity of Gibbons.pdf`). Each record identifies a measurement or model parameter and its source location. The snapshot notes pair the source passages with physical rows in the frozen CSV. [Frozen CSV](Deegan_Jacobs_2001_TextResults_snapshot.csv) · [Snapshot notes](Deegan_Jacobs_2001_TextResults_snapshot_notes.txt)

The two animals are a male and a female *Hylobates lar*. The 530 and 563 nm inputs are chimpanzee pigment templates used to fit the gibbon response. The fitted weights describe the model mixture.

The reader retains the captured fields and adds numeric value, SD and sample-size columns. `Source_row` points to the physical CSV row, counting the header as row 1. The definitions file describes the analysis fields. [Reader](Deegan_Jacobs_2001_TextResults.R) · [Analysis CSV](Deegan_Jacobs_2001_TextResults.csv) · [Definitions](reference_tables/Deegan_Jacobs_2001_TextResults_definitions.csv)

The reader uses the item name and encoded filename from the root registry and writes the public TSV under `__Public/comparative-data/`. It accepts a staging registry through `DATASET_REGISTRY`. The extraction and machine visual check were recorded on 2026-10-21. Owner visual review is pending.
