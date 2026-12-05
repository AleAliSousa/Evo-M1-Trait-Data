# DeMay-Pouliot et al. 2026: cerebellar lobule volumes per specimen (Supplementary Table 2, 103 rows)

DeMay-Pouliot, L., Rothman, R. S., Mathew, V., McNamara, M., Berrios, A., Parks, A. N., Vanier, D. R., Amunts, K., & Smaers, J. B. (2026). Parallel evolutionary expansion of prefrontal projecting cerebellar lobules in primates. *Brain, Behavior and Evolution*. Advance online publication. https://doi.org/10.1159/bbe/abqag001

Supplement: Karger figshare, https://doi.org/10.6084/m9.figshare.33143711 (CC BY 4.0; posted 3 Aug 2026). The article was published online on 30 Jul 2026 (no volume or pages yet); it is not in this folder.

**Registry:** `__ReadMe.xlsx` Sheet1, Item number **Supplementary Table 2** → Item name **`DeMayPouliot_etal_2026_SupplementaryTable2`**, Item encoded **`10.1159%2Fbbe%2Fabqag001_SupplementaryTable2`**.

## Frozen source (born-digital, no derived snapshot)
`Supplementary material-SI_Table_2.xlsx` is the untouched journal file (26,592 bytes, sha256 `23aa0824b5ff998a70b431aefcbf0c3b9c0f723624a720974bb15479f02c0065`), added to this folder by the owner on 4 Dec 2026 and kept under its original name (build HOWTO §0a, form b: the supplement is public at the figshare DOI). The reader reads it with `readxl` (`col_types = "list"`, positional) and never writes it. One sheet, `Sheet1`: A1 the caption "Supplementary Table2: Volumetric estimations of all individuals for all brain regions considered" (printed without a space before "2"); row 2 the header (Species, Specimen, whole cerebellum, Anterior, Vermal VI-IX, HVI, CI, CII-HVIIb, HVIII-IX); rows 3-105 one specimen each. No formulas, blanks or footnotes.

## What the data are
One row is one specimen (one brain): the volume of the whole cerebellum and of six non-overlapping lobule groups: the anterior lobe, the vermal lobules VI-IX, hemispheric lobule VI (HVI), Crus I (printed `CI`), Crus II with HVIIb (`CII-HVIIb`) and hemispheric lobules VIII-IX. The paper compares HVI, Crus I and Crus II with the anterior lobe across 51 primate species (103 specimens): strepsirrhines and tarsiers 21 specimens (one each), platyrrhines 45, cercopithecoids 23, hominoids 14 (5 humans).

- **Units: mm³ (not printed).** Human whole cerebellum is 124,594-196,240 (125-196 cm³), and three values equal the Stephan, Frahm & Baron (1981) Table II cerebellum volumes in mm³ (below). No conversion is made.
- **Side: not printed.** The values have the size of whole, both-sided structures (whole cerebellum is 7-19% of the fresh brain weight of the same specimens; restricted cross-check). Confirm in the article Methods.
- **Observation level:** specimen. Species means are left to the merge.
- **Specimens:** the codes are Düsseldorf catalogue numbers (Stephan, Zilles and Zilles-Amunts collections, Vogt Institute; Amunts is a co-author), printed with the catalogue's spaces, `/` or letter prefix sometimes dropped: `19618` = 1961/8, `13995` = 139/95, `375` = A 375. 99 of 103 are in Zilles et al. (2011) Tables S1-S3 for the same genus.
- **Data role: both.** The lobule volumes are new. The whole cerebellum of *Galago senegalensis* 1186 (672), *Galagoides demidoff* 3826 (413) and *Perodicticus potto* P9 (1699) equals the species value of Stephan et al. (1981) Table II exactly: re-reported, not re-measured. The other whole-cerebellum values differ from the earlier estimates for the same brains (MacLeod et al. 2003 Table 2; Smaers et al. 2011b Table 2) and count as new estimates.

## Build
`DeMayPouliot_etal_2026_SupplementaryTable2.R` (run: `Rscript DeMayPouliot_etal_2026/DeMayPouliot_etal_2026_SupplementaryTable2.R`, or Source it in RStudio) reads the frozen workbook and writes:
- `DeMayPouliot_etal_2026_SupplementaryTable2.csv`: 103 rows x 13 columns.
- the public TSV `__Public/comparative-data/10.1159%2Fbbe%2Fabqag001_SupplementaryTable2.tsv` (Item encoded looked up by Item name in `__ReadMe.xlsx`).

Definitions: `reference_tables/DeMayPouliot_etal_2026_SupplementaryTable2_definitions.csv` (13 columns + 8 `Method:` rows). The lobule structure names (`Cerebellum_anterior_lobe`, `Cerebellar_vermis_VI_IX`, `Cerebellum_lobule_HVI`, `Cerebellum_CrusI`, `Cerebellum_CrusII_HVIIb`, `Cerebellum_lobules_HVIII_IX`) are proposed; `_keys/anatomy_reference.csv` has only `Cerebellum`.

**R run 4 Dec 2026.** The CSV and TSV were first written by a Python mirror of the script (there is no R in the build sandbox; same reads, cleaning, flags, checks and `write.csv` / `write.table` formatting). The owner's R run on 4 Dec 2026 rewrote both byte-identically, with the same table checks (105 pass, 3 mismatch); `validate_dataset_item()`: 8 pass, errata check skipped (no errata file).

