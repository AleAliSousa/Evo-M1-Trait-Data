# Iwaniuk et al. 2001 — Table 1 (order-level EQ and play)

Iwaniuk AN, Nelson JE, Pellis SM (2001). *Do big-brained animals play more? Comparative analyses
of play and relative brain size in mammals.* J Comp Psychol 115(1):29–41.
doi:10.1037/0735-7036.115.1.29

Full table title: **"Table 1. Encephalization Quotients (EQs) and Play Scores for 15 Mammalian
Orders."** Order-level summary (15 rows). Not related to the Heffner digital-dexterity data —
this paper is about play behaviour and relative brain size.

## Source → Snapshot
PDF (paywalled); Table 1 entered by hand into `Iwaniuk_etal_2001_Table1_snapshot.xlsx` (frozen).

## Data readable
`Iwaniuk_etal_2001_Table1.R` → `Iwaniuk_etal_2001_Table1.csv` (**use this**). Columns defined in
`reference_tables/Iwaniuk_etal_2001_Table1_definitions.csv`.

## Note
`Order` is a taxonomic order, not a species — this table has no binomial `Species` column
(species-level play data are in Tables 2–4).

Pipeline: Source → Snapshot ✅ → Data readable ✅ → Online database ✅
(`10.1037%2F0735-7036.115.1.29_Table1.tsv` in `__Public/comparative-data/`)

## Source-layout context repair (2026-11-28)

Restored the printed Table 1 caption above the three-column grid. The R reader skips the caption rows and the 15-row analysis CSV is SHA-identical. Run `Rscript --vanilla Iwaniuk_etal_2001/Iwaniuk_etal_2001_Table1.R` from the repository root. This is an assistant source check, separate from human signoff.
