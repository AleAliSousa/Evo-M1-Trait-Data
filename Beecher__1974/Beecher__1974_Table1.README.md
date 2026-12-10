# Beecher__1974_Table1

**Beecher, M. D. (1974). Hearing in the owl monkey (*Aotus trivirgatus*): I. Auditory sensitivity. *Journal of Comparative and Physiological Psychology*, 86(5), 898–901. https://doi.org/10.1037/h0036416**

One item, 24 rows (8 species/group rows × 3 measures): 3 derived-statistic rows (owl monkey) + 21 secondary rows.

## What this item is

Table 1 (printed p. 900), "Summary Characteristics of Primate Audiograms", built **whole** under the no-partial-tables rule: every species/group row, the Group column, the Nocturnal/Diurnal sections and both footnotes are in the frozen snapshot. The three measures — high-frequency cutoff (kHz), threshold at 1 kHz (dB SPL), lowest threshold (dB SPL) — are "as defined in Masterton et al. (1969)" (table note); the text (p. 901) confirms the cutoff is the highest frequency audible at 70 dB SPL.

| Row (as printed) | Group | Cutoff (kHz) | @1 kHz (dB) | Lowest (dB) | Role |
|---|---|---|---|---|---|
| Slow loris (Heffner & Masterton, 1970) | Lorisiformes | 48 | 24 | 9 | secondary |
| Potto (Heffner & Masterton, 1970) | Lorisiformes | 43 | 18 | −2 | secondary |
| Bushbaby (Heffner et al., 1969b) | Lorisiformes | 60 | 32 | 5 | secondary |
| Owl monkey (Beecher, in press, and present article) | Ceboidea | 46 | 6 | −8 | derived statistic |
| Tree shrew (Heffner et al., 1969a) | Tupidae | 60 | 30 | −10 | secondary |
| Ringtail lemur (Gillette et al., 1973) | Lemuroidea | 66 | 7 | 0 | secondary |
| Squirrel monkey (Beecher, in press, and present article) | Ceboidea | 46 | 4 | −4 | secondary |
| Old World monkeys (Stebbins, 1973)ᵇ | Cercopithecoidea | 45 | 2 | 2 | secondary |

ᵇ Footnote b: includes *Macaca arctoides*, *M. fascicularis*, *M. mulatta*, *M. nemestrina*, *Cercopithecus aethiops*, *Erythrocebus patas*, and *Papio papio*; Stebbins (1973) uses a group average since interspecies differences were no greater than intraspecies differences. Footnote a: groups after Simpson's (1962) classification.

## Provenance (per row)

- **Owl monkey — `derived statistic`, source "this study".** The row is the author's summary of his own Fig. 1 audiogram (item `Beecher__1974_audiogram`): the digitised subject-mean at 1 kHz is 6.7 dB against the printed 6, and the digitised mean-curve minimum is −7.7 dB against the printed −8 (both within drafting tolerance; the 46 kHz cutoff is the author's own reading of his data at the 70 dB criterion — the digitised curve reaches 70 dB at ≈45.4 kHz). Carried as a derived statistic, not primary, following the Latimer 1938 Table 1 amendment precedent: it adds no measurement beyond Fig. 1, but it is the author's own printed summary and is what later compilations cite.
- **Squirrel monkey — secondary, source "Beecher (in press)".** The companion paper ("Pure-tone thresholds of the squirrel monkey (*Saimiri sciureus*)", *Journal of the Acoustical Society of America*, in press at the time; its average curve is Fig. 2 of this article). Not measured in this study.
- **All other rows — secondary**, with the full citations printed in the table and expanded in the built CSV's `provenance_note` (Heffner & Masterton 1970, *J Comp Physiol Psychol* 71:175–182; Heffner, Ravizza & Masterton 1969a, *J Auditory Research* 9:12–18, and 1969b, 9:19–23; Gillette et al. 1973, *J Phys Anthropol* 38:365–370; Stebbins 1973, *Am J Phys Anthropol* 38:357–364).

## Compilation check

None of these values is already in the compiled dataset as this table: the dataset's only *Aotus* hearing value is Koay et al. 1998 Fig. 6's high-frequency limit at the **60 dB** criterion (50.5 kHz) — a different criterion and a different value from this table's 46 kHz at 70 dB, so there is no double-count. (Whether Koay's point or the Heffner reviews' primate limits elsewhere in the dataset restate other rows of this table is cross-publication audit work for the restricted repo, not this build; the rows here are flagged secondary with their true sources so a merge can count each observation once.)

## Anomalies and decisions

- **"Tupidae"** in the Group column (tree shrew row) is kept **as printed**; the expected form would be Tupaioidea/Tupaiidae, but the snapshot and the built `group_as_printed` column preserve the printed word.
- **Species mapping** (species key): binomials for the cited rows come from the cited papers' titles as printed in this article's References (slow loris *Nycticebus coucang*, potto *Perodicticus potto*, bushbaby *Galago senegalensis*, tree shrew *Tupaia glis*, squirrel monkey *Saimiri sciureus*). Ringtail lemur → *Lemur catta* by its unique common name (the cited title names only "the lemur"). The Old World monkeys row keeps all seven footnote-b species in the `Species` field and is flagged as a group average, never a single-species value.
- Transcription is from the page image; negative thresholds are printed with minus signs (−2, −8, −10, −4) and are carried as negative numbers.

## Checks

- In-reader checks (message/warning only): 8 species/group rows; 24 analysis rows; owl-monkey row exactly 46 / 6 / −8 as printed; role counts 3 derived-statistic + 21 secondary; all cutoffs inside the printed 43–66 kHz span. All pass silently.

## Files

- `Beecher__1974_Table1.R` — reader (snapshot → analysis CSV)
- `Beecher__1974_Table1.csv` — analysis file (24 rows; built by the reader)
- `Beecher__1974_Table1_snapshot.csv` — frozen whole-table transcription (manual; frozen)
- `reference_tables/Beecher__1974_Table1_definitions.csv` — variable definitions
- `reference_tables/Beecher__1974_Table1_species_key_proposed.csv` — species key

## Validation

Expected: PASS everywhere except the pre-registration pair (`registry_row` SKIP — no registry passed at staging; `tsv` FAIL — the public TSV is released by the reader once the registry row exists) and the `errata` SKIP (no errata file).
