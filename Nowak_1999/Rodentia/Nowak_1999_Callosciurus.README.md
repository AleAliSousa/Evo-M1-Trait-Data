# Nowak_1999_Callosciurus

Genus CALLOSCIURUS account (Beautiful Squirrels, or Tricolored Squirrels), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1284–1285 (volume 2). p. 1285 carries a photo plate at the top; its caption is transcribed in the snapshot and no statements are extracted from it.

## Files

- `Nowak_1999_Callosciurus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer splits the "rn" glyph pair and is not trusted for names or figures. One word is split across the page turn ("Squir-" / "rel") and is rejoined at the page where the word begins, per the Bubalus precedent.
- `Nowak_1999_Callosciurus_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Callosciurus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Callosciurus.csv` — the built statements table (17 statements: 6 species-level, 0 subgenus-level, 11 genus-level).
- `reference_tables/Nowak_1999_Callosciurus_definitions.csv`, `reference_tables/Nowak_1999_Callosciurus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Callosciurus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_callosciurus.csv` in this folder).

## Why this item exists

The genus account states its morphology, mammae count, home range, and litter figures at **genus level** only, and the structural findings that shape what the item can say:

- The morphology (head-body usually 127–280 mm, tail usually 76–254 mm, weight about 150–500 grams) and the mammae count (females have four or six mammae) are stated at **genus level** only, and are extracted at genus scope. There is **no species-level mass or length for any species** in the account. Weight is printed in grams and stored under `AdultBodyMass_g`, not converted to kg.
- The Taiwan home-range figures (Tamura, Hayashi, and Miyashita 1988: males 2.62 ha, females 0.69 ha in winter and spring; males 1.25 ha, females 0.48 ha in autumn and winter) and the Taiwan litter figures (as many as three litters annually, each with one or two young) name **no species** in the sentence and are extracted at genus scope with the Taiwan context in the qualifier. The Taiwan species in the account's list is *C. erythraeus*, but the account does not attribute the study to it, so no species attribution is made. Note the printed seasons overlap: winter appears in both periods ("winter and spring" and "autumn and winter") — kept as printed.
- The Malay Peninsula litter size (one to five, averaging just over two; Medway 1978) is stated for "several species" and is a second, separate `LitterSize` row at genus scope, not a second bound on the Taiwan row.
- The Davis (1962) Borneo embryo counts (*C. prevostii* two or three, *C. notatus* three each, *C. adamsi* two) are stored under `EmbryoCount`, not `LitterSize`: they are counts of embryos in pregnant females, not recorded litter sizes.
- The only other species-level figures are for *C. prevostii*: a gestation period of 46–48 days and a birth weight of about 16 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993); and for *C. erythraeus*: a captive longevity of 17 years (Jones, pers. comm., 1995).
- *Glyphotes canalvus* is included in *C. orestes* by the account, and *C. albescens* is treated as a subspecies of *C. notatus*; neither gets a species row. *Rubrisciurus* is discussed as sometimes a subgenus of *Callosciurus* — it is **not** a *Callosciurus* species row, and no species rows are created for it.
- The heading spelling *finlaysonii* wins over the photo caption's "finlaysoni" (single final i); the caption is kept verbatim in the snapshot.
- No clipped or high-to-low printed range occurs in this account; no NA-bounds misprint row is needed.
- The genus authority is kept as printed: "Gray, 1867".

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic count ("15 species") — not a cited variable.
- Distribution ranges for all 15 species — ranges, not cited variables.
- Seasons: breeding throughout the year, peaking in March–August; pregnant females taken in all months but most frequently from April to June — seasons, not cited variables.
- Social counts: as many as 17 males gathered near an estrous female; as many as 200 animals enclosed in a cage — group/captive counts, not cited variables (per the Bubalus precedent for social-group sizes).
- Specimen count: *Glyphotes canalvus* known only by four specimens taken on Mont Dulit in Sarawak (Tranier 1985) — a specimen count for a discussed taxon, not a cited variable.
- Conservation status: the IUCN now classifies *C. pygerythrus* and *C. quinquestriatus* as vulnerable; Duckworth et al. (1994) warning on *C. inornatus* and *C. finlaysonii* in Laos; Wang, Zheng, and Kobayashi (1989) concern on *C. pygerythrus* and *C. quinquestriatus* — status designations, not cited variables.
- Introductions: *C. erythraeus* introduced from Taiwan to several small Japanese islands and to southern France (Corbet and Hill 1992); *C. prevostii* on Sulawesi probably through human introduction — distribution notes, not cited variables.
- The p. 1285 photo plate caption ("A. Prevost's squirrel ... B. Finlayson's squirrel (C. finlaysoni). C. Malayan squirrel ... Photos by Ernest P. Walker.") — a caption, not body text; no statements from it.
- Qualitative statements with no figure: colour patterns (including *C. finlaysonii* completely black or completely white; *C. erythraeus* usually olivaceous above and rich red brown or white below), fur and tail description, indistinguishability from *Sciurus* and *Ratufa* except for colour and size, diurnal and mainly arboreal habits, nests of leaves and twigs, diet (fruits, nuts, seeds, buds, flowers, other vegetable matter, insects, birds' eggs), territoriality not evident, dominance hierarchies at an artificial feeding stand, solitary or small family groups (Medway 1978), vocalizations, the Sakais' name "tupai taratak" for *C. caniceps*, and *C. erythraeus* sold on Taiwan as good-luck animals.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
