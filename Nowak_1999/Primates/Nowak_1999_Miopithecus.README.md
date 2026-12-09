# Nowak_1999_Miopithecus

Genus MIOPITHECUS account (Talapoin), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 575–576 (volume 1). The account names a **single species in prose** — "The single named species, *M. talapoin*, is found in southwestern Zaire, northwestern Angola, and possibly the Ruwenzori region farther east" — so every statement stands at species scope under *Miopithecus talapoin*. The account's one complication is geographic: its distribution paragraph assigns the northern populations (southern Cameroon, Equatorial Guinea, Gabon, Congo, possibly the Central African Republic) to a possible **second, unnamed species**, yet its narrative calls the animal "the talapoin" throughout — and its richest figures, Gautier-Hion's Gabon troop study, come from the northern range. Those figures stand under *talapoin*, the account's only named species, with the caveat recorded in every affected qualifier rather than passed over silently.

## Files

- `Nowak_1999_Miopithecus_snapshot.R` — hand transcription of the account text (HOWTO method 5), held as **eight section blocks** following the account's own structure and printed positions (heading; description; ecology; plate_576; ecology_576; captives; reproduction; status), each row stamped with the locator "Nowak 1999, Miopithecus account, pp. 575-576". Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures. The filed transcription is `transcriptions/Miopithecus_pp575-576.md`, and the snapshot is token-identical to it (946 tokens). Running heads are not part of the blocks.
- `Nowak_1999_Miopithecus_snapshot.csv` — the frozen snapshot (8 section blocks).
- `Nowak_1999_Miopithecus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Miopithecus.csv` — the built statements table (14 statements, all species-level).
- `reference_tables/Nowak_1999_Miopithecus_definitions.csv`, `reference_tables/Nowak_1999_Miopithecus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Miopithecus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_miopithecus.csv` and is applied with the combined Tier-2 Primates registration).

## Why this item exists

*Miopithecus* is one of the Tier-2 (Ernest-cited) Nowak genera. Its two-page account is a compact field-study summary: a measurements pair, four individually listed weights, a two-part troop study from Gabon, a captive-study reproduction set, and a longevity record. The build carries exactly those figures, in the forms the account prints them, and records three deliberate non-extractions (a square-metre home range, a single-individual birth weight, a relative maturity statement) as properties of the account rather than gaps in the extraction.

## Notes (judgement calls)

- **All rows stand at species scope.** The account names a single species, so there are no genus-scope rows (the Allenopithecus precedent). The postulated second species is unnamed in print, so it cannot bear rows; it stands in the species key as a note only.
- **POPULATION CAVEAT.** The account's distribution paragraph assigns the Gabon populations to the possible second, unnamed species (Groves 1989; Lernould 1988; Wolfheim 1983), while the narrative calls the animal "the talapoin" throughout. Gautier-Hion's studies are Gabon studies, so his six rows — the two densities, the two group sizes, the litter size and the interbirth interval — stand under *M. talapoin* with the caveat stated in each qualifier, in the definitions, in the species key and here. Anyone pooling these figures should know their population is the one the account itself flags as possibly distinct.
- **The weights stand as two pooled `AdultBodyMass_kg` rows, one per sex.** Napier and Napier (1967) list two individual males (1,230 and 1,280 grams) and two individual females (745 and 820 grams); each row spans its two printed values verbatim, with the sex leading the qualifier and the printed grams standing in `value_as_printed` against values carried in kg (the Galago precedent).
- **The mean group home range of 1,216 sq meters is not extracted.** The Nowak vocabulary carries no square-metre home-range form, and converting to hectares (0.1216 ha) would manufacture a figure Nowak does not print (the Callicebus precedent — the moloch group ranges in square meters there). The value stands in the snapshot, and table checks enforce that no row carries 1216 and that no home-range variable stands.
- **The gestation is expanded from its compressed printed form.** Rowell (1977a) prints "158–66 days"; the row stands at 158–166 with the printed form in `value_as_printed` and the expansion named in the qualifier (the Galagoides / Saguinus compressed-form precedent).
- **The female conception age stands under `AgeAtFirstBreeding_yr`, and the males' maturity stands as no row.** Rowell (1977b): "females usually were able to conceive at 4.5 years" — a first-breeding age, not a maturity age (the Dicerorhinus precedent) — while "males reached sexual maturity 1–2 years after the females" is a relative statement whose implied 5.5–6.5 years is arithmetic Nowak never prints (the Erythrocebus precedent: the male "1–2 years later" statement there likewise stands as no row). A table check enforces that no `SexualMaturityAge` row of any form stands.
- **The single birth-weight observation is not extracted.** Rowell (1977a) reports that one female weighing 1,100 grams gave birth to a 230-gram infant — an individual anecdote, not a species figure (the Daubentonia individual-history precedent). No `NeonateBodyMass` row stands; the values are quoted here and in the reader, and a table check enforces that no bound carries 0.23 kg.
- **One Gautier-Hion sentence carries two rows.** "Most adult females gave birth to a single young every year" states both the litter size (1) and the interbirth interval (1 year, "every year" in `value_as_printed`); both rows stand on it, each with the Gabon context and the caveat.
- **Provenance.** The measurements stand uncited, as printed. Napier and Napier 1967 carry the weights; Gautier-Hion 1971, 1973 the Gabon figures; Rowell 1977a the estrous cycle and gestation, Rowell 1977b the first-breeding age; Jones 1982 the longevity record (27 years and 8 months, stored as decimal years, 27 + 8/12).

