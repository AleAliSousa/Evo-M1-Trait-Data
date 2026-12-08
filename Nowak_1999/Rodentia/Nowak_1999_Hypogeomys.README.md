# Nowak_1999_Hypogeomys

Genus HYPOGEOMYS account (Malagasy Giant Rat), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed p. 1437 (volume 2). The account occupies **a single page** and covers a **single species**, *H. antimena*, in four paragraphs: occurrence, measurements and pelage; habitat, burrows and diet; the social system, territory, density and reproduction; and the decline in numbers. On the printed page the **photo caption precedes the genus heading**, and it stands in the snapshot at that position. The account prints the family as MURIDAE, as in 1999 (the genus now stands in Nesomyidae, as the worklist records; the printed heading stands here).

## Files

- `Nowak_1999_Hypogeomys_snapshot.R` — hand transcription of the account text (HOWTO method 5), held as **five section blocks** following the account's own paragraph structure (heading — photo caption, genus heading and common name; description; ecology; social and reproduction; status), each row stamped with the locator "Nowak 1999, Hypogeomys account, p. 1437". Transcribed from the BookReader **page image** only: this scan's text layer is not trusted for names or figures. The filed transcription is `transcriptions/Hypogeomys_p1437.md`.
- `Nowak_1999_Hypogeomys_snapshot.csv` — the frozen snapshot (5 section blocks).
- `Nowak_1999_Hypogeomys.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Hypogeomys.csv` — the built statements table (8 statements, all species-level).
- `reference_tables/Nowak_1999_Hypogeomys_definitions.csv`, `reference_tables/Nowak_1999_Hypogeomys_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Hypogeomys.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_hypogeomys.csv` and is applied with the combined Tier-1 Rodentia registration).

## Why this item exists

The account's single species is *H. antimena*, the Malagasy giant rat of the Morondava region of western Madagascar — the largest rodent in Madagascar.

- The printed account gives **no author/year for the species**; only the genus (*Hypogeomys* Grandidier, 1869) carries author/year.
- The account is short, and **every quantitative trait statement in it is extracted**: head-body and tail lengths, weight, ear length, territory, population density, gestation and litter size (8 statements).

## Notes (judgement calls)

- **Two descending ranges are kept as printed, with no numeric bounds.** The tail length: "tail length is 210–50 mm" (p. 1437); the captive gestation: "a gestation period of around 102–38 days" (Veal 1992, p. 1437). Both are evidently misprints, and following the Bos / Tragulus / Muntiacus precedent the rows carry the printed wording in `value_as_printed` with `value_low` / `value_high` **NA** — no corrected figure is substituted. These are the only two fully unbounded rows in the table, and a table check verifies exactly that.
- **The weight is converted from grams to kilograms.** "Weight is about 1,000–1,500 grams (Veal 1992)" stands under `AdultBodyMass_kg` as 1–1.5 kg, with the printed gram wording preserved in `value_as_printed` and the conversion stated in the qualifier — the Sus precedent (the pig birth weight, printed in grams, carried under `NeonateBodyMass_kg`).
- **Ear length stands under a new variable, `EarLen_mm`.** "The ears are large (50–60 mm)" is the first ear-length figure in the Nowak items: no earlier Nowak item uses an ear-length variable, and `_keys/variable_domain.csv` carries no canonical ear-length label, so the name follows the Nowak length-variable convention (`HeadBodyLen_mm`, `TailLen_mm`, `HornLen_mm`).
- **The territory stays in hectares as printed — and stays a "territory".** Cook et al. (1991) found the social units to "use an exclusive territory averaging about 3.5 ha"; the figure stands under `HomeRange_ha` in hectares (the Sus precedent), with the account's own word "territory" and the social-unit composition carried in the qualifier. For orientation only: 3.5 ha = 0.035 km².
- **The density stays per hectare as printed — no conversion to per km².** "Minimum population density in favorable habitat was 48/ha" (Cook et al. 1991) stands under `PopulationDensity_n_per_ha`, the per-hectare form already used by the Petaurus item, rather than being converted into the per-km² form used where square kilometres are printed (48/ha would be 4,800/km²). "Minimum" gives `value_low` alone.
- **The social-unit composition is not extracted as a group size.** "Social units consisting of a mated pair plus their most recent offspring" carries no printed numeral, and the Sus precedent (the barbatus bands of "hundreds", not extracted) is that an unquantified group statement is not extracted. The composition stands in the snapshot and in the territory row's qualifier; a table check verifies that no `SocialGroupSize` row stands in the table.
- **Provenance.** The head-body, tail and ear sentences and the litter sentence carry no citation. The weight and the gestation carry Veal 1992 (the gestation explicitly from observations in captivity); the territory and the density carry Cook et al. 1991 (the radio tracking and marking study). The occurrence sentence cites Misonne in Meester and Setzer 1977, the nocturnality Petter 1972, and the decline Grzimek 1975; none of those sentences carries an extracted figure.

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- The social-unit composition (a mated pair plus their most recent offspring; Cook et al. 1991) — no printed numeral; not extracted as a group size (see the notes above); snapshot and territory qualifier only.
- The burrow complex: "about 5 meters in diameter and had one to six holes" — burrow architecture, not an organismal trait; snapshot only.
- The total range: "not more than 1,000 sq km" (Cook et al. 1991) — a species range area, not a home range (the Muntiacus crinifrons range-area precedent); snapshot only.
- Qualitative statements with no figure: sandy coastal forest habitat; strictly nocturnal (Petter 1972); jumping and running locomotion; diet of fallen fruit in the wild, with other vegetation and invertebrates taken in captivity (Veal 1992); pelage and foot descriptions; the IUCN endangered classification.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page image; no human has yet checked it against the printed page. The check should in particular confirm the two descending ranges (tail "210–50 mm"; gestation "102–38 days"), the weight in grams ("1,000–1,500 grams"), the density ("48/ha"), and the placement of the photo caption before the genus heading, all on p. 1437.
