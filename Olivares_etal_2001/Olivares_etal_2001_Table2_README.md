# Olivares et al. (2001), Table 2 — item README

**Citation.** Olivares, R., Montiel, J., & Aboitiz, F. (2001). Species differences and similarities in the fine structure of the mammalian corpus callosum. *Brain, Behavior and Evolution*, 57(2), 98–105. https://doi.org/10.1159/000047229

**Item.** `Olivares_etal_2001_Table2` — Table 2 (printed p. 103), "Summary of data from previous studies regarding callosal fiber composition in different species."

**Source.** The Karger publisher PDF held in the private source repository: `Olivares_etal_2001/Olivares-2001-Species Differences and Similari.pdf` (8 pp. = the complete article), supplied by the owner 2026-12-09. The snapshot was transcribed by hand from the rendered page image (300 dpi); no OCR/text layer was used as numerical authority.

## What was built

The whole of Table 2 (owner rule 2026-12-09: no partial tables) — all four data columns (range, median and average of axon diameters, µm; % unmyelinated fibers) for all 15 summarised studies. The build is **79 analysis rows, all secondary**: nothing in this table was measured for the present study, so every row's `cited_source` and `provenance` name the summarised study, and counting belongs at those originals.

Build conventions:

- A diameter range printed as `a–b` becomes a `range minimum` / `range maximum` row pair (likewise `median, range minimum/maximum` and `mean, range minimum/maximum` where a median or average is itself printed as a range).
- A cell printed with `>` (Fleischauer and Wartenberg's unmyelinated range; Berbel and Innocenti's two ranges) becomes a single `lower bound` row.
- The printed UM / Myel suffixes are carried as the `fiber_class` column (unmyelinated / myelinated / all fibers). The % UM column's rows carry fiber_class "all fibers (myelinated and unmyelinated)" — a percentage of unmyelinated fibers is a property of the whole fiber population.
- Postnatal-day tags printed inside three cells (Gravel et al. `19; P60`; Berbel and Innocenti `73.7; P150` and `>0.27 Myel; P150`; Looney and Elberger `0.45; P527`) are carried as the affected rows' `age_class` ("postnatal day 60/150/527").
- Waxman and Swadlow's % UM (45) is printed once for the whole entry, on the unmyelinated line; it is built once, as a whole-population percentage.

## How the printed lines are read

The table names each entry's species in bold, and its region where one applies, but three entries name their species on one line only, and one prints its region on a line of its own. The reader's line map states the reading, and the snapshot's region/species cells are asserted line by line so the map cannot drift:

- **La Mantia and Rakic [1990]** — splenium / body / genu lines; "macaque" is printed only on the genu line. All three lines are that study's rhesus (*Macaca mulatta*) commissure data.
- **Aboitiz et al. [1992]** — splenium / body / genu lines; "human" is printed only on the genu line. The summarised paper is "Fiber composition of the human corpus callosum" (this article's reference list), so all three lines are *Homo sapiens*.
- **Miller et al. [1999]** — splenium / body / genu lines; "macaque" printed only on the genu line. The species is *Macaca nemestrina*, from that paper's title as printed in this article's reference list ("…velocity in the macaque (*Macaca nemestrina*)").
- **Innocenti et al. [1995]** — "areas 17–18" is printed on a line of its own above the cat and mouse lines; that region applies to both, and the header line itself carries no values (25 of the table's 26 lines carry values).
- **Jerison [1991]; Schüz and Pressl [1996]** — one combined source cell spanning the mouse and monkey lines. The "monkey" is proposed as *Macaca mulatta* at low–moderate confidence (see the species key) and flagged for RA review.

## Anomalies

- **"Pressl" misprint.** The table prints "Schüz and Pressl [1996]"; the text (printed p. 98) and the reference list (printed p. 105) both print "Preissl". The snapshot and `cited_source` keep the table's spelling as printed; the correct spelling is noted here.
- **Descending range.** The La Mantia and Rakic body row prints its % UM fibers as "10.9–5.5", presumably a misprint for 5.5–10.9. The snapshot keeps the printed order; the built rows carry the pair by value (minimum 5.5, maximum 10.9).
- **Text cross-checks (all reproduce, asserted in the reader).** Discussion (printed p. 103): rat % UM across previous studies runs "from 19% [Gravel et al.] to 46.4% [Seggie and Berry]"; cat "from zero [Naito et al.] to 85% [Remahl and Hildebrand]"; Koppel and Innocenti 43–58%; Berbel and Innocenti "about 74%" (table 73.7).
- **Overlap check (2026-12-09).** None of the 15 summarised studies is an item in this dataset, and the compiled dataset holds no callosal-fiber diameter or % unmyelinated data from any of them; the rows are secondary re-reports whose originals are not built anywhere, so nothing is double-counted. If any original is built later, these rows' provenance already names it.

## Files

- `Olivares_etal_2001_Table2_snapshot.csv` — frozen manual snapshot of the whole table, including the printed footnote (UM / Myel / P-day key).
- `Olivares_etal_2001_Table2.R` — reader: snapshot → built CSV, with in-memory table checks (79 rows; all secondary; diameter and % bounds; the four text cross-checks above).
- `Olivares_etal_2001_Table2.csv` — built analysis CSV.
- `reference_tables/Olivares_etal_2001_Table2_definitions.csv`, `reference_tables/Olivares_etal_2001_Table2_species_key_proposed.csv`.

**Status.** Built and reader-verified 2026-12-09 (Buddy). Public TSV withheld pending registration. Human RA snapshot check: pending.
