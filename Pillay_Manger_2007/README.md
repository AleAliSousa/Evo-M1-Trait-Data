# Pillay_Manger_2007

Pillay, P., & Manger, P. R. (2007). Order-specific quantitative patterns of cortical gyrification. *European Journal of Neuroscience*, *25*(9), 2705–2712. https://doi.org/10.1111/j.1460-9568.2007.05524.x

Primary-data candidate **E02** of `_Evo-M1 primary-data candidates (updated 2026-12-04).xlsx`. The paper PDF (held in the private source repository: `Pillay_Manger_2007/Pillay-2007-Order-specific quantitative patter.pdf`, Wiley publisher PDF, 8 pp. = printed pp. 2705–2712, complete) was verified against the sheet's citation from its title page before building; it is the 2007 paper, and its Table 1 is exactly what the sheet describes — gyrification index from serial sections under three contour definitions (complete vs outer; gyral vs sulcal; outer vs inner), with brain weight — no mislabel. The sheet's provisional item label "GI three contours" is adopted as the Item number, giving the item name `Pillay_Manger_2007_GIthreecontours` as pre-named in the sheet.

## Items built

- **Pillay_Manger_2007_GIthreecontours** — Table 1 (printed p. 2707): brain weight and gyrification index under the paper's three contour methods for 24 distinct species (primates, carnivores, ungulates, rodents), one representative individual per species. 96 analysis rows (24 species × 4 measures), all primary.

## Not built

- **Table 2** (printed p. 2709): a P-value matrix of the pairwise slope comparisons between the order groupings for the three methods — derived statistics only, no species data. Not built and not snapshotted, following the programme's treatment of derived-statistics tables; the allometric equations in Figs. 3–5 are likewise verified by in-reader recomputation against Table 1 rather than built.

## Provenance in one paragraph

All values are primary: the three GIs were measured for this study (Image J contour measurements on serial coronal sections from the Comparative Mammalian Brain Collections) and are first published here, and the brain weights are the exact weights of the individuals measured. Mouse, hamster and rat are printed twice in Table 1 (once in each rodent grouping) with identical values and are built once, so nothing is double-counted. Three anomalies are documented in the item README: the paper states 25 species but Table 1 names 24; the method-2 column heading ("gyral vs sulcal") contradicts the method's own definition (sulcal vs gyral, as the values confirm); and the text's primate method-2 equation carries a misprinted intercept (8.394 for Fig. 4's correct 0.1196).

## Overlap check

No Pillay_Manger_2007 item is registered and no rows from this paper exist in the compiled dataset. The repo's reference-chain analysis resolves this paper as a terminal external source cited by Lewitus_etal_2014 (External Database S1 references, entry 10), and the candidates sheet calls it the non-primate primary GI behind the Lewitus compilation — so Lewitus TableS1/TableS8 values sourced to this paper are secondary re-reports of the primaries built here. Manger_etal_2012_Table1 (cetaceans) shares no species with this table.

## Status

Built 2026-12-09 (Buddy): manual snapshot transcribed from the rendered page image (400 dpi; no OCR/text layer used as numerical authority), R reader run on the VM, in-reader table checks pass with no warnings (printed-equation recomputation 15/15, one at a documented loose tolerance). Registration is pending: the registry row is supplied in `Pillay_Manger_2007_registry_rows.csv`; the public TSV is withheld by the reader until the item is registered and Item encoded is recalculated. Human visual check of snapshot: **Pending human RA**. One validation step remains outstanding: `validate_dataset_item()` against the repo clone was not run in this session because a system execution-risk notice flagged the clone's content mid-build; under the programme's standing rule it needs a fresh explicit go-ahead naming that content, and should be run at registration prep (expected profile: FAIL only on the pre-registration tsv / registry_row pair).
