# Heffner_Heffner_1990_TableI

**Heffner, R. S., & Heffner, H. E. (1990). Hearing in domestic pigs (*Sus scrofa*) and goats (*Capra hircus*). *Hearing Research*, 48(3), 231–240. https://doi.org/10.1016/0378-5955(90)90063-U**

One item, 32 rows (whole table: 8 printed rows × 4 measures) — 8 primary, 20 secondary, 4 derived-statistic rows.

## What this item is

Table I (printed p. 235), "Auditory characteristics of hoofed mammals compared with the mammalian average": for horse, pig, cattle, goat and sheep, the low-frequency limit (Hz), high-frequency limit (kHz), best frequency (kHz) and lowest threshold (dB re 20 µN/m²), where the limits are the frequencies at which the species' average audiogram reaches 60 dB (text, p. 235). The table also prints the hoofed-mammal mean, the terrestrial-mammal mean and the terrestrial-mammal standard deviation. The **whole table** is built (no partial tables).

| Row | Low (Hz) | High (kHz) | Best (kHz) | Lowest (dB) | Role |
|-----|-----|-----|-----|-----|-----|
| Horse | 55 | 33.5 | 1 | 7.0 | secondary |
| Pig | 42 | 40.5 | 8 | 9.0 | primary |
| Cattle | 23 | 35.0 | 8 | −11.0 | secondary |
| Goat | 78 | 37.0 | 2 | −11.0 | primary |
| Sheep | 125 | 42.0 | 10 | −6.0 | secondary |
| Mean (hoofed) | 55* | 37.5* | 4.8 | −2.4 | derived statistic |
| Mean (terrestrial) | 180 | 48 | 6.8 | 0.4 | secondary |
| SD (terrestrial) | 0.77 oct | 0.2 oct | 0.48 oct | 7.6 dB | secondary |

\* the mean for hoofed mammals is lower than the mean for terrestrial mammals (P < 0.05).

## Provenance (per row)

- **Pig and goat rows are primary** — measured in this study; they summarise the average audiograms digitised in the `Heffner_Heffner_1990_Figures1-2` item. They are the primary source for the pig/goat summary values the compiled dataset already holds second-hand via Heffner_Heffner_1992_a Table 1 (pig 40.906 kHz; goat 37.30 kHz — the 1992 compilation's interpolations). Flagged per row; no double count.
- **Horse, cattle and sheep rows are secondary** — compiled from earlier work, not measured here. The paper names no per-species source for Table I; its Fig. 3 caption attributes the hoofed-mammal audiograms collectively to Heffner & Heffner (1983a) and Wollack (1963), and the rows are flagged with exactly that attribution, no more.
- **The hoofed-mammal mean row is a derived statistic** — the authors' summary of the table's own five species rows.
- **The terrestrial-mammal mean and SD rows are secondary** summary statistics, computed by the authors from audiograms of more than 40 species (text, p. 235).

## Anomalies and decisions

- **The hoofed-mammal best-frequency mean (4.8 kHz) does not recompute from the printed species values**: arithmetic mean 5.8 kHz, geometric mean 4.2 kHz. The other hoofed means do reproduce — both frequency limits as *geometric* means (55.3 → 55 Hz; 37.5 → 37.5 kHz) and the lowest threshold as the arithmetic mean (−2.4 dB) — so the best-frequency mean was presumably computed from the underlying audiogram data rather than from the five printed best frequencies. It is carried **as printed**; the reader warns on it so the anomaly stays visible rather than being silently absorbed.
- **The terrestrial SD row mixes units as printed** (octaves for the three frequency columns, dB for the threshold column); the analysis file holds the unit per cell.
- **The printed pig/goat high-frequency limits (40.5 / 37.0 kHz)** are the authors' interpolations from their raw data; they cannot be re-derived from the printed Figs. 1–2 letters (legibility offsets), but the digitised means bracket them correctly — see the Figures item README and the cross-item internal check.

## Checks

- In-reader checks (message/warning only): whole-table row count (32); pig and goat rows reproduce the text/abstract values exactly; hoofed-mean recomputation (geometric for the limits, arithmetic for the threshold); asterisk pattern consistent with the printed means. All pass, with the one documented warning on the best-frequency mean.
- Internal check (`internal_checks/Heffner_Heffner_1990_TableI_internal_check.R` + `.csv`): the pig/goat rows against the Figures 1–2 digitisation (lowest thresholds, best frequencies, low-frequency-limit interpolation, high-frequency-limit bracketing) — **8 of 8 pass**.

## Files

- `Heffner_Heffner_1990_TableI.R` — reader (snapshot → analysis CSV)
- `Heffner_Heffner_1990_TableI.csv` — analysis file (32 rows; built by the reader)
- `Heffner_Heffner_1990_TableI_snapshot.csv` — frozen snapshot of the whole table as printed (manual; frozen)
- `reference_tables/Heffner_Heffner_1990_TableI_definitions.csv` — variable definitions
- `reference_tables/Heffner_Heffner_1990_TableI_species_key_proposed.csv` — species key
- `reference_tables/Heffner_Heffner_1990_TableI_footnotes.csv` — table footnotes
- `internal_checks/Heffner_Heffner_1990_TableI_internal_check.R` / `.csv` — cross-item checks

## Validation

Run on the VM against the staged files (no registry passed): **4 PASS** (csv, readme, definitions, frozen_source), **1 FAIL** (tsv — the public TSV is released only at registration), **4 SKIP** (registry_row — no registry passed pre-registration; tsv_name_match; no_trailing_underscore; errata_file_valid — no errata file). This is the expected pre-registration profile.
