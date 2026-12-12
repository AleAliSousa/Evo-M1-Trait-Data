# Jacobs_etal_2011

Jacobs, B., Lubs, J., Hannan, M., Anderson, K., Butti, C., Sherwood, C. C., Hof, P. R., & Manger, P. R. (2011). Neuronal morphology in the African elephant (*Loxodonta africana*) neocortex. *Brain Structure and Function*, *215*(3–4), 273–298. https://doi.org/10.1007/s00429-010-0288-3

Primary-data candidate **D04** of `_Evo-M1 primary-data candidates (updated 2026-12-04).xlsx`. The paper PDF (held in the private source repository: `Jacobs_etal_2011/Jacobs-2011-Neuronal morphology in the African.pdf`, Springer publisher PDF, 26 pp. = printed pp. 273–298, complete) was verified against the citation from its title page before building; it is the 2011 paper, and Table 2 (printed p. 282) is its per-neuron data table.

## Items built

- **Jacobs_etal_2011_Table2** — Table 2 (printed p. 282): per-neuron Golgi morphometry (dendritic volume, total dendritic length, dendritic segment count, dendritic spine number, soma size, soma depth) for the 41 elephant neocortical neurons illustrated in Figs. 5–7, 22 frontal and 19 occipital. 237 analysis rows, all primary.

The build follows the owner's whole-table rule (2026-12-09: "no partial tables"): the snapshot transcribes the whole of Table 2 and the item builds the whole table. The two derived ratio columns (MSL = TDL/DSC; DSD = DSN/TDL) are retained in the snapshot and verified by in-reader recomputation, not built as data rows, because their inputs are already rows (the Lange Table 2 / Latimer difference-column precedent). The nine printed DSN dashes (aspiny neurons) are omitted, not zeroed.

One discrepancy with the candidates sheet is documented, not silently absorbed: the sheet describes the build as "75 Golgi-traced neurons", but 75 is the study's total traced sample (abstract; printed pp. 275–276); Table 2 itself lists the 41 neurons drawn in Figs. 5, 6 and 7, as its footnote a states. The build target named by the sheet — Table 2 — is present, complete and exactly the per-neuron morphology table intended, so it was built whole and the count difference is recorded in the item README. The text's group statistics over the larger sample (e.g. superficial pyramidal n = 40) are not part of the item.

## Provenance in one paragraph

All 41 neurons were impregnated (modified rapid Golgi), traced (Neurolucida) and measured for this study in two free-ranging adult male elephants (LA1 and LA3, c. 20–30 years old) and are first published here — data role primary throughout, with no re-reported column. The table does not identify which elephant each neuron came from. Anomalies kept as printed and documented in the item README: cell 5D's printed MSL (104) is irreconcilable with its printed TDL and DSC (which give 78); the printed MSL of 5J and 6O and the printed DSD of 6J each sit one rounding step from recomputation; footnote a prints "indentified" [sic].

## Overlap check

The compiled dataset (2026-12-04 build, `compiled_long.csv.gz`) holds **zero** rows sourced to Jacobs et al. 2011 (checked 2026-12-09), so the 237 per-neuron rows are new to the dataset. Two pooled statistics computed from this study's larger traced sample are already carried second-hand: `Jacobs_etal_2015_Table4` holds pooled pyramidal soma area (516 µm²) and soma depth (794 µm) for *Loxodonta africana*, both flagged secondary there — group means over the 40 superficial pyramidal neurons, not values from this table, and no row here duplicates them. `Jacobs_etal_2016_Table1` (57 compiled *Loxodonta* rows) is the newborn-elephant study the sheet mentions — a different animal, no overlap. The sheet's caution that these tracings also sit in the Ascoli et al. 2007 NeuroMorpho database (164 elephant neurons) could not be checked from the compiled dataset, which holds no Ascoli database item; within this repository, no per-cell duplication exists.

## Status

Built 2026-12-09 (Buddy): manual snapshot transcribed from the rendered page image (300 dpi; no OCR/text layer used as numerical authority) and cross-checked against a 400 dpi rendering of printed p. 282; R reader run on the VM; all in-reader table checks pass, with the documented warnings on cells 5D, 5J, 6O and 6J. Registration is pending: the registry row is supplied in `Jacobs_etal_2011_registry_rows.csv`; the public TSV is withheld by the reader until the item is registered and Item encoded is recalculated. Human visual check of snapshot: **Pending human RA**.
