# Lange__1975

Lange, W. (1975). Cell number and cell density in the cerebellar cortex of man and some other mammals. *Cell and Tissue Research*, *157*(1), 115–124. https://doi.org/10.1007/BF00223234

Primary-data candidate **B08** of `_Evo-M1 primary-data candidates (updated 2026-12-04).xlsx`. The paper PDF (held in the private source repository: `Lange__1975/Lange-1975-Cell number and cell density in the.pdf`, Springer publisher PDF, 10 pp. = printed pp. 115–124, complete) was verified against the citation from its title page and against PubMed (PMID 804353, DOI 10.1007/BF00223234) before building; it is the 1975 paper, and its Table 1 is exactly what the sheet describes — no mislabel.

## Items built

- **Lange__1975_Table1** — Table 1 (printed p. 119): group mean numbers of cells per 0.001 mm³ in the molecular layer, Purkinje cell layer, Purkinje cells, granular layer and whole cerebellar cortex, each with its printed ± value, for 20 species. 100 analysis rows.

**Table 2 (printed p. 122) was NOT built**: it holds Purkinje:granule ratios computed from these counts and the layer volumes of Lange (1970), and the man, rhesus monkey and cat ratios are explicitly the Lange (1972) values — derived and partly re-reported, not primary measurement. A frozen snapshot of Table 2 now exists in this folder, `Lange__1975_Table2_snapshot.csv` (20 rows, one per species, in printed ratio order), transcribed 2026-12-09 by Buddy from the rendered printed p. 122 image only, no text layer used as numerical authority; the man, rhesus monkey and cat ratios (1:2991, 1:1898, 1:1580) were checked against the image and match the Lange (1972) values. Human visual check of snapshot: **Pending human RA**. Table 2 remains not built as data rows.

## Provenance in one paragraph

All Table 1 counts were made for this study in the vermal part of lobule IX (the uvula); no earlier source is named for any Table 1 value, so every row is primary. Two things to keep in mind: the printed ± values are never named as a standard deviation or standard error anywhere in the paper (and they appear even for the two N = 1 species), so they are carried as printed with the measure unnamed; and man, rhesus monkey and cat were also studied in Lange (1972), so whether the 1975 uvula counts re-use 1972 material cannot be settled from this paper — Lange 1972 is not in the repo. The pig (*Sus domestica*, N = 2) is listed in Materials and Methods but has no Table 1 row. Details are in the item README.

## Overlap check

No already-built item in the repo carries Lange 1975's numbers: the updated registry workbook (Sheet1, 1,488 rows, West 1990 at rows 1487–1488) contains no "Lange" item name and no registry row citing Lange 1975 as a source (the only "Lange" string in the workbook is the co-author "de Lange" of Wei et al. 2019); the file-level "Lange" hits in the repo are the false positives *Phalanger* and *Tupaia belangeri*. These 100 rows are genuinely new to the dataset.

## Status

Built 2026-12-09 (Buddy): manual snapshot transcribed from the rendered page image (300 dpi; no OCR/text layer used as numerical authority), R reader run on the VM, all in-reader table checks pass (Purkinje < Purkinje layer 20/20; Total within layer range 20/20). Registration is pending: the registry row is supplied in `Lange__1975_registry_rows.csv`; the public TSV is withheld by the reader until the item is registered and Item encoded is recalculated. Human visual check of snapshot: **Pending human RA**.
