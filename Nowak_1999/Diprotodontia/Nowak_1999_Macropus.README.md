# Nowak_1999_Macropus

Genus MACROPUS account (wallabies, wallaroos, and kangaroos), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 118–128 (volume 1).

## Files

- `Nowak_1999_Macropus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is corrupted (it drops small words, duplicates paragraphs across pages, and invents figures); the gestation/estrous-cycle lists on p. 123 and the longevity lists on p. 125 were re-read against the images after an early text-layer reading proved wrong in both places. An earlier text-layer draft of this account is superseded by the snapshot in full.
- `Nowak_1999_Macropus_snapshot.csv` — the frozen snapshot (11 pages).
- `Nowak_1999_Macropus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own. Tabular lists (estrous cycles, gestations, longevities, development ages) are grabbed as whole sentences and each species' figure is parsed out of the grabbed text.
- `Nowak_1999_Macropus.csv` — the built statements table (176 statements: 154 species-level, 22 genus-level).
- `reference_tables/Nowak_1999_Macropus_definitions.csv`, `reference_tables/Nowak_1999_Macropus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Macropus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_macropus.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for *Notamacropus agilis* (18 datapoints, printed here as *Macropus agilis* — the reassignment lives only in the species key). The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; the structural findings that shape what the item can say:

- The account gives *M. agilis* an estrous cycle (30.6 days), a gestation (29.2 days), maturity ages (14 months males, 12 months females), a development-table row (first departure 176–211 days, permanent emergence 207–37, weaning 365 days) and a captive longevity (10 years 2 months) — but **no species-level adult mass, head-body length, neonate mass, interbirth interval or density**: the only morphology figures for *M. agilis* are the wallaby-group ranges.
- The development table's abbreviated ranges **"207–18"** (*M. parma*) and **"207–37"** (*M. agilis*) are kept as printed in `value_as_printed` and expanded to 207–218 and 207–237 in the numeric bounds, the standard elision; the qualifier says so.
- The **2.1 m standing height is printed only to be rejected** ("Reports of kangaroos 2.1 meters tall seem unfounded") and is not extracted; the 2.1 m reached by males standing on their hind toes is a separate printed figure and is extracted.
- Statements that name two species jointly with one shared figure (combined gray-kangaroo density, gray group sizes, wild gray maturity ranges, gray lactation) are extracted at genus scope with the species named in the qualifier, rather than duplicating the figure onto each species.
- Population censuses, harvest kills and skin-import counts (pp. 126, 128) and the *M. parma* sighting counts (52 solitary, 14 pairs, 5 groups of 3) are counts of animals killed, counted or seen, not organismal traits, and are not extracted. *M. bernardus* "only two-thirds as large as *M. robustus* and *M. antilopinus*" is a relative statement with no absolute figure and is not extracted; *M. robustus* pouch life "about the same as *M. rufus*" likewise.
- The general and *M. rufus* embryonic-diapause paragraphs on p. 123 overlap and repeat each other in part, as printed; the 204-day diapause-resume age is extracted once.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
