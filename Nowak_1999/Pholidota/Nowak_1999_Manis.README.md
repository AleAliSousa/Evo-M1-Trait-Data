# Nowak_1999_Manis

Genus MANIS account (Pangolins, or Scaly Anteaters), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1239–1242 (volume 2). The account is the whole of Order PHOLIDOTA in the book: the order contains the single family Manidae and the single Recent genus *Manis*. It begins at the head of p. 1239 (the preceding genus, *Ovis*, ends on p. 1238) and ends on p. 1242, where Order RODENTIA follows on p. 1243. The volume 1 index entry for Manis points to a passing mention on p. 186 and to this account; the account itself is in volume 2. A photo plate stands on p. 1240 and a photograph on p. 1241; their captions are transcribed in the snapshot and no statements are extracted from them.

## Files

- `Nowak_1999_Manis_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures.
- `Nowak_1999_Manis_snapshot.csv` — the frozen snapshot (4 pages).
- `Nowak_1999_Manis.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Manis.csv` — the built statements table (11 statements: 6 genus-level, 5 species-level, 0 subgenus-level).
- `reference_tables/Nowak_1999_Manis_definitions.csv`, `reference_tables/Nowak_1999_Manis_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Manis.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_manis.csv`).

## Why this item exists

The account lists **seven species in five subgenera** and states its measurements mostly at genus level:

- The printed list gives **no author/year per species**; only the genus (*Manis* Linnaeus, 1758) and the five subgenera (*Manis*, *Paramanis* Pocock, 1924, *Phataginus* Rafinesque, 1821, *Smutsia* Gray, 1865, *Uromanis* Pocock, 1924) carry author/year. The account itself records the taxonomic disagreement: Corbet and Hill (1991) recognized *Phataginus* as a full genus including *Smutsia* and *Uromanis*, while Meester et al. (1986) treated all of them, with *Paramanis*, as subgenera of *Manis*. The ASM Mammal Diversity Database now treats the African subgenera as full genera (*Phataginus tricuspis*, *Phataginus tetradactyla*, *Smutsia gigantea*, *Smutsia temminckii*); the printed names stand in the data and the reassignments are recorded only in the proposed species key.
- Every subgenus-level statement in the account is qualitative (that same genus-versus-subgenus disagreement), so there are **no subgenus-scope rows** — the Dactylopsila / Sundasciurus precedent. Subgenus placement is carried in the species key.
- The species list spells *M. temmincki* with a **single final "i"**, as printed; the commonly used spelling *temminckii* is recorded in the species key only.
- The morphology sentence (p. 1239) and the reproduction paragraph (p. 1241) carry the account's extracted figures. The weight is printed in **kilograms** (2.5–33.0 kg) and is kept in kilograms as `AdultBodyMass_kg`, not converted; the newborn weight is printed in grams and stays in grams.

## Notes (judgement calls)

- **M. tricuspis gestation is a relative statement.** The account prints: "The gestation period in *M. temmincki* is about 139 days (Van Ee 1966); it is about the same in *M. tricuspis* but is only 65–70 days in *M. crassicaudata* (Hayssen, Van Tienhoven, and Van Tienhoven 1993)." No separate figure is printed for *tricuspis*, so its `GestationLen_d` row carries the printed wording "about the same" in `value_as_printed` with `value_low` / `value_high` **NA** — the treatment for statements that cannot carry honest numeric bounds (as for the Tragulus "140–77 days" gestation). The temmincki figure of about 139 days is **not** copied onto the tricuspis row as if it were a tricuspis measurement. The Hayssen, Van Tienhoven, and Van Tienhoven (1993) citation closes the combined tricuspis/crassicaudata clause and is carried on both rows; Van Ee 1966 closes the temmincki clause and is carried on that row only.
- **M. pentadactyla maturity is qualitative.** "Female *M. pentadactyla* reach sexual maturity in their first year (Heath 1992)" prints no numeric age. Following the Petaurus precedent (qualitative maturity phrasing is not converted into a figure), the `FemaleSexualMaturity` row carries the printed wording with **NA bounds**; it is **not** stored as 1 year, because "in their first year" is not a printed measurement of 1 year.
- **Units are kept as printed.** The genus weight stands in kilograms (`AdultBodyMass_kg`, 2.5–33.0) because the account prints kilograms; no conversion to grams has been made. The *M. crassicaudata* longevity ("lived in captivity for nearly 20 years") is stored under `MaxLongevity_yr` — the Cebus precedent for plain-year longevities ("more than 45", "about 55") — as 20 with the hedge in the qualifier ("nearly; captive"); `MaxLongevity_yr_mo` is not used because no months are printed. Its source is printed in full ("Marvin Jones, Zoological Society of San Diego, pers. comm., 1995") and is carried as "Jones, pers. comm. 1995", the Cebus / Dactylopsila form.
- **Transcription note.** The snapshot carries the full account text, transcribed verbatim from the page images. The first filed transcription abbreviated several paragraphs as bracketed summaries (the Edentata history and habitat paragraphs on p. 1239, the winter/summer burrow behaviour sentence on p. 1240, the knuckle-walking, defence and diet paragraphs and the first part of the conservation/trade paragraph on p. 1241); the transcription was repaired on 2026-12-07 and the snapshot regenerated from the full text. The passages the reader extracts were already verbatim in the first version, so the built statements table is unchanged by the repair. The doubled tongue sentence stands verbatim as printed: "The adult can extend its tongue can be extended about 25 cm in the adult" (the doubled construction is the book's).

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Tongue: extendable about 25 cm in the adult, average thickness approximately 5 mm (Chan 1995) — no tongue-length or tongue-thickness variable exists in the Nowak pattern; snapshot only.
- Burrows: ground burrows about 15–20 cm in diameter, depth of several meters, terminal chambers as much as 2 meters in circumference — burrow dimensions are not extracted variables in the pattern; snapshot only. The burrows of *M. gigantea* may be up to 5 meters deep and 40 meters long (Kingdon 1971) — same reason.
- *M. pentadactyla* summer forage area: a burrow occupied for a few days, forage through a surrounding area 50–100 meters in circumference (Heath 1992) — a forage-area figure, not an extracted variable; snapshot only.
- Daily movements: two radio-tracked individuals in the Transvaal moved an average of 0.7 and 1.8 km per day (Jacobsen et al. 1991) — individual movement figures; snapshot only.
- Tenaza (1975) rolling observation: a pangolin on Siberut Island rolled an estimated 30 meters in 10 seconds — an anecdotal single observation; snapshot only.
- Mating period: the winner mates with the female during a 3- to 5-day period in late summer or early autumn (Heath 1992) — a mating-period duration, not an extracted variable; snapshot only.
- Scale hardening: the newborn's scales do not harden until the second day of life — a developmental timing with no variable in the pattern; snapshot only. (The newborn weight in the same sentence, about 100–500 grams, IS extracted, at genus scope.)
- Trade and conservation figures: the scale trade figures for 1958–1985 and the IUCN/CITES status discussion (Broad, Luxmoore, and Jenkins 1988; Stuart 1980; Smithers 1986; Sodeinde and Adedipe 1994; Brautigam et al. 1994) — trade quantities and status designations, not trait variables; snapshot only.
- Geological range of the Pholidota (Barlow 1984; Gebo and Rasmussen 1985) — a fossil-range statement, not a trait variable; snapshot only.
- Distribution lists for the seven species (p. 1239) — ranges, not cited variables; they stand in the snapshot and in the species key's provenance.
- The photo captions (p. 1240 plate: *Manis* sp., scale of *M. javanica*, *M. tricuspis*, *M. gigantea*, tail section of *M. pentadactyla*, *M. javanica*; p. 1241: Chinese pangolins, photo by Sharon L. Vanderlip) — captions, not body text; no statements from them.
- Qualitative statements with no figure: males usually larger than females; skull, ear and pelage description; prehensile tails in some species; winter and summer burrow behaviour; knuckle-walking; defence by curling into a ball and anal liquid ejection; the ant-and-termite diet, stomach structure and the "ant bath" legend ("a behaviorism comparable to 'anting' in birds", as printed); adults solitary or in pairs; the young riding on the mother's back or tail and being cuddled inside her rolled body when alarmed.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed page. The check should in particular confirm the *M. temmincki* spelling.
