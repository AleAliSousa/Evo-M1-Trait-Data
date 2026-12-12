# Maseko_etal_2012_TABLE1

**Citation:** Maseko, B. C., Spocter, M. A., Haagensen, M., & Manger, P. R. (2012). Elephants have relatively the largest cerebellum size of mammals. *The Anatomical Record*, *295*, 661–672. https://doi.org/10.1002/ar.22425

**Species:** elephants (*Loxodonta africana*, incl. the three adult males LA1–LA3 of Manger et al., 2009; *Elephas maximus*), 39 individual odontocete cetaceans (6 species), and printed group ranges for insectivores (28 species), microchiropterans (222), megachiropterans (47) and primates (46).

**Main trait:** brain structure size — whole-brain mass, total cerebellum volume, and the cerebellar quotient (CQ). This table is the source Avelino-de-Souza et al. (2026) cite as ref [48] for the cerebellum volumes in their Fig. 5, panel f.

## Source

Journal PDF (publisher's version; the file Michael added to the repo folder as `Maseko-2012-Elephants Have Relat.pdf`, kept under the same name (held in the private source repository: `Maseko_etal_2012/Maseko-2012-Elephants Have Relat.pdf`)). Table 1 is on journal p. 663 (PDF page 3).

## Snapshot

Hand transcription (snapshot HOWTO method 5): the printed table typed verbatim, in printed layout — group heading rows kept as rows, the four group ranges kept with their printed en dashes — into the snapshot script and frozen as the snapshot CSV with a freeze-guard. Transcribed from the PDF text layer and verified cell by cell against the rendered page image at 200 dpi by an AI assistant (Buddy) on 2026-12-07; the two agreed on every cell. Human visual check of snapshot: **Pending human RA**.

- `Maseko_etal_2012_TABLE1_snapshot.R` — transcription script (writes only the snapshot)
- `Maseko_etal_2012_TABLE1.R` — item reader (reads the snapshot only; holds no table values)
- `Maseko_etal_2012_TABLE1_snapshot.csv` — frozen snapshot (52 rows: 2 group headings, 46 individual rows, 4 group-range rows)

## Data readable

- `Maseko_etal_2012_TABLE1.csv` <-- USE THIS (long format: one row per printed row × measure, 162 rows; values in the printed units — g, mL, CQ ratio)

**Data roles (compilation rule):** the printed Source column decides the role per row. Source (1) "this study" — the authors' own MRI measurements (LA1–LA3 and the two harbor porpoises) — is **primary** (15 rows). Everything re-reported from a published study is **secondary**, with the study named in every row's note: (2) Shoshani et al. (2006), the four non-LA elephants; (3) Stephan et al. (1981) and (4) Baron et al. (1996), the four group ranges (emitted as min/max rows at group scope, 24 rows); (5) Schwerdtfeger et al. (1984); (6) Marino et al. (2000), the remaining odontocetes. Secondary rows must not be pooled where the cited primary is itself built (Baron et al. 1996 already is).

## Table checks (§7a)

The reader recomputes, in memory, the cerebellar quotient of all 46 individual rows from the table's own brain mass and cerebellar volume, using the equation **as printed** in the paper (pp. 665/667: CQ = Cbvol / (0.145 × Mb^0.978)). **Result: 0 pass, 46 mismatch — kept as printed:**

- The printed equation reproduces **none** of the printed quotients (recomputed values run about 14% low, e.g. LA1: 1.53 recomputed vs 1.78 printed).
- The printed CQs **are** reproduced by a coefficient of **0.125** for 44 of 46 rows (within the rounding of the two-decimal quotients). The printed 0.145 is therefore an apparent misprint in the equation, or the quotients were computed with a coefficient other than the one published.
- Two rows reconcile under **neither** coefficient: LA2 (printed 1.88; 1.49 at 0.145, 1.73 at 0.125) and LA3 (printed 1.66; 1.55 at 0.145, 1.80 at 0.125). Their brain masses and volumes are also the inputs of Table 2's checks (see the TABLE2 README), so a human RA should look at the LA2/LA3 rows of both tables together.
- All quotients are carried exactly as printed; nothing was recomputed into the data.

## Kept as printed (not corrected)

- All 46 cerebellar quotients (see above).
- The unlabelled *Loxodonta africana* row (4,420 g / 761.46 mL, source 2) is a fourth African elephant from Shoshani et al. (2006), distinct from LA1–LA3; it carries no specimen code because the table prints none.
- Group rows print ranges only; no species-level values were invented for the 343 species behind them.

## Omissions

- No TEXT item was built: the quantitative statements in the running text are group-level derived statistics (mean CQs of 1.38 for odontocetes and 1.44 for microchiropterans, regression slopes and r² values) and restatements of Table 1 values (elephant cerebellar volumes 761.46–1036 mL; CQ range 1.66–2.00; the abstract's ~925 mL two-species average) — analysis output, not measurements.
- Body mass is not printed anywhere in the paper (only brain mass), so no body-mass rows exist to emit; the ratios in this paper rest on brain mass alone.

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1002%2Far.22425_TABLE1.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `Maseko_etal_2012_TABLE1` → Item encoded `10.1002%2Far.22425_TABLE1`).
