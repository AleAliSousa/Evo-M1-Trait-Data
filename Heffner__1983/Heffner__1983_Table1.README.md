# Heffner__1983_Table1

Table 1 of Heffner (1983), printed p. 314 (PDF p. 5): "Descriptions of the Five Dogs, With Actual and Predicted High-Frequency Hearing Cutoffs" — built whole.

## What this is

For each of the five dogs the table prints the breed, the age in years, the maximum interaural time difference (maximum Δt, in µsec; footnote a: the maximum interaural distance measured around the head divided by the speed of sound in air), and the high-frequency hearing cutoff in kHz — predicted (footnote c: predicted from the relation between interaural distance and high-frequency hearing) and actual (footnote b: the highest frequency audible at 60 dB SPL).

| Dog | Breed | Age (yr) | Maximum Δt (µsec) | Cutoff predicted (kHz) | Cutoff actual (kHz) |
|---|---|---|---|---|---|
| A | Chihuahua | 2 | 320 | 40 | 47 |
| B | Dachshund | 4 | 370 | 38 | 41 |
| C | Poodle | 2 | 400 | 36 | 46 |
| D | Pointer | 1 | 510 | 33 | 45 |
| E | St. Bernard | 1 | 650 | 29 | 47 |

The analysis CSV carries one row per dog per printed measure: **20 rows — 15 primary** (age, maximum Δt, actual cutoff: the paper's own measurements and observations on these dogs) **and 5 flagged `data_role = "derived statistic"`** (the predicted cutoffs, which the author computed from the cross-species interaural-distance relation rather than measuring; carried because the table is built whole, following the Latimer__1938 difference-column precedent, and not to be pooled with measured cutoffs).

Dog D (Pointer, 1-year-old male) was tested only for its high-frequency limit (Subjects, printed p. 311) and has no audiogram in Fig. 3; its actual cutoff here is its only hearing datum in the paper. For dogs A, B, C and E the actual cutoffs are the author's own readings of the curves digitised in `Heffner__1983_audiogram`; the audiogram reader cross-checks the two (digitised 60-dB crossings 45.6 / 41.1 / 47.9 / 46.6 kHz against the printed 47 / 41 / 46 / 47 kHz).

## Anomaly — the Saint Bernard's age

The paper disagrees with itself: the Subjects text (printed p. 311) describes the Saint Bernard as "a 2-yr-old male Saint Bernard", while Table 1 prints its age as 1. The Age row for dog E carries the table's value (1), as printed in the table; the text value (2) is recorded here and in the frozen snapshot's item documentation. No value was silently harmonised.

## Files

- `Heffner__1983_Table1.R` — reader: builds the analysis CSV from the frozen snapshot; holds the in-memory table checks.
- `Heffner__1983_Table1.csv` — the built analysis data (20 rows).
- `Heffner__1983_Table1_snapshot.csv` — the frozen verbatim transcription of the whole table, footnotes included. This is the item's frozen source. **Pending human RA.**
- `reference_tables/Heffner__1983_Table1_definitions.csv`, `reference_tables/Heffner__1983_Table1_species_key_proposed.csv`.

Values were transcribed from the printed page image (600-dpi render) and verified digit by digit against a second high-resolution crop; nothing was taken from the PDF text layer.

## Checks

Reader checks (all pass on the staged build): the snapshot yields exactly the five dog rows A–E; maximum Δt increases monotonically A→E (320 < 370 < 400 < 510 < 650 µsec); every actual cutoff lies inside the 41–47 kHz band the text states (printed p. 313); every predicted cutoff is below its actual — the paper's point that interaural distance underpredicts these dogs' high-frequency hearing.

## Validation

Pre-registration profile expected: csv, readme, definitions and frozen source pass; the public TSV does not exist yet and no registry was passed (registry row SKIP) — see the build report. Registration (adding the rows of `Heffner__1983_registry_rows.csv` to `__ReadMe.xlsx` and releasing the TSV) is a separate step, not done here.
