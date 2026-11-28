# Jacobs et al. 2016 - Table 1 newborn cortical-layer thickness

## Source

Jacobs, B., Lee, L., Schall, M., Raghanti, M. A., Lewandowski, A. H., Kottwitz, J. J.,
Roberts, J. F., Hof, P. R., & Sherwood, C. C. (2016). Neocortical neuronal morphology in
the newborn giraffe (*Giraffa camelopardalis tippelskirchi*) and African elephant
(*Loxodonta africana*). *Journal of Comparative Neurology*, 524, 257-287.
DOI `10.1002/cne.23841`.

The openly available Colorado College author copy was downloaded from
`https://www.coloradocollege.edu/dotAsset/f0f0cd15-dac1-4695-9a39-6f7eba5810f5.pdf` after the
EndNote database was checked and found not to contain the record or attachment. SHA-256:
`b675b02029316ff43f393527e04726354925061fc2e04c702ffdb7cb8273bd74`.

## Build

- Frozen source: `Jacobs_etal_2016_Table1_snapshot.csv`, a four-column sketch of the two stacked printed panels in Table 1 on PDF page 4. The giraffe's motor/visual and elephant's frontal/motor/occipital values remain side by side with the printed layer rows and mean ± SD in each cell. The R builder gathers region columns and splits mean/SD.
- Builder: `Jacobs_etal_2016_Table1.R`.
- Output: 35 long rows covering newborn giraffe M1/V1 and newborn elephant frontal/M1/occipital cortex.
- Granularity: one specimen per species, summarized across 10 sampling locations per region.

Age, sex, region and specimen-level status are explicit. Every printed dash is retained as
`layer_status = absent`; it is not converted to a numerical zero. The 1-day-old giraffe and
stillborn elephant must not be pooled with adult values without an age model.

## Checks

All Table 1 values and SDs were checked against the rendered page. Some independently averaged and
rounded layer means differ from the printed total by 1 um; the merge QA file retains those differences.

Layout correction 2026-11-27: the former six-column long snapshot repeated
species and region labels for every measurement. The printed panel layout was
restored, and `Rscript Jacobs_etal_2016/Jacobs_etal_2016_Table1.R` rebuilt the
35-row analysis CSV byte-identically (SHA-256
`b67b820e70a3f758df6add3a0b319f4f8447909b822d022e158c8ce71d91b06f`).
This assistant layout check is separate from human source signoff.
