# Bhagwandin_etal_2017_TEXT

**Citation:** Bhagwandin, A., Haagensen, M., & Manger, P. R. (2017). The Brain of the Black (Diceros bicornis) and White (Ceratotherium simum) African Rhinoceroses: Morphology and Volumetrics from Magnetic Resonance Imaging. *Frontiers in Neuroanatomy*, 11, 74. https://doi.org/10.3389/fnana.2017.00074

**NAME NOTE (spelling discrepancy):** the repo folder is spelled **Bhagwandon**_etal_2017, but the paper's first author is **Bhagwandin**. Item and file names follow the folder, per house convention (item names match the folder); the citation above and the registry citation use the correct spelling. The folder name itself is unchanged.

**Species:** *Diceros bicornis* (black rhinoceros) — one specimen, a 40-year-old male from the National Zoological Gardens, Pretoria, South Africa; *Ceratotherium simum* (white rhinoceros) — one specimen, a 3-year-old female from Wildlife Assignments International, Hammanskraal, South Africa. Both brains were perfusion-fixed (4% paraformaldehyde) before removal and scanned at 1.5 T; volumetry in OsiriX.

**Main trait:** brain structure size — brain mass, encephalization quotients, cerebral hemisphere dimensions, gyrification index, corpus callosum mid-sagittal area, and MRI volumes of hippocampus, amygdala, cerebellum and the ventricular system. This paper is ref [43] behind Fig. 5 of Avelino-de-Souza et al. (2026): its GI feeds panel a, its corpus callosum area panel b, and its amygdala volume panel d.

## Source

Journal PDF (publisher's version, open access, Frontiers in Neuroanatomy; kept as `Bhagwandin-2017-The Brain of the Black (Dicero.pdf`, held in the private source repository: `Bhagwandin_etal_2017/Bhagwandin-2017-The Brain of the Black (Dicero.pdf`, the filename it has on main). **The paper has no data table** — every measurement is printed in the running text: brain mass, EQs and hemisphere dimensions in the Results opening (journal p. 3), olfactory tract width on p. 4, and the Volumetric Analyses on pp. 7–8. This TEXT item therefore carries the paper's complete primary morphometric data.

## Snapshot

Constructed text snapshot (snapshot HOWTO, prose): one record per statement, in source order, with the source wording verbatim and a precise locator (24 records, T1–T24). Record T24 freezes the Discussion's derived ventricular-difference statement ("2.19 cm3 (or 122%) larger", p. 10) as a **check record only** — it emits no analysis rows; the reader uses it to verify the two printed ventricular volumes against each other. Transcribed from the PDF text layer by an AI assistant (Buddy) on 2026-12-07; every value verified against the rendered page images of journal pp. 3, 7 and 8, which agreed throughout. Human visual check of snapshot: **Pending human RA**.

- `Bhagwandin_etal_2017_TEXT_snapshot.R` — snapshot script (writes only the snapshot)
- `Bhagwandin_etal_2017_TEXT.R` — item reader (reads the snapshot only; holds no values)
- `Bhagwandin_etal_2017_TEXT_snapshot.csv` — frozen snapshot (24 records)

## Data readable

- `Bhagwandin_etal_2017_TEXT.csv` <-- USE THIS (long format: one row per specimen × measure, 24 rows; values in the printed units — g, cm, mm, cm3, ml, cm2, ratio)

## Table checks (§7a)

The reader recomputes, in memory, the two relations the paper itself supplies in the Discussion (p. 10) from the printed ventricular volumes (white 12.05 ml, black 9.86 ml): the difference (12.05 − 9.86 = 2.19, printed as "2.19 cm3") and the ratio (12.05 / 9.86 = 122%, printed as "122%"). **Result: 2 pass, 0 mismatch.** The paper prints the volumes in ml and the difference in cm3; 1 ml = 1 cm3, so the numbers are directly comparable — the unit switch is the paper's, noted here and in the definitions.

## Kept as printed (not corrected)

- **Cerebral hemisphere dimensions:** the rostrocaudal (9.3 / 10.7 cm), dorsoventral (7.1 / 6.7 cm) and mediolateral (10.4 / 10 cm) measurements are printed as measures of "the cerebral hemisphere". The mediolateral width approaches the rostrocaudal length, which suggests the width in fact spans the whole brain (both hemispheres) rather than one hemisphere. All three are carried as printed, with the scope "cerebral hemisphere (as printed)" and this caveat in the definitions — a point for the human visual check.
- **Ventricular volumes in ml** (9.86 / 12.05 ml) while every other volume in the paper is in cm3 — kept in the printed unit (variable `Ventricles_Vol.ml`); 1 ml = 1 cm3.
- **Olfactory tract width** is printed as "around 15 mm" — carried as 15 mm with the approximation stated in the row note; the statement sits in the general surface description that the paper says applies to both species, so it is carried for both specimens.
- **EQs are the paper's own derivations**, carried as primary with the derivation in each row's note: brain mass measured by the authors; body mass NOT measured — literature averages were used (male black rhinoceros 852 kg, Hitchins 1968; female white rhinoceros 1600 kg, Kirby 1920), and for the 3-year-old white rhinoceros the ADULT female average. The paper itself cautions that the EQs "must be interpreted cautiously when used in a comparative sense".

## Omissions

- The Discussion's derived comparisons (the white rhinoceros ventricular system "2.19 cm3 (or 122%) larger"; the black rhinoceros piriform cortex "around 125% larger" — a qualitative estimate with no measured volumes) are not data rows; the first is frozen as check record T24, the second is not captured.
- Home-range figures quoted in the Discussion are literature values (Skinner & Chimimba 2005), not this paper's data — not captured.
- Figure 7 plots these values against other mammals' published data — the comparative points are other studies' data, not captured (compilation rule).

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.3389%2Ffnana.2017.00074_TEXT.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `Bhagwandin_etal_2017_TEXT` → Item encoded `10.3389%2Ffnana.2017.00074_TEXT`).
