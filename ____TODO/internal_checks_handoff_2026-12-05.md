# Handoff: internal checks moved into `internal_checks/`, and Kooijmans 2020 figures (5 December 2026)

On 5 December 2026, Copilot (AI assistant) moved every cross-check of 15 recent paper folders into `<Paper>/internal_checks/` and built Kooijmans et al. 2020 Figures 3–7. Everything was uploaded to the repo, but **R has not run on any of it**: every new or edited output was written by a Python mirror of its R script. The steps below are for the owner. Copilot can do step 2 once step 1 is done, and can carry out any step 5 decision once it is made.

**The rule now applied** (owner decision, 5 Dec):
- **Table checks:** a relation inside the item's own snapshot. It stays in the item reader as an in-memory `table_checks` frame (`check_id, basis, observed, printed, difference, tolerance, status, note`). It is reported with `message()` and `warning()` and never written to a file.
- **Internal checks:** anything compared with another part of the same paper (the text, Abstract, Methods, another table or figure, a sibling snapshot or the PDF text layer). It goes in `<Paper>/internal_checks/<Item>_internal_check.R`, which writes `<Item>_internal_check.csv` beside it. The DeMay-Pouliot 2026 script is the model.
- **Cross-publication comparisons:** these stay in the restricted repo.

Mismatches are kept as printed and explained in each item README.

## 1. Run in R

**Before you start**
- **Packages:** `readxl`, `tidyxl` and `stringi` (DeMay-Pouliot, Maliković); `pdftools` (Gatome 2010 c internal check).
- **Optional:** stage or commit the 5 Dec uploads first. `git diff --stat` after the runs then shows exactly what R wrote differently.

**What to expect**
- **Readers:** only their check code changed, so each analysis CSV and public TSV should come out byte-identical to the current copy.
- **Internal checks:** each CSV should be byte-identical to the uploaded one.
- **If an analysis CSV or TSV changes:** keep the current copy (house rule: the committed CSV/TSV is the reference) and give the diff to Copilot.
- **If an internal-check CSV differs only in number format** (e.g. `6e-04` vs `0.0006`): keep R's version.

### 1a. The 14 retro-fixed folders

Run each reader first, then its internal check. In the table, "none" means the reader has no table checks left; "–" means no new internal check.

