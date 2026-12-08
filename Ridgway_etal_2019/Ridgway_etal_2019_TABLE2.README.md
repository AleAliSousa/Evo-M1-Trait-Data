# Ridgway_etal_2019_TABLE2

**Citation:** Ridgway, S. H., Brownson, R. H., van Alstyne, K. R., & Hauser, R. A. (2019). Higher neuron densities in the cerebral cortex and larger cerebellums may limit dive times of delphinids compared to deep-diving toothed whales. *PLoS ONE*, 14(12), e0226206. https://doi.org/10.1371/journal.pone.0226206 (open access, CC BY)

**Item:** Table 2 (journal p. 6) — "Neuron density by cortex layer." Average neuron densities (cells/mm³) by cortical layer (I, II, IIIA, IIIB, V, VI) in the anterior paralimbic lobule (APL) and supralimbic lobule (SLL) of four adult specimens: *Delphinus delphis* (783 g), *Tursiops truncatus* (1,559 g), *Ziphius cavirostris* (2,004 g), *Orcinus orca* (6,215 g). The paper states the Tt, Oo and Zc specimens are females; sex unstated for Dd.

## Files

- `Ridgway_etal_2019_TABLE2_snapshot.R` — snapshot script (verbatim printed-layout block, freeze-guarded)
- `Ridgway_etal_2019_TABLE2_snapshot.csv` — frozen snapshot (12 printed rows, including the table's Layer Mean rows)
- `Ridgway_etal_2019_TABLE2.R` — item reader (reads only the snapshot)
- `Ridgway_etal_2019_TABLE2.csv` <-- USE THIS (long format, 56 rows: the six layer densities plus the table's own printed Area Mean, for each lobule and species)
- `reference_tables/Ridgway_etal_2019_TABLE2_definitions.csv` — variable definitions
- Public TSV (after registration): `__Public/comparative-data/10.1371%2Fjournal.pone.0226206_TABLE2.tsv`

## Snapshot and checks

Born-digital source: values typed from the article PDF's text layer and cross-checked against the rendered page — full agreement. **Human visual check of snapshot: Pending human RA.**

The table's printed "Layer Mean" rows are the paper's own means over the two lobules, and the "Area Mean" column its means over the six layers. The Area Mean values are emitted as data (flagged in the cortical_layer column); the Layer Mean rows are **not** emitted — instead the reader recomputes every printed mean from the table's own cells (36 checks) and reports any mismatch without changing values. (In Table 3 the same 36 checks all pass.)

**Table checks: 34 pass / 2 mismatch of 36 — both mismatches trace to one cell.** The *Delphinus delphis* APL layer-II density is printed 343,613 cells/mm³, an order of magnitude above every other layer-II value in the table (all others 23,448–57,963). Two recomputations fail against it: the printed Dd layer-II mean (50,788) and the printed Dd APL area mean (16,846). Both printed means are exactly reproduced if the APL layer-II cell were **43,613** instead: (43,613 + 57,963)/2 = 50,788, and the APL row then averages to 16,846.0. So the paper's own means were computed from 43,613 and the printed cell appears to carry a spurious leading "3". The value is nevertheless **kept as printed (343,613)** in the data; the S1 Table's Dd NDAVG (20,866) equals the printed overall mean and is unaffected. A human visual check should confirm the cell against the page image.
