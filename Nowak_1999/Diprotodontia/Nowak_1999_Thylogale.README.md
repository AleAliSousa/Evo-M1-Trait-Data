# Nowak_1999_Thylogale

Genus THYLOGALE account (pademelons), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 111–112 (volume 1).

## Files

- `Nowak_1999_Thylogale_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is corrupted (it drops small words, duplicates paragraphs from other accounts, and carries figures that do not appear on the printed pages). An earlier text-layer draft of this account is superseded by the snapshot in full.
- `Nowak_1999_Thylogale_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Thylogale.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Thylogale.csv` — the built statements table (21 statements: 18 species-level, 3 genus-level).
- `reference_tables/Nowak_1999_Thylogale_definitions.csv`, `reference_tables/Nowak_1999_Thylogale_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Thylogale.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_thylogale.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for *Thylogale stigmatica* (17 datapoints). The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; the structural findings that shape what the item can say:

- The *T. billardierii* pouch-life (about 202 days), permanent-departure delay (about 4 months after emerging) and maturity figures (14 months females, 15 months males) appear **twice on p. 112, in consecutive paragraphs with slightly different wording** (the second is the Johnson-study summary paragraph); they are extracted **once**, from the Stoddart (1987) paragraph. The *T. stigmatica* figures likewise appear twice (days in the Johnson and Vernes 1994 paragraph, months in the summary sentence); the days version is extracted once.
- *T. stigmatica* weaning is printed as "an average of 66 days later" than the pouch vacated at 184 days, i.e. 250 days from birth; the 250 is arithmetic on two printed figures and the qualifier says so.
- The account gives *T. stigmatica* an estrous cycle, gestation, pouch life, permanent-departure age, maturity ages, a home range and a weaning age — but **no species-level adult mass, head-body length, litter size, density or interbirth interval**; the other five living species (*T. thetis*, *T. brunii*, *T. browni*, *T. calabyi*) have no species-level values at all.
- *T. browni* "brought by people to New Ireland about 7,000 years ago" is history, not a trait, and is not extracted. The captive colony of "one adult male and eight adult female *T. stigmatica*" is a study-design count, not a trait figure. The *T. christenseni* fossil mention carries no trait figure.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
