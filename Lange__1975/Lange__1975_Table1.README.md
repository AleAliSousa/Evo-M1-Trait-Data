# Lange__1975_Table1

## Status — built 2026-12-09; registration pending

Frozen source, R reader, analysis CSV, definitions and proposed species key are present. Registry rows are supplied in `Lange__1975_registry_rows.csv` (this folder); the item is not yet in `__ReadMe.xlsx`, so the reader withholds the public TSV until registration and Item encoded recalculation (expected Item encoded `10.1007%2FBF00223234_Table1`). Human visual check of snapshot: **Pending human RA** (transcribed by Buddy from the rendered page image, 2026-12-09).

## Source → snapshot

Lange, W. (1975). Cell number and cell density in the cerebellar cortex of man and some other mammals. *Cell and Tissue Research*, *157*(1), 115–124. https://doi.org/10.1007/BF00223234

Locus: **Table 1, printed p. 119**. Source PDF held in the private source repository: `Lange__1975/Lange-1975-Cell number and cell density in the.pdf` (Springer publisher PDF, 10 pp. = printed pp. 115–124, complete). The snapshot retains the printed layout: the 20 species in printed order (by cerebellum weight, elephant first), each with its common name and binomial, the five columns M.L., P.C.L., P.C., G.L. and Total, each estimate followed by its printed ± value in its own column, and the table caption in full. N (number of cerebella) is not printed in the table itself; it is taken from Materials and Methods (printed p. 116) and recorded in the snapshot footnote. Reader: Buddy, 2026-12-09; hand transcription from the rendered page image (300 dpi); no OCR layer was used as numerical authority.

Printed-form quirks kept in the snapshot: numbers of 1000 and above are printed with a thin space as the thousands separator (e.g. "1 105.62"); the opossum is printed "Opposum (Didelphys virginiana)" (correct: opossum, *Didelphis virginiana*). The reader stores numbers plain and documents both quirks; analysis values keep the printed binomial in `species_as_published` and the corrected binomial in `species`.

## Snapshot → data readable

Run `Lange__1975_Table1.R` in a clean R session. It reads `Lange__1975_Table1_snapshot.csv`, reshapes to one row per species × layer (no printed-dash cells exist in this table), and writes `Lange__1975_Table1.csv` (100 rows). It looks up Item encoded by Item name (underscores stripped) in a fresh Sheet1 read of the main registry or `__ReadMeAddON.xlsx` and writes the public TSV under `__Public/comparative-data/` only when registered. One documented deviation from the West 1990 readers: this VM has no `readxl` installed, so the registry lookup is attempted only when the package is present; the built CSV and the in-reader checks do not depend on it, and the outcome for an unregistered item is the same either way (TSV withheld).

Units: cells per 0.001 mm³ as printed (no conversion). Densities, not total numbers.

## What the table is

Group mean numbers of cells per 0.001 mm³ in the molecular layer, the Purkinje cell layer, Purkinje cells alone, the granular layer, and the cerebellar cortex as a whole, for 20 mammals (man and 19 others), counted in the vermal part of lobule IX (the uvula). The paper justifies the single site on the ground that the mean cell density over various parts of the cerebellar cortex is nearly equivalent to the density in the uvula (Lange, 1972). Counts follow Haug's method, corrected by the Floderus formula; material is paraffin-embedded, Einarson-stained.

## Provenance and limitations

Data role: **primary** throughout. The counts were made for this study; no earlier source is named for any Table 1 value. Count every observation here, at this source.

Five cautions. (1) The printed ± values are **not named** as a standard deviation or standard error anywhere in the paper (the words "standard deviation", "standard error" and "error" do not occur in it). They are carried as printed with `dispersion_measure` = "not named in the paper; printed as ±". They are printed even for the two N = 1 species (elephant, common purpoise), so they cannot be a between-specimen standard deviation; they presumably reflect counting variation across fields or sections. Do not relabel them SD or SE. (2) Man, rhesus monkey and cat were also studied in Lange (1972) (regional cytoarchitecture of the cerebellar cortex). Whether the 1975 uvula counts re-use 1972 material or counts cannot be settled from this paper, and Lange 1972 is not in the repo — worth checking before treating those three species' rows as unconditionally primary. (3) The pig (*Sus domestica*, N = 2) is listed in Materials and Methods but has **no row in Table 1**, with no explanation in the paper; the Summary says "man and 19 other mammals". (4) For the molecular layer of the elephant, the three cetaceans and man, the paper states that neurons could not always be differentiated from glial cells and pericytes (delayed fixation), so only the total number of all cells was determined in that layer for those five species; the paper does not state whether the molecular-layer count for the other species is likewise all cells. (5) Sex and age are not stated for any species. The "Total" column is a volume-weighted mean over the layers, not their sum — do not check it by addition. Density, not total number (the sheet's check): these densities are kept as their own measure and are never multiplied by layer volumes into totals (those volumes are in Lange 1970, not here).

Table 2 of the same paper (Purkinje:granule ratios) was **not** built: the ratios are computed from these counts and the layer volumes of Lange (1970), and the man, rhesus monkey and cat ratios (1:2991, 1:1898, 1:1580) are explicitly the Lange (1972) values — so Table 2 is derived and partly re-reported, not primary measurement. Table 2 now has a frozen snapshot, `Lange__1975_Table2_snapshot.csv` (20 rows, one per species, in printed ratio order), in this folder, transcribed 2026-12-09 by Buddy from the rendered printed p. 122 image only, no text layer used as numerical authority; the man, rhesus monkey and cat ratios (1:2991, 1:1898, 1:1580) were checked against the image and match the Lange (1972) values. Human visual check of snapshot: **Pending human RA**. The snapshot does not change Table 2's status: it is still not built as data rows.

## QA

In-reader table checks pass: 100 analysis rows; all densities and all ± values positive; Purkinje cells < Purkinje cell layer for 20/20 species; Total within the range of the three layer densities for 20/20 species; the ordering molecular < Purkinje cell layer < granular layer holds for 20/20 species. Expected analysis rows: **100**.
