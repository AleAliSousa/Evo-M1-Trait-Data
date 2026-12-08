# Nowak_1999_Pseudochirulus

Genus PSEUDOCHIRULUS account (New Guinean and Queensland Ring-tailed Possums), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 132–133 (volume 1). The account is the first genus account of the family Pseudocheiridae: it follows the Burramyidae account (*Burramys*, p. 131) and the Pseudocheiridae family introduction (pp. 131–132), and the *Pseudocheirus* account begins mid-p. 133 after it. A photograph stands on each page (p. 132: *Pseudochirulus forbesi*, photo by Pavel German; p. 133: *Pseudochirulus mayeri*, photo by Tim Flannery); the captions are transcribed in the snapshot and no statements are extracted from them.

## Files

- `Nowak_1999_Pseudochirulus_snapshot.R` — hand transcription of the account text (HOWTO method 5), one snapshot row per printed page. Transcribed from the BookReader **page images** only: this scan's text layer is not trusted for names or figures.
- `Nowak_1999_Pseudochirulus_snapshot.csv` — the frozen snapshot (2 pages).
- `Nowak_1999_Pseudochirulus.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own. Its in-memory `table_checks` (4 checks, all passing) are reported via `message()`/`warning()` and never written to a file.
- `Nowak_1999_Pseudochirulus.csv` — the built statements table (7 statements: 6 genus-level, 1 species-level).
- `reference_tables/Nowak_1999_Pseudochirulus_definitions.csv`, `reference_tables/Nowak_1999_Pseudochirulus_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Pseudochirulus.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_pseudochirulus.csv`).

## Why this item exists

The genus account states its morphology, mammae count and reproduction at **genus level**, with a single species-level figure. The structural findings that shape what the item can say:

- The morphology (head and body length about 167–368 mm, tail length 151–395 mm, weight 105–1,450 grams; Flannery and Schouten 1994; Winter in Strahan 1983) and the mammae count are stated at **genus level** only, and are extracted at genus scope. The mammae are printed as a count ("four mammae"), so `TeatNumber` here carries the unit "teats" (Sundasciurus prints pairs; Dactylopsila prints the count itself, as here). The printed rider "but normally only two are functional" is carried in the `TeatNumber` qualifier only — it is **not** extracted as a second teat number.
- The reproduction statements of the natural history paragraph are genus scope: usually two young are reared (`LitterSize`, 2) and the young emerge from the pouch after four to five months (`PouchEmergenceAge_mo`, 4–5 months — the pattern's PouchEmergenceAge variable, printed in days in the Dendrolagus and Petaurus accounts and in months here). Both stand in the passage closed by the parenthetical (Winter in Strahan 1983), their cited authority.
- The single species-level figure is *P. forbesi*'s litter size: it usually has only a single young (Flannery 1990b) — a printed exception to the genus statement, kept as its own row (the Pseudochirops `LitterSize` "single" precedent).
- The account lists seven species (canescens, mayeri, caroli, schlegeli, forbesi, herbertensis, cinereus) with **no author or year for any species** in the printed list, and all seven printed names remain accepted species names in *Pseudochirulus*; the species key carries all seven as printed. The account remarks that further studies suggest *P. forbesi* might comprise several species (Musser and Sommer 1992); current taxonomy has since separated *P. larvatus* from it, but *forbesi* as printed stands in the data.
- The account's taxonomic discussion (the seven species long placed in *Pseudocheirus* with *P. peregrinus*; Flannery and Schouten 1994 treating *Pseudochirulus* as a separate genus on the molecular analyses of Baverstock 1984 and Baverstock et al. 1990) is qualitative and stays in the snapshot.
- There is **no gestation, birth-weight or longevity value anywhere in the account**.
- **Page break:** the transcription does not mark where p. 132 ends and p. 133 begins. The snapshot places the break at the paragraph boundary before the final (natural history) paragraph, so the morphology and mammae stand on p. 132 and the litter sizes and pouch emergence on p. 133. The human visual check should confirm the break against the printed pages.
- No clipped or high-to-low printed range occurs in this account; no NA-bounds misprint row is needed.
- The genus authority is kept as printed: "Matschie, 1915".

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- Taxonomic count ("seven species") — not a cited variable; it is verified against the printed list in the reader's table checks.
- The functional mammae count ("normally only two are functional") — a rider on the printed count of four, carried in the `TeatNumber` qualifier, not a second teat number.
- Distribution ranges for all seven species — ranges, not cited variables; *P. schlegeli* is "known only by the type ... and by one other specimen" — a specimen count in a distribution statement, not a cited variable.
- Breeding season: mating may occur throughout the year but seems to peak in April and May — months, not a cited variable.
- The two photo captions (p. 132 *P. forbesi*, p. 133 *P. mayeri*) — captions, not body text; no statements from them.
- Qualitative statements with no figure: pelage colours and markings, the curled prehensile tail tip, the opposable first two forefoot digits, arboreal forest habitat, nests and hollow-tree sheltering, the largely folivorous diet, *P. herbertensis* solitary except when males are attracted to estrous females, the young carried on the mother's back for a short period after pouch emergence and then left in the nest, *P. forbesi* breeding year-round, *P. herbertensis* possibly in jeopardy from logging (Winter 1984a), and the IUCN near-threatened designations for *P. herbertensis* and *P. cinereus* — status designations and prose, not cited variables.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page images; no human has yet checked it against the printed pages. The page break between pp. 132 and 133 in particular is placed by paragraph boundary, not read off the pages (see above).
