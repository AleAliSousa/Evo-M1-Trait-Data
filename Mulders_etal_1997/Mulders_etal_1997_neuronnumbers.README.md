# Mulders_etal_1997_neuronnumbers

Mulders, W. H. A. M., West, M. J., & Slomianska, L. (1997). Neuron numbers
in the presubiculum, parasubiculum, and entorhinal area of the rat.
*Journal of Comparative Neurology*, 385(1), 83–94.
https://doi.org/10.1002/(SICI)1096-9861(19970818)385:1<83::AID-CNE5>3.0.CO;2-8
(PMID 9268118)

## Source

The Wiley publisher PDF held in the private source repository: `Mulders_etal_1997/Mulders-1997-Neuron numbers in the presubiculu.pdf`
(`Mulders-1997-Neuron numbers in the presubiculu.pdf`, 12 pp. = printed
pp. 83–94, complete; supplied by the owner 2026-12-09). The DOI above is
confirmed by the publisher's own download stamp printed on every page of
the PDF ("10.1002/(SICI)1096-9861(19970818)385:1<83::AID-CNE5>3.0.CO;2-8"),
which settles the candidates workbook's "confirm at build" note.

This item builds **Table 1** (printed p. 90), "Total Number of Neurons in
Rat Hippocampal Formation and Retrohippocampal Region (Unilateral values
in millions)": for each of 14 regions, the optical-fractionator estimate
N and its coefficient of error CE for five rats (Animals 1–5), plus a
Means block (N, CV, CE). Both tables on the page were transcribed by hand
from the rendered page image (300 dpi); no OCR/text layer was used as
numerical authority.

The animals are **five 30-day-old female Wistar rats** — juveniles, not
adults — and they are the *same five animals* used by West et al. (1991):
the sections were originally prepared for that study (Materials and
methods, printed p. 84). Estimates are **unilateral** (one hemisphere);
the paper does not state which side.

## What is built

The whole of Table 1's N values, under the owner's no-partial-tables
rule: **84 rows** = 14 regions × (5 animal estimates + 1 printed mean).
Values are converted from the printed millions to neuron counts
(× 1,000,000); the printed millions are preserved in the frozen snapshot.
The CE and CV columns are derived precision statistics: they are
retained in the snapshot and verified by in-reader recomputation (below),
not built as rows.

### Provenance split (per row)

Table 1 is a composite, and the rows are flagged accordingly:

- **Primary (45 rows)** — the animal estimates for the nine
  retrohippocampal regions (Presubiculum II/III, Parasubiculum II/III,
  Pre- and parasubiculum V/VI, MEA II, MEA III, MEA V/VI, LEA II,
  LEA III, LEA V/VI), measured for this study and first published here.
- **Derived statistic (10 rows)** — the nine retrohippocampal printed
  Means rows (author-computed means of the primary estimates), plus the
  Subiculum Means row: Table 1 footnote 2 states that the average
  subiculum neuron number printed in West et al. (1991) was
  miscalculated, so the printed mean of 0.300 million is a corrected
  statistic first published here, over secondary inputs.
- **Secondary (29 rows)** — the animal estimates and printed means for
  the five hippocampal-formation regions (Granular layer, Hilus, Regio
  inferior (CA3), Regio superior (CA1), Subiculum), re-reported in
  Table 1 from West et al. (1991) — footnote 1: "Data taken from West
  et al., 1991"; Results (p. 89): the table "also includes the estimates
  … in the same rats (West et al., 1991)" to facilitate comparison. Two
  qualifications are stated on every affected row: the CEs printed here
  were **recalculated for this paper** (Matheron's quadratic
  approximation with the nugget effect, West et al. 1996) and are
  slightly higher than in West et al. (1991); and the subiculum mean was
  corrected here (above).

The transitional entorhinal area (trEA) is included in the LEA estimates
and the modified entorhinal area (modEA) in the MEA estimates; this is
stated in the provenance of the affected rows.

## Verification (in-reader, in memory; nothing written to a file)

- **Means N.** The printed Means recompute from the printed animal
  values within ±0.0005 million for 12 of 14 regions. Two exceptions
  exceed what rounding of the printed animal values allows — Granular
  layer (recomputed 1.198 vs printed 1.200) and Pre- and parasubiculum
  V/VI (0.2198 vs 0.218) — consistent with the means having been
  computed from the unrounded estimates. Values are kept as printed.
