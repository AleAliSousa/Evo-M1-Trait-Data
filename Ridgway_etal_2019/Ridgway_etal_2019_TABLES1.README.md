# Ridgway_etal_2019_TABLES1

**Citation:** Ridgway, S. H., Brownson, R. H., van Alstyne, K. R., & Hauser, R. A. (2019). Higher neuron densities in the cerebral cortex and larger cerebellums may limit dive times of delphinids compared to deep-diving toothed whales. *PLoS ONE*, 14(12), e0226206. https://doi.org/10.1371/journal.pone.0226206 (open access, CC BY)

**Item:** S1 Table (supplementary file `pone.0226206.s001.docx`, held in the private source repository: `Ridgway_etal_2019/pone.0226206.s001.docx`) — "Values from the current studies compared to published values." Per species/sample: average neocortical neuron density (NDAVG) and glia density (GDAVG), cortical surface area (SACx), cortical thickness (TCx), total neocortical neuron number (NTOTAL, ×10⁹), brain mass (MBrain), cortical gray matter mass (MCGM), cerebellum mass (MCb) and body mass (MBody), for 11 cetacean species plus *Homo sapiens* as the comparison row.

**Provenance is per row, as the table prints it:** rows marked "auth" are the authors' own measurements (data_role **primary**: *Ziphius cavirostris*, *Delphinus delphis*, *Tursiops truncatus* adult, *Orcinus orca* adult and neonate). Rows with a bracketed source are values this paper re-reports from earlier publications (data_role **secondary**), with the cited work identified in every row's note: [31] Morgane, McFarland & Jacobs 1982; [36] Haug 1987; [36, 87] Haug 1987 + Ridgway & Brownson 1984; [37] Ridgway, Carlin, Van Alstyne, Hanson & Tarpley 2017; [38] Tower 1954; [40] Garey & Leuba 1986; [44] Kern et al. 2011; [45] Mortensen et al. 2014; [88] the paper's human comparison source. Per the compilation rule, secondary rows here should not be pooled where the cited primary is itself built; none of [31], [36]–[38], [40], [44], [45] is currently in the dataset.

**Printed marks, preserved in the notes:** "AVG" = averaged adult data from a previous publication [37]; "*" after a species code = neonatal specimen; the triangle on some SACx values = surface-area estimates based on other previously measured brains of similar mass [37]; "(as)"/"(ps)" on the *Megaptera novaeangliae* NDAVG = anterior / posterior supracallosal sector values, carried as two rows. "-" cells emit no rows.

**Why this item was built:** it carries the two cerebellum masses Avelino-de-Souza et al. (2026) plot in their Fig. 5f — *Kogia breviceps* MCb 57 g (sourced to [37], Ridgway et al. 2017) and *Ziphius cavirostris* MCb 220 g (authors' own) — which Avelino converted to volumes by dividing by 1.036 g/mL. Neither value was previously in Evo-M1.

## Files

- `pone.0226206.s001.docx` — the supplementary file as published (born-digital source; the reader's snapshot is a verbatim transcription of its table)
- `Ridgway_etal_2019_TABLES1_snapshot.R` — snapshot script (verbatim printed-layout block, freeze-guarded)
- `Ridgway_etal_2019_TABLES1_snapshot.csv` — frozen snapshot (17 printed rows + header)
- `Ridgway_etal_2019_TABLES1.R` — item reader (reads only the snapshot)
- `Ridgway_etal_2019_TABLES1.csv` <-- USE THIS (long format: 105 rows — one per sample × measure, with data_role and source per row)
- `reference_tables/Ridgway_etal_2019_TABLES1_definitions.csv` — variable definitions
- Public TSV (after registration): `__Public/comparative-data/10.1371%2Fjournal.pone.0226206_TABLES1.tsv`

## Snapshot and checks

The docx table was extracted cell by cell and cross-checked two ways: the five "auth" rows reproduce the paper's main-table values exactly (brain masses from the Tables 1–3 headings; NDAVG/GDAVG equal to the Tables 2–3 overall means — the reader re-verifies all 12 equalities in its table checks), and the *Ziphius* cerebellum share quoted in the text (11% of brain mass; 220/2,004 = 11.0%) and the *Kogia* share (10%; 57/596 = 9.6%) agree with the S1 cells. **Human visual check of snapshot: Pending human RA.**
