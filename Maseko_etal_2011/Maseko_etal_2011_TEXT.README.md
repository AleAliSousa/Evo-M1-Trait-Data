# Maseko_etal_2011_TEXT

**Citation:** Maseko, B. C., Spocter, M. A., Haagensen, M., & Manger, P. R. (2011). Volumetric analysis of the African elephant ventricular system. *The Anatomical Record*, *294*(8), 1412–1417. https://doi.org/10.1002/ar.21431

**Species:** *Loxodonta africana* — three adult male specimens (LA1, LA2, LA3; ages 20–30 years; brains from Manger et al. 2009).

**Main trait:** total ventricular volume (TVV) and brain mass — the African elephant ventricular volumes that are the primary data behind Fig. 5 panel e of Avelino-de-Souza et al. 2026 (this paper is their ref. [51]).

## Source

The journal PDF held in the private source repository: `Maseko_etal_2011/Maskeo-2011-Volumetric analysis of the African.pdf`. **The paper prints no data table.** Its only primary measurements are stated in one sentence in the Results (journal p. 1414): "In terms of TVV, the results obtained for the three elephants were: LA1 – TVV = 223.58 mL, brain mass = 5145 g; LA2 – TVV = 249.06 mL, brain mass = 5250 g; LA3 – TVV = 243.68 mL, brain mass = 4835 g." The TVV definition (lateral ventricles + third ventricle + cerebral aqueduct + fourth ventricle; olfactory ventricles excluded) is in the Methods, journal pp. 1413–1414.

## Snapshot

Constructed text snapshot (snapshot HOWTO, prose): one record per statement, in source order, with the source wording verbatim and a precise locator. Records T1–T6 carry the Results sentence (one record per specimen × quantity); records T7–T8 freeze the Abstract's rounded summary (~240 mL; ~5 kg) **as evidence only** — they emit no analysis rows and are used by the reader's consistency checks. Transcribed by an AI assistant (Buddy) on 2026-12-07 from the PDF text layer, verified against the rendered page image of journal p. 1414. Human visual check of snapshot: **Pending human RA**.

- `Maseko_etal_2011_TEXT_snapshot.R` — snapshot script (writes only the snapshot)
- `Maseko_etal_2011_TEXT.R` — item reader (reads the snapshot only)
- `Maseko_etal_2011_TEXT_snapshot.csv` — frozen snapshot (8 records)

## Data readable

- `Maseko_etal_2011_TEXT.csv` <-- USE THIS (6 rows: per specimen, total ventricular volume in mL and brain mass in g)

## Notes on the values

- **No per-ventricle breakdown exists in this paper.** Despite the title and the tasking expectation of lateral/third/fourth ventricle volumes, the paper reports only the TOTAL ventricular volume per specimen; no individual ventricle volumes are printed in any table, figure or text passage. TVV includes the lateral ventricles, the third ventricle, the cerebral aqueduct and the fourth ventricle, and excludes the olfactory ventricles (the olfactory bulbs could not be dissected with the whole brain; Methods, p. 1414).
- **Consistency checks (in the reader, in memory):** the mean of the three printed TVVs is 238.77 mL and the mean brain mass is 5076.7 g (5.077 kg) — both round to the Abstract's approximate figures (~240 mL; ~5 kg). 2 checks, 2 pass.
- **Author-name misspelling in the source PDF:** the PDF itself prints the first author's surname as "MASKEO" in the title-page author line and in the running head ("MASKEO ET AL.") — a publisher's misprint. The author is Busisiwe C. **Maseko** (as in her other publications, e.g. Maseko et al. 2012). The repo PDF filename (held in the private source repository: `Maseko_etal_2011/Maskeo-2011-Volumetric analysis of the African.pdf`) carries the same misspelling and is kept exactly as on main.
- **Not extracted:** the comparative TVV/brain-mass data for primates, insectivores and chiropterans plotted in Fig. 2 are other sources' data (Stephan et al. 1981; Baron et al. 1996), present in this dataset under those papers; the Fig. 2 regression equations and the group ranges quoted in the Discussion (e.g. human TVV ~20 mL, from Stephan et al. 1981) are analysis output / cited values, not this paper's measurements.

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1002%2Far.21431_TEXT.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `Maseko_etal_2011_TEXT` → Item encoded `10.1002%2Far.21431_TEXT`).
