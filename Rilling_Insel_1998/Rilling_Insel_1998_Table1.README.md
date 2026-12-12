# Rilling and Insel (1998), Table 1

Table 1 on journal p. 309 (PDF page 2) reports species means and standard
errors of the mean (SEM) for body weight, brain volume and cerebellum volume.
The eleven rows describe 44 subjects. Source paper (held in the private source repository: `Rilling_Insel_1998/rilling_insel_1998.pdf`)

## Frozen evidence

The [snapshot](Rilling_Insel_1998_Table1_snapshot.csv) retains the caption,
headings, species order, male and female counts, mean ± SEM expressions and
the footnote defining M and F. The capture script reads the PDF text layer.
It converts the font's space glyph to a space and leaves the printed numbers
and their precision together. The older PDF-to-Excel export also contains
printed Table 1 on the worksheet named `Table 2`, rows 1–14.

## Analysis

Each row represents one species. `species_abbrev` links to the species label
in the snapshot. The reader expands that label, parses the sex counts, and
splits each printed mean and SEM into separate numeric fields. Body weights
are in kg and volumes in cc. [Field definitions](reference_tables/Rilling_Insel_1998_Table1_definitions.csv)

From the repository root, the first command verifies or creates the frozen
capture. The second rebuilds the local CSV and the registry-named public TSV.

```sh
Rscript --vanilla Rilling_Insel_1998/Rilling_Insel_1998_Table1_snapshot.R
Rscript --vanilla Rilling_Insel_1998/Rilling_Insel_1998_Table1.R
```

On 2026-12-02 the assistant compared the capture with the published table
and the earlier workbook, then reproduced the existing CSV and TSV byte for
byte. Human visual signoff remains open.
