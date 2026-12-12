# Kamiya_Pirlot_1980_TABLE1

## Status: source layout restored; N progression index resolved from three places in the article

This README replaced a 4-line stub on 2026-10-13. On the same day 3 snapshot cells were corrected against the scanned page (see QA). On 2026-11-27 the printed table layout was restored. On 2026-11-28 the N progression index was resolved against Table 1, the text, and Table 3 in the same article; the R reader and public TSV were rebuilt.

## Source → snapshot

Kamiya, T., & Pirlot, P. (1980). Brain organization in *Platanista gangetica*. *Scientific Reports of the Whales Research Institute*, 32, 105–126. Registry alternative identifier `SRWRI:32:105-126` (`DOI (or Alt)`: `SRWRI%3A32%3A105-126`).

Locus: **TABLE 1, "Volumes and progression in the brain of P. gangetica"**, printed p. 107 (PDF page 4 of the folder PDF).

The PDF (held in the private source repository: `Kamiya_Pirlot_1980/kamiya_pirlot_1980_114NeverExisted.pdf`) is named `kamiya_pirlot_1980_114NeverExisted.pdf` to record that printed p. 114 never existed. The owner reports that the British Library checked this. The scan moves directly from printed p. 113 to p. 115 (PDF pages 10–11), so p. 114 is a publication-pagination gap, not a missing scan page. The PDF contains the correct 1980 article. It holds:
- a British Library document-supply cover sheet (PDF page 1);
- the full article as **image-only scans with no usable text layer** (PDF pages 2–13; printed pp. 105–116, including Tables 1–3 and the Abbreviations);
- section and plate figures (later pages), where OCR picked up only scattered diagram labels.

The article text, the Abbreviations paragraph (p. 106) and Table 1 are present and legible as images; only the OCR text layer is missing. The component definitions are confirmed by the paper's Abbreviations paragraph and recorded in the definitions file:
- N = neocortex;
- Rh = rhinencephalon or paleocortex (P);
- S = septum;
- D = diencephalon;
- St = striatum, including the area of the capsula interna;
- H = hippocampus;
- M = mesencephalon;
- C = cerebellum, including pontine fibres;
- O = medulla oblongata.

Source format: scanned journal pages, legible as images, with no OCR layer for the article pages.

`Kamiya_Pirlot_1980_TABLE1_snapshot.csv` has the printed four-column grid: caption, original headings, nine component rows, the unlabelled sum row (158,164.90 mm³ / 100.00), and the "Total brain 170 g with body-weight 17.5 kg … 842" line. R selects the nine component rows and parses printed thousands commas. The N progression index is `3,903`: Table 1 on p. 107, the text on p. 109, and Table 3 on p. 109 all agree. The older 1980 copy in the `Kamiya_Pirlot_1988` folder also gives `3,903` and records the owner's 15 October 2026 visual confirmation. The earlier `3,909` was a scan-reading error, not an independently evidenced published correction.

## Snapshot → data readable

Run `Kamiya_Pirlot_1980_TABLE1.R` in a clean R session. It:
1. reads the snapshot;
2. stops unless it finds 9 rows;
3. adds `source`;
4. writes `Kamiya_Pirlot_1980_TABLE1.csv`;
5. writes `<Item encoded>.tsv` (registry: `SRWRI%3A32%3A105-126_TABLE1`) to `__Public/comparative-data/` if the registry lookup succeeds.

The R script selects printed component rows and converts display punctuation to numeric values; it does not change measurements.

Method ("Material and techniques", p. 105): one *Platanista gangetica* (Indus river dolphin) from the Indus River, Pakistan. It measured 106.5 cm, weighed 17.5 kg and was assumed to be about one year old; its brain weighed 170 g. Preparation:
1. brain fixed in 1/6 formalin;
2. one sagittally cut half embedded in paraffin, sectioned at 10 µm and Nissl-stained;
3. photographs of 108 sections were prepared in Montréal (collection number P285);
4. volumes of nine components were estimated in Tokyo, following Stephan, Bauchot & Andy (1970).

Progression index: the structure's size relative to that expected for a "basal insectivore" of the same body weight (100 = basal).

Units: mm³; percent of total brain; progression index (dimensionless, 100 = basal insectivore).

Observation level: **one individual, a juvenile** (n = 1); one row per brain component.

Data role: **primary** (the authors' own measurements).

## Known limitations

- **Juvenile, half brain:** a single, approximately one-year-old specimen; volumes come from one hemisphere. [TO CHECK: whether the reported volumes were doubled to whole-brain values; the text says one half was sectioned.]
- **Rh scope:** Rh includes paleocortex, and the paper notes that the olfactory bulb is absent in odontocetes.

## QA and online database

On 2026-10-13 an AI assistant (not a human) compared the 27 snapshot values with a rendered 300 dpi image of the printed table. 3 cells differed, and they were corrected in the snapshot the same day:

| Component | Field | Printed (as read from the image) | Old snapshot | New snapshot |
|---|---|---|---|---|
| Rh | volume_mm3 | 3,599.59 | 3596.59 | 3599.59 |
| D | volume_mm3 | 9,893.12 | 9898.12 | 9893.12 |
| N | progression_index | 3,903 | 3903 | 3903 |

The arithmetic supports the two volume corrections. The corrected volumes sum to 158,164.81, against the printed total of 158,164.90; the old values summed to 158,166.81. The D percentage (6.25) also fits 9,893.12 (6.255%) better than 9,898.12 (6.258%). The progression index is non-additive; its resolution comes from the independent repeats in the same paper. The printed component volumes remain 0.09 mm³ short of their printed sum, an unresolved source arithmetic discrepancy left as printed.

The duplicate 1980 reader formerly stored in `Kamiya_Pirlot_1988/` contained useful source-table checks. They are now in this folder's active R reader: it checks the nine component volumes and percentages against the printed sum and each displayed percentage against the printed volume. On 2026-11-28, 10 of 11 checks passed; the volume sum alone differed by −0.09 mm³, more than rounding of nine two-decimal cells can explain. The source gives no basis for changing a component or the printed total, so both remain as printed. The duplicate snapshot and CSV were byte-identical to this folder's corrected versions; the misplaced duplicate files were removed after merging this QA and the owner's `3,903` confirmation.

`Rscript --vanilla Kamiya_Pirlot_1980/Kamiya_Pirlot_1980_TABLE1.R` ran on 2026-11-28. The nine-row analysis CSV and public TSV now carry `3903` for N.

Expected analysis rows: **9**. Definitions: `reference_tables/Kamiya_Pirlot_1980_TABLE1_definitions.csv`. Registry public TSV: `SRWRI%3A32%3A105-126_TABLE1.tsv`, regenerated from this R reader. Independent full-table human signoff remains separate.
