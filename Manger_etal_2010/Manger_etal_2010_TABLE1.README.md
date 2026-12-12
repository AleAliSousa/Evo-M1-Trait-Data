# Manger_etal_2010_TABLE1

**Citation:** Manger, P. R., Hemingway, J., Haagensen, M., & Gilissen, E. (2010). Cross-sectional area of the elephant corpus callosum: Comparison to other eutherian mammals. *Neuroscience*, 167, 815–824. https://doi.org/10.1016/j.neuroscience.2010.02.066

**Species:** 113 printed rows covering 106 eutherian mammal species, grouped as printed (Elephants, Primates, Cetacea, Sirenia, Pinnipedia, Insectivora, Tupaiidae, Myrmecophaga, Perissodactyla, Artiodactyla, Macroscelididae, Chiroptera, Rodentia, Carnivora). The six elephant rows are individuals (three male *Loxodonta africana* measured for this study, LA1–LA3; one female *L. africana*; one male and one female *Elephas maximus*); the remaining rows are species values (averages where more than one measurement was available).

**Main trait:** mid-sagittal cross-sectional area of the corpus callosum (cm2), with matching brain mass (g) and the paper's CCA:Bm ratio (square root of CCA over cube root of brain mass). This paper is ref. [39] behind Fig. 5 panel b of Avelino-de-Souza et al. (2026): the elephant corpus callosum areas are the primary data that panel uses.

## Source

