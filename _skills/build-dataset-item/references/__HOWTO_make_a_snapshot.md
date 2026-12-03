# How to make a snapshot — a guide for RAs

Each dataset item follows **source → frozen representation → analysis CSV/TSV**.
The paper folder holds the evidence and the files that turn it into observations.

| File | Role |
|---|---|
| `<Item>_snapshot.<ext>` or the registry-listed digital-native file | Evidence preserved before cleaning or harmonisation |
| `<Item>.R` | Reads the frozen evidence and writes the local analysis CSV and corresponding public TSV |
| `<Item>.csv` | Observations with the identifiers, units and metadata needed to analyse them |
| `<Item>.README.md` | Source locations, files, extraction method, transformations, checks and omissions |
| `reference_tables/<Item>_definitions.csv` | Definitions of the analysis fields |

## Frozen evidence by source

| Source | What a reviewer should be able to check |
|---|---|
| Table or structured list (printed) | Trace each value to its row or entry, including any heading, unit, qualifier, footnote or citation that applies to it. Keep the published arrangement as closely as practical. |
| Table or structured list (digital-native) | Identify the untouched file and the sheet, range or records used. For a database export, record the release, retrieval date and any query or filters used. |
| Figure | Locate each extracted series or mark in the specified panel. Preserve source order, scales, units and extraction evidence. Run the replot and compare it with the figure. |
| Text | Find the wording and location supporting each claim. Keep qualifiers and link all contributing passages to their observation. |

The analysis table may have different rows, fields or units. Keep a reproducible
route from each analysis observation back to its frozen evidence.
[Analysis build guide](__HOWTO_build_a_dataset_file.md)

## When the source layout carries meaning

Ask what a reader needs to identify a value. A column heading can supply its
unit, a heading spanning several rows can name the group, and indentation can
show that an entry continues the species account above it. Preserve these
relationships, the reading order and meaningful blanks in the snapshot. The
analysis reader can then repeat an inherited label on each observation.

**Hayssen et al. (1993)** organise their species accounts as a printed structured
list. On p. 51, the value of 423 days for *Choloepus didactylus* appears under
*INTERLITTER INTERVAL*. Keep the entry with its range (361–622 days), sample size
(14), qualifier (`yg dies`) and reference number (2940). Keep indented
continuations with the species they belong to, even where the name is printed
only once. [Hayssen species accounts](../../../Hayssen_etal_1993/Hayssen_etal_1993.README.md)

**AnAge** is a database distributed as a tabular export. Within the downloaded
Build 15 file, the `HAGRID` record ID and the field name identify a value even
if the analysis changes the row order. Freeze `anage_data.txt` untouched and
record the build and retrieval date. For a subset, also record the query or
filters that selected it. AnAge reassigns IDs between builds, so interpret
each ID within its recorded release. [AnAge export](../../../deMagalhães_etal_2024/deMagalhães_etal_2024_anagedata.txt.README.md)

## Why we bother (the point of it)

The snapshot is the **audit anchor** between the paper and our analysis.

- **Traceability.** A reviewer can find the corresponding source cells,
  figure marks or passages and check the extraction.
- **Separation of "what the paper said" from "what we changed."** Every edit —
  renaming a column, dropping a unit, fixing a typo — happens *after* the
  snapshot, inside the `.R` script. So the changes are visible and reversible.
- **Durability.** Papers, links and supplementary files disappear. The snapshot
  is our own permanent copy. *(We keep a hardcopy snapshot file even when the
  data is also available at a URL.)*
- **Catching the slip a machine cannot see.** Transcription is done by people,
  and the characteristic human error is not a mistyped digit — it is a value
  landing one cell away from where it belongs: reading along row 1 but keying
  into row 2, so a number is quietly attributed to the next species down; or
  picking up the neighbouring column when two columns sit close together, so an
  SE is recorded as a mean. Nothing downstream can detect this. The value is
  perfectly plausible, it parses, it passes every range check, and it is simply
  attached to the wrong animal. **It is caught only by a human looking at the
  snapshot beside the source and seeing that the rows no longer line up.** That
  comparison is the reason row order, column order and blank cells are
  preserved — see *A human must do the comparison*, below.

If the clean data ever looks wrong, the snapshot is how we find out whether the
mistake came from the paper or from our cleaning.

## A human must do the comparison

The snapshot only earns its keep when someone actually puts it next to the
source and reads across. Do this before the item is signed off, and record the
outcome in the `Human visual check of snapshot` column of `__ReadMe.xlsx`. For a
text item, read the supporting passages in context. For a figure, compare the
replot and its extracted records with the published panels. For a structured
list, check continuation lines against their species or group and topic,
especially across a page break. For printed tables use the row checks below.