| Paper | Scripts | Table checks (reader) | Internal check |
|---|---|---|---|
| [Piguet_etal_2018](../Piguet_etal_2018/README.md) | `Table2.R`, then `internal_checks/…Table2_internal_check.R` | 116 pass | 62: 60 pass, 2 mismatch (text "between 2 and 2.5": Ec 2.59, Ecl 1.91) |
| [West_Slomianka_1998](../West_Slomianka_1998/README.md) | `Table1.R`, `CorrigendumTable1.R`; then both internal checks | Table1 none; Corrigendum 15 pass | Table1 4 pass; Corrigendum 45: 44 pass, 1 mismatch (donor 1 layer VI factor 1.6655) |
| [Campi_Krubitzer_2010](../Campi_Krubitzer_2010/README.md) | `Table2.R`, `Table3.R`; then both internal checks | Table2 none; Table3 68 pass | Table2 19: 18 pass, 1 mismatch (Table 4 EQ df); Table3 115: 104 pass, 11 mismatch (Results text and Table 4 F) |
| [Bertrand_etal_2021](../Bertrand_etal_2021/README.md) | `SupplementaryTable4.R`, `SupplementaryTable5.R`; then both internal checks | ST4 none; ST5 226 pass | ST4 23 pass; ST5 53: 51 pass, 2 mismatch (Methods PEQ equation; Discussion fossorial claim) |
| [Gatome_etal_2010_a](../Gatome_etal_2010_a/README.md) | `Table1.R`, `Table2.R`; then both internal checks | Table1 16 pass; Table2 none | Table1 10: 6 pass, 4 mismatch (Abstract "~%" shares); Table2 6 pass |
| [Gatome_etal_2010_c](../Gatome_etal_2010_c/README.md) | `Table1.R`, `Table2.R`; then both internal checks | Table1 none; Table2 16 pass | Table1 5 pass; Table2 12 pass. Needs `pdftools` and the PDF in the folder: without them all 12 rows become not_evaluable and the CSV differs |
| [Sherwood_etal_2007_a](../Sherwood_etal_2007_a/README.md) | `Table2.R`, `Table5.R`; then both internal checks | Table2 36 pass; Table5 none | Table2 26: 20 pass, 6 mismatch (Table 3 CB ovoid and multipolar r and slopes); Table5 5 pass |
| [Butti_etal_2015](../Butti_etal_2015/README.md) | `Table1.R`, then its internal check | 26: 24 pass, 2 mismatch | 12: 4 pass, 8 mismatch (n sums 192 vs 210 traced) |
| [Heffner_Masterton_1980](../Heffner_Masterton_1980/README.md) | `Figure1.R`, `Figure2.R`, `Figure3.R`, `Figure6.R`; then the four internal checks | none | 3, 4, 5 and 3: all pass |
| [Baldwin_etal_2017](../Baldwin_etal_2017/README.md) | `Figure6.R`, `Figure7.R`, `Figure11.R`, `Figure12.R`; then the four internal checks | Fig6 14 (4 pass, 10 not evaluable); Fig7 26 (4 pass, 3 mismatch, 19 not evaluable); Fig11 and Fig12 8 each (4 pass, 4 not evaluable) | Fig6 15: 8 pass, 7 mismatch; Fig7 14: 9 pass, 5 mismatch; Fig11 23: 20 pass, 3 mismatch; Fig12 22: 20 pass, 2 mismatch (site counts vs Tables 2–3) |
| [DeMayPouliot_etal_2026](../DeMayPouliot_etal_2026/README.md) | `SupplementaryTable2.R`, then its internal check | 106: 103 pass, 3 mismatch | 80: 79 pass, 1 mismatch (`t1_t2_names`). Rows 1–78 are as on 4 Dec; the 2 Abstract checks were added |
| [Maliković_etal_2025](../Maliković_etal_2025/Maliković_etal_2025_paper.README.md) | `EcoEvoHippoNeuronNumbers.R`, `EcoEvoHippoEcologicalFactors.R`; then both internal checks | NN 685: 678 pass, 7 mismatch; EF 73: 72 pass, 1 mismatch | NN 13 pass (new); EF 138 pass (5 rows appended). R has never run for this paper |
| [Elston_etal_1999](../Elston_etal_1999/) | the three new internal checks (readers unchanged) | unchanged | ResultsText 8: 6 pass, 2 mismatch; TABLE1 17: 16 pass, 1 mismatch (DM CJ715 n 22 vs 23); TABLE6 5 pass |
| [Elston_Manger_2014](../Elston_Manger_2014/) | `internal_checks/Elston_Manger_2014_ResultsText_internal_check.R` (readers unchanged) | unchanged | 24: 18 pass, 6 mismatch (text vs Table 1) |

Script names in the table drop the paper prefix: `Table2.R` means `Piguet_etal_2018_Table2.R`.

The Elston et al. 1999 readers themselves still await their first R run (registry: R NOT RUN). That was already open before 5 Dec.

### 1b. Kooijmans 2020 ([paper README](../Kooijmans_etal_2020/README.md))

Run from a clean R session, in this order:
1. **Snapshot scripts:** the five `Kooijmans_etal_2020_Figure3_snapshot.R` … `Figure7_snapshot.R`. Each must report "Frozen snapshot reproduced identically".
2. **Readers:** the six readers, `Kooijmans_etal_2020_ResultsText.R` and `Figure3.R` … `Figure7.R`. Expected table checks:

| Reader | Checks | Pass | Mismatch | Not evaluable |
|---|---|---|---|---|
| ResultsText | 46 | 42 | 3 | 1 |
| Figure3 | 38 | 35 | 1 | 2 |
| Figure4 | 55 | 43 | 0 | 12 |
| Figure5 | 100 | 69 | 0 | 31 |
| Figure6 | 96 | 57 | 7 | 32 |
| Figure7 | 48 | 47 | 0 | 1 |

