# Tarpley_Ridgway_1994_TABLE1

**Citation:** Tarpley, R. J., & Ridgway, S. H. (1994). Corpus callosum size in delphinid cetaceans. *Brain, Behavior and Evolution*, 44(3), 156–165. https://doi.org/10.1159/000113587 (DOI assigned by the publisher; no DOI is printed in the article itself, which predates DOI printing — the page carries the Karger article code 0006-8977/94/0443-0156).

**Species:** 57 individual delphinid cetaceans of 13 species (Cephalorhynchus commersonii, Delphinus delphis, Feresa attenuata, Globicephala macrorhynchus, Grampus griseus, Lissodelphis borealis [printed "Lissodelphis"], Lagenorhynchus obliquidens, Orcinus orca, Pseudorca crassidens, Stenella attenuata, Stenella longirostris, Steno bredanensis, Tursiops truncatus), juveniles and adults, collected at necropsy, from strandings and from fisheries bycatch over the preceding twenty years (Methods).

**Main trait:** corpus callosum size — midsagittal corpus callosum area (CCA) and the CCA/brain-mass ratio, with body length, body mass and brain mass per individual. This table is the primary source behind Fig. 5 panel b of Avelino-de-Souza et al. 2026 (their ref [38], cited there with the misprinted year "2008").

## Source

Scanned publisher PDF (Karger, downloaded via the journal site; filed as `Tarpley-1994-Corpus callosum size in delphinid.pdf`, held in the private source repository: `Tarpley_Ridgway_1994/Tarpley-1994-Corpus callosum size in delphinid.pdf`, the filename it carries on main). Table 1 is on journal pp. 159–160 (PDF pp. 4–5).

## Snapshot

Hand transcription (snapshot HOWTO method 5): the printed table typed verbatim, in printed layout, into the snapshot script and frozen as the snapshot CSV with a freeze-guard. The PDF text layer is poor OCR, so transcription was from the rendered page images at 300 dpi, cross-checked against the text layer; disagreements were resolved from the images (e.g. the specimen code printed "1B7154", where the text layer reads "IB7154"; the two Tursiops codes printed "Tg90522" and "Tg624M"). Human visual check of snapshot: **Pending human RA**.

- `Tarpley_Ridgway_1994_TABLE1_snapshot.R` — transcription script (writes only the snapshot)
- `Tarpley_Ridgway_1994_TABLE1.R` — item reader (reads the snapshot only; holds no table values)
- `Tarpley_Ridgway_1994_TABLE1_snapshot.csv` — frozen snapshot (57 printed specimen rows)

## Data readable

- `Tarpley_Ridgway_1994_TABLE1.csv` <-- USE THIS (long format: one row per specimen × measure, 272 rows; values in the printed units — cm, kg, g, mm2, mm2/g)

Printed "-" cells emit no rows: body length is missing for 1 specimen and body mass for 12. Body masses carrying the printed footnote marker b (table footnote b: estimated body mass) are flagged in the row note.

## Table checks

The reader recomputes, in memory, the printed CCA/BM ratio from the table's own CC area and brain mass for all 57 specimens. **Result: 57 pass, 0 mismatch** (tolerance 0.0006, the printed 3-decimal rounding plus a small allowance; the largest deviation is Pc739M, recomputed 0.12149 vs printed 0.122).

## Kept as printed (not corrected)

- **Genus spelling "Lissodelphis borealis"** in the species heading (also in Table 2) — an apparent misspelling of *Lissodelphis*; kept in `species_as_printed`, harmonised in the species key.
- **Specimen codes as printed**, including "1B7154" (no Tt prefix, unlike its Tursiops neighbours), "Tg90522" and "Tg624M" (Tg for Tt), "(Dd)SW0883" and "Lo#1".
- **Age index "?"** for the Feresa attenuata specimen SW8264B (sex also unrecorded for this specimen; its body length and mass print "-").
- **Brain mass is generally the fresh mass**, but for several brains it could only be determined after fixation (Methods); no per-specimen flag is printed, so none is recorded. Fixation shrinkage measured by the authors on 19 brains ranged 1.6–7.8% of mass.

## Online database / comparative-data

Will be staged as a DOI-coded TSV in `__Public/comparative-data/` on registration:

- `10.1159%2F000113587_TABLE1.tsv` <-- ONLINE COPY (read by the merge pipeline)
- Code to be registered in `__ReadMe.xlsx` (Item name `Tarpley_Ridgway_1994_TABLE1` → Item encoded `10.1159%2F000113587_TABLE1`).
