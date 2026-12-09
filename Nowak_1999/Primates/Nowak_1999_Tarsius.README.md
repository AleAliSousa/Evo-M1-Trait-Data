# Nowak_1999_Tarsius

Genus TARSIUS account (Tarsiers), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 534–537 (volume 1). The account lists **five species** (p. 535) — *T. spectrum*, *T. pumilus*, *T. dianae*, *T. bancanus* and *T. syrichta* — gives the genus measurements once, for the genus as a whole, and then distributes its natural-history statements across the bancanus, spectrum and syrichta paragraphs; pumilus and dianae are named with their distributions and nothing more. Two breaks cross page turns: the bancanus home-range paragraph breaks mid-word at the pp. 535–536 turn ("tar-" / "siers", with the p. 536 photo caption between the fragments), and the spectrum paragraph breaks mid-sentence at the pp. 536–537 turn ("pointed out" / "that earlier investigation …").

## Files

- `Nowak_1999_Tarsius_snapshot.R` — hand transcription of the account text (HOWTO method 5), held as **seven section blocks** following the account's own structure and printed positions (heading; plate_535; species_list; ecology; plate_536; ecology_536; reproduction), each row stamped with the locator "Nowak 1999, Tarsius account, pp. 534-537". Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures. The filed transcription is `transcriptions/Tarsius_pp534-537.md`, and the snapshot is token-identical to it (1,587 tokens). Running heads are not part of the blocks.
- `Nowak_1999_Tarsius_snapshot.csv` — the frozen snapshot (7 section blocks).
- `Nowak_1999_Tarsius.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Tarsius.csv` — the built statements table (15 statements: 5 genus-level, 10 species-level).
- `reference_tables/Nowak_1999_Tarsius_definitions.csv`, `reference_tables/Nowak_1999_Tarsius_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Tarsius.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_tarsius.csv` and is applied with the combined Tier-2 Primates registration).

## Why this item exists

*Tarsius* is one of the Tier-2 (Ernest-cited) Nowak genera. Its short account is a useful discipline case: a density pair the account itself warns against, a gestation report the account itself questions, and a weaning figure that is not printed at all — each is handled by not carrying more than the account states, as set out below.

## Notes (judgement calls)