3. **Replot scripts:** the five `*_replot.R`. They write new PNGs; compare each with `reference_tables/*_source.png`.
4. **Internal checks:**
   - `internal_checks/Kooijmans_etal_2020_ResultsText_internal_check.R`: 78 checks, 71 pass, 5 mismatch, 2 not evaluable.
   - `internal_checks/Kooijmans_etal_2020_Figure4_internal_check.R`: 84 checks, 57 pass, 7 mismatch, 20 not evaluable.

### 1c. Last step

Run `_tools/file_list.R`. Then check `__ReadMe.xlsx` column L for the six Kooijmans rows (Item names `Kooijmans_etal_2020_ResultsText` and `_Figure3` … `_Figure7`). Each should show its TSV name, not "notfound".

## 2. After the runs: labels and registry text

Copilot can do this step: say which runs reproduced their files.

**2a. Replace the "R NOT RUN" labels.** Once step 1 is done, every "R NOT RUN" label for the items you ran is out of date. The labels are in:
- the item R headers;
- the item READMEs and paper READMEs;
- the definitions `Method:build` rows;
- registry columns R and X.

Several were already stale: you re-ran most of these readers after the 3–5 Dec uploads, and the outputs were byte-identical to the mirrors. The one exception is `West_Slomianka_1998_CorrigendumTable1.csv`: R wrote `8120000` where the mirror had written `8119999.999999999`. The R form is correct and is the copy in the repo now.

To find the labels: `grep -rl "R NOT RUN" <folder>`.

**2b. Update the registry check counts.** These rows still give the old combined counts. Look rows up by Item name; the row numbers are as of 5 Dec.

| Item name (row) | Text to replace |
|---|---|
| `Piguet_etal_2018_Table2` (1391), X | "176/178 checks pass" → table checks 116/116; internal check 60/62 |
| `Bertrand_etal_2021_SupplementaryTable4` (1392), X | "23/23 checks pass" → internal check 23/23 (no table checks) |
| `Bertrand_etal_2021_SupplementaryTable5` (1393), X | "277/279 checks pass" → table checks 226/226; internal check 51/53 |
| `Campi_Krubitzer_2010_Table2` (1394), X | "18/19 checks pass" → internal check 18/19 (no table checks) |
| `Campi_Krubitzer_2010_Table3` (1395), X | "172/183 checks pass" → table checks 68/68; internal check 104/115 |
| `Maliković_etal_2025_EcoEvoHippoNeuronNumbers` (1396), X | "698 table checks, 691 pass" → 685, 678 pass; internal check 13/13 |
| `Maliković_etal_2025_EcoEvoHippoEcologicalFactors` (1397), X | "78 table checks, 77 pass … 133/133" → 73, 72 pass; internal check 138/138 |
| `DeMayPouliot_etal_2026_SupplementaryTable2` (1398), X | "105/108 table checks … Internal check 77/78" → 103/106; internal check 79/80 |
| `Baldwin_etal_2017_Figure6`, `Figure7`, `Figure11`, `Figure12` (40, 41, 38, 39), R | "count checks" → "internal checks" |

## 3. Delete

Nothing writes these files any more. Copilot cannot delete files.

