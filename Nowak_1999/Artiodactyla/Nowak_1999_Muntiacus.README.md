# Nowak_1999_Muntiacus

Genus MUNTIACUS account (Muntjacs, or Barking Deer), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1094–1096 (volume 2). The account begins at the head of p. 1094 and covers **six species in a single genus-level account** — like Sus, it has **no per-species sections**: after the species list and a taxonomy discussion it states its measurements, ecology and reproduction for the genus as a whole or for individual named species inside shared paragraphs. A plate page stands on p. 1095 (see the Elaphodus note below) and a photograph on p. 1096; their captions are transcribed in the snapshot and no statements are extracted from them.

## Files

- `Nowak_1999_Muntiacus_snapshot.R` — hand transcription of the account text (HOWTO method 5), held as **six section blocks** following the account's own paragraph structure (heading and species list; taxonomy; morphology; ecology; reproduction; status), each row stamped with the locator "Nowak 1999, Muntiacus account, pp. 1094-1096". Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures. The filed transcription is `transcriptions/Muntiacus_pp1094-1096.md`.
- `Nowak_1999_Muntiacus_snapshot.csv` — the frozen snapshot (6 section blocks).
- `Nowak_1999_Muntiacus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Muntiacus.csv` — the built statements table (21 statements: 8 genus-level, 13 species-level).
- `reference_tables/Nowak_1999_Muntiacus_definitions.csv`, `reference_tables/Nowak_1999_Muntiacus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Muntiacus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_muntiacus.csv`).

## Why this item exists

The account lists **six species** (Corbet and Hill 1992; Groves and Grubb 1990; Ma, Wang, and Shi 1990; Ohtaishi and Gao 1990; Wirth and Groves 1988): *M. atherodes*, *M. reevesi*, *M. feae*, *M. gongshanensis*, *M. crinifrons* and *M. muntjak*.

- The printed list gives **no author/year per species**; only the genus (*Muntiacus* Rafinesque, 1815) carries author/year. The account's taxonomy discussion (Megamuntiacus perhaps included in Muntiacus; the atherodes–muntjak synonymy proposed by Ma, Wang, and Xu 1986 and rejected by Groves and Grubb; rooseveltorum treated as a synonym of feae) is recorded in the proposed species key only; the printed names stand in the data.
- Because the figures are stated for the genus or for named species inside shared paragraphs, the rows follow the account's own scope rather than a species-section structure.

## Notes (judgement calls)

