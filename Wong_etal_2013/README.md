# Wong_etal_2013

Wong, P., Peebles, J. K., Asplund, C. L., Collins, C. E., Herculano-Houzel, S., & Kaas, J. H. (2013). Faster scaling of auditory neurons in cortical areas relative to subcortical structures in primate brains. *Brain, Behavior and Evolution*, *81*(4), 209–218. https://doi.org/10.1159/000350709

Primary-data candidate **B07** of `_Evo-M1 primary-data candidates (updated 2026-12-04).xlsx`. The paper PDF (held in the private source repository: `Wong_etal_2013/Wong-2013-Faster scaling of au.pdf`, Karger publisher PDF, 10 pp. = printed pp. 209–218, complete) was verified against the citation from its title page before building; it is the 2013 paper, and Table 1 is its only table.

## Items built

- **Wong_etal_2013_Table1** — Table 1 (printed p. 213): single-hemisphere mass (g) and neuron number (millions) for the inferior colliculus, medial geniculate nucleus and auditory cortex (Area A), plus the half-brain and cortical gray matter reference values, for 7 species. 63 analysis rows (40 primary + 23 secondary).

The build follows the owner's whole-table rule (2026-12-09: "no partial tables"): the snapshot transcribes the whole of Table 1 and the item builds the whole table. Columns that add no new data are not omitted; they are carried as analysis rows flagged secondary with their original source named on each row (the West 1990 Table II mechanism). The printed Variation row is retained in the snapshot and used as an in-reader check, not built as data. Fig. 5 was **not** digitised: the non-neuronal cell values the candidates sheet mentions exist only as unlabelled points in that figure and as numbers nowhere in the paper — the absence is documented in the item README, not filled.

## Provenance in one paragraph

The six auditory-structure columns were measured for this study by the isotropic fractionator and are primary — first published here. The four reference columns (½ brain mass and neurons; cortex GM mass and neurons) are species averages re-reported from Herculano-Houzel et al. (2007, 2008) and Gabi et al. (2010), per the table's own footnote, except the *Eulemur mongoz* ½ brain mass, which is from Stephan et al. (1981); each such row is flagged secondary with its source, to be counted once at the primary source. Anomalies kept as printed and documented in the item README: the table's "*Otolemur garnettii*" against the text's "*Otolemur garnetti*"; "*Papio cynocephalus*" in the table against *P. cynocephalus anubis* in Methods; six auditory cells with no printed SD; and a printed IC-neuron Variation (4.4) that does not reproduce from the printed means (4.53).

## Overlap check

The compiled dataset (2026-12-04 build, `compiled_long.csv.gz`) holds zero rows sourced to Wong et al. 2013 (checked 2026-12-09, and re-confirmed during this build), so the 40 primary auditory rows are genuinely new. The secondary rows' originals are already carried under their own items — `Gabi_etal_2010_Table1` is a built item and Herculano-Houzel-sourced items account for ~4,900 compiled rows — which is why the reference columns are flagged secondary rather than counted here.

## Status

Built 2026-12-09 (Buddy): manual snapshot transcribed from the rendered page image (300 dpi; no OCR/text layer used as numerical authority) and spot-verified against a freshly rendered page image of printed p. 213; R reader run on the VM; all in-reader table checks pass (printed Variation reproduces 9/10 columns, IC neurons exception documented). Registration is pending: the registry row is supplied in `Wong_etal_2013_registry_rows.csv`; the public TSV is withheld by the reader until the item is registered and Item encoded is recalculated. Human visual check of snapshot: **Pending human RA**.
