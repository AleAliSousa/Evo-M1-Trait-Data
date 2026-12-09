# Nowak_1999_Urogale

Genus UROGALE account (Philippine Tree Shrew), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed p. 248 (volume 1). The whole account stands on the one page: it begins in the left-hand column, after the Dendrogale account, and ends in the right-hand column, before the Genus PTILOCERCUS heading. A photograph of the genus stands on the page and interrupts the morphology paragraph mid-sentence in print; its caption is transcribed in the snapshot and no statements are extracted from it.

## Files

- `Nowak_1999_Urogale_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures.
- `Nowak_1999_Urogale_snapshot.csv` — the frozen snapshot (1 page).
- `Nowak_1999_Urogale.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Urogale.csv` — the built statements table (6 statements: 6 species-level, 0 subgenus-level, 0 genus-level).
- `reference_tables/Nowak_1999_Urogale_definitions.csv`, `reference_tables/Nowak_1999_Urogale_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Urogale.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_urogale.csv`).

## Why this item exists

The genus is **monotypic as printed**, and that shapes everything about the item:

- The account prints **no species list and no species author/year**. It states only: "The single species, *U. everetti*, is widely distributed on Mindanao and also has been recently collected on Dinagat and Siargao islands in the Philippines (Heaney and Rabor 1982)." Every statement in the account is therefore a statement about *U. everetti*, and all 6 rows are filed at **species scope** with `species_as_printed` "Urogale everetti", so they join the species-level data (the Distoechurus precedent). The genus authority is kept as printed: "Mearns, 1905". The species authority (Thomas, 1892) is not printed in the account. The genus *Urogale* has since been subsumed into *Tupaia* following Roberts et al. (2011), and the ASM Mammal Diversity Database lists the species as *Tupaia everetti*; the printed name stands in the data and the reassignment is recorded only in the proposed species key.
- **Printed anomaly — the tail range is defective as printed.** Tail length is printed "115–75 mm": as printed the bounds run high-to-low, and the upper bound is presumably truncated (presumably 115–175 mm). Following the Tragulus precedent (gestation "140–77 days") and the Distoechurus lengths, it is kept **exactly as printed** with `value_low` and `value_high` **NA** — verbatim value text only, no numeric bounds — and the anomaly is flagged in the reader, the definitions and the registry N.B.
- The head and body length in the same sentence (170–220 mm) is a genuine ordered range and is extracted with bounds. Neither the measurements sentence nor the reproduction sentence carries an in-text citation.
- "A full-grown male weighs about 350 grams" is a general statement about full-grown males, not a single weighed individual, so it is stored under `AdultBodyMass_g` (printed in grams, not converted to kg) with the sex restriction in the qualifier ("about; full-grown male") — not in the variable name, which the Dactylopsila reader reserves for single weighed individuals of each sex.
- Gestation is printed with its hedge: "The gestation period is probably 54–56 days" (`GestationLen_d`, qualifier "probably"). The litter size stands in the same sentence: "the number of young is one or two" (`LitterSize`, 1–2).
- Captive longevity: "A captive specimen lived 11 years and 6 months (Jones 1982)" is stored under `MaxLongevity_yr_mo` as decimal years (11 + 6/12), following the Dendrolagus / Distoechurus precedent; `value_as_printed` keeps the printed "11 years and 6 months".

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Eyes-open age: one young male "opened its eyes 19 days after it was born" — stays in the snapshot only: no eyes-open variable exists anywhere in the Nowak pattern, and the figure is a single individual's developmental observation. The same young male "had a complete body covering of hair" at birth and "shared its mother's meals in the fifth week" — qualitative / uncoded developmental notes, also snapshot only.
- Juvenile growth weights: the same young male weighed 123 grams at 6 weeks of age, 145 grams at 7 weeks, and 185 grams at 12 weeks — a single individual's growth series, snapshot only per the programme precedent for individual growth series.
- Appetite quantities: "it will consume several bananas or several two-ounce pieces of raw beef daily" — food quantities, not a cited variable.
- Distribution: Mindanao, Dinagat and Siargao islands (Heaney and Rabor 1982) — ranges, not cited variables.
- Conservation status: appendix 2 of CITES; classified as vulnerable by the IUCN — status designations, not cited variables.
- The p. 248 photo caption (Mindanao tree shrew, *Urogale everetti*, photo by Ernest P. Walker) — a caption, not body text; no statements from it.
- Qualitative statements with no figure: pelage colours and shoulder stripe, Dinagat specimens lighter with a golden sheen and Siargao specimens much darker, elongated snout, even-haired rounded tail, enlarged caninelike second upper incisors, the four calls, males more inquisitive than females in captivity, ground and cliff nesting, sleeping curled in a ball, climbing and running, omnivorous diet items, the female barring the male from the nest for several days before one birth, and the female receptive to the male soon after giving birth.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed page.