- **Two descending ranges are kept as printed, with no numeric bounds.** The genus antler length: "They rarely exceed 125–52 mm in length" (p. 1095); the reevesi gestation: "gestation was approximately 209–20 days" (Chaplin and Dangerfield 1973, p. 1096). Both are evidently misprints (presumably for 125–152 mm and 209–220 days), and following the Bos gestation precedent (and Tragulus "140–77 days") the rows carry the printed wording in `value_as_printed` with `value_low` / `value_high` **NA** — no corrected figure is substituted. These are the only two fully unbounded rows in the table, and a table check verifies exactly that.
- **Antlers are carried under `HornLen_mm`.** Following the Bos precedent (horn lengths under `HornLen_mm`, the Bubalus precedent there), both antler figures stand under that variable, with "antlers" stated in the qualifier. The genus figure is male-only ("Antlers are carried only by males"); the atherodes figure (16.0–42.5 mm, Groves and Grubb 1982, 1987) carries its printed bounds and its "normally never shed" wording.
- **The Elaphodus plate caption stands in the snapshot, flagged here.** P. 1095 is a plate page for the tufted deer, *Elaphodus cephalophus* — a different genus whose plate falls inside this account's page span. Its caption ("Tufted deer (Elaphodus cephalophus), photos from Zoological Society of San Diego.") stands in the snapshot's taxonomy block at its printed position, between the two fragments of the taxonomy paragraph (which splits across pp. 1094–1095 mid-sentence). It is not part of the Muntiacus account text and carries no statements.
- **Home ranges stay in hectares as printed — no conversion.** The reevesi home ranges (about 20 ha for adult males, 12 ha for females; Chapman et al. 1993) stand under `HomeRange_male_ha` / `HomeRange_female_ha` in hectares, following the Sus / Bubalus practice for hectare-printed accounts, rather than converting into the `HomeRange_km2` form used where square kilometres are printed (Bos). For orientation only: 20 ha = 0.2 km², 12 ha = 0.12 km². The figures are for the **introduced population in England**, as the qualifiers state.
- **The joint birth sentence stands once under each named species.** "In M. muntjak and M. reevesi there is usually a single young weighing about 1 kg at birth (Hayssen, Van Tienhoven, and Van Tienhoven 1993)" names the two species individually, so the litter size and the birth weight each stand as a muntjak row and a reevesi row (four rows), with the joint wording flagged in the qualifier. This differs from the Sus pooled measurements, which were stated for an unnamed pooled set ("the other seven species") and stand at genus scope: here the account does state the figures of two individually named species, and no figure is extended to any other species.
- **Two densities for one study area.** Barrette's (1977) Sri Lanka densities — 2.5/sq km when the animals were concentrated during a drought, 1.5/sq km when evenly distributed — stand as two `PopulationDensity_n_per_km2` rows with the conditions in the qualifiers. The group size from the same study is one-sided as printed: "no group of more than 4 was seen" gives `value_high` alone.
- **Female maturity keeps the printed bound only.** "Females reach sexual maturity within their first year" (Sadleir 1987) stands as `SexualMaturityAge_yr` with `value_high` = 1 year and `value_low` NA.
- **Longevity printed with years and months stands as decimal years.** The reevesi specimen that "lived 19 years and 8 months in captivity" (Jones 1993) stands under `MaxLongevity_yr_mo` as 19.6667 years (the Bos precedent).
- **Provenance.** The genus measurement and antler sentences carry no citation. The muntjak density, group-size and gestation rows carry Barrette 1977; the reevesi home ranges carry Chapman et al. 1993, its gestation Chaplin and Dangerfield 1973, and its longevity Jones 1993; the joint birth rows carry Hayssen, Van Tienhoven, and Van Tienhoven 1993; the genus estrous cycle, estrus and female maturity carry Sadleir 1987; the atherodes antlers carry Groves and Grubb 1982, 1987.

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Miura's (1984a) group of 15 captive male reevesi, and the 4 highest-ranking individuals that partitioned the enclosure — an enclosure dominance study, not a group-size statement; snapshot only.
- The crinifrons overall range of 76,500 sq km (Lu and Sheng 1984) — a species range area, not a home range; snapshot only.
- Census figures: an estimated 10,000 crinifrons (Lu and Sheng 1984); about 140,000–150,000 muntjak and 650,000 reevesi in China (Clutton-Brock 1987) — census figures, not trait variables; snapshot only.
- Barking "for an hour or more" when a predator is sensed — a behaviour duration with no variable in the pattern; snapshot only.
- Breeding-season and birth-timing statements (mating in Thailand in December and January, births in June or July, Lekagul and McNeely 1977; captive reevesi births mostly from March to August, Chaplin and Dangerfield 1973; newborn crinifrons seen in April, Sheng and Lu 1980) — phenology notes, not extracted variables; snapshot only.
- Introduction history (wild reevesi established in England and Wales from 1901; muntjak introduced in England but died out by 1930) — historical statements; snapshot only.
- Qualitative statements with no figure: forest habitat from sea level to medium elevations; diurnal and nocturnal activity, reevesi mainly crepuscular (Yahner 1980a); diet of grasses, leaves and shoots, with fallen fruit a major item for muntjak in Sri Lanka (Barrette 1977); the barking function discussion (Yahner 1980b); coat and tusk descriptions; IUCN / USDI / CITES status designations.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed page. The check should in particular confirm the two descending ranges (antlers "125–52 mm", p. 1095; reevesi gestation "209–20 days", p. 1096), the hectare home-range figures (p. 1096), and the placement of the Elaphodus plate caption on p. 1095 between the fragments of the taxonomy paragraph.
