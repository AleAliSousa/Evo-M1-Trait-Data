# West__1990_TableII

## Status — built 2026-12-08; registration pending

Frozen source, R reader, analysis CSV, definitions and proposed species key are present. Registry rows are supplied in `West__1990_registry_rows.csv` (this folder); the item is not yet in `__ReadMe.xlsx`, so the reader withholds the public TSV until registration and Item encoded recalculation (expected Item encoded `10.1016%2FS0079-6123(08)61238-8_TableII`). Human visual check of snapshot: **Pending human RA** (transcribed by Buddy from the rendered page image, 2026-12-08).

## Source → snapshot

West, M. J. (1990). Stereological studies of the hippocampus: A comparison of the hippocampal subdivisions of diverse species including hedgehogs, laboratory rodents, wild mice and men. In J. Storm-Mathisen, J. Zimmer, & O. P. Ottersen (Eds.), *Progress in Brain Research* (Vol. 83, pp. 13–36). Elsevier. https://doi.org/10.1016/S0079-6123(08)61238-8

Locus: **Table II, printed p. 25**. Source PDF held in the private source repository: `West__1990/West-1990-Stereological studie.pdf` (Elsevier publisher PDF). The snapshot retains the printed layout: the 9 species/group rows in printed order, N, the eight volume columns (Hippo., FD, Hilus, AH, RI, RS, Sub., Telen.) and Body (g), each estimate followed by its printed coefficient of variation in its own column, the printed dashes for unavailable cells, and the table footnote in full. Reader: Buddy, 2026-12-08; hand transcription from the rendered page image (300 dpi); no OCR layer was used as numerical authority.

Printed-form quirks kept in the snapshot: the *Homo sapiens* body weight is printed "70.000" (period as thousands separator) while the telencephalon volume on the same row is printed "1,040,000" (comma); the Body CV of *Erinaceus*, *Tupaia* and *Callithrix* is printed "(*)", the footnote's standardization marker. The reader parses both separator styles and documents them; analysis values are 70000 g and 1040000 mm³.

## Snapshot → data readable

Run `West__1990_TableII.R` in a clean R session. It reads `West__1990_TableII_snapshot.csv`, reshapes to one row per species × structure (printed-dash cells omitted), and writes `West__1990_TableII.csv` (65 rows). It looks up Item encoded by Item name (underscores stripped) in a fresh Sheet1 read of the main registry or `__ReadMeAddON.xlsx` and writes the public TSV under `__Public/comparative-data/` only when registered.

Units: mm³ and g as printed (no conversion). Volumes are **bilateral** (table title).

## What the table is

Group mean volumes of the hippocampal subdivisions — total hippocampus, fascia dentata, hilus, Ammon's horn (= regio inferior + regio superior), subiculum — plus telencephalon volume and body weight, for the European hedgehog, harvest mouse, DBA/2J mouse, yellow-necked wood mouse, Wistar rat, Fisher 344 rat, tree shrew, marmoset and man. Per the chapter's Table I (printed p. 18) all groups are male; adults except the Wistar (28 days) and Fisher-344 (365 days) rats and the men (47–85 years); Timm-stained methacrylate material.

## Provenance and limitations

Data role: **both** — provenance is per row, from the chapter's Table I. *Erinaceus*, *Tupaia* and *Callithrix* re-report West & Schwerdtfeger (1985) (hedgehog material also in West et al. 1984); *Apodemus* re-reports Slomianka & West (1989); Wistar re-reports Slomianka et al. (1989); Fisher 344 re-reports Coleman et al. (1987); *Homo sapiens* re-reports West & Gundersen (1990). Only *Micromys* and DBA/2J are primary here. Count re-reported observations once, at their primary source.

Three cautions. (1) For the three asterisk species the printed volumes are the **body-size-standardized** values of West & Schwerdtfeger (1985), not raw means (Table II footnote) — do not pool them with raw volumes without noting the adjustment. The correspondence is close but not exact: the hedgehog components printed here (FD 44.8, Hilus 9.22) match the 1985 standardized means within rounding, but the printed total here (197; components sum to 196.72) differs from the 1985 standardized group mean (191.98). Both items keep their values as printed; the difference is unresolved in print. (2) Table II's N disagrees with Table I's specimen counts for two groups — hedgehog N = 4 here vs 5 adult males in Table I (the 1985 material was four specimens), Wistar N = 6 here vs 5 in Table I. Table II's own N is carried; both are as printed. (3) Fisher 344 prints a total hippocampus volume (119) although AH, RI, RS and Subiculum are dashes, so the total cannot be decomposed from this table. The Wistar body weight (84.2 g) is consistent with the 28-day age in Table I, not a misprint.

## QA

In-reader table checks pass: 65 analysis rows; all volumes positive; the composite identities hold within printed rounding for every species where the components exist (Hippo = FD + Hilus + AH + Subiculum, 8/8 checkable species; AH = RI + RS, 7/7). Expected analysis rows: **65**.