## Figures in print but not extracted

The printed matter that stands in the snapshot only, with its reason:

- The mean group home range of **1,216 sq meters** (Gautier-Hion 1971, 1973) — no square-metre form in the vocabulary, and not converted (see the notes above).
- The single birth-weight observation — **one female weighing 1,100 grams gave birth to a 230-gram infant** (Rowell 1977a) — an individual anecdote, not a species figure.
- The males' sexual maturity **1–2 years after the females** (Rowell 1977b) — a relative statement; the implied range is never printed.
- The foraging trips of **1,500–2,950 meters**, the **450 meters** river-distance limit, and **one troop along every 4,835 meters of river** — daily movement and a linear spacing, not traits the vocabulary carries; the spacing is not an areal density and is not restated as one.
- The activity-peak clock times (early morning to **1030 hours** and from **1330 to 1830 hours**) — times of day, not durations.
- The birth-season span (**November–April**, about two months for any given troop) — season months, not a trait figure.
- The study's troop counts (**25 troops** observed, **17** near human settlements) — sample sizes behind the Gautier-Hion figures, not traits.
- The status sentences (appendix 2 of the CITES; not considered threatened by Lee, Thornback, and Bennett 1988) — conservation status, not traits; snapshot only, and recorded in the species key.

## Table checks

The reader runs fifteen in-memory table checks (reported via `message()`/`warning()`, never written to a file): the snapshot's eight sections and locator; the scope counts (14 rows, all species-scope under *Miopithecus talapoin*, all secondary); the measurements (320–450 "about"; 360–525; uncited); the masses (males 1.23–1.28; females 0.745–0.82; Napier and Napier 1967; the sex leading each qualifier, start-anchored so "males" cannot match "females"); the densities (30 nonparasitic; 92 parasitic; Gautier-Hion 1971, 1973; the POPULATION CAVEAT in both qualifiers); the group sizes (66; 112; averages; same source and caveat); the litter size (1) and interbirth interval (1 year, "every year"); the Rowell 1977a pair (estrous mean 35 days; gestation 158–166 expanded from the printed "158–66"); the first breeding (females 4.5 years, Rowell 1977b); the longevity (27 years 8 months as decimal years, Jones 1982); the deliberate absences by variable (no home-range, birth-weight or maturity rows) and by value (no 1216, 1500, 2950, 4835 or 0.23 bound); the variable set exactly as expected (11 variables); the bounds (no NA bounds in the table; every range ordered); and the pages (4 rows on p. 575, 10 on p. 576).

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages. The check should in particular confirm the measurements sentence and the Napier and Napier weights on p. 575, the page-turn break in the Gautier-Hion paragraph ("parasitic" / "troops") and the caption at the head of p. 576, the parasitic and nonparasitic averages and densities on p. 576, and the reproduction paragraph on p. 576 (the compressed gestation "158–66", the 230-gram infant anecdote, and the relative male maturity statement).