**Read along rows, not down columns.** Take a printed row, read it left to
right in the publication, and read the same row left to right in the snapshot.
Checking a column at a time is exactly how an off-by-one row shift survives a
review: every value in the column is present and correct, just displaced by one
position, and scanning a single column makes that look fine.

Dwell on the places where a transcriber's eye can jump:

- **The first and last rows of the table, and either side of a section break**
  (a clade or group heading). A spanning heading row is the easiest place to
  gain or lose one row, after which everything below is misattributed.
- **Rows where a cell is blank, `n.a.` or `—`.** A blank is the commonest cause
  of a shift: the eye skips it, the next value moves up a row, and every value
  below is off by one.
- **Adjacent columns of the same kind** — mean next to SE, N next to n, left
  hemisphere next to right. These swap without ever looking wrong.
- **Rows where the species is repeated**, or where two species have similar
  names. If a value is attributed to the wrong one of a repeated pair, no
  species-level check will notice.
- **Multi-row or merged headers.** Confirm each sub-header still sits under its
  own parent, with blank padding where the parent spans several columns. If a
  spanning header has slid, the whole block beneath it is mislabelled.

A useful tell: pick two or three values at random from the *middle* of the
table, find them in the publication, and confirm the species and the column
heading — not just the number. If a row shift has happened, a midtable spot
check finds it immediately, whereas checking the first row never will.

When the snapshot and the source disagree, do not quietly correct the snapshot.
Decide which kind of error it is and handle it accordingly: a **transcription**
error (ours) is fixed in the frozen file and noted; a **publication** error
(theirs) is kept exactly as printed and recorded as an erratum — see the errata
convention. Never silently overwrite a printed value.

## The one golden rule

**Freeze the snapshot before you clean anything. Do all cleaning in the `.R`
script.**

The most common mistake is saving the snapshot *after* already renaming headers
or stripping symbols — then it no longer matches the paper, and the whole point
(comparison to source) is lost. Capture first, clean second.

