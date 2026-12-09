# Nowak_1999_Tragulus

Genus TRAGULUS account (Asiatic chevrotains, or Asiatic mouse deer), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1082–1084 (volume 2). p. 1083 is a photo plate with a caption only; there is no body text on it.

## Files

- `Nowak_1999_Tragulus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer splits the "rn" glyph pair and is not trusted for names or figures. One sentence spans the plate: "They are present in large numbers but are" (end of p. 1082) continues "seldom seen, as they are shy, retiring, and nocturnal." (p. 1084); each page keeps its own fragment verbatim.
- `Nowak_1999_Tragulus_snapshot.csv` — the frozen snapshot (3 pages).
- `Nowak_1999_Tragulus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Tragulus.csv` — the built statements table (13 statements: 2 species-level, 0 subgenus-level, 11 genus-level).
- `reference_tables/Nowak_1999_Tragulus_definitions.csv`, `reference_tables/Nowak_1999_Tragulus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Tragulus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_tragulus.csv` in this folder).

## Why this item exists

PanTHERIA (Jones et al. 2009) cites Nowak (1999) per-datapoint for two *Tragulus* species (29 datapoints: *T. napu* 15, *T. javanicus* 14). The comparison of PanTHERIA's values against these statements belongs with the restricted cross-publication checks; the structural findings that shape what the item can say:

- The morphology (head-body 400–750 mm, tail 25–125 mm, shoulder height 200–350 mm, weight 0.7–8.0 kg) and the mammae count (females have four mammae) are stated at **genus level** only, and are extracted at genus scope. There is **no species-level mass or length for either species** in the account.
- Birth weight (about 375 g), the postpartum mating interval (females may mate within 48 hours of giving birth), the newborn's stand time (able to stand in 30 minutes), litter size (usually a single offspring, occasionally two) and maturity (sexual and physical, by 5 months) are all stated at **genus level** (no species in the sentence) and are extracted at genus scope.
- Gestation is printed "140–77 days", an evident misprint; it is kept exactly as printed with NA numeric bounds, per the Isoodon and Bubalus precedents.
- The only species-level figures are for *T. napu*: an estrous cycle of 14 days and a captive longevity of 16 years 4 months (Jones 1993).
- *T. javanicus* mating in November–December and birth in April–May (Viet Nam) are seasons, not extracted variables.
- *Moschiola* is discussed as sometimes treated as a subgenus of *Tragulus* — it is **not** a *Tragulus* species row, and no species rows are created for it.
- The account is on pp. 1082–1084, not pp. 1081–1082 as the index/worklist said: p. 1081 is the Tragulidae family introduction plus *Hyemoschus*, and the worklist page span has been corrected.
- The genus authority is kept as printed: "Brisson, 1762".

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic count ("two species") — not a cited variable.
- Seasons: *T. javanicus* mating November–December and birth April–May in Viet Nam; "mating occurs throughout the year in some areas"; "bear young several times annually" (no figure) — seasons, not cited variables.
- Conservation status: the subspecies *T. napu nigricans* of Balabac Island classified as endangered by the IUCN, and Oliver (1993a) reporting it likely seriously threatened — status designations, not cited variables.
- Distribution ranges for both species — ranges, not cited variables.
- The p. 1083 photo plate caption ("Asiatic chevrotain: Top, *Moschiola meminna* ... Bottom, *Tragulus napu* ...") — a caption, not body text; no statements from it.
- Qualitative statements with no figure: "smallest artiodactyls", "*T. javanicus* is the smallest species", solitary except during the breeding season, monogamous pairs (Davison 1980), diet of grass, leaves of low bushes, and fallen jungle fruit and berries.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
