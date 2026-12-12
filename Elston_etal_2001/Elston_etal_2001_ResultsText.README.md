# Elston_etal_2001_ResultsText

**Item name** `Elston_etal_2001_ResultsText` · **Item number** `Results Text` · **Item encoded** `10.1523%2FJNEUROSCI.21-17-j0002.2001_ResultsText` — *derived, awaiting registration*
(the item is not yet in `__ReadMe.xlsx`; the code was derived as the registry formula would build it,
DOI with `/` percent-encoded + `_` + item locus. Paste `Elston_etal_2001_ResultsText_registry_row.xlsx`,
run `_tools/file_list.R`, and rename the TSV if the registry resolves a different code.)

Elston, G. N., Benavides-Piccione, R., & DeFelipe, J. (2001). The pyramidal cell in cognition: a
comparative study in human and monkey. *The Journal of Neuroscience*, 21:RC163 (1-5).
<https://doi.org/10.1523/JNEUROSCI.21-17-j0002.2001>

**Item full original title:** estimates of the number of spines in the basal dendritic arbor of the
"average" layer III pyramidal cell, printed in RESULTS (last paragraph, p. "3 of 5") and, for 6 of the
9 values, in the Figure 3 legend.

## Source

PDF held in the private source repository: `Elston_etal_2001/Elston-2001-The pyramidal cell i.pdf` (the same PDF as `Elston_etal_2001_Table1`).
Table 1 of the paper prints branching, field area and spine density, not these totals, so they are a
separate item.

## Pipeline

```
Source (PDF)
  -> Elston_etal_2001_ResultsText_snapshot.R   writes the frozen snapshot (refuses to overwrite a differing copy)
  -> Elston_etal_2001_ResultsText_snapshot.csv 15 rows: 9 RESULTS values + 6 Figure 3 legend values, as printed
  -> Elston_etal_2001_ResultsText.R            reads only the snapshot; checks; writes
  -> Elston_etal_2001_ResultsText.csv          9 rows, species x region
  -> __Public/comparative-data/10.1523%2FJNEUROSCI.21-17-j0002.2001_ResultsText.tsv
```

## Who read the values, when, and how it was checked

The snapshot script reads the sentences from the PDF text layer with pdftools (no value is typed in a
script) and takes each value from the sentence that prints it, with the species and region words as
printed. Built by an AI assistant (Claude) on 2026-12-03 and checked against a render of PDF page 3.

### Constructed snapshot

One row per printed value, in printed order: `text_row`, `page`, `location`, `passage_as_printed`
(the whole sentence), `value_printed` (with its printed thousands comma), `units_printed` (none
printed: a count of spines), `species_as_printed` (humans / macaques / marmosets / human / macaque /
marmoset), `region_as_printed` (PFC / frontal lobe / prefrontal cortex / temporal lobe / occipital lobe)
and `context_as_printed` (the sentence that says what the number is).

## Table checks

`Elston_etal_2001_ResultsText.R` checks, and reports pass / mismatch:
1. the 6 Figure 3 legend values equal the RESULTS values;
2. "cells in the PFC of humans and macaques ... were considerably more spinous than those in the temporal lobe";
3. "In marmosets, however, cells in the frontal lobe ... were considerably less spinous than those in the temporal lobe";
4. "In all three species, cells in the temporal lobe were more spinous than those in the occipital lobe".

All 4 pass.

## Data role

**Primary**, the paper's own estimates (branching x spine density over the basal arbor of the average
cell). Two relationships to other Elston reports are recorded for the one route
(`__compiled/point_decisions.csv`, owner rule of 3 December 2026):
- the macaque prefrontal value (8766) is the estimate Elston (2000) printed for the same 29 area-10
  cells (`Elston__2000/Elston__2000_species_evidence.md`); Elston 2000 is the original;
- Elston et al. (2006) Table 1 re-prints all of these values with footnote t (= this paper).

## Regions

The Methods name the regions sampled: "the second visual area (V2)", "ventromedial inferior temporal
(area 21/TEa/ITr)" and "the anterior frontal lobe (Brodmann's area 10)". The text calls the frontal
values "PFC" (humans, macaques) and "frontal lobe" (marmosets); `Region` is written as in Table 1
(Occipital / Temporal / Prefrontal) so both items map alike. Served labels (owner, 3 December 2026):
`V2_`, `temporal_` and `PFC_area10_pyramidal_L3_spine_count [LYinj] (count)`.

## Species names

Written as in Table 1 (Marmoset / Macaque / Human) so the paper's rows in
`_keys/General/species_key.csv` (source_publication `Elston_etal_2001`) resolve them: Marmoset ->
*Callithrix jacchus*, Macaque -> *Macaca fascicularis* (the Methods name both).

## Human visual check of snapshot

Pending (owner).
