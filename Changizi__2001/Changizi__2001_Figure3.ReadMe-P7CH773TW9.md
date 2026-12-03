# Changizi 2001 — Figure 3

Changizi MA (2001). *Principles underlying mammalian neocortical scaling.* Biol Cybern 82(3):207–215.
doi:10.1007/s004220000205

Figure 3 title (see `__ReadMe.xlsx`): **log10(number of cortical areas) vs log10(neocortical grey-matter volume)**

## Source → Snapshot
The 12 (x, y) points are given only in the **Fig. 3 caption**, not as a printed table, so they were
transcribed by hand to `Changizi__2001_Figure3_snapshot.csv` (column `Species` holds the **common
name**, then `log brain volume`, `log # areas`). Frozen/archival — all cleaning happens in the `.R`.

## Data readable
`Changizi__2001_Figure3.R` → `Changizi__2001_Figure3.csv` (**use this**). It unlogs the two axes
(`10^log`: brain volume truncated to avoid false precision; discrete area count rounded to the nearest integer) and adds a binomial **`Species`**
column. Columns are defined in `reference_tables/Changizi__2001_Figure3_definitions.csv`.

## Species note (DONE)
The caption gives **common names only**. Following the repo policy for common-name tables
(`__merging_volumes/SPECIES_STANDARDIZATION_PLAN.md` §3), a binomial **`Species`** column was added
and the printed labels kept in **`common_name`**. Every mapping is recorded, with its basis, in the
reviewable **`common_name_to_species.csv`** (for sign-off):

- **collection_match** to Finlay et al. 2006 Table 6.1 (the sibling dataset, same Kaas/Krubitzer
  mapping literature): hedgehog→*Erinaceus europaeus*, tenrec→*Echinops telfairi* (also stated in
  Changizi's text), opossum→*Didelphis marsupialis*, quoll→*Dasyurus hallucatus*,
  marmoset→*Callithrix jacchus*, cat→*Felis catus*, owl monkey→*Aotus trivirgatus*,
  macaque→*Macaca mulatta* (Finlay's "Rhesus Macaque").
- **research_model / cited source**: star-nosed mole→*Condylura cristata* (Catania & Kaas),
  echidna→*Tachyglossus aculeatus* (Krubitzer et al. 1995 monotreme map), squirrel→*Sciurus
  carolinensis* (Krubitzer 1995, which Changizi cites), human→*Homo sapiens*.

All resolved names except *Tachyglossus aculeatus* are already in `_keys/species_reference.csv`
(this table is not part of any merge, so the reference was not modified).

Pipeline: Source → Snapshot ✅ → Data readable ✅ → Species note ✅ → Online database ✅

## Figure scope and replot check (2026-11-28)

The caption prints 11 plotted animal coordinates and one hypothetical human value, `(6.13, 1.70)`, introduced in prose as an added point that would change the slope. The human value is faithfully retained in the snapshot and item CSV, but the original plotted panel stops at x = 5.5 and does not show it. The separate replot therefore displays the 11 source markers and leaves the hypothetical human off panel.

Run `Rscript --vanilla Changizi__2001/Changizi__2001_Figure3_replot.R` from the repository root to read the item CSV and save `Changizi__2001_Figure3_replot.png`. The assistant checked the caption values, marker positions, log10 axes and 11-point shape against PDF p. 5. The published regression line is omitted; text labels in the replot can overlap at close points. Human visual signoff remains pending.

## Internal inverse-log check (2026-11-28)

The printed `log_n_areas` values are rounded log10 counts. The previous reader used `trunc(10^log_n_areas)`, which biased four counts downward (star-nosed mole 3 instead of 4, quoll 10 instead of 11, marmoset 21 instead of 22, cat 23 instead of 24). It now rounds the recovered discrete count. The frozen caption snapshot and printed log values were not changed; the item CSV and public TSV were rebuilt, and the existing replot was rerun. Brain-volume back-transforms retain their documented approximate truncation. Human source/snapshot signoff remains pending.

## Common figure-matrix layout (2026-12-01)

The constructed snapshot and analysis tables use the shared figure-matrix conventions: `record_id`, `row_type`, source identities/labels, measurements and uncertainty, source geometry, then quality/provenance fields. Snapshot headers use `snake_case`; unambiguous analysis metadata names are aligned. Existing measurement codes and units are preserved. Local row identifiers are bookkeeping, not patient/specimen identities or cross-item join keys.

Every former local cell and its row position reconstruct exactly through the explicit layout mapping. No extraction, unit conversion, fit, merge, taxon reassignment or measurement correction was performed. Original field names used in older sections map to the current headers in `____TODO/figure_matrix_format_column_map.csv`. Full conventions and compatibility-reader details: `_keys/README_figure_matrix_format.md`.

Commands: `Rscript --vanilla Changizi__2001/Changizi__2001_Figure3.R`; `Rscript --vanilla Changizi__2001/Changizi__2001_Figure3_replot.R`. The reader and standalone replot ran. Replot pixels are identical to the pre-format source-reviewed PNG, so prior documented omissions and source limits still apply. Replots read the extracted item data; they do not extract, fit or merge. The format check is `python3 ____TODO/verify_figure_matrix_format.py`. Human scientific/visual signoff remains pending.

See the [current Figure 3 comparison](Changizi__2001_Figure3.README.md#replot-comparison-for-figure3-on-2026-12-02) for the brain-volume axis, Marmoset panel/caption discrepancy and published regression.
