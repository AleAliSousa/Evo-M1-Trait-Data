# Nowak_1999_Ptilocercus

Genus PTILOCERCUS account (Pen-tailed Tree Shrew, or Feather-tailed Tree Shrew), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 248–249 (volume 1). The account begins in the right-hand column of p. 248, after the Urogale account, and ends on p. 249; it is the last Scandentia genus in the volume (Order DERMOPTERA begins on p. 250). A photograph of the genus stands at the top of p. 249; its caption is transcribed in the snapshot and no statements are extracted from it.

## Files

- `Nowak_1999_Ptilocercus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures.
- `Nowak_1999_Ptilocercus_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Ptilocercus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Ptilocercus.csv` — the built statements table (5 statements: 5 species-level, 0 subgenus-level, 0 genus-level).
- `reference_tables/Nowak_1999_Ptilocercus_definitions.csv`, `reference_tables/Nowak_1999_Ptilocercus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Ptilocercus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_ptilocercus.csv`).

## Why this item exists

The genus is **monotypic as printed**, and that shapes everything about the item:

- The account prints **no species list and no species author/year**. It states only: "The single species, *P. lowii*, inhabits the Malay Peninsula (including extreme southern Thailand), Sumatra, Bangka Island, Siberut Island, northern and western Borneo, and several other small nearby islands (Corbet and Hill 1992)." Every statement in the account is therefore a statement about *P. lowii*, and all 5 rows are filed at **species scope** with `species_as_printed` "Ptilocercus lowii", so they join the species-level data (the Distoechurus and Urogale precedents). The genus authority is kept as printed: "Gray, 1848". The species authority (also Gray, 1848) is not printed in the account. *Ptilocercus lowii* remains the accepted name in the ASM Mammal Diversity Database, so the printed name stands unchanged in the data and in the proposed species key.
- **Printed anomaly — the tail range is defective as printed.** Tail length is printed "130-90 mm": a **descending** range as printed, re-checked at maximum magnification; presumably a misprint for 130–190 mm (the account describes the feather-like tail as the animal's defining feature, longer than the head and body). Following the Tragulus precedent (gestation "140–77 days"), the Distoechurus lengths and the Urogale tail, it is kept **exactly as printed** with `value_low` and `value_high` **NA** — verbatim value text only, no numeric bounds — and the anomaly is flagged in the reader, the definitions and the registry N.B.
- The head and body length in the same sentence (100-140 mm) is a genuine ordered range and is extracted with bounds. The measurements sentence carries no in-text citation.
- The weight is Nowak's report of Lekagul and McNeely (1977): "Lekagul and McNeely (1977) reported the weight to be 25-60 grams" (`AdultBodyMass_g`, printed in grams, not converted to kg).
- Group size: "Although *Ptilocercus* usually occurs in pairs, as many as five individuals have been found in a single nest" is extracted as one `SocialGroupSize` row spanning the usual pair to the printed maximum (2–5 individuals), following the Sundasciurus group-size precedent. The sentence carries no in-text citation.
- Captive longevity: "One specimen lived 2 years and 8 months in captivity (Lekagul and McNeely 1977)" is stored under `MaxLongevity_yr_mo` as decimal years (2 + 8/12), following the Dendrolagus / Distoechurus / Urogale precedent; `value_as_printed` keeps the printed "2 years and 8 months".
- There is **no gestation, litter-size, birth-weight or mammae value anywhere in the account**.
- **Page break:** the transcription does not mark where p. 248 ends and p. 249 begins. The snapshot places the break at the paragraph boundary before the final paragraph, consistent with the account ending on p. 249: the measurements and weight stand on p. 248; the group size and longevity stand on p. 249. The human visual check should confirm the break against the printed pages.
- Ranges in this account are hyphenated in the transcription (100-140, 130-90, 25-60, 12-20) and are kept so in `value_as_printed`.

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Elevation: the feather-tailed lives in primary or secondary forests "from sea level to about 1,000 meters" (Lekagul and McNeely 1977) — a habitat range, stays in the snapshot only (per the Callosciurus precedent for habitat prose).
- Nest height: nests in holes in tree trunks or branches or among epiphytes "about 12-20 meters above the ground" — a habitat position, stays in the snapshot only.
- Digits: "The five fingers and five toes bear short, sharp claws" — anatomical description; no digit-count variable exists in the Nowak pattern.
- Distribution: Malay Peninsula (including extreme southern Thailand), Sumatra, Bangka Island, Siberut Island, northern and western Borneo, and several other small nearby islands (Corbet and Hill 1992) — ranges, not cited variables.
- Conservation status: the genus is on appendix 2 of CITES — a status designation, not a cited variable.
- The p. 249 photo caption (Pen-tailed tree shrew, *Ptilocercus lowii*, photo by Lim Boo Liat) — a caption, not body text; no statements from it.
- Qualitative statements with no figure: pelage colours, the naked dark tail with its whitish terminal plume in one plane, moderately tapering head and elongated rigid whiskers, large thin membranous ears (in contrast with *Tupaia*), limbs nearly equal in length, relatively larger hands, feet and pads, nocturnal and arboreal habits, expert climbing with the tail used for support, balance, touch and leaps, hopping on the ground, nest materials (dried leaves, twigs, fibers of soft wood), diet of insects, small vertebrates such as geckos, and fruits (Gould 1978a; Lekagul and McNeely 1977), captives fierce at first then tame, the hoarse snarling hiss, the pair carrying their tails downward and outstretched and moving them like a pendulum, and sleeping rolled up in a tight ball with the tail plume over the face.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages. The page break between pp. 248 and 249 in particular is placed by paragraph boundary, not read off the pages (see above).
