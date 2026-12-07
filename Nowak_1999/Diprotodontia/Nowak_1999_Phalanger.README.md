# Nowak_1999_Phalanger

Genus PHALANGER account (cuscuses), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 96–97 (volume 1).

## Files

- `Nowak_1999_Phalanger_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is corrupted (it drops small words and whole phrases and duplicates paragraphs from other accounts). An earlier text-layer draft of this account is superseded by the snapshot in full.
- `Nowak_1999_Phalanger_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Phalanger.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Phalanger.csv` — the built statements table (7 statements: 2 species-level, 5 genus-level).
- `reference_tables/Nowak_1999_Phalanger_definitions.csv`, `reference_tables/Nowak_1999_Phalanger_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Phalanger.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_phalanger.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for *Phalanger gymnotis* (11 datapoints). The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; the structural findings that shape what the item can say:

- The account lists fifteen species, but **species-level figures exist only for *P. orientalis*** (a home range of about 1 ha and about 30 food-plant species). *P. gymnotis* itself has **no species-level values at all** — mass, length, litter size and longevity are genus-level only.
- The single pouch young and the captive longevity of at least 11 years are genus-level statements (no species named for either).
- The 4,000–5,000-year introduction date for island *P. orientalis* populations is archaeology, not an organismal trait, and is not extracted.
- The four mammae stated in print are not extracted, following the Dendrolagus/Tupaia pattern, so the PanTHERIA TeatNumber datapoint cannot derive from this item.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
