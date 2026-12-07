# Nowak_1999_Isoodon

Genus ISOODON account (short-nosed bandicoots), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 73–75 (volume 1).

## Files

- `Nowak_1999_Isoodon_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is corrupted (it drops small words, duplicates paragraphs from other accounts, and invents figures). An earlier text-layer draft of this account is superseded by the snapshot in full.
- `Nowak_1999_Isoodon_snapshot.csv` — the frozen snapshot (3 pages).
- `Nowak_1999_Isoodon.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Isoodon.csv` — the built statements table (27 statements: 27 species-level, 0 genus-level).
- `reference_tables/Nowak_1999_Isoodon_definitions.csv`, `reference_tables/Nowak_1999_Isoodon_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Isoodon.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_isoodon.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for *Isoodon macrourus* (26 datapoints). The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; the structural findings that shape what the item can say:

- The account gives *I. macrourus* a gestation figure (12 days 8 hours to 12 days 11 hours, the shortest recorded for any mammal), litter sizes, pouch life, weaning age, maturity ages, home ranges and longevity — but **no head-body length or adult mass for *I. macrourus***: the only morphology figures are for *I. obesulus* and *I. auratus*. There is also no interbirth interval, no neonate mass or length, and no figure of any kind for *I. peninsulae*.
- The *I. auratus* head-body length reads **"210–95 mm" as printed** — evidently a misprint for 210–295 mm. It is kept exactly as printed with NA numeric bounds; it is not silently corrected.
- The order heading is transcribed as **"DIPROTODONTIA; PERAMELIDAE"** and the item is filed under Diprotodontia as printed; bandicoots sit in Peramelemorphia in most arrangements, and the printed heading deserves a human eye at the visual check.
- The eight mammae stated in print are not extracted, following the Dendrolagus/Tupaia pattern, so the PanTHERIA TeatNumber datapoint for *I. macrourus* cannot derive from this item.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
