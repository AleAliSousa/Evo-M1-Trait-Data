# Nowak_1999_Cebus

Nowak, R. M. (1999). *Walker's Mammals of the World* (6th ed.). Johns Hopkins University Press, Baltimore.

Item: the genus **CEBUS** account, printed pp. 553–555 (volume 1). The account has no species headings: six species are listed under the genus heading (p. 553) and discussed collectively. Page 554 is a photo plate. The next account (SAIMIRI) begins on p. 555.

## Pipeline

```
Walker's Mammals of the World (1999), pp. 553-555
  read in the Internet Archive BookReader (borrowed copy, December 2026)
  -> Nowak_1999_Cebus_snapshot.R  (hand transcription, HOWTO method 5)
       -> Nowak_1999_Cebus_snapshot.csv (frozen; one row per printed page)
  -> Nowak_1999_Cebus.R  (pattern extraction; holds no values of its own)
       -> Nowak_1999_Cebus.csv  (21 statements)
       -> __Public/comparative-data/Nowak_1999_Cebus.tsv
```

## How the values were read

The BookReader page text was taken page by page; two of its misreads were corrected against the page images ("estrus lasts 2–4 days", OCR "24 days"; "C. o. kaapori", OCR "C. 0. kaapori"). Misprints in the book are kept as printed and flagged in the output: the *C. albifrons* home range "110–20 ha.", "quadripeligics", "C. alibifrons trinitatis". Who read the values: AI assistant (Buddy), 2026-12-06. Human visual check of snapshot: Pending human RA.

## What the account does and does not contain

Every row is `data_role = secondary`: Nowak is a compilation, and the reader records the authority he cites in each sentence (`nowak_source`) so the chain can be followed one step further down. For *C. apella* the account states (p. 555, citing Eisenberg 1977 and Hayssen et al. 1993): estrous cycle 16–20 days, estrus 2–4 days, gestation 180 days, birth weight about 200–250 g, lactation 9 months; and a captive longevity of more than 45 years (Marvin L. Jones, pers. comm. 1995). It gives **no** age at sexual maturity or first reproduction for *C. apella* (the only maturity sentence is for *C. capucinus*: females 4 years, males 8 years, Oppenheimer 1969), **no** weaning age for any *Cebus* (lactation length is the closest statement), and litter size only at genus level ("normally a single young").

A cross-publication check of these statements against the *C. apella* rows of Ernest (2003) and the AnAge entry — both of which cite this book — was run with the pilot build (December 2026); per the repo's placement rule its results live with the restricted cross-publication checks, and this README keeps only the pointer.

## Registration

The book has no `__ReadMe.xlsx` row yet. `registry_changes_nowak1999.csv` in this folder prepares one row (Item number "Cebus") for the owner's registry_apply run; until it is applied, the TSV is written under the item name.
