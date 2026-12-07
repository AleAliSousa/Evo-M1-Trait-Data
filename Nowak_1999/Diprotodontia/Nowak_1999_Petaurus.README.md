# Nowak_1999_Petaurus

Genus PETAURUS account (gliding possums), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 139–140 (volume 1).

## Files

- `Nowak_1999_Petaurus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is corrupted (it drops small words, duplicates paragraphs from other accounts — an earlier draft of this account carried a longevity paragraph transplanted from the Tupaia account — and invents figures). That draft is superseded by the snapshot in full.
- `Nowak_1999_Petaurus_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Petaurus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Petaurus.csv` — the built statements table (31 statements: 29 species-level, 2 genus-level).
- `reference_tables/Nowak_1999_Petaurus_definitions.csv`, `reference_tables/Nowak_1999_Petaurus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Petaurus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_petaurus.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for *Petaurus breviceps* (27 datapoints). The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; the structural findings that shape what the item can say:

- The printed longevities are **14 years (*P. breviceps*), 11 years 11 months (*P. norfolcensis*) and 10 years (*P. australis*)**; the 10 yr 8 mo / 11 yr 3 mo / 12 yr 5 mo figures in the earlier text-layer draft were the Tupaia account's paragraph carried over, not this book.
- The account gives *P. breviceps* a gestation (~16 days), litter sizes, a neonate mass (~0.19 g), pouch/nest ages, a density, a home range and a longevity — but **no species-level head-body length** (the genus range 120–320 mm only), **no weaning age** (the young leave the nest at 111 days and are independent "shortly thereafter"), **no sexual-maturity figure** (stated only qualitatively: late in the first year for females, early in the second for males), and no litters-per-year figure.
- *P. gracilis* weight is stated as not known; no row is invented for it.
- The account says "apparently are five species" and then "A sixth species, *P. gracilis*, was recognized as distinct" — the count is contradictory as printed (five names are listed, *gracilis* among them); the species key lists the five named species.
- The New South Wales home ranges "nearly 10 times as large" as the Victorian 0.5 ha are a multiplier without a stated base figure in the same sentence and are not extracted as a figure. The "one or two dominant males" per *P. breviceps* group is a dominance-structure count, not a trait figure, and is not extracted.
- The mammae counts stated in print (four in *P. breviceps*, two in *P. australis*) are not extracted, following the Dendrolagus/Tupaia pattern, so the PanTHERIA TeatNumber datapoint cannot derive from this item.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
