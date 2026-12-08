# Nowak_1999_Sundasciurus

Genus SUNDASCIURUS account (Sunda Tree Squirrels), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1286–1287 (volume 2). The account begins mid-page p. 1286, after the Rubrisciurus account, and ends in the upper part of p. 1287, before the Genus TAMIOPS heading. p. 1286 carries a photo plate headed "SUNDASCIURUS"; its caption is transcribed in the snapshot and no statements are extracted from it.

## Files

- `Nowak_1999_Sundasciurus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer splits the "rn" glyph pair and is not trusted for names or figures.
- `Nowak_1999_Sundasciurus_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Sundasciurus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Sundasciurus.csv` — the built statements table (10 statements: 7 species-level, 0 subgenus-level, 3 genus-level).
- `reference_tables/Nowak_1999_Sundasciurus_definitions.csv`, `reference_tables/Nowak_1999_Sundasciurus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Sundasciurus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_sundasciurus.csv`).

## Why this item exists

The genus account states its morphology and mammae count at **genus level**, and its species-level figures for only three of its 15 species. The structural findings that shape what the item can say:

- The morphology (head and body length about 130–290 mm, tail length about 70–290 mm) and the mammae count (females have two or three pairs of mammae) are stated at **genus level** only, and are extracted at genus scope. The mammae are printed as **pairs**, so `TeatNumber` here carries the unit "pairs of mammae" (the Callosciurus account prints the count itself, "four or six mammae"). There is **no species-level length for any species** in the account.
- The only species-level mensural figures are the three weights Nowak lists from Medway (1978): *S. hippurus* 298–420 grams, *S. lowii* 65–69 grams, *S. tenuis* 55–95 grams. Weights are printed in grams and stored under `AdultBodyMass_g`, not converted to kg.
- Group sizes (Medway 1978) are extracted as species-level `SocialGroupSize` rows, following the Macropus precedent: *S. hippurus* usually occurs alone or in pairs (1–2 individuals); *S. tenuis* usually associates in groups of two to five individuals (2–5).
- Litter sizes are species-level: *S. lowii* two to three and *S. tenuis* two to four (Davis 1962; Medway 1978). The sentence's "this species" is *S. lowii*, named at its start.
- The account lists 15 species in two subgenera (Aletesciurus and Sundasciurus), but makes **no statement at subgenus level**, so there are no subgenus-scope rows. Corbet and Hill (1992) treated six of the 15 (*mindanensis*, *samarensis*, *davensis* as subspecies of *philippinensis*; *juvencus* of *steerii*; *hoogstraali* of *moellendorffi*; *fraterculus* of *lowii*), but Hoffmann et al. (in Wilson and Reeder 1993) listed all as separate species, and all 15 printed names remain accepted species names; the species key carries all 15 as printed.
- There is **no gestation, birth-weight or longevity value anywhere in the account**.
- **Page break:** the transcription does not mark where p. 1286 ends and p. 1287 begins. The snapshot places the break at the paragraph boundary before the final paragraph, consistent with the account ending in the upper part of p. 1287: morphology, weights and mammae stand on p. 1286; group sizes and litter sizes stand on p. 1287. The human visual check should confirm the break against the printed pages.
- The arboreal height for *S. hippurus* (seen mostly about 3–12 meters up in the forest; Davis 1962) stays in the snapshot only: a habitat position, not a mensural or life-history variable.
- No clipped or high-to-low printed range occurs in this account; no NA-bounds misprint row is needed.
- The genus authority is kept as printed: "Moore, 1958".

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic counts ("2 subgenera and 15 species") — not a cited variable.
- Distribution ranges for all 15 species — ranges, not cited variables.
- Arboreal height: *S. hippurus* seen mostly about 3–12 meters up in the forest (Davis 1962) — a habitat position, not a cited variable (per the Callosciurus precedent for habitat/height prose).
- Months: pregnant or lactating female *S. lowii* taken in Borneo in June and August; *S. samarensis* specimens collected in April in reproductive condition (Rickart et al. 1993) — seasons/collection months, not cited variables.
- Conservation status: the IUCN now classifies *S. samarensis*, *S. rabori* and *S. jentinki* as vulnerable and *S. juvencus* as endangered; *S. steerii*, *S. moellendorffi* and *S. brookei* are designated as near threatened — status designations, not cited variables.
- The p. 1286 photo plate caption (Sunda tree squirrel, *Sundasciurus mindanensis*, photo from the Dresden museum volume; inset skull of *S. lowii*) — a caption, not body text; no statements from it.
- Qualitative statements with no figure: pelage colours and banding, fur short, soft and dense, the genus separated from *Callosciurus* on characters of the bullae, forest/brushland/cultivated-area habitat, *S. tenuis* arboreal in the middle to upper levels of trees (Medway 1978), *S. lowii* living mainly on the ground (Davis 1962), diet of fruits and other vegetation plus arthropods, and *S. samarensis* damaging corn and sweet potatoes and being hunted as a pest.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages. The page break between pp. 1286 and 1287 in particular is placed by paragraph boundary, not read off the pages (see above).
