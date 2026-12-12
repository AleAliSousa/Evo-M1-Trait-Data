# AvelinodeSouza_etal_2026_TEXT

**Citation:** Avelino-de-Souza, K., Fernandez, I., Tha, K. K., Mynssen, H., Parks, A. N., Bryant, K. L., Watanabe, A., Kobayashi, M., Matsushima, T., Manger, P. R., & Patzke, N. (2026). Anatomical and Volumetric Description of the Baird's Beaked Whale (Berardius bairdii) Brain from Magnetic Resonance Imaging. *Brain Behav Evol*, 95(3). Published online May 29, 2026. https://doi.org/10.1159/000552752

**Species:** *Berardius bairdii* — the same two adult male specimens (BB1, BB2) as the TABLE2 item.

**Main trait:** brain structure size reported only in the running text — superior colliculi volume, gyrification index, and the encephalization quotients.

## Source

The same journal PDF as the TABLE2 item (held in the private source repository: `AvelinodeSouza_etal_2026/`). Statements: superior colliculi, Results/Brainstem, journal p. 11; GI, Results/Telencephalon, journal p. 4; EQs, Results/General Aspects, journal p. 4, with the EQ equations and the GI method in the Methods, journal p. 3.

## Snapshot

Constructed text snapshot (snapshot HOWTO, prose): one record per statement, in source order, with the source wording verbatim and a precise locator. Record T5 freezes the text's amygdala passage (3.27 / 4.31 cm3) **as evidence of its conflict with Table 2** (4.55 / 4.16 cm3); it emits no analysis rows — Table 2 is the item of record for the amygdala. Transcribed by an AI assistant (Buddy) on 2026-12-07 from the PDF text layer, verified against the rendered page images. Human visual check of snapshot: **Pending human RA**.

- `AvelinodeSouza_etal_2026_TEXT_snapshot.R` — snapshot script (writes only the snapshot)
- `AvelinodeSouza_etal_2026_TEXT.R` — item reader (reads the snapshot only)
- `AvelinodeSouza_etal_2026_TEXT_snapshot.csv` — frozen snapshot (5 records)

## Data readable

- `AvelinodeSouza_etal_2026_TEXT.csv` <-- USE THIS (8 rows: per specimen, superior colliculi volume, GI, EQ against the odontocete regression, EQ against the mammalian regression)

## Notes on the values

- **GI** is the Zilles contour-ratio gyrification index (total pial ÷ exposed contour, every 10th section, after Manger et al. 2012) — the canonical GI variable, not the Mota & Herculano-Houzel folding index and not the Heuer absolute GI.
- **EQs are the paper's own derivations**, carried as primary with the derivation in each row's note: brain mass measured by the authors; body mass NOT measured (animals too large) — the AnAge species average of 11.38 t was used for both specimens. Anyone pooling EQs should know the denominator is a literature average, identical for BB1 and BB2.
- The text also rounds several Table 2 values (brain volume 4,990 / 4,835 cm3; telencephalon 4,092.20 cm3) — those stay with the TABLE2 item at table precision and are not duplicated here.

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1159%2F000552752_TEXT.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `AvelinodeSouza_etal_2026_TEXT` → Item encoded `10.1159%2F000552752_TEXT`).