**Superseded check files (19):**
- `Piguet_etal_2018/reference_tables/Piguet_etal_2018_Table2_checks.csv`
- `West_Slomianka_1998/reference_tables/West_Slomianka_1998_Table1_checks.csv`
- `West_Slomianka_1998/reference_tables/West_Slomianka_1998_CorrigendumTable1_checks.csv`
- `Campi_Krubitzer_2010/reference_tables/Campi_Krubitzer_2010_Table2_checks.csv`
- `Campi_Krubitzer_2010/reference_tables/Campi_Krubitzer_2010_Table3_checks.csv`
- `Bertrand_etal_2021/reference_tables/Bertrand_etal_2021_SupplementaryTable4_checks.csv`
- `Bertrand_etal_2021/reference_tables/Bertrand_etal_2021_SupplementaryTable5_checks.csv`
- `Gatome_etal_2010_a/reference_tables/Gatome_etal_2010_a_Table1_checks.csv`
- `Gatome_etal_2010_a/reference_tables/Gatome_etal_2010_a_Table2_checks.csv`
- `Gatome_etal_2010_c/reference_tables/Gatome_etal_2010_c_Table1_checks.csv`
- `Gatome_etal_2010_c/reference_tables/Gatome_etal_2010_c_Table2_checks.csv`
- `Sherwood_etal_2007_a/reference_tables/Sherwood_etal_2007_a_Table2_checks.csv`
- `Sherwood_etal_2007_a/reference_tables/Sherwood_etal_2007_a_Table5_checks.csv`
- `Butti_etal_2015/reference_tables/Butti_etal_2015_Table1_checks.csv`
- `Kooijmans_etal_2020/reference_tables/Kooijmans_etal_2020_ResultsText_checks.csv`
- `Baldwin_etal_2017/reference_tables/Baldwin_etal_2017_Figure6_count_checks.csv`
- `Baldwin_etal_2017/reference_tables/Baldwin_etal_2017_Figure7_count_checks.csv`
- `Baldwin_etal_2017/reference_tables/Baldwin_etal_2017_Figure11_count_checks.csv`
- `Baldwin_etal_2017/reference_tables/Baldwin_etal_2017_Figure12_count_checks.csv`

**Also:**
- **`Baldwin_etal_2017/python_parity/`** (9 files): Python generators of that build's R scripts, READMEs, definitions and registry rows, plus reader and replot parity. Not needed under "R first".
- **`.Rhistory` in `Campi_Krubitzer_2010/` and `Butti_etal_2015/`:** `.gitignore` already excludes them, so deleting them only tidies the synced folders.

## 4. Kooijmans 2020 follow-ups
- **Visual checks:** human visual check of the six snapshots against the PDF, using `reference_tables/*_digitization_review.png` (registry AM is "Pending").
- **Figure tooling:** add the five figure items to `____TODO/figure_snapshot_audit_ledger.csv` and `_keys/figure_matrix_layout.json`, then run `python3 ____TODO/verify_figure_matrix_format.py`.
- **Page numbers:** the text item can now get page numbers from the PDF (`Kooijmans-2020-A Quantitative Comparison of In.pdf`, held in the private source repository: `Kooijmans_etal_2020/Kooijmans-2020-A Quantitative Comparison of In.pdf`).
- **Species key:** adopt the 8 rows in `reference_tables/Kooijmans_etal_2020_species_key_proposed.csv` if wanted.
- **Cell-count method row:** these are 2-D counts on 4 sections per animal, not stereology. If they are served with histology cell counts, they need a row in `_keys/cell_count_methods/source_methods.csv`.

## 5. Decisions

**a. Bertrand 2021: values from outside the snapshot feed the CSVs.**
- Supplementary Table 4:
  - `body_mass_specimen`: the three specimens named in the caption, which is not in the snapshot.
  - `locomotion_references`: short citations typed from the SI reference list, p. 13. The house rule for per-row citations would put them in `reference_tables/Bertrand_etal_2021_SupplementaryTable4_references.csv`.
  - `body_mass_method` and `method`: from the Methods.
- Supplementary Table 5:
  - `status`: from the Methods list of 13 extinct species (the same split is printed in Supplementary Table 4).
  - `taxon_note` and `data_role`: from the Methods and the Table 4 caption.
  - The `family` grouping and the method texts.

Options: freeze them with the item (in the snapshot or an item lookup table), or accept them as typed metadata.

**b. Typed Methods metadata.** Piguet 2018, West & Slomianka 1998 and Campi & Krubitzer 2010 type group facts from the Methods (sex, age, hemisphere, method text) into their CSVs. This is fine unless these should also be frozen with the item.

**c. Cross-publication statements still in public files.** These are text only; no script compares the values. The choice is to keep them as pointers or move them to the restricted repo.
- `Piguet_etal_2018/README.md` ("Not built", Table 3): the human row "is a cross-check for the West_Slomianka_1998 build".
- West & Slomianka 1998:
  - `West_Slomianka_1998/West_Slomianka_1998_Table1.README.md` (Notes) and registry Q of `West_Slomianka_1998_Table1`: "not the West & Gundersen (1990) donors".
  - Registry X of `West_Slomianka_1998_CorrigendumTable1`: "means and SDs match Piguet et al. 2018 Table 3 (human, corrected) exactly".
