# Pasted registry rows show "‚Äì" or "¬±" instead of "–" or "±"

## What you see

> Rows pasted into `__ReadMe.xlsx` from a `<Paper>_registry_rows.csv` show
> `69‚Äì82` where the citation has `69–82`, `¬±` for `±`, `√ó` for `×`, `‚Äô` for `’`.

The snapshot date in column S shows a number (46360) or a date in the Mac's own
format instead of the text `2026-12-04`.

## Why it happens

Confirmed (4 Dec 2026). The CSV is UTF-8 **without a byte-order mark (BOM)**, and
Excel for Mac opens such a file as Mac Roman. Each multi-byte UTF-8 character then
becomes two or three Mac Roman characters: the en dash (bytes E2 80 93) becomes
`‚Äì`, the plus-minus sign (C2 B1) becomes `¬±`. Rows copied from that window carry
the garbled text into the registry. Excel also turns a text date such as
`2026-12-04` into a date when it opens a CSV.

A CSV written with a BOM ("UTF-8 with BOM", Python `encoding="utf-8-sig"`) opens
correctly. Since 4 Dec 2026 the assistant writes every `<Paper>_registry_rows.csv`
with a BOM.

## Check (read-only)

```bash
python3 _troubleshooting/check_registry_text_encoding.py                 # __ReadMe.xlsx
python3 _troubleshooting/check_registry_text_encoding.py Paper/Paper_registry_rows.csv
```

For a workbook it lists every text cell with garbled characters, with the repaired
text beside it, and every snapshot-date cell stored as a number or date. For a CSV it
also says whether the file has a BOM. It never writes a file. A repair is suggested
only when the garbled run decodes to ordinary characters (accented letters, Greek,
punctuation, symbols), so real text such as `l’état` or a square-root sign `√` is
left alone. It needs `openpyxl` (in the base conda environment).

## Fix

1. Back up first: a timestamped copy of `__ReadMe.xlsx`, outside the public repository.
2. Close the workbook in Excel for Mac and let OneDrive finish syncing.
3. For each cell the check lists, replace the text with the repaired text it prints
   (in Excel, or ask the assistant to edit the cells in Excel for the web).
4. For a snapshot date stored as a number, format the cell as Text, then type the
   date again as `YYYY-MM-DD`.
5. Run the check again: it should list nothing.

To paste new rows safely, use a CSV with a BOM. Without one, import it with
**File > Import > CSV file > File origin: Unicode (UTF-8)**, or copy the rows from a
text editor.

## Don't

- Don't Find-and-Replace single characters such as `√` or `¬` across the workbook:
  a real `√` stands in the Flags possible column of at least one row. Replace only
  the cells the check lists.
- Don't retype a date into a cell formatted as a date: Excel converts it again.
- Don't re-save a registry-rows CSV from Excel as "CSV (Comma delimited)". That format
  is not UTF-8 and loses characters such as `ć` and `μ`. If you must re-save, choose
  "CSV UTF-8".

## History

- **2026-12-04**: seven rows pasted that evening (rows 1389–1395) came from CSVs
  without a BOM. They were West & Slomianka 1998, Piguet et al. 2018 and Campi &
  Krubitzer 2010, plus Bertrand et al. 2021.
  - 9 cells were garbled: the citation in column A of five rows (`‚Äì`), Q1391
    (`5.3‚Äì9.4 y`), X1395 (`06‚Äì134`), Y1395 (`¬±` twice) and AD1395 (`¬±`).
  - S1389:S1395 held the date serial 46360.
  - The Bertrand et al. 2021 rows (1392–1393) had no garbled characters.
  - Rows 1–1388 had no garbled text either.
  - Repaired the same evening in Excel for the web: repaired cells carry the light-blue
    assistant fill, and S was set back to the text `2026-12-04`.
  - Later registry-rows CSVs are written with a BOM.
