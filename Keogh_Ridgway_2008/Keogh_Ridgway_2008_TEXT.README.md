# Keogh_Ridgway_2008_TEXT

**Citation:** Keogh, M. J., & Ridgway, S. H. (2008). Neuronal fiber composition of the corpus callosum within some odontocetes. *The Anatomical Record*, *291*, 781–789. https://doi.org/10.1002/ar.20701

**Species:** the same ten specimens as the TABLE1 item (*Orcinus orca* OoA; *Inia geoffrensis* IgB; *Tursiops truncatus* TtC–TtJ).

**Main trait:** corpus callosum fiber composition and group summaries reported only in the running text — the fiber diameter-class shares of total fibers, the adult *Tursiops* sex-group means, the *Inia* fixation mass change, and the immature specimens' ages.

## Source

The same journal PDF as the TABLE1 item (held in the private source repository: `Keogh_Ridgway_2008/Keogh-2008-Neuronal fiber composition of the c.pdf`). Statements: fiber-class shares and sex-group means, Results, journal p. 785; *Inia* fixation change, Materials and Methods, journal p. 782; immature ages, Results, journal p. 785.

## Snapshot

Constructed text snapshot (snapshot HOWTO, prose): one record per statement, in source order, with the source wording verbatim and a precise locator. Transcribed from the PDF text layer and verified against the rendered page images at 300 dpi by an AI assistant (Buddy) on 2026-12-07 — the page images settle the fiber diameter unit, which the text layer renders as "mm": the paper prints micrometres (µm). Human visual check of snapshot: **Pending human RA**.

- `Keogh_Ridgway_2008_TEXT_snapshot.R` — snapshot script (writes only the snapshot)
- `Keogh_Ridgway_2008_TEXT.R` — item reader (reads the snapshot only)
- `Keogh_Ridgway_2008_TEXT_snapshot.csv` — frozen snapshot (11 records)

## Data readable

- `Keogh_Ridgway_2008_TEXT.csv` <-- USE THIS (11 rows: 4 fiber diameter-class shares pooled over all specimens, 4 adult *Tursiops* sex-group means, 1 *Inia* fixation mass change, 2 immature ages)

## Notes on the values

- **Fiber-class shares are pooled as printed.** The paper gives one set of percentages (mean ± SD) across all specimens of all three species; it cannot be split by species from the printed text. The reader emits the printed mean and carries the full printed mean ± SD string in each row's note. The four printed means sum to 103.49%, not 100% — kept as printed; the discrepancy is the paper's (the per-specimen shares behind the means are not printed).
- **Sex-group means are the paper's own summaries** of the TABLE1 specimens (adult females TtC, TtE, TtG; adult males TtD, TtF, TtH), printed with their t-tests in the Results. They are carried as primary with the derivation in the note; the per-specimen values are the TABLE1 item and should be preferred for pooling.
- **The fiber densities per locus (Figures 7 and 8) and the subregion areas (Figure 4) are not in this item**: they exist only as figure graphics with no printed values, and figure digitisation is a separate item type.
- **The *Inia* mass change (1.62%)** is printed without a sign; the note records that. The 1.6–7.8% shrinkage range quoted in the same passage is Tarpley and Ridgway's (1994) result, not this paper's data, and is not carried.
- **Ages** are carried in their printed units (TtI 4 months; TtJ 4 years) with no conversion.

## Online database / comparative-data

Staged as a DOI-coded TSV in `__Public/comparative-data/`:

- `10.1002%2Far.20701_TEXT.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code registered in `__ReadMe.xlsx` (Item name `Keogh_Ridgway_2008_TEXT` → Item encoded `10.1002%2Far.20701_TEXT`).
