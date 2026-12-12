# Maseko_etal_2012_TABLE2

**Citation:** Maseko, B. C., Spocter, M. A., Haagensen, M., & Manger, P. R. (2012). Elephants have relatively the largest cerebellum size of mammals. *The Anatomical Record*, *295*, 661–672. https://doi.org/10.1002/ar.22425

**Species:** 51 printed rows covering 49 species of eutherian mammals — 3 African elephants (LA1–LA3), 26 primate rows, 15 carnivores, and 7 cetartiodactyl rows (including the two harbor porpoises and one bottlenose dolphin).

**Main trait:** brain structure size — whole-brain mass with the vermal and hemispheric components of cerebellum volume. Together with TABLE1 this item supplies the component data behind the elephant cerebellum comparison in Avelino-de-Souza et al. (2026), Fig. 5, panel f (ref [48]).

## Source

Journal PDF (publisher's version; the file Michael added to the repo folder as `Maseko-2012-Elephants Have Relat.pdf`, kept under the same name (held in the private source repository: `Maseko_etal_2012/Maseko-2012-Elephants Have Relat.pdf`)). Table 2 is on journal p. 664 (PDF page 4).

## Snapshot

Hand transcription (snapshot HOWTO method 5): the printed table typed verbatim, in printed layout — group heading rows kept as rows; misspellings and the malformed Aotus cell kept exactly as printed — into the snapshot script and frozen as the snapshot CSV with a freeze-guard. Transcribed from the PDF text layer and verified cell by cell against the rendered page image at 200 dpi by an AI assistant (Buddy) on 2026-12-07; the two agreed on every cell. Human visual check of snapshot: **Pending human RA**.

- `Maseko_etal_2012_TABLE2_snapshot.R` — transcription script (writes only the snapshot)
- `Maseko_etal_2012_TABLE2.R` — item reader (reads the snapshot only; holds no table values)
- `Maseko_etal_2012_TABLE2_snapshot.csv` — frozen snapshot (55 rows: 4 group headings, 51 data rows)

## Data readable

- `Maseko_etal_2012_TABLE2.csv` <-- USE THIS (long format: one row per printed row × measure, 152 rows; values in the printed units — g, mL)

**Data roles (compilation rule):** Source (1) "this study" (MRI: LA1–LA3, two harbor porpoises) and Source (2) "this study using sections available at www.brainmuseum.org" (the authors' own ImageJ measurements of 27 species, first published here) are **primary** (95 rows). Source (3), the 19 primate rows re-reported from Smaers et al. (2011), is **secondary** (57 rows), named in every row's note; do not pool those rows where Smaers et al. (2011) is itself built.

## Table checks (§7a)

For the five specimens the authors measured in both tables, the reader checks vermal + hemispheric volume (this table) against the total cerebellar volume printed for the same specimen in Table 1 (read from the sibling TABLE1 snapshot). **Result: 4 pass, 1 mismatch — kept as printed:**

- **LA3:** 89.49 + 812.79 = **902.28 mL**, against Table 1's printed total of **902.30 mL** — a 0.02 mL discrepancy inside the paper (beyond the ±0.015 rounding band of three two-decimal values). Both tables carry their printed values unchanged.
- LA1 (946.36) and LA2 (941.54) reconcile exactly; the two harbor porpoises reconcile exactly (74.08) and within 0.01 (66.84 vs 66.85).

## Kept as printed (not corrected)

- **Aotus trivirgatus hemispheric volume is printed as "1.21; 98"** — not a number (verified on the page image; it is genuinely what the journal prints). It is frozen verbatim in the snapshot and emits **no data row**; the species' brain mass and vermal volume are emitted normally. (1.98 would be a plausible intended value, but nothing was substituted.)
- **Printed misspellings:** "Aloutta seniculus" (for *Alouatta seniculus*), "Cercopithecus ascianus" (for *C. ascanius*) and "Pantera leo" (for *Panthera leo*) stand in `species_as_printed`; the accepted names are in `species_harmonised` and in the proposed species key.
- **Superseded names:** *Neovison vison* is harmonised to *Neogale vison*, and the printed trinomen *Bos taurus indicus* to *Bos indicus*; *Lagenorhynchus acutus* (TABLE1) is kept as printed, with the MDD move to *Leucopleurus* flagged in the species key.
- Several primate brain masses are printed as integers without decimals (e.g. *Pithecia monachus* 34, *Homo sapiens* 1470); carried exactly as printed.
- *Pan troglodytes* appears twice with different values (405.50 g, source 2; 461 g, source 3) — two different specimens/sources, both kept as separate printed rows.

## Omissions

- The bottlenose dolphin row of this table (brain mass printed as exactly 1500.00 g) has no exact counterpart among TABLE1's 21 *Tursiops truncatus* individuals (closest 1500.97 g), so no cross-table check is made for it.
- No TEXT item was built for this paper (see the TABLE1 README).

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1002%2Far.22425_TABLE2.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `Maseko_etal_2012_TABLE2` → Item encoded `10.1002%2Far.22425_TABLE2`).