**Cleaning.** Text is trimmed and runs of white space collapsed; nothing else changes. Labels and codes are verbatim; the 83 codes stored as numbers are written without decimals. Columns: `source_row`, `species_as_published` (column A), `specimen_id` (column B), the seven volumes named from the printed header with their unit (`WholeCerebellum_Vol.mm3`, `Anterior_Vol.mm3`, `VermalVI_IX_Vol.mm3`, `HVI_Vol.mm3`, `CI_Vol.mm3`, `CII_HVIIb_Vol.mm3`, `HVIII_IX_Vol.mm3`), `value_flags`, `observation_level`, `source_locator`.

**Species.** `species_as_published` keeps every printed label (51; four trinomials). Accepted names are proposed, not applied, in `reference_tables/DeMayPouliot_etal_2026_species_key_proposed.csv` (51 rows for `_keys/Stephan/species_key.csv`, the Düsseldorf-collection key that holds the Smaers et al. 2011 rows), following the existing Stephan-key choices: `Cebus_apella` → *Sapajus apella*, `Lagothrix_lagotricha` → *Lagothrix lagothricha*, `Gorilla_gorilla_gorilla` → *Gorilla* sp. (lump), `Pan_troglodytes_troglodytes` → *Pan troglodytes*, `Varecia_variegata_variegata` → *Varecia variegata*, `Eulemur_fulvus_albifrons` → *Eulemur albifrons*; the rest verbatim. Supplementary Table 1 prints six of these taxa under other names (*Cebuella pygmaea*, *Cercocebus albigena*, *Procolobus badius*, *Gorilla gorilla*, *Pan troglodytes*, *Varecia variegata*).

## Table checks
Reader and internal check edited 2026-12-05 (checks moved; outputs unchanged except the internal-check CSV, which gains 2 rows, written by a Python mirror; R run 2026-12-05 (outputs byte-identical) the edit).

**(1) In the reader** (`table_checks`, not written to a file): section 3 runs 106 checks: 103 pass, 3 mismatch. All comparisons are exact (tolerance 0, values as stored); values are kept as printed.
- **Parts below the whole (103, all pass):** the six lobule groups of each specimen add up to less than its whole cerebellum: 63.6-89.0% (mean 79.0%). The whole also holds lobule X and whatever the six groups leave out.
- **One code per specimen (1 mismatch):** code `1532` is printed for *Aotus trivirgatus* (row 9) and *Saguinus oedipus* (row 78). In the Zilles collection catalogue 1532 is a *Saguinus oedipus*; the *Aotus* row probably carries a wrong code.
- **Copied cells (2 mismatches):** *Microcebus murinus* M87 (row 98) prints 13.41782657 for both HVI and CII-HVIIb; *Cebus apella* 1347 and 196062 (rows 29-30) print the same Vermal VI-IX, 1207.413. Flagged in `value_flags`.

**(2) Cross-item check in `internal_checks/DeMayPouliot_etal_2026_SupplementaryTable2_internal_check.R` (writes `DeMayPouliot_etal_2026_SupplementaryTable2_internal_check.csv`)** (80 checks, 79 pass, 1 mismatch): the species and specimen numbers of Supplementary Table 1 ("List of species used in present study": 51 species, N = 103) agree with Table 2 for every species (51/51), and the species and individual counts printed above each grade in Supplementary Figure 1 (lobules HVI, Crus I and Crus II) are reproduced from the Table 1 groups (22/22; grade membership inferred from the figure legend and the Abstract). **Article statements (2, pass; moved from the reader on 2026-12-05):** 103 specimen rows and 51 species labels in Table 2 ("51 primate species (103 specimens)", Abstract). The 1 mismatch: six taxa are printed under different names in the two tables. Rows 1-78 are the owner's R run of 4 Dec 2026; the 2 appended rows: R run 2026-12-05 (outputs byte-identical to the Python mirror).

Cross-publication checks are in the restricted repo, `restricted_checks/_cross_table/DeMayPouliot_etal_2026_SupplementaryTable2_vs_earlier_publications/` (run 4 Dec 2026): 99 of 103 codes are in the Düsseldorf catalogues (93 as the same species or a synonym); specimens 1180 and 1194 are *Pithecia monachus* there and in Smaers et al. (2011b), not *P. pithecia*; for 20 specimens also in MacLeod et al. (2003) and 14 in Smaers et al. (2011b), the whole cerebellum is within 10% of the earlier value for 9 and 9, but 1.3-2.2 times it for *Cebus apella* 5, *Pan paniscus* 197 (= 1/97) and yn86 (= YN86-137), and *Nasalis larvatus* 1365.

## Printed-data observations (reported, not corrected)
- The 21 strepsirrhine and tarsier rows print 6-8 decimals; the 82 anthropoid rows 1-3. Five strepsirrhine whole-cerebellum values are integers (*Eulemur mongoz* 3224, *Galago senegalensis* 672, *Galagoides demidoff* 413, *Lemur catta* 2035, *Perodicticus potto* 1699); three of them are the Stephan et al. (1981) species values. The lobule volumes of these rows may have been computed rather than read off directly; the article Methods should say.
- *Callithrix pygmaea* 195927: whole cerebellum 935.1 mm³, 2.1-2.8 times the other three marmosets of the species (335.0-438.0). Its code is not in the catalogue as printed (the catalogue has *Cebuella pygmaea* 1929/27 beside 1959/23 and 1959/25).
- Supplementary Table 1 lists the same specimens under group headings (Lorisoids, Lemurs, Tarsiiformes, Platyrrhines, Cercopithecoids, Hominoids); it is used here only for the internal check.

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 4 Dec 2026; R run by the owner 4 Dec 2026 (outputs identical).