- Butti 2015: the item README explains the n gap (192 vs 210) from the NeuroMorpho snapshot (`Ascoli_etal_2007_database`). The paper README has a "Relation to NeuroMorpho" section, and the registry Q and Y mention it.
- Elston et al. 1999: `Elston_etal_1999_TABLE6.README.md` gives the marmoset V1 area as 341 mm² (Elston & Manger 2014) vs 204 mm² here.
- Elston & Manger 2014:
  - Source issue 5 of `Elston_Manger_2014_Table1.README.md`.
  - The unit evidence from Elston et al. 1999, in the same README, the §3 comment of `Elston_Manger_2014_Table1.R` and the definitions row `Method:unit_conversion`.
  - Registry Y of `Elston_Manger_2014_Table1`.

**d. Sherwood 2007a comparison allowance.** The internal check rounds differences to 6 decimals and allows 1e-9, as the Python parity and the other readers do. The old R reader had no allowance. Without it, R would report `T3_r V2 CB multipolar` (0.620 vs 0.600, tolerance 0.02) as a mismatch through floating point. Keep the allowance?

**e. Snapshot steps inside readers.** `Sherwood_etal_2007_a_Table2.R`, `Sherwood_etal_2007_a_Table5.R` and `Butti_etal_2015_Table1.R` can still rewrite their own snapshot from the PDF when `refresh_snapshot <- TRUE` (Butti also does so when the snapshot is missing). The house rule asks for a separate `<Item>_snapshot.R`.

**f. Baldwin 2017.**
- `digitisation/` (25 files) is the Python pipeline that made the four figure snapshots, with the native PNGs and `manual_edits.csv`, so it is the snapshot provenance. "R first" allows Python only as `<Item>_snapshot.py`, with the reason in the header. Keep it as is, or fold it into four `Baldwin_etal_2017_Figure<N>_snapshot.py`.
- `reference_tables/Baldwin_etal_2017_Figure<N>_definitions.csv` still has a `count_checks: …` row, and the README Files row says "(… count checks)". Remove both once the count-check files are deleted (Copilot can do it).

**g. Campi 2010: 06–134 LM 19 (OT) "0.00".** The flagged correction is now applied in both the reader and the Table 3 internal check. Keeping 0 means editing both.

**h. Kooijmans 2020.** The values are kept as printed and as read.
- **Any-positive percentages:** the text's PV+ 45% and CB+ 33% (mouse) and PV+ 49% (macaque) are 0.8–1.4 points below the Figure 3 slices. The single-labelled and coexpressing classes match.
- **Layer I:** "<3%" holds for the macaque (3.1%) but not for the mouse (Figure 4: 4.2%).
- **Macaque CR:** the text says the CR share "decreases with laminar depth". In Figure 5 the macaque share is lowest in IV (IV < V < VI); it holds for the mouse.
- **Monkey A PV:** the printed label is 47%; the slice measures 46.3%.
- **Figure 6 macaque CB:** the species line is not the mean of its two animals (the other profiles are).
- **Figure 4 vs Figures 3 and 5:** the mouse CR and CB+CR totals and five mouse layer II/III–IV compositions differ. This is probably section means vs pooled cells.
- **Earlier text points:**
  - The size rows are presumably single-labelled cells.
  - The "17% smaller" CB somata are 14.4% smaller.

**i. Optional extra internal checks.** These values are in no snapshot, so they were left as prose. They can be typed as constants after checking the PDFs:
- Elston et al. 1999: the Results' V1 somata "111.9 ± 3.5 µm²" vs TABLE 5.
- Elston & Manger 2014: the Discussion's cane-rat tree area 122.85 × 10³ µm², and "120 × 743" vs Table 1's 734.

## Also done on 5 December
- **Registry:** `__ReadMe.xlsx` rows 1399–1404 are added for the Kooijmans text item and Figures 3–7. `Kooijmans_etal_2020_registry_rows.csv` holds the same six rows.
- **Candidates list:** C06 (Kooijmans 2020) is removed from the candidates list. 25 candidates remain open (1 P1, 0 P2, 24 P3).
