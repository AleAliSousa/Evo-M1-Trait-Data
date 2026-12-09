# Nowak_1999_Bos

Genus BOS account (Oxen), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1153–1161 (volume 2). The account begins at the head of p. 1153 and covers five species in four subgenera, each with its own section — the account itself states: "Additional information is provided separately for each species." Photographs or plates stand on pp. 1154, 1155, 1156, 1158, 1159, 1160 and 1161; their captions are transcribed in the snapshot and no statements are extracted from them.

## Files

- `Nowak_1999_Bos_snapshot.R` — hand transcription of the account text (HOWTO method 5), held as **one block per species section** (heading and species list first, then taurus, javanicus, gaurus, sauveli, grunniens), each row stamped with the locator "Nowak 1999, Bos account, pp. 1153-1161". Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures. The filed transcription is `transcriptions/Bos_pp1153-1161.md`.
- `Nowak_1999_Bos_snapshot.csv` — the frozen snapshot (6 section blocks).
- `Nowak_1999_Bos.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Bos.csv` — the built statements table (56 statements, all species-level).
- `reference_tables/Nowak_1999_Bos_definitions.csv`, `reference_tables/Nowak_1999_Bos_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Bos.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_bos.csv`).

## Why this item exists

The account lists **five species in four subgenera** and states its measurements species by species:

- The printed list gives **no author/year per species**; only the genus (*Bos* Linnaeus, 1758) and the four subgenera (*Bos* Linnaeus, 1758; *Novibos* Coolidge, 1940; *Bibos* Hodgson, 1837; *Poephagus* Gray, 1843) carry author/year. The account records the naming disputes (each subgenus sometimes a full genus; *B. primigenius* / *B. mutus* used by some authorities for the wild forms of taurus / grunniens; the zebu as *B. indicus* and the gayal as *B. frontalis*); the printed names stand in the data and the alternatives are noted in the proposed species key only.
- Because every figure is stated for a species, there are **no genus- or subgenus-scope rows**; the genus-level characterisation (Lekagul and McNeely 1977) is qualitative.

## Notes (judgement calls)

