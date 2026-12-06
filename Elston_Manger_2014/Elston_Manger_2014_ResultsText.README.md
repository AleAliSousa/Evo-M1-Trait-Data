# Elston_Manger_2014_ResultsText

Elston, G. N., & Manger, P. (2014). Pyramidal cells in V1 of African rodents are bigger, more branched and more spiny than those in primates. *Frontiers in Neuroanatomy*, 8, 4. https://doi.org/10.3389/fnana.2014.00004

**Source location.** Values stated in the running text: Methods p.2 (animals, cells injected and included) and Results pp.2–4 (V1 area, basal dendritic tree size, peak branching, peak spine density, total spines, cell-body size). The text adds what Table 1 does not print: SDs/SEs, the n behind each mean, the number of animals and cell-body (soma) areas.

## Files
| file | role |
|---|---|
| `Elston_Manger_2014_ResultsText_snapshot.csv` | frozen snapshot (constructed by hand transcription; no snapshot script) |
| `Elston_Manger_2014_ResultsText.R` | item reader: snapshot → analysis CSV + public TSV; holds `table_checks` |
| `Elston_Manger_2014_ResultsText.csv` | analysis CSV |
| `reference_tables/Elston_Manger_2014_ResultsText_definitions.csv` | data dictionary (10-column schema) |
- Public TSV: `__Public/comparative-data/10.3389%2Ffnana.2014.00004_ResultsText.tsv`

## How the snapshot was made (the reader)
Constructed text snapshot (snapshot HOWTO, prose): one row per printed value (27 records, T01–T27) with section, printed page, the animal as named in the sentence, measure, statistic, value, scale, unit, uncertainty and its stated type, n, and the source sentence. Hand transcription by an AI assistant on 2026-12-03; every value was then located programmatically in the PDF text layer (all 27 found). Source sentences are normalised for superscripts (mm², 10³) and the stray spaces of the text layer. A sentence that supports several values is repeated on each of its records.

## What the item reader does
- Converts “Three hundred and twenty” and “Two hundred and thirty-three” to numbers, applies the printed × 10³ scale to the value and its SD.
- **Units.** Basal dendritic tree areas and cell-body areas are printed as “mm²”; they are µm² (Table 1 heading; a cell body of 170 mm² is impossible). The reader writes µm² and says so in `unit_note`. Spine densities are per 10 µm (Methods).
- Adds the Methods binomials (*Thryonomys swinderianus*, *Tatera branstii* as printed, *Rhabdomys pumilio*).
- Writes 27 rows × 21 columns.

## Table checks
One relation is printed in the Methods: the included cells per species against the stated total. 0 pass, 1 mismatch, 0 not evaluable (Python parity run 2026-12-03; R execution pending).
- **included_cells_sum** — Methods p.2: 108 + 61 + 62 cells per species vs printed total 'Two hundred and thirty-three': printed 233, recomputed 231 (difference -2; tolerance 0). Kept as printed.
The per-species counts (108 + 61 + 62) also match Table 1's n (cross-item check below).

Cross-item check in `internal_checks/Elston_Manger_2014_ResultsText_internal_check.R` (writes `Elston_Manger_2014_ResultsText_internal_check.csv`): every value stated here for the three rodents that Table 1 also prints, read from both snapshots — cells included per species (Methods), V1 area, basal dendritic tree area and the n printed with it, peak branching complexity, peak spine density, total spines, and the n printed with the cell-body areas (tolerance: half a unit of each value's last printed digit; counts exact). Two further rows compare constants typed in the script from the Discussion (not snapshot records) against Table 1: the cane rat's tree area “122.85 × 10³ µm²” (p.5) and the macaque's “743” in “120 × 743” (p.7) — both mismatch, below. 18 pass, 8 mismatch (R run 2026-12-05; the original 24 rows byte-identical to the Python mirror; the two typed-constant rows added the same day, decision (i)).
- **tree_area_cane_rat** — text 123.15 vs Table 1 124.4 × 10³ µm² (difference +1.25; tolerance 0.055). Kept as printed.
- **tree_area_highveld_gerbil** — 63.13 vs 63.3 (difference +0.17; tolerance 0.055). Kept as printed.
- **tree_area_striped_mouse** — 38.55 vs 48.5 (difference +9.95; tolerance 0.055). Kept as printed.
- **peak_branching_cane_rat** — 21.99 vs 21.9 (difference −0.09; tolerance 0.055). Kept as printed.
- **peak_branching_highveld_gerbil** — 17.43 vs 17.5 (difference +0.07; tolerance 0.055). Kept as printed.
- **peak_spine_density_cane_rat** — 26.4 vs 24.6 (difference −1.8; tolerance 0.1); digits transposed in one of them. Kept as printed.
- **typed_discussion_tree_area_cane_rat** — Discussion (p.5) 122.85 vs Table 1 124.4 × 10³ µm² (difference +1.55; tolerance 0.055); the Results text prints a third value, 123.15. Kept as printed.
- **typed_discussion_total_spines_macaque** — Discussion (p.7, repeated p.8) “120 × 743” vs Table 1's 734 total spines for the macaque (difference −9; tolerance 1). Kept as printed.

## Source issues kept as printed (owner review)
- Text vs Table 1 differences (striped-mouse tree area 38.55 vs 48.5; cane-rat spine density 26.4 vs 24.6; small rounding differences): see `Elston_Manger_2014_Table1.README.md`. Checked by the cross-item check under Table checks.
- Spine density n is printed as 10 dendrites (cane rat, mouse) but **n = 2 for the gerbil**, although the Methods say twenty dendrites were drawn per species.
- The Methods flat-mount the **right** hemispheres; the Results say all analyses were on the **left** hemisphere (Figure 1 shows a left hemisphere).
- The gerbil is the “bushveld gerbil” here and the “Highveld gerbil” in Table 1 (binomial printed *Tatera branstii*).

## Data role
**Primary** (this study's three rodent species).

## Not built from this paper
- Figures 3–5 plot the same species values as Table 1 (and Figure 3D cell-body size, whose values are in the Results text item); no figure was digitised.
- Discussion numbers on the developing macaque (Elston et al. 2010) and the '120 × 743' coverage calculation are secondary or derived and were not extracted.

## Build record
Built 2026-12-03 by Microsoft Copilot (AI assistant). **R NOT RUN**: no R was available in that session, so the snapshot and the analysis CSV/public TSV were written by a Python parity of the R scripts (same rules, same output format). Run the snapshot script (it should report `unchanged (frozen)`) and then the item script from a clean R session to confirm. An AI check is not the human visual check: `Human visual check of snapshot` stays pending.
