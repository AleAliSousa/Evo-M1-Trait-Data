# Nowak_1999_Xenuromys

Genus XENUROMYS account (White-tailed New Guinea Rat), Nowak (1999) *Walker's Mammals of the World*, 6th ed., printed pp. 1551–1552 (volume 2). The account covers a **single species**, *X. barbatus*, in five paragraphs: the specimen census and localities; measurements and pelage; a quotation from Tate (1951b); distribution, habits and diet (Flannery 1985); and the closing status sentences. The account's one long sentence runs across the page break: the diet sentence ends "It," at the foot of p. 1551 — where the **photo caption also stands, mid-sentence, at its printed position** — and completes on p. 1552. The account prints the family as MURIDAE, as in 1999.

## Files

- `Nowak_1999_Xenuromys_snapshot.R` — hand transcription of the account text (HOWTO method 5), held as **seven section blocks** following the account's own paragraph structure (heading; occurrence; description; Tate quotation; habitat; the p. 1551 plate caption; status), each row stamped with the locator "Nowak 1999, Xenuromys account, pp. 1551-1552". Transcribed from the BookReader **page image** only: this scan's text layer is not trusted for names or figures. The filed transcription is `transcriptions/Xenuromys_pp1551-1552.md`.
- `Nowak_1999_Xenuromys_snapshot.csv` — the frozen snapshot (7 section blocks).
- `Nowak_1999_Xenuromys.R` — reader: pattern-extracts the account's quantitative statements from the snapshot; holds no values of its own.
- `Nowak_1999_Xenuromys.csv` — the built statements table (3 statements, all species-level).
- `reference_tables/Nowak_1999_Xenuromys_definitions.csv`, `reference_tables/Nowak_1999_Xenuromys_species_key_proposed.csv`.
- Public TSV: `__Public/comparative-data/10.56021%2F9780801857898_Xenuromys.tsv` (the item's registry-encoded name; the registry row is prepared in `registry_changes_nowak1999_xenuromys.csv` and is applied with the combined Tier-1 Rodentia registration).

## Why this item exists

The account's single species is *X. barbatus*, the white-tailed New Guinea rat — an extremely rare giant rat known, in 1999, from only 13 specimens.

- The printed account gives **no author/year for the species**; only the genus (*Xenuromys* Tate and Archbold, 1941) carries author/year.
- The account holds exactly **three quantitative trait statements**, all in one measurement sentence (Flannery 1990b) on p. 1551, and all three are extracted.

## Notes (judgement calls)

- **Every measurement rests on a small sample of male specimens, and the qualifier says so.** The sentence prints the basis itself: "Head and body length of five male specimens is 275–340 mm, tail length of four is 220–84 mm, and weight of three was 900–1,100 grams (Flannery 1990b)". Each row's qualifier carries the sex and the sample size ("of five male specimens"; "of four male specimens", the printed sentence abbreviating to "of four"; "of three male specimens", printed "of three"). No sex-specific variable name is used: the Nowak vocabulary has none for measurements, and the specimen-series precedent (Macropus parma, "series of mature specimens") carries the basis in the qualifier.
- **The tail range is kept as printed, with no numeric bounds.** "Tail length of four is 220–84 mm" is a reversed range, evidently a misprint (presumably for 220–284). Following the Bos / Tragulus / Muntiacus / Hypogeomys precedent the row carries the printed wording in `value_as_printed` with `value_low` / `value_high` **NA** — no corrected figure is substituted. It is the only fully unbounded row in the table, and a table check verifies exactly that.
- **The weight is converted from grams to kilograms.** "Weight of three was 900–1,100 grams (Flannery 1990b)" stands under `AdultBodyMass_kg` as 0.9–1.1 kg, with the printed gram wording preserved in `value_as_printed` and the conversion stated in the qualifier — the Sus precedent (the pig birth weight, printed in grams, carried under `NeonateBodyMass_kg`); the Hypogeomys and Pogonomys weights follow the same rule.
- **Provenance.** All three rows carry Flannery 1990b, the citation closing the measurement sentence. The occurrence paragraph cites Flannery 1985 and Menzies and Dennis 1979, the habitat paragraph Flannery 1985, and the morphological comparison is a quotation of Tate (1951b:284–85); none of those carries an extracted figure.

## Figures in print but not extracted

Every figure in the account is either in the built CSV or listed here with its reason (number audit):

- The specimen census: "known only by 13 specimens", collected about 1900 (one), 1939 (one), and 1984 (seven), with three from Mount Dayman — a census of museum specimens with localities and years, not an organismal trait; snapshot only.
- The elevational span: "at elevations from 75 to 1,200 meters" (Flannery 1985), with the 1939 specimen's "elevation of 75 meters" — a distribution statement, not a trait (the Hypogeomys range-area and Pogonomys elevation precedents); snapshot only.
- Qualitative statements with no figure: the Tate (1951b) comparison with *Uromys* and *Rattus*; pelage colours of two males; the white tail "for at least half its length" (a proportion in words, no numeral); the ground-running escape of the single live specimen; diet of soft fruits, seeds, and insects; the dentary's use as an engraving tool; the IUCN near-threatened classification.

## Human visual check

Pending human RA — the snapshot was transcribed by the AI assistant from the page image; no human has yet checked it against the printed page. The check should in particular confirm the reversed tail range ("220–84 mm"), the three sample sizes (five, four, three male specimens), the weight in grams ("900–1,100 grams"), and the placement of the photo caption at the foot of p. 1551, mid-sentence.
