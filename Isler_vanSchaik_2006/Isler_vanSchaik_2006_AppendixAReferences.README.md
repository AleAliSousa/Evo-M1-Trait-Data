# Isler_vanSchaik_2006_AppendixAReferences

Isler, K., & van Schaik, C. P. (2006). Metabolic costs of brain size evolution. *Biology Letters*, 2, 557–560. https://doi.org/10.1098/rsbl.2006.0538

Electronic Appendix A ("Brain mass data"), References subsection (supplement `rsbl20060538supp1.pdf`, p. 1): the 14 published sources the paper's 313-species brain/body compilation was taken from. Provenance only — no numeric data; every row carries `data_role = "info"`. Data role of every listed source: secondary relative to this paper.

## Pipeline

```
rsbl20060538supp1.pdf (p. 1)
  -> Isler_vanSchaik_2006_AppendixAReferences_snapshot.R
       -> Isler_vanSchaik_2006_AppendixAReferences_snapshot.csv (frozen)
  -> Isler_vanSchaik_2006_AppendixAReferences.R
       -> Isler_vanSchaik_2006_AppendixAReferences.csv
       -> __Public/comparative-data/10.1098%2Frsbl.2006.0538_AppendixAReferences.tsv
```

## How the values were read

The supplement's embedded text layer corrupts the bibliography's words (its "rn" glyph pair drops out: the layer extracts "Bernard" as "Be a d"), so the snapshot script uses the text layer (poppler via pdftools) only for structure — the "References" heading, the 14 entry starts at the margin, entry order, and each entry's year — and for parsing the Appendix A prose source list. The entry text is hand-transcribed from the rendered page (200 dpi, 2026-12-06), one string per printed line, and the script asserts the transcription against the layer (14 entries, same order, same years) and against the prose list (the set of `ref_key`s built from the bibliography equals the set parsed from the prose "as well as from …" list: 14 = 14). Misspellings are kept as printed ("artiodacytles"). The reader's one join repair is line-break hyphenation ("23-" / "36." → "23-36"); a hyphen ending any other printed line (Oboussier's "Hirn- und") is kept with its space.

Who read the values: AI assistant (Buddy), 2026-12-06, from a 200-dpi render of p. 1, checked as above. Human visual check of snapshot: Pending human RA.

## Check against the folder's earlier extraction

The folder already held `Isler_vanSchaik_2006_AppendixA_references.csv`, a one-off PyMuPDF extraction made 2026-10-30 (see the folder NOTE). The reader compares its output against that file's 14 bibliography rows: **ref_keys match; citations match** (verified 2026-12-06). That file's three further rows — the two unpublished databases (R. D. Martin; G. M. Mace) and the authors' own millet-seed cranial capacities — have no bibliography entry and are not part of this item; they remain documented in the folder README and NOTE.

## Registration

The paper's `__ReadMe.xlsx` row currently has no Item number. The reader therefore names the TSV by the derived code `10.1098%2Frsbl.2006.0538_AppendixAReferences` and says so when run. Setting the row's Item number to `AppendixAReferences` registers the item under exactly that code. This item supersedes the "no `_references.csv` keyed to data rows can be built" part of the folder NOTE's documented skip (2026-10-30): the references are keyed to the compilation as a whole (`cited_in_column = "brain_and_body_mass_sources"`), not to species rows.
