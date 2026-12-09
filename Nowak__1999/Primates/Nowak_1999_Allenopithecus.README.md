# Nowak_1999_Allenopithecus

Genus ALLENOPITHECUS account (Allen's Monkey), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 576–577 (volume 1). The account is short and the genus **monotypic as printed** — "The single species, *A. nigroviridis*, inhabits northeastern Congo and western Zaire" — so every statement stands at species scope. The whole account carries only eight quantitative figures, and all of them are extracted; the account prints no gestation, estrous, density or home-range figure at all. Two printed features are preserved deliberately: the Groves (1989) paragraph prints "there is some facial elongation" **twice**, and the p. 577 photo caption is followed, as printed, by two sentences about the National Zoo captives, which stand in the caption block.

## Files

- `Nowak_1999_Allenopithecus_snapshot.R` — hand transcription of the account text (HOWTO method 5), held as **five section blocks** following the account's own structure and printed positions (heading; description; ecology; plate_577; reproduction), each row stamped with the locator "Nowak 1999, Allenopithecus account, pp. 576-577". Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures. The filed transcription is `transcriptions/Allenopithecus_pp576-577.md`, and the snapshot is token-identical to it (508 tokens). Running heads are not part of the blocks.
- `Nowak_1999_Allenopithecus_snapshot.csv` — the frozen snapshot (5 section blocks).
- `Nowak_1999_Allenopithecus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Allenopithecus.csv` — the built statements table (9 statements, all species-level).
- `reference_tables/Nowak_1999_Allenopithecus_definitions.csv`, `reference_tables/Nowak_1999_Allenopithecus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Allenopithecus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_allenopithecus.csv` and is applied with the combined Tier-2 Primates registration).

## Why this item exists

*Allenopithecus* is one of the Tier-2 (Ernest-cited) Nowak genera. Its two-page account is the sparsest of the primate accounts built so far: a measurements pair, two average weights, one troop size, a birth weight, a weaning age and a longevity record — and nothing else quantitative. The build's discipline is to carry exactly those figures, in the forms the account prints them, and to record the absences as properties of the account rather than gaps in the extraction.

## Notes (judgement calls)

- **All rows stand at species scope.** The genus is monotypic as printed, so there are no genus-scope rows and no pooled "other species" sets of the kind the Sus / Eulemur / Hylobates accounts required.
- **The two average weights stand under the pooled `AdultBodyMass_kg`, average-flagged, with the sex in the qualifier.** Gautier (1985) gives "an average weight of about 6 kg for males and 3.5 kg for females". The Nowak vocabulary's sex-specific mass forms are gram forms; the account prints kilograms, and converting the printed unit just to reach a sex-specific form would restate the figures in a unit Nowak does not print (the Alouatta / Mandrillus precedent). Each row carries "average" and its sex in the qualifier, and the printed fragments in `value_as_printed`.
- **The group size is one-sided.** Gautier's troops "comprised more than 40 individuals, including several adult males": the row stands at low 40 with the high NA and "more than" in `value_as_printed`. It is the only one-sided row in the item; a table check verifies exactly one NA bound stands in the table. The "several adult males" is a composition note and rides in the qualifier, not as a count.
- **The litter size stands on the account's own wording.** The account prints no sentence of the form "litter size is one". Its birth-weight sentence begins "The single young weighs about 200 grams at birth (Van Hoof in Grzimek 1990)", and "the single young" is the account's statement that the litter is one young. The row is carried with that wording in `value_as_printed`, the argument in its qualifier, and the citation of the sentence it stands in. Dropping the row instead would lose a figure the account does state, in the only form this short account states it.
- **The birth weight is printed in grams and carried in kg** (the Galago precedent), the printed form standing in `value_as_printed`.
- **The longevity stands under `MaxLongevity_yr`.** "The record known longevity for Allenopithecus is 23 years (Jones 1982)" is a plain year figure, so the plain year form carries it — not the year-month form of the Galago / Tarsius records, which is for figures printed in years and months.
- **The absences are the account's, not the extraction's.** No gestation period, estrous cycle, estrus duration, population density or home range is printed anywhere in the account. Table checks verify no row stands under any of those variables, so a future reader can distinguish "not printed" from "not extracted".
- **Provenance.** Every quantitative sentence in this account carries its citation, and every row carries it: Van Hoof in Grzimek 1990 for the measurements and the birth-weight sentence; Gautier 1985 for the average weights and the troop size; Hayssen, Van Tienhoven, and Van Tienhoven 1993 for the weaning age; Jones 1982 for the longevity record. No row is uncited.

## Figures in print but not extracted

Every figure in the account is in the built CSV; the number audit is therefore short. The printed matter that stands in the snapshot only, with its reason:

- The duplicated phrase "there is some facial elongation" in the Groves (1989) paragraph — printed twice, as a feature of the text; it is anatomical description, not a figure. The reader's audit anchors verify both occurrences stand in the snapshot.
- The "several adult males" of Gautier's troops — a composition note, not a count; it rides in the group-size row's qualifier.
- The status classifications (near threatened by the IUCN; on appendix 2 of the CITES) — conservation status, not traits; snapshot only, and recorded in the species key.
- The authority years in the taxonomy paragraph (1977, 1985, 1988, 1989 and the like) — citation years, not trait figures.

## Table checks

The reader runs ten in-memory table checks (reported via `message()`/`warning()`, never written to a file): the snapshot's five sections and locator; the scope counts (9 rows, all species-scope under *Allenopithecus nigroviridis*, all secondary); the measurements (400–510; 350–520; Van Hoof in Grzimek 1990); the average masses (6 males; 3.5 females; Gautier 1985; "average" in both qualifiers); the one-sided group size (40, high NA, "more than" printed); the litter size (1, on the "single young" wording) and birth weight (0.2 kg), both under Van Hoof in Grzimek 1990; the weaning (2.5 months, Hayssen et al. 1993) and longevity (23 years, Jones 1982); the deliberate absences (no gestation, estrous, estrus, density or home-range rows); the variable set exactly as expected (8 variables); and the bounds (exactly one NA bound in the table, the group-size high; every range ordered).

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages. The check should in particular confirm the measurements sentence and the Gautier average weights on p. 576, the duplicated "facial elongation" phrase in the Groves paragraph on p. 576, the caption block and its two National Zoo sentences at the head of p. 577, and the closing paragraph on p. 577 (birth weight, weaning age, longevity record).
