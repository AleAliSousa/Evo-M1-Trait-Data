# Muchlinski__2010

Muchlinski, M. N. (2010). A comparative analysis of vibrissa count and infraorbital foramen area in primates and other mammals. *Journal of Human Evolution*, *58*(6), 447–473. https://doi.org/10.1016/j.jhevol.2010.01.012

Primary-data candidate **M02** of `_Evo-M1 primary-data candidates (updated 2026-12-04).xlsx`. The paper PDF (held in the private source repository: `Muchlinski__2010/Muchlinski-2010-A comparative analysis of vibr.pdf`, Elsevier publisher PDF, 27 pp. = printed pp. 447–473, complete) was supplied by the owner on 2026-12-09 and verified against the sheet's citation from its title page before building — author, title, journal, volume, pages and the printed DOI all match the sheet exactly. (On origin/main the owner's copy sits in a folder spelled `Muchlinksi__2010/`; this item folder follows the standard author–year form regardless.)

The sheet asks for the paper's primary data — "Vibrissa counts and infraorbital foramen area from museum specimens" (mammals from 25 orders; measure types count and area in mm²) — as one proposed item `Muchlinski__2010_vibrissaeIOF`. The paper prints the two datasets as two separate tables with different materials and samples, so the build follows the programme's two-items-per-paper precedent (West 1990; Beecher 1974; Heffner 1983) and builds one item per table; the sheet's combined name and its Item number "vibrissae IOF" are superseded by the split, with Item numbers "Table 1" and "Table 2".

## Items built

- **Muchlinski__2010_Table1** — Table 1 (printed pp. 450–459): infraorbital foramen (IOF) area and cranial length–width geometric mean (GM) for 523 printed species rows of adult osteological museum specimens. 4,103 analysis rows (each species × the printed statistics: mean / minimum / maximum / SD for IOF area and for GM), all primary.
- **Muchlinski__2010_Table2** — Table 2 (printed pp. 460–464): macro- and micro-vibrissa counts for 237 printed species rows of fluid-preserved cadavers. 1,819 analysis rows (each species × the printed statistics for the two counts), all primary.

## Not built

- **Table 3** (printed p. 466): Wilcoxon rank-sum test results (significance and Z-scores by order) for relative IOF area and relative vibrissa counts — derived statistics only, no species data. Not built and not snapshotted, following the programme's treatment of derived-statistics tables (the Pillay Table 2 precedent). The regression equations, correlation coefficients and significance tests in the text and Figs. 2–8 are statistics computed from Tables 1 and 2 and are likewise not built; the figures plot the tabled values and are not digitised.

## New-axis term definitions (proposed)

The sheet's check for this candidate is "New axis: agree term definitions first" — touch periphery is a new somatosensory axis that the sensory merge does not yet cover. The definitions are therefore **proposed** in each item's `reference_tables/<item>_definitions.csv`, from the paper's own Materials and methods (printed p. 449): *macro-vibrissae* are the long, laterally oriented mystacial vibrissae; *micro-vibrissae* are the short hairs just above the upper lip; counts are unilateral (one side of the face), with a rete ridge collar counted as a surrogate where the vibrissa had fallen out. *IOF area* is the cross-sectional area of the infraorbital foramen measured from a sectioned mould, in mm², used as a proxy for vibrissal innervation — with the paper's own cautions that the foramen also serves other maxillary mechanoreceptors and that in hystricomorphous and myomorphous rodents part of the masseter passes through it. *GM* is the cranial length–width geometric mean, the paper's body-size proxy. Owner agreement on these terms is still needed before the axis is merged.

## Provenance in one paragraph

All 5,922 rows are primary: both tables report measurements and counts made for this study on museum specimens and first published here, and no value in either table is attributed to an earlier publication. The two tables use different materials (adult skulls vs fluid-preserved cadavers, adults and sub-adults pooled) and different samples, so their species statistics must not be pooled as if from one sample. Both tables' printed statistics are internally inconsistent in documented ways (caption species/specimen counts that do not match the tables as printed; printed means outside their printed ranges; many printed SDs above the mathematical maximum for the printed n and range) — every value is kept exactly as printed and the item READMEs and reader warnings enumerate the cases.

## Overlap check

No Muchlinski__2010 item is registered, and no values from this paper are held in the compiled dataset (checked 2026-12-09 against the repo clone: the only Muchlinski hits are to Muchlinski & Rybak 1978 and Muchlinski 1988, different works, and the sensory compilations carry no IOF area or vibrissa counts from this source). Nothing built here double-counts.

## Status

Built 2026-12-09 (Buddy): manual snapshots transcribed from rendered page images (220 dpi; no OCR/text layer used as numerical authority), R readers run on the VM, in-reader table checks pass with the documented warnings (see the item READMEs). Registration is pending: the registry rows are supplied in `Muchlinski__2010_registry_rows.csv`; the public TSVs are withheld by the readers until the items are registered and Item encoded is recalculated. Human visual check of snapshots: **Pending human RA**.

Internal checks: `Muchlinski__2010_internal_checks.R` in this folder runs the documented best-data checks over both items (structural integrity, value-level consistency, duplication/identity, CLEAN / FLAGGED-IMPOSSIBLE / FLAGGED-DOCUMENTARY classification) and writes `Muchlinski__2010_internal_checks_report.md` alongside itself; run it with `Rscript Muchlinski__2010_internal_checks.R`.