Journal PDF (publisher's version; the file the owner added to the repo as `Manger-2010-Cross-sectional area of the elepha.pdf`, kept under the same name (held in the private source repository: `Manger_etal_2010/Manger-2010-Cross-sectional area of the elepha.pdf`)). Table 1 begins on journal p. 816 and continues on p. 817 (two "Table 1. continued" blocks).

## Snapshot

Hand transcription (snapshot HOWTO method 5): the printed table typed verbatim, in printed layout (group heading rows kept, wrapped species names joined onto one line), into the snapshot script and frozen as the snapshot CSV with a freeze-guard. Transcribed from the PDF text layer by an AI assistant (Buddy) on 2026-12-07 and verified cell by cell against the rendered page images of pp. 816–817 at 200 dpi, which agreed throughout. Human visual check of snapshot: **Pending human RA**.

- `Manger_etal_2010_TABLE1_snapshot.R` — transcription script (writes only the snapshot)
- `Manger_etal_2010_TABLE1.R` — item reader (reads the snapshot only; holds no table values)
- `Manger_etal_2010_TABLE1_snapshot.csv` — frozen snapshot (127 rows: 14 group headings + 113 data rows)

## Data readable

- `Manger_etal_2010_TABLE1.csv` <-- USE THIS (long format: one row per printed row × measure, 339 rows; values in the printed units — g, cm2, dimensionless ratio)

## Data role (per row)

- **Primary (13 printed rows, 39 data rows):** the rows whose printed Source is 1, "this study" — the three male African elephants LA1–LA3, *Diceros bicornis* (531.00 g row), *Giraffa camelopardalis* and *Oryx dammah* (MRI, OsiriX), and *Elephantulus myurus*, *Rousettus aegyptiacus*, *Miniopterus schreibersii*, *Tatera brantsii*, *Thryonomys swinderianus*, *Hystrix africaeaustralis* and *Mustela putorius* (mid-sagittal histological sections).
- **Secondary (100 printed rows, 300 data rows):** every other row re-reports the cited source printed in the table's Source column (key at the foot of p. 817: 2 Hakeem et al. 2005; 3 Anthony 1938; 4 Shoshani et al. 2006; 5 Rilling and Insel 1999; 6 Fears et al. 2009, weighted means; 7 Bauchot and Stephan 1961; 8 Saban et al. 1990; 9 Tarpley and Ridgway 1994; 10 Keogh and Ridgway 2008; 11 Stephan et al. 1991), named in each row's note. Under the compilation rule these rows should not be pooled where the cited primary source is itself built — notably the source-9 cetacean rows (Tarpley & Ridgway 1994, itself a Fig. 5 source, ref. [38]) and the source-10 rows (Keogh & Ridgway 2008, ref. [45]). For source 9, Manger et al. recalculated adult averages from that paper's Table 1 excluding juveniles, so these values differ from the original report.

## Table checks (§7a)

The reader recomputes every printed CCA:Bm ratio from the table's own printed brain mass and corpus callosum area, as sqrt(CCA in cm2) / brain mass^(1/3), with a per-row tolerance covering the printed rounding of all three numbers. **Result: 106 pass, 7 mismatch — all kept as printed:**

- ***Hyaena striata* (source 3, Anthony 1938):** printed ratio 0.20; the table's own cells give sqrt(0.815)/198^(1/3) = **0.155**. The largest inconsistency in the table; the printed brain mass and area are carried as printed, and the ratio row carries the printed 0.20.
- ***Lissodelphis borealis* (source 9):** printed 0.11; recomputed **0.120**. (The running text, p. 821, gives the cetacean ratio range as 0.120–0.148, consistent with the recomputed value, not with the printed 0.11.)
- ***Erinaceus europaeus* (source 11):** printed 0.09; recomputed **0.082**.
- ***Hylobates lar* (source 5):** printed 0.24; recomputed **0.235** (0.2345) — just outside what the printed rounding of the inputs can produce.
- ***Canis lupus* (source 3):** printed 0.20; recomputed **0.195** (0.1949).
- ***Loxodonta africana*, female (source 2):** printed 0.23; recomputed from the printed cells **0.225** (0.2249). The running text (p. 821) prints this elephant's ratio to three decimals as 0.225, so the table's 0.23 is the paper's own rounding of its unrounded value; the difference is an artefact of the table's two-decimal inputs, not a misprint.
- ***Tursiops truncatus* (source 9 row):** printed 0.15; recomputed **0.145** (0.14497) — a rounding-boundary case, outside tolerance by 0.00003.

## Kept as printed (not corrected)

- **Caption vs values, ratio unit:** the caption defines the ratio with "the square root of CCA (mm2)", but every printed ratio is reproduced by CCA in **cm2** (the column's own unit); with mm2 all ratios would be ten times larger. The reader's checks use cm2, and the running text's three-decimal elephant ratios (0.169–0.225) confirm that reading.
- **Manatee spelling:** Table 1 prints "*Trichechus inguinus*"; the running text (p. 821) prints "*Trichechus inunguis*". The snapshot and `species_as_printed` keep the table's "inguinus"; the proposed species key notes the accepted spelling.
- **Pinnipedia brain masses** are printed without decimals (1250, 488, 345) against two decimals elsewhere — kept as printed in the snapshot.
- **Duplicate species rows** are separate printed rows with different sources and are kept separate: *Diceros bicornis* (source 1, this study, vs source 3, Anthony 1938), *Orcinus orca* (sources 9 and 10), *Tursiops truncatus* (sources 10 and 9).
- The text's group counts (19 primate species, 70 other mammalia) do not exactly match the table's row counts (18 primate rows); the table is the item of record.

## Omissions

- **Table 2** (journal p. 821) is the paper's regression output (n, r, P, slope, intercept for the three analysis groups) — analysis results, not trait data; not built as an item, on the house precedent for analysis-output tables.
- **No TEXT item:** the running text's quantitative statements are the Table 1 quantities restated (the elephant ratios at three decimals, 0.169–0.225, and the group ratio ranges), plus the regression results of Table 2. The three-decimal elephant ratios are noted in the definitions file and above; they are not separate measurements.
- Figures 1–2 are illustrations/plots of Table 1 and Table 2 — no separate data.

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1016%2Fj.neuroscience.2010.02.066_TABLE1.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `Manger_etal_2010_TABLE1` → Item encoded `10.1016%2Fj.neuroscience.2010.02.066_TABLE1`).
