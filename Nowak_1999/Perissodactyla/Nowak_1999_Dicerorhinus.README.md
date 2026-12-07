# Nowak_1999_Dicerorhinus

Genus DICERORHINUS account (Sumatran Rhinoceros, or Hairy Rhinoceros), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1030–1032 (volume 2). The account begins at the foot of the right column of p. 1030 and ends in the left column of p. 1032, before the Genus RHINOCEROS heading. p. 1031 has a photograph across the top; its caption is transcribed in the snapshot for completeness and no statements are extracted from it.

## Files

- `Nowak_1999_Dicerorhinus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer splits the "rn" glyph pair and is not trusted for names or figures. Two sentences span page breaks: "The pelage is fairly long and dense in calves, is still copious and" (end of p. 1030) continues "is reddish brown in young adults..." (p. 1031), and "the interbirth interval seems" (end of p. 1031) continues "to be at least 3–4 years (Van Strien 1986)." (p. 1032); each page keeps its own fragment verbatim.
- `Nowak_1999_Dicerorhinus_snapshot.csv` — the frozen snapshot (3 pages).
- `Nowak_1999_Dicerorhinus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Dicerorhinus.csv` — the built statements table (21 statements: 21 species-level, 0 subgenus-level, 0 genus-level).
- `reference_tables/Nowak_1999_Dicerorhinus_definitions.csv`, `reference_tables/Nowak_1999_Dicerorhinus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Dicerorhinus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_dicerorhinus.csv` in this folder).

## Why this item exists

The account is for a **single species**, *D. sumatrensis*, and every statement in it is species-level. The structural findings that shape what the item can say:

- Head-body length (236–318 cm) and shoulder height are printed in **centimetres**, and the unit is kept as printed (cm) — unlike the mm convention elsewhere — so the variables are `HeadBodyLen_cm` and `ShoulderHeight_cm`.
- Shoulder height is printed "112–45 cm", an evident misprint (a range running high-to-low); it is kept exactly as printed with NA numeric bounds, per the Tragulus ("140–77 days") and Bubalus ("146–99 mm") precedents. No bound is invented (the presumed 112–145 cm is not used).
- Gestation is a different case from the misprint: "A gestation period of 8 months has been reported but seems unlikely considering the 15–18 months recorded for other rhinos." The printed figure (8 months) is numerically readable, so the bounds are 8/8 — but the qualifier carries Nowak's own doubt verbatim ("reported but seems unlikely; 15–18 months recorded for other rhinos"), so the row is never a clean numeric value. The 15–18 months figure is about **other rhinos**, not this species: it is not used as a bound and is not a *Dicerorhinus* value.
- Weight is three separate statements, not one range: two estimated weights (800 kg and 2,000 kg, account base) and Van Strien (1986) "up to about 1,000 kg" as its own row.
- The nasal horn has three figures: the record well-authenticated specimen (381 mm) and two horns probably referable to this species (690 mm and 800 mm); each is its own row with its qualifier.
- Home ranges are Van Strien (1986) study figures from Gunung Leuser National Park: adult males averaged 30 sq km; adult females not involved in breeding about 10 sq km or less; females accompanied by a calf about 10–15 sq km. The "2–3 years in their natal range" figure sits in the same Van Strien study paragraph and is attributed to Van Strien (1986).
- The calf separates from its mother at 16–17 months (stored under `AgeAtMotherSeparation_mo`); the account states **no weaning age**. First breeding "at least 7–8 years" is stored under `AgeAtFirstBreeding_yr`, not as a maturity age.
- Captive longevity is 32 years 8 months (Jones 1982), stored as decimal years (32.6667).
- `nowak_source`: where Nowak cites an authority in the sentence, that authority is given. The opening paragraph states that, except as noted, the remainder of the account was taken from Groves and Kurt (1972); figures with no in-sentence citation therefore carry "Groves and Kurt 1972" as the account base source.
- The subspecies *D. s. lasiotus*, *D. s. harrisoni* and *D. s. sumatrensis* appear only in population counts, which are not extracted; no subspecies rows are created for them.
- The genus authority is kept as printed: "Gloger, 1841".

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic count ("single species") — not a cited variable.
- Distribution ranges (Assam and southeastern Bangladesh to the Malay Peninsula, possibly Viet Nam, Sumatra and Borneo) — ranges, not cited variables.
- Horn count (two horns) and qualitative morphology: skin dark gray-brown, facial skin wrinkled around the eye, body folds, pelage changes with age — qualitative, not cited variables.
- Behavioural measures: wallow clearing of 10–35 meters; feeding sites changed every 10–15 days; average daily consumption more than 50 kg (Van Strien 1986); salt-lick visit intervals of 23 days (females with calves), 44 days (other adult females), 59 days (subadults) and 55 days (adult males) — behavioural intervals/rates, not cited variables.
- Population density 13–14 / sq km in the study area — a population figure, not a cited variable (Bubalus precedent).
- Seasons: most births October to May; seasonal movements (returning to high ground by March) — seasons, not cited variables.
- Gestation of 15–18 months recorded for other rhinos — about other rhinos, not a *Dicerorhinus* value; carried only inside the gestation row's qualifier.
- Conservation status: critically endangered (IUCN), endangered (USDI), CITES appendix 1; *D. s. lasiotus* designated extinct by the IUCN — status designations, not cited variables.
- Population figures: 536–962 in the wild and 16 in captivity (Khan 1989); fewer than 400 in the wild and 21 in captivity (Khan et al. 1996); 6–7 *D. s. lasiotus* possibly in Burma; about 60 *D. s. harrisoni*; about 85–126 in peninsular Malaysia, perhaps 10 in Thailand, 233–341 on Sumatra — population estimates and counts, not cited variables.
- The p. 1031 photo caption ("Sumatran rhinoceros (*Dicerorhinus sumatrensis*), photo by Erna Mohr") and the facing plate p. 1029 (top photo Sumatran rhinoceros, bottom Indian rhinoceros, photos by Lothar Schlawe) — captions, not body text; no statements from them.
- Qualitative statements with no figure: "smallest living rhinoceros", "relatively short-bodied", habitat (hilly country near water, tropical rainforest and mountain moss forest), swimming, wallowing, territoriality, diet (fruit, leaves, twigs, bark; wild mangoes, figs, bamboo).

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
