# Nowak_1999_Tachyglossus

Genus TACHYGLOSSUS account (short-nosed echidna), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 10–11 (volume 1).

## Files

- `Nowak_1999_Tachyglossus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is corrupted (it drops small words, duplicates paragraphs from other accounts, and invents figures). An earlier text-layer draft of this account — which contained boilerplate about tree-climbing and an opposable grasping digit that the printed account does not contain — is superseded by the snapshot in full.
- `Nowak_1999_Tachyglossus_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Tachyglossus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Tachyglossus.csv` — the built statements table (25 statements: 25 species-level, 0 genus-level).
- `reference_tables/Nowak_1999_Tachyglossus_definitions.csv`, `reference_tables/Nowak_1999_Tachyglossus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Tachyglossus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_tachyglossus.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for *Tachyglossus aculeatus* (20 datapoints). The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; the structural findings that shape what the item can say:

- Single-species genus; every statement is species-level. The account gives head-body length, adult mass, interbirth interval, gestation, incubation, pouch-ejection age and length, weaning age and mass, dispersal age, maturity and longevity — but **no basal metabolic rate, no neonate mass and no neonate head-body length**.
- The spine length (50–60 mm) is stated twice on p. 10 and extracted once. The "Females have no pouch..." sentence stands at the foot of p. 10 and is repeated at the head of p. 11 where the account continues; it is kept in both page rows as printed and carries no figure either way.
- The 32 °C figure is both the retreat threshold (Grant 1983) and the upper end of the observed foraging range (Abensperg-Traun and De Boer 1992); it is extracted once, as the foraging range, and the retreat threshold is noted here.
- The estrous cycle "from 9 days to a month" is stored as 9–30 days, a month taken as 30 days; the qualifier says so. The April–July hibernation season is stated as months, not a numeric trait, and is not extracted.
- The dental formula (0/0 throughout, adults have no teeth) is stated in print but not extracted, following the Dendrolagus/Tupaia pattern.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
