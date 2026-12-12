# Phillips_etal_2015

Phillips, K. A., Stimpson, C. D., Smaers, J. B., Raghanti, M. A., Jacobs, B., Popratiloff, A., Hof, P. R., & Sherwood, C. C. (2015). The corpus callosum in primates: Processing speed of axons and the evolution of hemispheric asymmetry. *Proceedings of the Royal Society B: Biological Sciences*, *282*(1818), 20151535. https://doi.org/10.1098/rspb.2015.1535

Primary-data candidate **O02** of `_Evo-M1 primary-data candidates (updated 2026-12-04).xlsx`. The paper PDF (held in the private source repository: `Phillips_etal_2015/Phillips-2015-The corpus callosum.pdf`, Royal Society publisher PDF, 9 pp. = the complete article) was verified against the citation from its title page before building; it is the 2015 paper, and Table 1 (printed p. 2) is its data table. The candidates sheet's citation elides the author list with an ellipsis and its check note asks for the full list and the sample to be confirmed before registering: both are confirmed from the paper itself — eight authors (Kimberley A. Phillips, Cheryl D. Stimpson, Jeroen B. Smaers, Mary Ann Raghanti, Bob Jacobs, Anastas Popratiloff, Patrick R. Hof, Chet C. Sherwood) and a sample of 15 individual anthropoid primates of 14 species.

## Items built

- **Phillips_etal_2015_Table1** — Table 1 (printed p. 2): for each of the 15 individuals, brain mass (g) and the median and 95th percentile myelinated axon diameter (µm) of the corpus callosum, averaged over all callosal regions sampled. 45 analysis rows, all primary.

The build follows the owner's whole-table rule (2026-12-09: "no partial tables"): the snapshot transcribes the whole of Table 1, including the two estimated cross-brain conduction time columns. Those columns are the authors' derived estimates, computed from the same rows' brain mass and axon diameter by a formula stated in the paper, so — the derived-column exception in the same rule, following the Lange Table 2 / Latimer difference-column precedent — they are retained in the snapshot and verified by in-reader recomputation (30/30 reproduce within 2% from the printed inputs), not built as data rows. Table 2 (printed p. 7) is PGLS regression coefficients — analysis statistics, not trait data — and was not built; the sheet's target is Table 1 only.

## Provenance in one paragraph

Everything built here was measured for this study and is first published here: the brain masses weighed by the team (non-human brains at perfusion or on receipt; human brains at autopsy) and the axon diameters measured by transmission electron microscopy of the callosal tissue (a mean of 397 axons per region per specimen; myelinated axons only). Nothing in Table 1 is re-reported from an earlier source. The one serious anomaly is internal: Table 1 names the macaque *Macaca nemestrina*, while the Methods, the Figure 1 phylogeny, the Figure 3 caption and the Figure 5 panel all name it *Macaca maura* — two different species, unresolved in the paper; the table's name is kept as printed and the conflict is flagged in the item README and the species key. Smaller documented points: the caption's 15 h postmortem maximum against the Methods' 14 h for non-human brains; the printed conduction-time formula's multiplication asterisk where division is meant; the text's rounded 3–9 ms range against the tabled 2.74 ms minimum; and a 1-year-old *Pithecia* among otherwise adult individuals.

## Overlap check

The compiled dataset (2026-12-04 build, `compiled_long.csv.gz`) holds zero rows sourced to Phillips et al. 2015 and no corpus callosum axon diameter variable of any kind (checked 2026-12-09), so the 30 diameter rows are genuinely new — a new trait axis, as the sheet's rationale says. The 15 individual brain masses are new as specimen values; species brain mass is already carried from many other sources, and the callosal area data of the team's earlier paper are already built as `Phillips_etal_2007_Table1` (a different trait).

## Status

Built 2026-12-09 (Buddy): manual snapshot transcribed from the rendered page image (300 dpi; no OCR/text layer used as numerical authority); R reader run on the VM; all in-reader table checks pass (45 rows; conduction-time recomputation 30/30 within 2%). Registration is pending: the registry row is supplied in `Phillips_etal_2015_registry_rows.csv`; the public TSV is withheld by the reader until the item is registered and Item encoded is recalculated. Human visual check of snapshot: **Pending human RA**.
