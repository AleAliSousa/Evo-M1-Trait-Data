# Piguet_etal_2018_Table2

Piguet, O., Chareyron, L. J., Banta Lavenex, P., Amaral, D. G., & Lavenex, P. (2018). Stereological analysis of the rhesus monkey entorhinal cortex. *Journal of Comparative Neurology*, 526(13), 2115–2132. https://doi.org/10.1002/cne.24496

**Item full original title:** TABLE 2 Volume, neuron number, and neuron soma size in the different layers of the seven subdivisions of the rhesus monkey entorhinal cortex

## What this item is
Table 2 (printed p. 2124, PDF p. 10) gives the mean and SD of 4 adult rhesus monkeys (*Macaca mulatta*; 2 male, 2 female; 5.3–9.4 years) for three measures in each layer of the seven entorhinal subdivisions (Eo, Er, Ei, Elr, Elc, Ec, Ecl): layer volume (mm³, with % of the subdivision), neuron number (with %) and neuron soma volume (µm³). Each subdivision has a printed Total, and an "All subdivisions" block sums the seven. The values are unilateral: the left hemisphere was used in two animals and the right in the other two.

The analysis table is long: one row per printed mean, 115 rows (89 layer rows, 14 subdivision totals, 10 all-subdivision layer sums, 2 grand totals; `row_type` tells them apart). Layer I has no neuron counts, layer IV (lamina dissecans) is printed only for Ei, and Eo prints layers V and VI together.

## Files
| File | Role |
|---|---|
| `Piguet_etal_2018_Table2_snapshot.csv` | Frozen transcription in the printed layout: two header rows, subdivision label once per block, en dashes and blanks as printed, thousands separators kept |
| `Piguet_etal_2018_Table2.R` | Reader: snapshot → analysis CSV and public TSV `10.1002%2Fcne.24496_Table2.tsv`; in-table checks in `table_checks` (not written to a file) |
| `reference_tables/Piguet_etal_2018_Table2_definitions.csv` | Column definitions |
| `internal_checks/Piguet_etal_2018_Table2_internal_check.R` | Cross-item check: Table 2 against the Results text and Tables 3–4 of the paper |
| `internal_checks/Piguet_etal_2018_Table2_internal_check.csv` | Cross-item check results, one row per check |

## Table checks
**In the reader** (`table_checks`, not written to a file; Python parity, 4 Dec 2026; R run 2026-12-05): 116 of 116 pass.
- Layers add up to the printed Total in all 16 blocks (volume and neuron number), within half a unit of the last printed digit per summed value. The largest differences are 1 neuron and 0.01 mm³.
- All 72 printed percentages equal 100 × layer / Total within 0.2 points (tolerance 0.25), and each of the 16 % columns adds up to 100 (±0.1; tolerance 0.05 per summed %).
- The "All subdivisions" block equals the sum of the seven subdivisions in all 12 rows, with Eo's V-VI counted under V as the printed row does.

**Cross-item check in `internal_checks/Piguet_etal_2018_Table2_internal_check.R`** (writes `Piguet_etal_2018_Table2_internal_check.csv`): Table 2 against the Results text (pp. 2126–2127) and the monkey values of Tables 3–4; 60 of 62 pass. R run 2026-12-05 (outputs byte-identical to the Python mirror).
- **Tables 3–4 (9 of 9 pass):** the monkey values the paper repeats there (layers II, III, V+VI and total, with SDs, and the two ratios 1.50 and 3.24) match this table.
- **Results text (51 of 53 pass):** subdivision shares of volume and neurons, the layer II and III shares, layer I and III volume shares, and the superficial/deep and III/II ratios all match.
  - **Two mismatches, kept as printed:** the text says there are "between 2 and 2.5 times" more layer III than layer II neurons in the remaining subdivisions. From the printed means the ratio is 2.59 in Ec and 1.91 in Ecl; Elr (2.20) and Elc (2.19) fall inside. The text may describe per-animal ratios (Figure 5b), which this table cannot reproduce.
  - The text also says "15% in Elc" where Ecl is meant (Elc is listed twice); the check uses Ecl.

## Flags
- **Elr layer II soma size is printed "1.915"** (journal and manuscript). Read as 1,915 µm³: the decimal point stands for a thousands separator, and the other Elr values are 1,642–2,134. This is a flagged correction in the R script; `mean_as_printed` keeps "1.915".
- **Elc layer II neuron-number SD is printed 593** (CV 1.6%, against 9.9–24.0% in the other layer rows). It is kept as printed and flagged; it may be 5,930.

## Notes
- **Source:** the Wiley PDF (held in the private source repository: `Piguet_etal_2018/Piguet-2018-Stereological analysis of the rhes.pdf`, added by the owner on 4 Dec 2026). The snapshot was transcribed from its text layer, and each cell was placed by its printed column position.
- **Earlier reading:** the NIH author manuscript (PMC7304525) was read first. It differs from the journal table only in typography and slips: "1" for layer I, "Eel" for Ecl, hyphens for dashes, and a dash in Ec layer I's neuron % (blank in the journal).
- **Not built here:** Table 1 (sampling parameters per subdivision and layer: sections, grids, counting frame, CE) and Tables 3–4 (rat and human values from other papers: secondary).
- **R run 2026-12-05** (outputs byte-identical to the Python mirror). **Human visual check of the snapshot: pending.**
