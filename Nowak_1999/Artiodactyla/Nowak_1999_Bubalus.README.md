# Nowak_1999_Bubalus

Genus BUBALUS account (Asian water buffalo, tamaraw, and anoas), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1147–1151 (volume 2).

## Files

- `Nowak_1999_Bubalus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer splits the "rn" glyph pair and is not trusted for names or figures. Two words split across page breaks ("conspicuously" pp. 1148–1149, "fragmentation" pp. 1150–1151) are rejoined at the page where the word begins, as noted in the snapshot script.
- `Nowak_1999_Bubalus_snapshot.csv` — the frozen snapshot (5 pages).
- `Nowak_1999_Bubalus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Bubalus.csv` — the built statements table (31 statements: 25 species-level, 6 subgenus-level, 0 genus-level).
- `reference_tables/Nowak_1999_Bubalus_definitions.csv`, `reference_tables/Nowak_1999_Bubalus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Bubalus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_bubalus.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for two *Bubalus* species (32 datapoints: *B. bubalis* 16, *B. mindorensis* 16). The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; the structural findings that shape what the item can say:

- *B. bubalis* mass and length are **wild** figures (700–1,200 kg, head-body 2,400–3,000 mm); the domestic weight range (about 250–550 kg, Popenoe 1981) is a separate statement, not a second bound on the same row.
- *B. mindorensis* "about 2,200 mm long" is a **total length** as printed, not a head-body length; it is stored under `TotalLen_mm`. There is **no head-body length for *B. mindorensis*** in the account.
- The anoa morphology (head-body about 1,600–1,720 mm, tail 180–310 mm, shoulder 690–1,060 mm, weight 150–300 kg) and the anoa gestation (275–315 days) and litter size (generally single) are stated at **subgenus Anoa** level only, and are extracted at subgenus scope. There is **no species-level mass, length, gestation or litter size for *B. depressicornis* or *B. quarlesi*** — their only species-level figures are horn length (and, for *B. depressicornis*, a captive longevity of 36 years 1 month).
- *B. quarlesi* horn length is printed "146–99 mm", an evident misprint; it is kept exactly as printed with NA numeric bounds, per the Isoodon precedent.
- *B. arnee* and *B. mephistopheles* are discussed names only (an alternative name for the wild populations; a reportedly extinct third species) — no species rows are created for them, and they are recorded here and in the species key notes.
- The account states **no weaning age** for any species: *B. bubalis* nursing lasts 6–9 months (stored as `LactationDuration_mo`), and *B. mindorensis* young separate from their mother at 1.5–4.5 years (stored under its own variable, `AgeAtMotherSeparation_yr`); neither is a weaning figure.
- The genus authority is kept as printed: "Hamilton-Smith, 1827".

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic count ("two subgenera and four living species") — not a cited variable.
- Archaeological and historical dates: *B. mephistopheles* surviving until about 3,500 years ago; wild buffalo in Mesopotamia more than 3,000 years ago and in Iran until about 1,400 years ago; domestic buffalo in use 6,000–7,000 years ago (Zhejiang), about 5,000 years ago (Indus Valley), 2,000–4,000 years ago (Middle East); the Australian feral population established in the 1800s.
- Population figures: a minimum of 51 *B. mindorensis* in 20 sq km (Kuehn 1986); about 100,000–200,000 feral buffalo in 100,000 sq km of the Northern Territory (Tulloch 1978); the tamaraw decline from an estimated 10,000 in 1900 to 1,000 in 1949 and 120 in 1975, then back to a few hundred; the *B. depressicornis* reserve population falling 90 percent from 1979 to 1994; at least 11 native-stock groups plus about 14 more wild-living groups; about 100 individuals in Madhya Pradesh; perhaps only 3,500 wild buffalo in India; nearly 150 million domestic buffalo in the world and 74 recognized breeds — population estimates and counts, not cited variables.
- Social-group sizes and ages: clans of as many as 30, herds of 30–500, bachelor groups of about 10 males, as many as three young with a female, males up to 5 years old forming small groups, young males driven off at two to three years.
- Seasons: the June–November rainy season, the dry season May–September, the wet season October–April; and the activity-budget duration "graze for three to four hours".
- Conservation status (IUCN endangered designations for all four species and *B. bubalis*, USDI listing, CITES appendix 1) — status designations, not cited variables.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
