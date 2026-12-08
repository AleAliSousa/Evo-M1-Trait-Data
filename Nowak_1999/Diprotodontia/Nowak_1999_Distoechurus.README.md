# Nowak_1999_Distoechurus

Genus DISTOECHURUS account (Feather-tailed Possum), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 144–145 (volume 1). The account begins near the bottom of p. 144, after the Tarsipes account, and ends in the left-hand column of p. 145, before the Genus ACROBATES heading. A photograph stands at the top of p. 145; its caption is transcribed in the snapshot and no statements are extracted from it.

## Files

- `Nowak_1999_Distoechurus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures (in this very account it dropped "Woolley" from a citation).
- `Nowak_1999_Distoechurus_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Distoechurus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Distoechurus.csv` — the built statements table (7 statements: 7 species-level, 0 subgenus-level, 0 genus-level).
- `reference_tables/Nowak_1999_Distoechurus_definitions.csv`, `reference_tables/Nowak_1999_Distoechurus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Distoechurus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_distoechurus.csv`).

## Why this item exists

The genus is **monotypic as printed**, and that shapes everything about the item:

- The account prints **no species list and no species author/year**. It states only: "The single species, *D. pennatus*, is found in suitable habitat throughout New Guinea (Ziegler 1977)." Every statement in the account is therefore a statement about *D. pennatus*, and all 7 rows are filed at **species scope** with `species_as_printed` "Distoechurus pennatus", so they join the species-level data. (In the multi-species accounts a figure stated for the genus as a whole is filed at genus scope; here genus and single species are coextensive, and the account introduces the measurements immediately after naming the species.) The genus authority is kept as printed: "Peters, 1874". The printed name remains the accepted name for the species (ASM Mammal Diversity Database).
- **Printed anomaly — the two length ranges are defective as printed.** Head and body length is printed "103–32 mm" and tail length "126–55 mm": in the page image no leading "1" is visible in either upper bound, leaving a blank space after the en dash, so as printed each range runs high-to-low and is impossible. The figures presumably should read 103–132 mm and 126–155 mm. Following the Tragulus precedent (gestation "140–77 days"), both are kept **exactly as printed** with `value_low` and `value_high` **NA** — verbatim value text only, no numeric bounds — and the anomaly is flagged in the reader, the definitions and the registry N.B. The human visual check should confirm whether the printed book itself drops the digits or the scan does.
- The weight in the same sentence (38–62 grams; Flannery 1990b) is a genuine ordered range and is extracted with bounds, under `AdultBodyMass_g` (printed in grams, not converted to kg).
- **Teats (p. 145) stand as two rows.** The account's primary statement is "Females have one medially placed teat in a well-developed pouch" — extracted as `TeatNumber` "one" (1–1, unit "teats"). The next sentence, "Two lateral teats have also been reported", is an unattributed alternative report, not an addition to the medial teat; it is carried as a second, separately qualified `TeatNumber` row ("two lateral", 2–2, qualifier "also reported") so the information is not lost, following the programme's practice of keeping conflicting printed statements as separate rows (cf. the Cynocephalus gestation conflict). The two rows must not be summed or pooled.
- "Most individuals seem to nest alone" is extracted as a `SocialGroupSize` row ("alone", 1–1), following the Sundasciurus ("usually occurs alone or in pairs") and Dactylopsila ("males … have always been found alone") precedents; the qualifier keeps the printed hedge and the nesting context.
- Captive longevity: "Individuals have been kept in captivity for as long as 20 months (Collins 1973; Flannery 1990b; Woolley 1982a; Ziegler 1977)" is stored under `MaxLongevity_yr_mo` as decimal years (20/12), following the Isoodon precedent ("up to 28 months" stored the same way); `value_as_printed` keeps the printed "20 months".
- There is **no gestation, birth-weight or litter-size value anywhere in the account**.

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Elevational range: sea level to 1,900 meters — a habitat range, not a mensural or life-history variable (per the Sundasciurus / Callosciurus judgement on habitat prose); it stays in the snapshot only.
- The adult male and adult female with a single pouch young collected together in a leafy nest in January — a single collection event, not a usual group size; the single pouch young is an observation, not a litter-size statement.
- Months: females lactating or with pouch young collected from June to October — a season, not a cited variable.
- The p. 145 photo caption (feather-tailed possum, *Distoechurus pennatus*, photo by P. A. Woolley and D. Walsh) — a caption, not body text; no statements from it.
- Qualitative statements with no figure: pelage colours and facial banding, furred basal tail and fringed naked remainder, soft thick woolly pelage, no gliding membranes, sharp curved claws, unexpanded digit pads, large eyes, small naked ears, prehensile tail tip, pouch opening anteriorly, young-regrowth/disturbed-forest and garden habitat, nesting in tree hollows or leafy vegetation, nocturnal arboreal activity, and a diet of blossoms, fruit, insects and other invertebrates.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages. In particular, the check should confirm whether the printed book itself drops the leading "1" in the two length ranges ("103–32 mm", "126–55 mm") or whether the scan does.
