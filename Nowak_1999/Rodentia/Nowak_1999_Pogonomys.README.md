# Nowak_1999_Pogonomys

Genus POGONOMYS account (Prehensile-tailed Rats), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1540–1542 (volume 2). The account text occupies **a single page** (p. 1540) and covers **four species** as printed — *P. macrourus*, *P. championi*, *P. sylvestris* and *P. loriae* — in seven paragraphs: the species list, the Cape York discovery, the Chiruromys note, measurements and pelage, anatomy, habitat and diet, and colonial nesting, litter sizes and longevity. Pages 1541–1542 carry **plate captions only**, which stand in the snapshot at their printed positions and hold no statements. The account prints the family as MURIDAE, as in 1999.

## Files

- `Nowak_1999_Pogonomys_snapshot.R` — hand transcription of the account text (HOWTO method 5), held as **ten section blocks** following the account's own structure (heading; species list; Cape York; Chiruromys; description; anatomy; habitat; social and reproduction; and the two plate captions), each row stamped with the locator "Nowak 1999, Pogonomys account, pp. 1540-1542". Transcribed from the BookReader **page image** only: this scan's text layer is not trusted for names or figures. The filed transcription is `transcriptions/Pogonomys_pp1540-1542.md`.
- `Nowak_1999_Pogonomys_snapshot.csv` — the frozen snapshot (10 section blocks).
- `Nowak_1999_Pogonomys.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Pogonomys.csv` — the built statements table (10 statements: 5 genus-level, 5 species-level).
- `reference_tables/Nowak_1999_Pogonomys_definitions.csv`, `reference_tables/Nowak_1999_Pogonomys_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Pogonomys.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_pogonomys.csv` and is applied with the combined Tier-1 Rodentia registration).

## Why this item exists

The account covers the prehensile-tailed rats of New Guinea and nearby islands, with a recent outlying discovery on the Cape York Peninsula of northern Queensland.

- The printed account gives **no author/year for any species**; only the genus (*Pogonomys* Milne-Edwards, 1877) carries author/year.
- *P. mollipilosus* is named only as **a synonym of *P. macrourus*** (Mahoney and Richardson, in Bannister et al. 1988); it is not a listed species and has no row of its own. **Chiruromys**, long considered a subgenus of *Pogonomys*, is treated in the account as a separate genus (Dennis and Menzies 1979) and has no statements here. Both points stand in the species key as notes.

## Notes (judgement calls)

- **The weights are converted from grams to kilograms.** The genus weight "28–128 grams" and the *P. loriae* average "about 95 grams" (both Flannery 1990b) stand under `AdultBodyMass_kg` as 0.028–0.128 kg and 0.095 kg, with the printed gram wording preserved in `value_as_printed` and the conversion stated in the qualifier — the Sus precedent (the pig birth weight, printed in grams, carried under `NeonateBodyMass_kg`). The loriae figure is an **average**, carried as a point value flagged "average; about".
- **The colony size carries the usual figure as its bounds, the nest maximum in the qualifier.** Menzies and Dennis (1979) state that a single nest "may contain as many as 15 individuals of all ages and both sexes, though usually there are only 3–5 animals per colony". The `SocialGroupSize` row stands at the usual 3–5; the 15 is a nest-content extreme, not the top of the usual range, so it stands verbatim in the qualifier rather than as `value_high`. A table check verifies that the bounds are 3–5 and the 15 appears only in the qualifier.
- **The joint litter-size sentence is split across the species it names.** "The usual litter size is 2–3 in both P. loriae and P. sylvestris and 3–4 in P. macrourus (McPhee 1988)" stands as one `LitterSize` row under each named species — loriae and sylvestris at 2–3, macrourus at 3–4 — following the Muntiacus precedent (the joint birth sentence carried under each species it names), with the split flagged in the two joint rows' qualifiers.
- **The longevity stands as decimal years under `MaxLongevity_yr_mo`.** "A captive P. macrourus lived two years and five months" (Jones 1982) is carried as 2 + 5/12 years, the printed words standing in `value_as_printed` — the Bos / Muntiacus precedent for a years-and-months figure.
- ***P. championi* carries no species-level statement.** The account gives it no figure of its own: its tail lightening with age and its two known localities are qualitative. A table check verifies that no row names it.
- **Provenance.** The measurement sentence and the loriae average carry Flannery 1990b; the colony size carries Menzies and Dennis 1979; the litter sizes carry McPhee 1988; the longevity carries Jones 1982. The mammae sentence carries no citation. The species list cites Dennis and Menzies 1979 and Flannery 1988, 1990b; the dry-season breeding pause (Dwyer 1975b) carries no figure.

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- The terminal tail patch: "the terminal 10–20 mm of the upper surface of the tail are flesh-colored, naked, and smooth" — the dimension of a colour marking, not a trait measure; snapshot only.
- The elevational range: "from sea level to elevations of about 3,000 meters" — a habitat descriptor, not an organismal trait (the Hystrix precedent); snapshot only.
- The nest entrance tunnels: "several entrance tunnels that may be many meters in length" — no printed numeral, and burrow architecture besides; snapshot only.
- *P. championi* "known only from two localities" — a locality count, not a trait figure; snapshot and species key only.
- Qualitative statements with no figure: nocturnal and only partly arboreal habits (Menzies and Dennis 1979); diet of young leaves and shoots of grass and bamboo; pelage, whisker and molar descriptions; the breeding pause in the dry season, July to September (Dwyer 1975b); the IUCN vulnerable classification of *P. championi*.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page image; no human has yet checked it against the printed page. The check should in particular confirm the measurement sentence ("92–150 mm", "135–254 mm", "28–128 grams", the loriae average "about 95 grams"), the colony sentence ("as many as 15 individuals", "usually there are only 3–5"), the joint litter-size sentence, and the longevity ("two years and five months"), all on p. 1540, and that pp. 1541–1542 carry captions only.