- **CV.** The paper defines CV = S.D./mean. Recomputed with the sample
  S.D. of the printed animal values, the nine retrohippocampal CVs
  agree within 0.011; the five West et al. (1991) CVs run systematically
  higher than the recomputation by 0.004–0.020 (largest: Regio superior
  (CA1), recomputed 0.170 vs printed 0.19) — the printed statistics were
  computed from unrounded estimates and, for the hippocampal block,
  inherited from West et al. (1991). Values are kept as printed.
- **Means CE.** The printed Means CE equals the root-mean-square of the
  five animal CEs for all 14 regions at printed precision (largest
  deviation 0.005, Presubiculum II/III), identifying it as the RMS of
  the individual estimates' CEs.
- **Abstract.** The abstract's nine rounded means agree with Table 1's
  printed Means for all nine retrohippocampal regions.
- **Table 2.** Every column of per-section counts sums *exactly* to the
  printed ΣQ⁻ row (9/9 columns), and Table 2's N row reproduces
  Table 1's Animal 4 column at printed precision for 8 of 9 regions.
  The exception is LEA III: Table 2 prints N = 98,493 (0.098 million)
  where Table 1 prints Animal 4 = 0.099 million — a one-unit
  last-digit inconsistency between the two tables as printed; both are
  kept as printed. Table 2's N also agrees with ΣQ⁻ × the printed
  combined sampling factor to within 35 neurons in every region (the
  printed factor is rounded; the estimates use each animal's measured
  section thickness).

## Not built

- **Table 2** (printed p. 90) is snapshotted whole
  (`Mulders_etal_1997_Table2_snapshot.csv`) but not built: it is the raw
  per-section disector count (Q⁻) and the sampling parameters for one
  animal (Rat 4) — the working behind Table 1's Animal 4 column, not
  neuron-number estimates in their own right.
- The trEA/modEA percentage contributions printed in prose (Results,
  p. 90: trEA layers II, III, V/VI = 14%, 15%, 19% of the LEA layer
  totals; modEA layers III, V/VI = 16%, 8% of the MEA totals) are
  derived percentages, not neuron numbers.
- The Discussion's rat–human comparison (over human data from other
  papers) is not built. An erratum (J. Comp. Neurol. 400:145, 1998)
  touches that comparison; per the candidates workbook's pre-build
  check it revises only the rat–human comparison and the rat counts of
  Table 1 stand. The erratum itself was not in hand for this build and
  has not been independently read.

## Overlap

Checked 2026-12-09 against the compiled dataset on origin/main
(264,627 datapoint rows, extracted from the git object store because the
compiled TSV exceeds local file-size limits): **zero** rows cite
Mulders et al. 1997 in any field, and West et al. (1991) is likewise
absent — the secondary hippocampal rows duplicate nothing held, and no
Mulders values are held second-hand. Piguet et al. (2018) Table 3 relays
these rat means (with Merrill et al. 2001), but that table was not built
in the `Piguet_etal_2018` item (only its Table 2 was), so the means are
held nowhere else and no value-level cross-check against Piguet is
possible from held data. The candidates sheet's note of a rat MEA layer
II value via Gatome et al. (2010) appears to be mistaken: the held
`Gatome_etal_2010_a` item contains bat entorhinal data only (no rat rows
in the compiled dataset).

## Validation

`validate_dataset_item()` (run 2026-12-09 against the repo clone's
current registry): PASS on csv, readme, definitions, frozen_source,
tsv_name_match and no_trailing_underscore; FAIL only on tsv (not yet
released) and registry_row (not yet registered) — the expected
pre-registration profile; errata_file_valid SKIP.

The reader withholds the public TSV until the item is registered in
`__ReadMe.xlsx` (or `__ReadMeAddON.xlsx`) and the registry has generated
its Item encoded value; on registration, re-run the reader to release
the TSV. The registry's encoded identifier for this DOI (which contains
parentheses, colons and angle brackets) is whatever the registry formula
generates; the value in the staging registry rows is a proposal only.
