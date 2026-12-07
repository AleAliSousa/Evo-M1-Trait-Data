# Nowak_1999_Tupaia

Genus TUPAIA account (tree shrews), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 244–246 (volume 1).

## Files

- `Nowak_1999_Tupaia_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is corrupted (it drops small words, duplicates paragraphs from other accounts into these pages, and carries figures that do not appear on the printed pages — head-body 120–260 mm, per-species weights and hectare home ranges among them). An earlier text-layer draft of this account is superseded by the snapshot in full.
- `Nowak_1999_Tupaia_snapshot.csv` — the frozen snapshot (3 pages).
- `Nowak_1999_Tupaia.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Tupaia.csv` — the built statements table (18 statements: 15 species-level, 3 genus-level).
- `reference_tables/Nowak_1999_Tupaia_definitions.csv`, `reference_tables/Nowak_1999_Tupaia_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Tupaia.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_tupaia.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for four *Tupaia* species (46 datapoints: *T. glis* 24, *T. longipes* 9, *T. minor* 6, *T. tana* 7) — the largest Tier 1 genus in the Nowak worklist. The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; two structural findings belong here because they shape what the item can ever say:

- The account gives **no species-level adult mass, head-body length, litter size, gestation or longevity for *T. longipes* or *T. minor*** — the only mass/length figures are genus-level ranges, and the only species reproduction values are for *T. glis* and *T. montana*. Datapoints for those species and variables cannot derive from this account.
- For *T. tana*, the account gives nest emergence at about 34 days (Emmons and Biun 1991), **not** a weaning age; the only weaning figure is *T. glis* at about 36 days (Martin 1968).

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
