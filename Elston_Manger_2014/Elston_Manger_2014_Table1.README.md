# Elston_Manger_2014_Table1

Elston, G. N., & Manger, P. (2014). Pyramidal cells in V1 of African rodents are bigger, more branched and more spiny than those in primates. *Frontiers in Neuroanatomy*, 8, 4. https://doi.org/10.3389/fnana.2014.00004

**Source location.** Table 1, printed page 5 (PDF page 5): brain mass, area of V1, number of cells, basal dendritic tree area, peak branching complexity, peak spine density and total spines of layer III pyramidal cells in V1 for 11 species. Three rodents are this study's own data (footnote a); eight species are compiled from earlier papers (footnotes b–j).

## Files
| file | role |
|---|---|
| `Elston_Manger_2014_Table1_snapshot.csv` | frozen snapshot (written by the snapshot script) |
| `Elston_Manger_2014_Table1_snapshot.R` | reads the PDF word layer and writes only the snapshot (frozen-file guard) |
| `Elston_Manger_2014_Table1.R` | item reader: snapshot → analysis CSV + public TSV; holds `table_checks` |
| `Elston_Manger_2014_Table1.csv` | analysis CSV |
| `reference_tables/Elston_Manger_2014_Table1_definitions.csv` | data dictionary (10-column schema) |
| `reference_tables/Elston_Manger_2014_Table1_references.csv` | footnotes a–j → verbatim bibliography entries (join on `ref_key`) |
| `reference_tables/Elston_Manger_2014_Table1_context.csv` | binomials printed in the Methods for the three rodents, and notes per species row |
- Public TSV: `__Public/comparative-data/10.3389%2Ffnana.2014.00004_Table1.tsv`

## How the snapshot was made (the reader)
`Elston_Manger_2014_Table1_snapshot.R` reads the born-digital PDF's word layer (`pdftools::pdf_data`, HOWTO method 3). No table value is typed in the script; the caption, column headings and footnote lines are typed literals checked against the page text. Footnote letters are separate, smaller words in the layer; the script re-attaches each to the number it touches and writes it as a Unicode superscript (`0.67ᵃ`), so the snapshot keeps the printed layout: caption, heading row, 11 species rows in printed order, 10 footnote rows. An AI assistant compared every cell with a 150-dpi render of page 5 on 2026-12-03: all 77 values and markers agree. (Some marmoset cells carry yellow highlighting in the repo copy of the PDF; that is an annotation, not part of the table.)

## What the item reader does
- Splits each cell into its value and its footnote letter (`*_ref_key`), keeps the printed species name, adds the Methods binomial for the three rodents from the context file.
- `data_role` per row: **primary** when every value carries footnote a, otherwise **secondary**.
- Units: brain mass g × 1000 → mg. **Basal dendritic tree area** is printed under a “(µm²)” heading but the numbers are in thousands of µm²: the Results text gives the cane rat as “123.15 ± 24.90 × 10³” and the marmoset's 30.6 is Elston et al. (1999)'s “30.6 × 10³ µm²”. The reader multiplies by 1000 and keeps the printed value in `basal_dendritic_tree_area_as_printed`.
- Writes 11 rows × 28 columns.

## Table checks
The table prints no totals or other relation that can be recomputed from its cells, so there are no `table_checks` (not assessed).

Cross-item check of the Results text against this table in `internal_checks/Elston_Manger_2014_ResultsText_internal_check.R` (writes `Elston_Manger_2014_ResultsText_internal_check.csv`): 24 text values for the three footnote-a rodents (cells included, V1 area, basal dendritic tree area and its n, peak branching, peak spine density, total spines, cell-body n) against this table, read from both snapshots. 18 pass, 6 mismatch (R run 2026-12-05; outputs byte-identical to the Python mirror): the differences of source issue 1 (tree area of all three rodents, peak branching of cane rat and gerbil, cane-rat peak spine density); details in `Elston_Manger_2014_ResultsText.README.md`.

## Source issues kept as printed (owner review)
1. **Text and table disagree for the rodents.** Results text vs Table 1: basal tree area cane rat 123.15 vs 124.4, gerbil 63.13 vs 63.3, **striped mouse 38.55 vs 48.5**; peak branching 21.99 vs 21.9 and 17.43 vs 17.5; **cane-rat peak spine density 26.4 vs 24.6** (digits transposed in one of them). The Discussion gives the cane rat's tree as 122.85 × 10³ µm². Both versions are kept: table values here, text values in `Elston_Manger_2014_ResultsText`. The text–table pairs are checked by the cross-item check under Table checks (the Discussion value is in no snapshot and is not checked).
2. **Gerbil identity.** The Methods print *Tatera branstii* (presumably *T. brantsii*, the highveld gerbil); Methods and Results call it the “bushveld gerbil” (usually *Gerbilliscus leucogaster*); Table 1 calls it “Highveld gerbil”. Kept as printed; needs an owner decision before species harmonisation.
3. **Tree shrew** peak branching (22.8) and peak spine density (11.1) have no footnote letter.
4. **Cutia source.** Footnote b is Elston et al. 2006a (*Dasyprocta aguti*), but the Discussion cites the cutia as 2006c (*Dasyprocta primnolopha*), and both bibliography entries print the same Brain Res 1106 DOI.
5. **Marmoset V1 area 341 mm²** (footnote f = Elston et al. 1999) does not appear in that paper, whose TABLE 6 gives V1 = 204 mm² (from Fritsches & Rosa 1996). The marmoset's n = 25, 30.6, 15.9, 7.7 and 699 do match Elston et al. 1999 (V1, case CJ715).
6. **Macaque total spines** 734 in the table; the Discussion multiplies by 743.

## Data role
**Both.** Rows a (striped mouse, highveld gerbil, cane rat) are primary. Rows b–j are secondary: trace each to its primary item (Elston et al. 1999 is built in this repo as `Elston_etal_1999_*`; brain masses are Stephan et al. 1981) rather than merging them from here.

## Not built from this paper
- Figures 3–5 plot the same species values as Table 1 (and Figure 3D cell-body size, whose values are in the Results text item); no figure was digitised.
- Discussion numbers on the developing macaque (Elston et al. 2010) and the '120 × 743' coverage calculation are secondary or derived and were not extracted.

## Build record
Built 2026-12-03 by Microsoft Copilot (AI assistant). **R NOT RUN**: no R was available in that session, so the snapshot and the analysis CSV/public TSV were written by a Python parity of the R scripts (same rules, same output format). Run the snapshot script (it should report `unchanged (frozen)`) and then the item script from a clean R session to confirm. An AI check is not the human visual check: `Human visual check of snapshot` stays pending.
