# Nowak_1999_Dactylopsila

Genus DACTYLOPSILA account (Striped Possums), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 142–143 (volume 1). The account begins in the lower half of p. 142, after the Gymnobelideus account, and ends about halfway down p. 143, before the Genus TARSIPES heading. A photograph interrupts the text on p. 142; its caption is transcribed in the snapshot at its printed position and no statements are extracted from it.

## Files

- `Nowak_1999_Dactylopsila_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures.
- `Nowak_1999_Dactylopsila_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Dactylopsila.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own. Its in-memory `table_checks` frame cross-checks statements inside the account (species-list counts, mammae vs pouch note, longevity decimal, single young vs litter maximum) and reports them via `message()`/`warning()`; the checks are never written to a file.
- `Nowak_1999_Dactylopsila.csv` — the built statements table (9 statements: 6 species-level, 0 subgenus-level, 3 genus-level).
- `reference_tables/Nowak_1999_Dactylopsila_definitions.csv`, `reference_tables/Nowak_1999_Dactylopsila_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Dactylopsila.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_dactylopsila.csv`).

## Why this item exists

The genus account states its morphology and mammae count at **genus level**, and its species-level figures for only two of its four species. The structural findings that shape what the item can say:

- The morphology (head and body length 170–320 mm, tail length 165–400 mm) and the mammae count (females have two mammae) are stated at **genus level** only, and are extracted at genus scope. The mammae are printed as a count, so `TeatNumber` here carries the unit "teats" (the Sundasciurus account prints pairs of mammae).
- The account lists four species in two subgenera (Dactylopsila and Dactylonax), but every subgenus-level statement is qualitative (fur texture and colour in each subgenus, the smaller fourth-digit claw of Dactylonax, climbing behaviour), so there are **no subgenus-scope rows** — as in Sundasciurus. The subgenus placement of each species is carried in the species key.
- The only species-level mensural figures are the weights in one sentence on p. 142: *D. trivirgata* 246–470 grams, and single weighed *D. palpator* individuals, a male of 550 grams and a female of 320 grams. The sentence's one parenthetical citation, "(Flannery 1990b; Van Dyck in Strahan 1983)", stands after the palpator clause and is taken to cover the whole sentence, so all three weight rows carry it. The palpator weights are stored under the sexed variables `AdultBodyMass_male_g` / `AdultBodyMass_female_g` (the Macropus / Cervus / Isoodon precedent of sex in the variable name). Weights are printed in grams and stored under `AdultBodyMass_g`, not converted to kg.
- Flannery's (1990b) note that the pouch of *D. palpator* is divided into two subunits, each with a single nipple, is qualitative (a pouch structure, not a second mammae count) and is not extracted as a row; the reader's table checks cross-check it against the genus `TeatNumber` (2 subunits × 1 nipple = the printed two mammae; the check passes).
- "Males of the latter species have always been found alone" (Flannery 1990b) is extracted as a `SocialGroupSize` row for *D. palpator* (printed "alone", 1–1, qualifier "males; always found alone"), following the Sundasciurus precedent of extracting "alone or in pairs" as 1–2. The companion statement, that *D. trivirgata* and *D. palpator* "have been found in small female groups", is not extracted: "small" is not a number.
- The *D. trivirgata* litter statement is a maximum only ("up to two young are born"; Van Dyck in Strahan 1983), stored under `LitterSize_max` with `value_low` NA, following the Isoodon / Petaurus precedent for "up to" figures. The mating season in the same sentence (Australia, February to August) is not extracted. "Females with single young have been collected in New Guinea throughout much of the year" is likewise not a row (no species is named in the sentence); the reader's table checks use it only to confirm an observed litter of one does not exceed the printed maximum.
- The *D. trivirgata* captive longevity (9 years and 7 months; Jones, pers. comm., 1995) is stored under `MaxLongevity_yr_mo` as decimal years (9 + 7/12), as in Bubalus / Callosciurus.
- There is **no gestation or birth-weight value anywhere in the account**.
- **Printed anomaly kept as printed:** the species-list sentence cites "Colins 1973", an evident misprint for Collins. The snapshot and this README keep the printed spelling; the item's table checks still pass, since the counts the sentence states (two subgenera, four species) match the printed list.
- The genus authority is kept as printed: "Gray, 1858". One species has changed genus since 1999: the account prints *D. palpator* in subgenus Dactylonax and notes McKay (in Bannister et al. 1988) treated Dactylonax as a full genus; the ASM Mammal Diversity Database (v2.5, 2026), following Flannery et al. (2026), lists it as *Dactylonax palpator*. The printed name stands in the statements table; the reassignment is recorded only in the species key (`genus_reassigned`).

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic counts ("two subgenera and four species") — not a cited variable (used only by the reader's table checks).
- Distribution ranges for all four species — ranges, not cited variables.
- The *D. palpator* pouch note (two subunits, each with a single nipple; Flannery 1990b) — a qualitative pouch structure, not a second mammae count; cross-checked against `TeatNumber` in the reader instead.
- Mating season: *D. trivirgata* mating in Australia from February to August (Van Dyck in Strahan 1983) — a season, not a cited variable.
- "Females with single young have been collected in New Guinea throughout much of the year" — no species is named in the sentence and no litter size is stated; used only by the reader's table checks.
- Specimen counts and dates for *D. tatei*: long known only by nine specimens collected in 1935, another specimen taken in 1992 (Flannery and Schouten 1994) — collection history, not cited variables.
- Conservation status: the IUCN classifies *D. tatei* as endangered and *D. megalura* as vulnerable (Kennedy 1992) — status designations, not cited variables.
- The p. 142 photo caption (striped possum, *Dactylopsila tatei*, photo by Pavel German) — a caption, not body text; no statements from it.
- Qualitative statements with no figure: the stripes and chin spot, the large first incisors and elongated fourth digit, the glandular odor and its convergence with skunks, diet of insects, fruits and leaves (Smith 1982 on *D. trivirgata* feeding mainly on ants and other social insects), rainforest/sclerophyll habitat, and the taxonomic discussion (Ziegler 1977 on *D. tatei* and *D. megalura*; Corbet and Hill 1991; Groves in Wilson and Reeder 1993).

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