**The other way to fake a snapshot: hardcoding.** A `data.frame` typed into the
build script — with cleaned column names, split mean/SEM columns, markers
already converted to flags — written out as `..._snapshot.csv` on every run is
**not a snapshot**; it is the product wearing the snapshot's name, and it leaves
nothing to audit the cleaning against. Identical values or layouts are possible
when an untouched source already suits analysis. Trace the reader's input back
to the publication to establish provenance. A hand transcription is fine (that's method 5 below),
but it must be typed **as printed, into the frozen file**, and the `.R` must
**read** that file — never regenerate it. A `<Item>_snapshot.R` that *builds* a
snapshot from the PDF/HTML source is different and fine: it only saves the captured
hardcopy, and the separate `<Item>.R` then cleans from that file. Snapshot script and item script are never
combined. Identify each item’s constructed snapshot or the specific records it uses in a shared original download.

## Choosing the format (evidence, not product)

**The snapshot is evidence, not product.** Choose the capture that minimizes
transformation between the publication and the file on disk; all
standardization happens later, in the scripted build. Fidelity is measured
against the published page — never against an extraction tool's output.

A format conversion is an edit, and the snapshot exists to precede all edits.
Converting an Excel capture to a "standard" CSV flattens merged headers,
coerces types, and drops footnote marks and formatting that carry meaning —
the file stops being evidence and becomes a derived product pretending to be
one. So there is no standard snapshot *format*, only a standard *rule*, by
source type:

1. **Born digital** — the journal or repository supplies the data as
   `.csv` / `.xlsx` / `.tsv`: the untouched download **is** the frozen copy,
   so a separate snapshot is not always needed. Either:
   - copy-rename it to `<Paper>_<locus>_snapshot.<original ext>`, bytes
     untouched; or
   - keep the frozen download under its original filename, list
     that filename in `__ReadMe.xlsx`
     (`Snapshot filename (only if not <Item name>_snapshot)`), and make sure
     the item's `.R` script reads that file. This is allowed only when the
     data used to make the CSV/TSV are publicly available at a URL without a
     paywall; if the download is paywalled or otherwise not publicly
     retrievable, make the `_snapshot` copy instead.

   In both cases never open-and-resave, never convert. Record the original
   filename, URL and download date in the ReadMe. There is no PDF-to-snapshot
   visual check for such a file: record `Not applicable: tabulated and digital
   already` in the `Human visual check of snapshot` column of `__ReadMe.xlsx`.
   (A check inside the table — build HOWTO §7a — still applies if it has one.)
2. **Printed table or structured list** (PDF or scan) — transcribe it:
   - flat layout → **`_snapshot.csv`** (the default: plain text, diffable);
   - layout that CSV cannot hold losslessly (multi-row or merged headers,
     superscript footnote marks, formatting that carries meaning) →
     **`_snapshot.xlsx`**. Excel here is not a compromise; it is the more
     faithful medium.
3. **Figure or prose** — build a *constructed snapshot* from the marks or
   passages that report the observations (see *Constructed snapshots*, below).

Never add a conversion step to make snapshots uniform: it duplicates the
file — and worse, it leaves two frozen copies, and two frozen sources is one
too many.

## What a printed-table snapshot must keep (fidelity checklist)

Keep everything that is in the printed table, even if it looks messy:

- [ ] **Original column headers** (even long, multi-line, or symbol-heavy ones)
- [ ] **All values exactly as printed** — including units, `×10⁶`-style notation,
      and spaces inside numbers (`47 960`)
- [ ] **Footnote markers** — `*`, superscript letters (`218a`), daggers, etc.
- [ ] **Reference citations** printed in the cells — `[19]`, `(20)`
- [ ] **`n.a.` / `—` / blank** cells, as printed (don't "fix" them yet)
- [ ] **Grouping / header rows** (e.g. clade names that span the table)
- [ ] **Printed totals / sum rows** (keep the label blank if the print has none)
      and percentage columns — the reader uses them to check the table
      (build HOWTO §7a)
- [ ] **Row order** as published — never sorted, never deduplicated
- [ ] **Column order** as published, and **blank padding under a spanning
      header**, so every sub-column still sits beneath its parent
- [ ] **One snapshot row per printed row**, including blank and section rows.
      Dropping an empty row shortens the table and silently shifts every row
      below it against the publication, which is what makes a transcription
      slip invisible.

Cleaning (numbers → numeric, splitting columns, NCBI species names, etc.) comes
later, in the script. Not here.

These last three are not tidiness. They are what makes the side-by-side check
work: if the snapshot has the same rows in the same order and the same columns
in the same order as the printed page, a value that has drifted one cell is
visible at a glance. Reshape the table — sort it, unpivot it, drop the blanks —
and that check is gone, because there is no longer a printed row to compare a
snapshot row against.

## What belongs outside the snapshot

Do not force contextual information into the snapshot if it was not part of the
published table. Keep it accessible elsewhere in the paper folder or collection:

- `reference_tables/<Item>_definitions.csv` defines variables, including acronyms
  or terms that would otherwise be ambiguous.
- `reference_tables/<Item>_references.csv` maps secondary-source keys printed in
  the data to the relevant bibliography entries. Include only references used by
  the item, not the paper's entire bibliography.
- Collection-specific `_keys/` files disambiguate species names and anatomical
  terms. Preserve the name printed by the paper in the analysis data as well.
- If the evidence for an observation comes from prose, freeze the source
  wording and location of each contributing passage. Name that input in
  the README and describe the extraction method.

These resources should be join-ready where practical so species binomials, source
references, definitions, or anatomical mappings can be bound to the analysis data
without changing the faithful snapshot.

## How to make one — methods, best first

1. **Direct download.** If the journal offers the table/supplement as `.xlsx`
   or `.csv`, download it and use that file as the frozen copy. Easiest and most
   faithful. Either copy-rename it to `..._snapshot.<original ext>`, or — only
   when the data are publicly available at a URL without a paywall — keep its
   original filename, list that filename in `__ReadMe.xlsx` and have the `.R`
   read it. In both cases the bytes stay untouched — never open-and-resave or
   convert (see *Choosing the format*).

2. **Web-scrape the publisher's HTML.** Pull the table from the open-access
   HTML version (PMC, journal site) in R with `rvest` — handy when the PDF won't
   extract (e.g. a wide, rotated table). **The scraping goes in its own
   `<Item>_snapshot.R`**, which writes `<Item>_snapshot.csv` *before* any cleaning (the
   cleaning lives in `<Item>.R`), so the scrape is captured as a hardcopy (don't rely on the live URL
   alone). Cross-check against the PDF and note the HTML source in the ReadMe.
   *(Worked example in the repo: `HerculanoHouzel__2015/` Table 1.)*

3. **Extract from a PDF of the paper.** If the table is published in a PDF, write
   a script to use a tool like tabulapdf (R) to extract it programmatically. This 
   works best for text-based PDFs; scanned documents may require OCR (e.g., 
   tesseract). Plain `pdftools::pdf_text` + regex also works well for small
   tables and for values printed in running text — worked example:
   `Jacob_etal_2021/Jacob_etal_2021_extract_snapshot.R` (legacy name; new scripts are `<Item>_snapshot.R`; no values typed in the
   script; anchored printed literals for headers/notes; two-column reading-order
   reconstruction; refuses to overwrite a differing frozen copy). Prefer this
   over manual entry whenever the PDF has a usable text layer.

4. **PDF → Excel (our default for printed tables).** Open the PDF in Adobe
   Acrobat Pro → *Export a PDF → Microsoft Excel Workbook*. Copy/paste the table
   and lightly reformat so it matches the printed layout. Save as
   `..._snapshot.xlsx`.

5. **Manual entry** (when the PDF is a scan or export is garbled). Type it in,
   keeping the original layout. Then double-check it — e.g. ask an AI assistant
   to read the table from the PDF and diff it against your file, and correct any
   mismatches by hand. Record in the ReadMe **who typed it and when** — this
   applies to an AI assistant exactly as to a person: "transcribed by <RA / AI
   assistant> on <date>, verified against the PDF by <how>". A reading step
   that leaves no record is how "hardcoded" numbers happen; the values always
   come from somewhere, and the ReadMe must say where and through whom.

Whatever the method, the result is the same kind of file: a faithful, frozen
copy you can compare to the paper.

## OCR misreadings of species names

A scanned PDF carries an OCR text layer under the page image. Everything that
reads the text layer — Acrobat's export to Excel, `pdftools::pdf_text` or
`pdf_data`, copy and paste — inherits its misreadings. Numbers are usually
caught by range and sum checks; misread letters in a species name are not. The
name still looks like a binomial, and the record quietly becomes a species that
does not exist.

Seen in this repository (2 December 2026; the 20 names of Hayssen et al. 1993
in `Hayssen_etal_1993_accounts.R`, `SPECIES_OCR_FIX`, wave 4):

| The page prints | The text layer reads | Confusion |
|---|---|---|
| *Lepus californicus*, *Diceros bicornis*, *Pteronotus parnellii* | *califomicus*, *bicomis*, *pamellii* | `rn` → `m` |
| *Aplodontia rufa*, *Ochotona rutila*, *Elephantulus rupestris* | *mfa*, *mtila*, *mpestris* | `ru` → `m` |
| *Funisciurus lemniscatus*, *Tamias quadrimaculatus* | *iemniscatus*, *quadrimacuiatus* | `l` → `i` |
| *Lemniscomys barbarus*, *Atherurus macrourus*, *Taphozous perforatus* | *barbarvs*, *macroums*, *perforates* | `u` → `v`, `ur` → `um`, `us` → `es` |

Earlier Hayssen waves also found `ri` read as `h` or `n'`, `l` as `t`, `I` as `l`,
`i` as `!` and `rv` as `n/`.

What to do:

1. **Read species names from the page image**, zoomed in, not from the text
   layer. In a low-resolution scan `rn` can run together on the page itself.
   Then read the word in context: the same name elsewhere in the source, an
   index or a species list.
2. **Use the name register.** After a build, `__compiled/species_name_register.csv`
   marks a name "probably a typing error for …" when no taxonomic authority has
   it (NCBI, MDD, PBDB, GBIF, ITIS) and it is one or two letters from a species
   of its genus. Each such name is a page to look at. The known cases and their
   outcome are in `_keys/species_name_misspellings.csv`.
3. **The page prints the right name: an extraction error.** Correct it where the
   snapshot is made, with the page and what the page prints. Use a declared
   repair in the extraction script, asserted to apply (as in Hayssen's
   `SPECIES_OCR_FIX`). In a hand-made snapshot, correct the cell and note it in
   the README. The snapshot then matches the page.
4. **The page prints the misspelling, or the authors' file has it: a source
   error.** Keep it in the snapshot as printed. Correct the analysis name
   outside the snapshot, through `_keys/species_display_aliases.csv` with the
   note "as printed in <source>". Of the 80 names found on 2 December 2026,
   60 are of this kind. Some are printed misspelt (Mace et al. 1981 *Neotoma
   microps*, Hofman 1985 *Crocidura russala*, Patzke et al. 2015 *Murina
   turbinaris*). The rest are in the authors' own files (de Castro 2025,
   Boddy et al. 2012, Herberstein et al. 2022).
5. **Record who looked, and how.** For example: "page image read at 400 dpi by
   an AI assistant, 2 December 2026". A person's check is recorded separately
   (*A human must do the comparison*).

## Constructed snapshots from figures or prose

For **new prose extractions**, use a consistent matrix in source order. Give each claim
a record ID, source page or section, taxon or group as printed, structure, measure,
value or state, unit, uncertainty and its stated type, sample size and basis,
qualifier, source wording and a precise locator. Where several passages support
one observation, retain the wording and locator of each and link their record
IDs to that observation. Add the citation and evidence
role for comparisons or interpretations. Use separate fields for range bounds when
reported. Preserve explicit negative results and unknowns. Link repeated statements
to the same observation. The shared working example and per-item export are in
[`____TODO/text_snapshot_audit_plan.md`](../../../____TODO/text_snapshot_audit_plan.md).


Sometimes the values are published only in a figure or in running text. The
snapshot is then a table **we** construct — name it by its locus:
`<Paper>_Figure2_snapshot.csv`, `<Paper>_text_snapshot.csv`. Because the
tabular form itself is our work, the extraction method is part of the
provenance and the ReadMe **must** record it:

- **from a figure** — the tool (e.g. WebPlotDigitizer), the calibration
  points, and the axis assumptions;
- **from text** — the source wording and the location of each supporting
  passage, including section and page or another precise locator.

The fidelity checklist still applies to the values themselves (units,
footnote marks, `n.a.` as printed). Everything downstream is unchanged.

For the table **we construct from a figure**, use the common matrix conventions
in `_keys/README_figure_matrix_format.md`: one header row, row identifiers and
roles, consistent source-label/coordinate fields, measurement and uncertainty
columns, and provenance fields. Keep source order, units, precision and panel/
series identity. This does not authorize reshaping a literal printed table or
resaving a source-native author download. Update the item's reader and field
mapping, and run `python3 ____TODO/verify_figure_matrix_format.py`.

For figure data, also add `<Item>_replot.R` in the paper folder. It reads the
extracted item table directly and saves `<Item>_replot.png` there for a quick
shape check against the source. Prefer short, base-R code: preserve source
ordering, panels/series, units and linear/log axes, and draw extracted error
bars when available without assuming their meaning. Do not hardcode values,
smooth/refit, or rerun the extraction or merge. Run and inspect the plot, and
record its command and any omitted source details in the item README; this is
additional QA, not human signoff. See `Itoh_etal_2001/Itoh_etal_2001_Figure2_replot.R`
for an example and `____TODO/figure_replots_handoff.md` for the older-figure backlog.

## File naming

Inside the paper's folder (e.g. `JardimMesseder_etal_2017/`):

```
<Paper>_<Table>_snapshot.csv     # or .xlsx — the snapshot
<Paper>_<Table>.csv              # cleaned data, "use this"
<Paper>_<Table>.R                # snapshot -> clean
<Paper>_<Table>.ReadMe.md        # source + steps
```

`<Table>` is the **locus**: `Table1`, `TableS2`, `Figure2`, `text`, or the
original dataset name for a born-digital download. A born-digital download
used directly as the frozen representation keeps its original filename; that filename is listed
in `__ReadMe.xlsx` and is the file the `.R` reads (see *Choosing the format*).

The ReadMe follows the team pipeline:
`Source → Snapshot → Data readable → (Transpose / Variables / Species notes) →
Online database`. The full, authoritative sequence — and what happens to the
snapshot after this guide — is in **`__HOWTO_build_a_dataset_file.md`** (the old
`Pipeline` sheet in `__ReadMe.xlsx` has been retired in favour of that file).
Copy the format of any existing `*.README.md`.

## Quick self-check for a printed table

- Could someone open my snapshot next to the PDF and compare values easily in the
  same row and column positions?
- Did I keep the headings, subheadings, row order, column order, units, footnotes,
  and reference numbers that matter for interpretation?
- Did I avoid reproducing decorative formatting that does not help comparison or
  preserve meaning?
- Did I keep the printed totals or sum rows, so the reader can check the table?
- Is *every* change to the data written down in the `.R` script (and nothing
  baked silently into the snapshot)?
- Did I save a local snapshot file, even though the data is online?
- Does the `.R` read the independently captured snapshot and document any
  transformation needed for analysis?
- Does my snapshot have **the same number of rows as the printed table**,
  in the same order, blanks and section rows included — so row *n* of the
  snapshot is row *n* of the page?
- Did a human read a few rows **across** against the source, including some
  from the middle of the table, checking the species and column heading and
  not only the number? Is that recorded in `Human visual check of snapshot`?

- Did I read every species name from the page image, not from the PDF's text
  layer? Did I look at each name the build's name register lists as a
  probable typing error (*OCR misreadings of species names*)?

If yes to all of them, the snapshot is proper.