- **Two gestation misprints are kept as printed, with no numeric bounds.** Domestic cattle: "a gestation of 277–90 days" (p. 1157); gaur: "the gestation period is 270–80 days" (p. 1159). Both are descending ranges, evidently misprints (presumably for 277–290 and 270–280), and following the Tragulus "140–77 days" precedent the rows carry the printed wording in `value_as_printed` with `value_low` / `value_high` **NA** — no corrected figure is substituted.
- **Domestic forms are statements of their species.** The domestic-cattle figures (shoulder height 900–1,100 mm, weight 450–1,000 kg, the 277–90-day gestation, litter, maturity, life span) are *Bos taurus* rows marked "domestic" in the qualifier, distinct from the wild-aurochs rows of the same species (marked "wild aurochs") — the Bubalus wild/domestic *B. bubalis* precedent. The **gayal gestation** (293–303 days, Scheurmann 1975) is a *Bos gaurus* row whose qualifier states that the gayal (or mithan) is the domestic form of the gaur, as the account presents it.
- **One-sided figures keep the printed bound only.** "Up to" gives `value_high` alone (aurochs head-body 3,100 mm; yak head-body 3,250 mm; aurochs horns 800 mm; kouprey movement 15 km/day; nursing "up to 9 months" and "for as long as 9 months"); "more than" gives `value_low` alone (yak shoulder height 2,000 mm; cattle life span 20 years; kouprey group size 20). "About" point figures carry the value on both bounds with the hedge in the qualifier.
- **Male-only figures are marked.** The wild-aurochs shoulder height and weight are printed "in males" (Grzimek 1975) and the wild-yak measurements are headed "In the wild males …" (Grzimek 1975); the qualifiers say so.
- **Units are kept as printed.** Weights stand in kilograms; the estrous cycles are printed in **weeks** and are kept in weeks under `EstrousCycle_wk`, the as-printed sibling of the Bubalus `EstrousCycle_d` (printed in days there) — no conversion to days. The gaur interbirth interval is printed in months (`InterbirthInterval_mo`); the yak's "a calf every other year" is `InterbirthInterval_yr` = 2 with the wording preserved in the qualifier. Longevities printed with years and months stand under `MaxLongevity_yr_mo` as decimal years (banteng 26 years 7 months, Jones 1993; gaur 26 years 2 months, Jones 1982); the plain-year longevities stand under `MaxLongevity_yr` (the Manis precedent): cattle life span more than 20 years (lower bound only) and yak maximum 25 years.
- **Provenance.** The kouprey account states its own default source ("Except as noted, the information for the account of this species was taken from Lekagul and McNeely (1977)"), so every sauveli row carries it. The gaur group size (2–40, usually 8–11) stands in the Schaller (1967) study passage and carries that source. The aurochs description is headed "According to Grzimek (1975)" and its rows carry Grzimek 1975, including the horn length and gestation in the paragraph's continuation; the yak morphology sentence closes with "(Grzimek 1975)".
- **Horn lengths are extracted; the banteng horn spread is not.** Aurochs horns "as long as 800 mm" and gaur horn length 600–1,150 mm stand under `HornLen_mm` (the Bubalus precedent). The banteng bulls' horn spread of 600–750 mm stays in the snapshot only: the pattern's spread variable is a maximum-only form (Bubalus `HornSpread_max_mm`) and the banteng figure is a range.
- **Conry's range area is not extracted.** The radio-tracked gaur male's two disjunct ranges totalled 70.2 sq km (Conry 1989); the home-range row is Schaller's (1967) herd figure, around 78 sq km.

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Banteng bull horn spread 600–750 mm (Grzimek 1975; Lekagul and McNeely 1977; Popenoe 1983) — a range, and the pattern's spread variable is maximum-only; snapshot only.
- Conry (1989) gaur range area, 70.2 sq km in two disjunct ranges — a single tracked male's range area; the extracted home range is the Schaller herd figure; snapshot only.
- Gaur mating call carrying about 1.6 km; gaur elevations up to 1,800 m; yak elevations up to 6,100 m — habitat/acoustic figures, not extracted variables; snapshot only.
- Domestic cattle grazing about 8 hours a day and consuming about 70 kg of grass; females remaining fertile for about 12 years — feeding behaviour and a fertility duration with no variable in the pattern; snapshot only.
- Kouprey mother and calf staying away from the herd for about a month — an association duration; snapshot only.
- Population and breed figures: about 1.3 billion domestic cattle (FAO 1995); 1,085 recognized breeds, 224 extinct in 100 years (Hall and Ruane 1993); 62,000 registered longhorns; feral cattle 58,000–129,000 in Australia (Lever 1985); an estimated 1.5 million domestic banteng; about 1,000 feral Bali cattle on the Cobourg Peninsula; 575,000 domestic cattle on Madura; kouprey estimates of 1,000 (1940), 500 (1951) and 100 (1969) (IUCN 1976); about 12.7 million domestic yak (Pal 1993); about 1,200 yak in Wild Yak Valley and 1,500 in western Qinghai (Harris 1993); the gaur total of approximately 1,000 (Hutchins et al. 1991); the Chillingham herd history (fenced since about A.D. 1220; the "king" bull reigning two or three years) — census and historical figures, not trait variables; snapshot only.
- Domestication dates (aurochs about 8,000 years ago; yak Neolithic 4,000–7,000 years ago or first millennium B.C.; Bali cattle imported to the Cobourg Peninsula in 1849) and the aurochs extinction date (1627) — historical dates; snapshot only.
- Qualitative statements with no figure: males about one-fourth larger and heavier than females (taurus and gaurus); yak females weighing one-third as much as males; coat, horn-shape and dewlap descriptions; the banteng's reduced drinking; activity patterns; mating seasons and birth months; IUCN/USDI/CITES status designations.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed page. The check should in particular confirm the two descending gestation ranges (277–90 days, p. 1157; 270–80 days, p. 1159) and the placement of the p. 1155 photograph caption at the head of the taurus block.