- **The genus measurements stand at genus scope, uncited.** "Head and body length is 85–160 mm, tail length is 135–275 mm, and adult weight is 80–165 grams" is given once, for the genus, in the description paragraph after the species list; the account attributes it to no species and attaches no citation. The weight is printed in grams and carried in kg (the Galago precedent), the printed form standing in `value_as_printed`.
- **The birth weight stands at genus scope.** The p. 537 young paragraph — "The young is born in a fairly well-developed state … The weight at birth is approximately 20–31 grams" — names no species. It follows the sentence giving bancanus's gestation and estrous cycle, but it does not resume bancanus as its subject, and it sits in a closing paragraph that moves between genus-level statements (the litter size "in this genus", two sentences earlier) and species statements. Scoping it to bancanus would invent an attribution the account does not make; duplicating it under bancanus and syrichta (the two species of the Wright et al. captive work) would double-count one statement. The Otolemur precedent — an unattributed "The young weigh …" sentence carried at genus scope — governs. The sentence carries no citation of its own, so the row carries none; the attribution argument stands here and in the row's qualifier.
- **Both MacKinnon (1986) densities stand with Nowak's printed caveat in their qualifiers.** The census paragraph estimates 9,912,500 bancanus at an average density of 50/sq km and 14,146,000 spectrum at 200/sq km, and immediately adds: "However, such figures may not account for widely varying habitat conditions and human disturbances and thus could be highly excessive." A density the account itself warns against is not carried bare — the Alouatta precedent, where Crockett and Eisenberg's caveat rides in the qualifier of the 1,040/sq km palliata density. Table checks verify the caveat stands in both qualifiers. The census totals and habitat areas of the same sentences are not carried (census estimates, not traits).
- **The questioned syrichta gestation is not carried.** Van Horn and Eaton (1979) "questioned a report that the gestation period in a specimen of T. syrichta lasted 6 months", and the account's next sentence supersedes the matter: "Subsequent studies, however, have shown that gestation in T. bancanus is 178 days …". A figure the account reports only to question is not a statement of the account; it stands in the snapshot, and a table check verifies no syrichta `GestationLen_d` row stands.
- **No weaning row is carried.** "It begins to capture prey at 42 days and is weaned shortly thereafter (Wright et al. 1987)" prints no weaning age: 42 days is the prey-capture milestone, and "shortly thereafter" is not a figure. Carrying 42 days under a weaning variable would fabricate a value. A table check verifies no `WeaningAge` row stands.
- **The adult-weight milestone is not a maturity age.** Fogden (1974) "stated that adult weight was attained at 15–18 months" — a growth milestone. The account prints no sexual-maturity age for any Tarsius species, and none is carried; a table check verifies no `SexualMaturityAge` row stands.
- **The syrichta longevity stands under `MaxLongevity_yr_mo`.** Jones (1982) records a captive specimen living 13 years and 5 months; the year-month form (the Galago precedent) carries it as 13 + 5/12 years with the printed form in `value_as_printed`.
- **The bancanus estrus stands under `EstrusDuration_d`** (the Colobus / Bos / Pan variable) at 1–3 days, in its hyphenated printed form "1- to 3-day".
- **Provenance.** The bancanus home ranges carry their own citations (Niemitz 1977; Fogden 1974), as does the spectrum home range (MacKinnon and MacKinnon 1980). The litter size and the syrichta estrous cycle carry Van Horn and Eaton 1979, the authorities of the sentence that reports both. The bancanus gestation, estrous cycle and estrus carry the joint string of their sentence (Izard, Wright, and Simons 1985; Wright, Izard, and Simons 1986).

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- The eyeball diameter (approximately 16 mm) — an anatomical dimension; no variable in the Nowak vocabulary carries it; snapshot only.
- The dental formula ((i 2/1, c 1/1, pm 3/3, m 3/3) × 2 = 34) — a formula, not a trait figure; snapshot only.
- The leap distances (spectrum: average leap 1.4 m, maximum 5–6 m, MacKinnon and MacKinnon 1980; ground leaps 1,200–1,700 mm long and up to 600 mm high) — locomotor distances, no variable; snapshot only.
- The head rotation (nearly 360°) — a descriptive figure, no variable; snapshot only.
- The MacKinnon (1986) census totals (9,912,500 bancanus; 14,146,000 spectrum) and habitat areas (198,250 and 70,730 sq km) — census estimates and areas, not traits; the densities of the same sentences are carried with the printed caveat (see the notes). Table checks verify no such rows stand.
- The developmental milestones (the young could travel with the group at 23 days and hunt alone at 26 days; unable to leap until 1 month old; begins to capture prey at 42 days) — milestones, not trait figures; the 42-day figure in particular is not a weaning age (see the notes); snapshot only.
- The pair-bond duration (pairs seen to remain together for more than 15 months) — a behavioural duration, no variable; snapshot only.
- The group composition figure (one group of 3 males and 3 females, apparently splitting up) — a single group's composition, not a group-size statement; snapshot only.
- The breeding seasons and birth months (two seasons 6 months apart for spectrum; mating October–December and births January–March for bancanus, the latter questioned by Van Horn and Eaton 1979; births in May and November–December) — phenology, no variable; snapshot only.
- The questioned 6-month syrichta gestation report — not carried (see the notes).
- Adult weight attained at 15–18 months (Fogden 1974) — a growth milestone, not a maturity age (see the notes).
- The status classifications (syrichta threatened by the USDI and conservation dependent by the IUCN; all species on appendix 2 of the CITES) — conservation status, not traits; snapshot only, and recorded in the species key.
- The fossil discussion (Simons and Bown 1985; Ginsburg and Mein 1987; the Omomyidae range) — palaeontology, not traits of the living genus; snapshot only.

## Table checks

The reader runs eleven in-memory table checks (reported via `message()`/`warning()`, never written to a file): the snapshot's seven sections and locator; the scope counts (genus 5, bancanus 6, spectrum 2, syrichta 2, total 15, all secondary, with no rows for pumilus or dianae); the genus measurements (85–160; 135–275; 0.08–0.165 kg, uncited); the genus litter size (1, Van Horn and Eaton 1979) and birth weight (0.02–0.031 kg, uncited); the densities (bancanus 50, spectrum 200, both MacKinnon 1986, the printed caveat in both qualifiers); the home ranges (bancanus 1–2 and 2–3 with their citations; spectrum 1); the bancanus reproduction set (gestation 178; estrous 18–27; estrus 1–3, all with the Izard / Wright source string); the syrichta rows (estrous 25–28; longevity 13 + 5/12); the deliberate absences (no syrichta gestation row, no weaning row, no maturity row); the absence of the audit-only figures with the variable set exactly as expected (11 variables); and every row fully bounded with its range ordered (this account prints no one-sided figure).

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages. The check should in particular confirm the species list and the measurements paragraph on p. 535, the MacKinnon census paragraph and its caveat on p. 535, the mid-word page break at pp. 535–536 with the caption between the fragments, and the closing paragraph on p. 537 (including the questioned gestation sentence, the bancanus gestation and estrous figures, the birth weight, and the Jones 1982 longevity record).
