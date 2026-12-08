# Nowak_1999_Dorcopsis

Genus DORCOPSIS account (New Guinean Forest Wallabies), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 106–107 (volume 1). The preceding Lagostrophus account ends on p. 106 and the following Dorcopsulus account begins on p. 107. The taxonomy paragraph is split by the page break: p. 106 ends mid-sentence at "accepted by Groves and" and p. 107 completes it with "Flannery (1989)." after the photograph, which stands at the top of p. 107 with its caption transcribed in the snapshot at its printed position.

## Files

- `Nowak_1999_Dorcopsis_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures.
- `Nowak_1999_Dorcopsis_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Dorcopsis.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own. Its in-memory `table_checks` frame cross-checks statements inside the account (species-list count, species coverage, longevity decimal, length-range order) and reports them via `message()`/`warning()`; the checks are never written to a file.
- `Nowak_1999_Dorcopsis.csv` — the built statements table (9 statements: 5 species-level, 0 subgenus-level, 4 genus-level).
- `reference_tables/Nowak_1999_Dorcopsis_definitions.csv`, `reference_tables/Nowak_1999_Dorcopsis_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Dorcopsis.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_dorcopsis.csv`).

## Why this item exists

The genus account states its morphology, mammae count and litter size at **genus level**, and its species-level figures for all four of its species. The structural findings that shape what the item can say:

- The morphology (head and body length 340–970 mm, tail length 270–550 mm), the mammae count (females have four mammae) and the litter size (females usually give birth to one young at a time; Collins 1973) are stated at **genus level** only, and are extracted at genus scope. The mammae are printed as a count, so `TeatNumber` here carries the unit "teats" (the Sundasciurus account prints pairs of mammae). Every extracted statement stands on p. 107.
- The only species-level mensural figures are the weights: Flannery (1990b) listed 3.6–11.6 kg for *D. luctuosa*, 5.0 kg for *D. muelleri* and 5.0–6.0 kg for *D. hageni*. The *D. atrata* weight (adults weigh about 3.9–7.5 kg) stands in the **next sentence, which carries no citation of its own**, so its `nowak_source` is empty; it is not silently credited to Flannery (1990b). Weights are printed in kilograms and stored under `AdultBodyMass_kg` (the Bubalus precedent), not converted.
- The *D. muelleri* captive longevity (7 years and 7 months; Jones 1982) is stored under `MaxLongevity_yr_mo` as decimal years (7 + 7/12), as in Dactylopsila / Bubalus / Callosciurus.
- The habitat elevations (genus: lowland rainforests up to 400 meters; *D. atrata*: oak forest at 1,000–1,800 meters, Flannery 1995) stay in the snapshot only: habitat positions, not mensural or life-history variables (per the Sundasciurus reader's judgement on the *S. hippurus* arboreal height). The *D. atrata* range area ("less than 100 sq km of habitat"; Flannery 1995) likewise stays in the snapshot: it is the species' total range, not a home range.
- The dated pouch narratives are **not extracted and no number is derived from them**: the captive male *D. luctuosa* that first emerged from the pouch on 22 May 1983 and reached sexual maturity by June 1985 (Flannery 1990b) is a single-specimen narrative, and no numeric maturity age is fabricated from its dates; the captive *D. muelleri* birth and pouch dates (born 16 October, first left the pouch 13 April, permanently left 17 May) are calendar dates with no year and no stated durations.
- "A tendency to form social groups" (*D. luctuosa* in captivity; Bourke 1989) is not extracted: "social groups" is not a number (the Dactylopsila precedent for "small female groups").
- There is **no gestation or birth-weight value anywhere in the account**.
- The printed species list gives **no author/year for any species**, only distributions; the species key records that. All four printed names remain accepted species names in the ASM Mammal Diversity Database. The name *D. veterum* sometimes has been used in place of *D. muelleri*; the account follows George and Schürer (1978) and Groves and Flannery (1989) in using *muelleri*, and the key records *veterum* as the discussed synonym. The epithet is also spelled *mülleri* in some sources; the account prints *muelleri*.
- The genus authority is kept as printed: "Schlegel and Müller, 1842".

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic count ("Four species now are recognized") — not a cited variable (used only by the reader's table checks).
- Distribution ranges for all four species — ranges, not cited variables.
- Elevations: genus lowland rainforest up to 400 meters; *D. atrata* oak forest at 1,000–1,800 meters (Flannery 1995) — habitat positions, not cited variables (per the Sundasciurus precedent for habitat/height prose).
- *D. atrata* range area: "less than 100 sq km of habitat" (Flannery 1995) — the species' total range area, not a home range or mensural variable.
- *D. luctuosa* pouch narrative: first emerged from the pouch on 22 May 1983, sexually mature by June 1985 (Flannery 1990b) — a dated single-specimen narrative; no maturity age is derived from the dates.
- *D. muelleri* captive dates: born 16 October, first left the pouch 13 April, permanently left 17 May (Flannery 1990b) — calendar dates with no year and no stated durations.
- *D. hageni* pouch young found in January and April (Flannery 1990b) — months, not cited variables.
- Breeding throughout the year (*D. muelleri* and *D. atrata*; Flannery 1995) — a season statement with no figure.
- *D. muelleri* on Halmahera "until at least 1,870 years B.P." (Flannery, Bellwood, et al. 1995) — a fossil occurrence date, not a cited variable.
- Tail naked fraction ("a fifth or less of the terminal half") — a proportion stated in prose, not a cited variable.
- Social groups (*D. luctuosa* in captivity; Bourke 1989) — "social groups" is not a number.
- Conservation status: the IUCN now classifies *D. atrata* as endangered — a status designation, not a cited variable.
- The p. 107 photo caption (New Guinean forest wallaby, *Dorcopsis* sp., photo from Zoological Society of London) — a caption, not body text; no statements from it.
- Qualitative statements with no figure: pelage colours per species, the large broad naked nose, small rounded ears, reversed nape hairs, hopping adaptation, the mainly nocturnal / crepuscular activity pattern (Bourke 1989), diet of roots, leaves, grasses and fruit, the male biting the female's neck during mating (Ganslosser in Grzimek 1990), and the taxonomic discussion (Dorcopsulus as subgenus or synonym; Groves in Wilson and Reeder 1993 on the *D. muelleri* range).

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
