# Nowak_1999_Cynocephalus

Genus CYNOCEPHALUS account (Colugos, or Flying Lemurs), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 250–252 (volume 1). p. 251 is a photo plate with a caption only; there is no body text on it.

## Files

- `Nowak_1999_Cynocephalus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer splits the "rn" glyph pair and is not trusted for names or figures. One sentence spans the plate: "Each glide may" (end of p. 250) continues "cover 100 meters or more." (p. 252); each page keeps its own fragment verbatim. Two spellings are kept exactly as printed: "transfered" (one "r", p. 250) and "less that" for "than" (p. 252).
- `Nowak_1999_Cynocephalus_snapshot.csv` — the frozen snapshot (3 pages).
- `Nowak_1999_Cynocephalus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Cynocephalus.csv` — the built statements table (16 statements: 6 species-level, 0 subgenus-level, 10 genus-level).
- `reference_tables/Nowak_1999_Cynocephalus_definitions.csv`, `reference_tables/Nowak_1999_Cynocephalus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Cynocephalus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_cynocephalus.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for *Cynocephalus volans* (15 datapoints); *C. variegatus* has none in the tier-1 worklist. The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; the structural findings that shape what the item can say:

- The morphology (head-body 340–420 mm, tail 175–270 mm, weight usually 1.0–1.75 kg) and the mammae count (females have a single pair of mammae) are stated at **genus level** only, and are extracted at genus scope. There is **no species-level mass or length for either species** in the account.
- Gestation is given **two ways and kept as separate rows**: "about 60 days" as reported generally (genus scope, no authority cited in the clause) and "approximately 150 days" for *C. volans* (Wischusen 1990, perhaps involving delayed implantation). Neither is picked as the winner.
- Young length is printed "223–54 mm", an evident misprint; it is kept exactly as printed with NA numeric bounds, per the Tragulus precedent.
- The only species-level figures are for *C. volans*: total nightly movements 1,011–1,764 m, monthly home range 6.4–13.4 ha, gestation approximately 150 days, weaning at about 6 months, and full adult size at 3 years (all Wischusen 1990, the last two also Wischusen, Ingle, and Richmond 1992).
- Litter size (one, rarely two), birth weight (about 36 g, Hayssen, Van Tienhoven, and Van Tienhoven 1993) and the pet longevity (17 years 6 months) are stated at **genus level** (no species in the sentence) and are extracted at genus scope.
- The glide figures (each glide may cover 100 meters or more; one individual lost only 10.5–12 m of elevation during a measured glide of 136 m) are stated with no species in the sentence and are extracted at genus scope; the glide distance follows the Petaurus precedent for one-sided bounds (low 100, high NA).
- The account is a single genus account with no species sub-accounts; most life-history statements are *C. volans*-specific (Wischusen 1990).
- The genus authority is kept as printed: "Boddaert, 1768".

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic count ("two species") — not a cited variable.
- Taxonomic authority years (Boddaert 1768; Pallas 1783; Thomas 1908; Illiger 1811) and in-text citation years — dates, not cited variables.
- Dental formula (i 2/3, c 1/1, pm 2/2, m 3/3) × 2 = 34 — a tooth-count formula, not a cited variable (Petaurus precedent: dental formula in the snapshot, not extracted).
- Comb-teeth prongs ("each lower incisor ... may have as many as 20 prongs") — a morphological count, not a cited variable.
- Day roost height (about 25–50 meters above the ground, Lekagul and McNeely 1977) — roost height, not a cited variable.
- "About eight specimens" (stomach contents) — a sample count, not a cited variable.
- "Six independent animals ... in an area of less that 0.5 ha." — a count in an area, not a stated density; no density figure is derived from it.
- Population figures: *C. volans* "may originally have numbered 9,450,000 individuals, but the current estimate is 1,000,000" — population estimates, not extracted, following the Bubalus pattern.
- Seasons: females carrying young December–June; young noted in March, April, and May; "breeding may continue throughout the year" — seasons, not cited variables.
- Conservation status: *C. volans* classified as vulnerable by the IUCN — a status designation, not a cited variable.
- Distribution ranges for both species — ranges, not cited variables.
- Fossil mentions: a fossil from the late Eocene of southern Thailand (Beard 1993); the Plagiomenidae (middle Paleocene to early Eocene); the Paromomyidae — no fossil brain data and no figures; nothing extracted.
- The p. 251 photo plate caption ("Philippine gliding lemurs (Cynocephalus volans): A, Lemur with tail turned back ...") — a caption, not body text; no statements from it.
- Qualitative statements with no figure: the gliding membrane's development, comb-teeth function, totally arboreal and generally nocturnal habits, diet of young foliage, social life and allogrooming, the rasping alarm call, and the young's marsupial-like undeveloped state at birth.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
