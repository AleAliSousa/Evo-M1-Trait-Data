# Nowak_1999_Pseudochirops

Genus PSEUDOCHIROPS account (Coppery and Silvery Ring-tailed Possums), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 134–135 (volume 1). The account begins mid-page on p. 134, in the right-hand column, after the Pseudocheirus account, and ends in the left-hand column of p. 135, before the Genus PETROPSEUDES heading. A photograph stands on p. 134 below the species list; its caption is transcribed in the snapshot at the end of the p. 134 block and no statements are extracted from it.

## Files

- `Nowak_1999_Pseudochirops_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer misreads names (it renders "P. dahli" as "P. dahii") and drops words, and is not trusted for names or figures.
- `Nowak_1999_Pseudochirops_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Pseudochirops.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own. Its in-memory `table_checks` frame cross-checks statements inside the account (species-list count, printed tail bounds against McKay's "tail shorter than head and body", range ordering, the "single" litter size stored as 1–1) and reports them via `message()`/`warning()`; the checks are never written to a file. All 4 checks pass.
- `Nowak_1999_Pseudochirops.csv` — the built statements table (4 statements: 0 species-level, 0 subgenus-level, 4 genus-level).
- `reference_tables/Nowak_1999_Pseudochirops_definitions.csv`, `reference_tables/Nowak_1999_Pseudochirops_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Pseudochirops.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_pseudochirops.csv`).

## Why this item exists

This genus account states everything quantitative at **genus level**; it is the smallest Nowak genus item built so far. The structural findings that shape what the item can say:

- The morphology is stated for the genus as a whole in one sentence on p. 135: head and body length 289–410 mm, tail length 258–371 mm, weight 640–2,250 grams, citing (Flannery 1990b; Flannery and Schouten 1994; Winter in Strahan 1983). All three rows are extracted at genus scope and carry that citation. The weight is printed in grams, thousands comma as printed, and is stored under `AdultBodyMass_g`, not converted to kg.
- The only other figure is the litter statement, "A single young is normally produced", in the natural-history paragraph the account heads with "The following natural history information was taken from Flannery (1990b) and Winter (in Strahan 1983)". It is extracted at genus scope as `LitterSize` 1–1, qualifier "normally", with that paragraph provenance as its source.
- The account lists five species (*cupreus*, *albertisii*, *coronatus*, *corinnae*, *archeri*) but gives **no species-level figure for any of them**, so there are no species-scope rows. The printed list gives **no author or year for any species** — only the name and distribution; the species key records that. The account does not use subgenera, so there are no subgenus-scope rows.
- The elevation range of the New Guinea species (1,000–4,000 meters) stays in the snapshot only: a habitat range, not a mensural or life-history variable (per the Sundasciurus / Callosciurus precedent for habitat prose).
- There is **no gestation or longevity value anywhere in the account**.
- The account's taxonomic discussion is qualitative and is not extracted, but it is recorded in the species key: *Pseudochirops* was once considered a subgenus of *Pseudocheirus* and also to include *P. dahli*, which the account places in the separate genus *Petropseudes*; Corbet and Hill (1991) restricted the genus to *P. archeri* alone, but the account follows Groves (in Wilson and Reeder 1993); *P. coronatus* usually was considered a synonym of *P. albertisii* until restored to specific rank by Flannery and Schouten (1994). All five printed names remain accepted species names in *Pseudochirops* (ASM Mammal Diversity Database), and the key carries all five as printed.
- The genus authority is kept as printed: "Matschie, 1915".
- No clipped or high-to-low printed range occurs in this account; no NA-bounds misprint row is needed.

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic count ("five species") — not a cited variable (used only by the reader's table checks).
- Distribution ranges for all five species — ranges, not cited variables.
- Elevation range: the New Guinea species occur mainly at elevations of 1,000–4,000 meters — a habitat range, not a cited variable (per the Callosciurus / Sundasciurus precedent for habitat prose).
- Conservation status: the IUCN classifies *P. albertisii* and *P. corinnae* as vulnerable and designates *P. archeri* as near threatened — status designations, not cited variables.
- The p. 134 photo caption (coppery ring-tailed possum, *Pseudochirops cupreus*, photo by Pavel German) — a caption, not body text; no statements from it.
- Qualitative statements with no figure: pelage colours and dorsal stripes, the prehensile tail with distally bare areas, McKay's (1989) characterisation (fur short, dense, fine; friction pad long; pupil a vertical slit) beyond the tail-length relation the table checks use, the larger and more complex molar teeth (Flannery 1990b), sleeping on exposed branches (*P. archeri* and *P. corinnae*), nesting in tree hollows and burrows (*P. cupreus*), folivory with some fruit, *P. archeri* solitary and breeding mainly in the latter half of the year, *P. cupreus* breeding throughout the year, and the taxonomic discussion summarised above.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages.
