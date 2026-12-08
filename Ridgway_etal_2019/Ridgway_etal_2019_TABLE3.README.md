# Ridgway_etal_2019_TABLE3

**Citation:** Ridgway, S. H., Brownson, R. H., van Alstyne, K. R., & Hauser, R. A. (2019). Higher neuron densities in the cerebral cortex and larger cerebellums may limit dive times of delphinids compared to deep-diving toothed whales. *PLoS ONE*, 14(12), e0226206. https://doi.org/10.1371/journal.pone.0226206 (open access, CC BY)

**Item:** Table 3 (journal p. 6) — "Glia density by cortex layer." Average glial densities (cells/mm³) by cortical layer (I, II, IIIA, IIIB, V, VI) in the anterior paralimbic lobule (APL) and supralimbic lobule (SLL) of the same four adult specimens as Table 2.

## Files

- `Ridgway_etal_2019_TABLE3_snapshot.R` — snapshot script (verbatim printed-layout block, freeze-guarded)
- `Ridgway_etal_2019_TABLE3_snapshot.csv` — frozen snapshot (12 printed rows, including the table's Layer Mean rows)
- `Ridgway_etal_2019_TABLE3.R` — item reader (reads only the snapshot)
- `Ridgway_etal_2019_TABLE3.csv` <-- USE THIS (long format, 56 rows: the six layer densities plus the table's own printed Area Mean, for each lobule and species)
- `reference_tables/Ridgway_etal_2019_TABLE3_definitions.csv` — variable definitions
- Public TSV (after registration): `__Public/comparative-data/10.1371%2Fjournal.pone.0226206_TABLE3.tsv`

## Snapshot and checks

Born-digital source: values typed from the article PDF's text layer and cross-checked against the rendered page — full agreement. **Human visual check of snapshot: Pending human RA.**

As in Table 2, the printed Area Mean values are emitted as data (flagged in the cortical_layer column) and the printed Layer Mean rows are not emitted; the reader recomputes all 36 printed means from the table's own cells and reports mismatches without changing values.
