# Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration

Streitferdt, C. S., & Caspar, K. R. (2026). Photoprotective demands predict external eye pigmentation in terrestrial mammals. *Ecology and Evolution*, *16*, e74783. https://doi.org/10.1002/ece3.74783

Data: OSF project "Photoprotective demands predict external eye pigmentation in terrestrial mammals", https://doi.org/10.17605/OSF.IO/VMPYC (Kai R. Caspar; files created 18 Nov 2026). The deposit's `README.txt` and the DataCite records of the three files (`hjc3x`, `nfu85`, `hr3c7` -datacite.json) are in this folder. The licence is not stated in the DataCite records (owner check on OSF).

**Data role: both.** Peri-iridal brightness is the authors' own measurement of photographs (primary). Eye size, range latitudes and nocturnality are literature values per species (secondary); their references are kept.

## What this item is
Peri-iridal brightness (grey value 0-255 of the conjunctiva and sclera beside the iris, temporal side of one eye) measured on 960 publicly available photographs of adult animals of 62 terrestrial non-primate mammal species, mostly Carnivora and Artiodactyla. With them: the species' axial eye diameter (mm), minimum and median range latitude, and nocturnality, each with its literature reference; the locality, notes and whether the photograph was taken inside the native latitudinal range; and the photo URL. 930 photographs (15 per species, with two exceptions) form the article's interspecific sample. 30 lions and elephants photographed in zoos outside their range are used only for the intraspecific comparison (`Streitferdt_Caspar_2026_Tanning`).

## Frozen source and reader
`dataset_mammal_peri-iridal_coloration.csv` (755,657 bytes, sha256 `e4e6d57dbb85570a512edcd02b13293e4ba5c705922b2c042d788cdbf7a1398d`), the untouched deposit file (https://osf.io/hjc3x), kept in this folder under its own name (build HOWTO §0a, form b). The owner downloaded it on 8 Dec 2026.

The file is semicolon-separated and Windows-1252-encoded (e.g. "Düsseldorf", "Pére David’s Deer"), with CRLF line ends and quotes doubled inside quoted fields. It has 14 columns and 961 lines. The source already shows "?" where a dash was lost ("PanTHERIA: a species?level database"); this is kept. Script: `Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration.R` reads every field as text (`read.table`, `fileEncoding = "CP1252"`, `quote = "\""`, `na.strings = character(0)`) and stops if the header or the row count differ.

Outputs:
- the analysis CSV `Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration.csv` (960 rows x 19 columns, one row per photograph, file order);
- `reference_tables/Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration_references.csv` (72 rows: `ref_key`, `cited_in_column`, `citation`, `note`): the three reference columns of the file become keys (E01-E21 eye size, L01-L07 latitude, N01-N44 nocturnality, numbered in order of first appearance);
- the public TSV `__Public/comparative-data/10.17605%2FOSF.IO%2FVMPYC_DatasetMammalPeri-iridalColoration.tsv` (Item encoded from the registry).

Definitions: `reference_tables/Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration_definitions.csv`.

**R NOT RUN (Python parity).** There is no R in the build sandbox. The CSV and TSV of 8 Dec 2026 were written by a Python mirror of the script (same reads, cleaning, flags, checks and `write.csv` / `write.table` formatting). Run the R script once to confirm the files and to run `validate_dataset_item()`. The public TSV name comes from `__ReadMe.xlsx`, or from `__ReadMeAddON.xlsx` while the row waits there.

**Columns.** `source_line`, `species_as_published`, `id`, `peri_iridal_brightness`, `eye_size_mm`, `eye_size_ref_key`, `min_latitude_deg`, `median_latitude_deg`, `latitude_ref_key`, `nocturnality`, `nocturnality_ref_key`, `locality`, `notes`, `native_lat_range`, `photo_url`, `in_interspecific_sample` (FALSE for the 30 rows noted "Only used for intraspecific comparison"), `value_flags`, `observation_level`, `source_locator`.

**Cleaning.** Text is trimmed, U+00A0 and runs of white space become one space (4 locality fields had leading or trailing spaces); nothing else changes. Numbers are kept as printed.

## Table checks
The reader runs 14 checks: 12 pass, 2 mismatch. Results stay in `table_checks`; values are kept as printed.
- **One value per species (7 columns; 6 pass, 1 mismatch):** the species-level columns repeat one value on every row of a species, except eye_size. *Potamochoerus porcus* prints 23.192 on 14 rows and 23.2 on line 212; *Felis silvestris* prints 21.934 on 14 rows and 21.9 on line 796. Both are flagged.
- **Photograph URLs (1 mismatch):** 7 URLs are each used for two rows of the same species. These are probably two animals in one photograph: the *Crocuta crocuta* pair is noted "left" and "right up", and the *Capra ibex* pairs show males fighting. All 14 rows are flagged.
- **Pass:** min_latitude <= median_latitude on every row; brightness within 0-255 (range 1.9-251.7); species + id unique; nocturnality only yes/no; native_lat._range only yes/no/ambiguous; the 30 rows "Only used for intraspecific comparison" are all outside the native range.

Cross-item internal check (`internal_checks/Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration_internal_check.R`; 21 pass, 2 mismatch):
- **Agree with the article and README.txt:** 62 species; n = 930 interspecific photographs; lions and elephants 15 inside and 15 outside their range; native-range status 428 (46%), 189 (20%) and 313 (34%); meerkat eye 10.5 mm; the eye-size substitutes (*Cynictis* from *Suricata*, *Nasua narica* from *N. nasua*, *Puma* from eye mass); *Urva auropunctata* and reindeer in the sample; 14 variables, 960 rows, no missing values outside `notes`.
- **Mismatch 1:** the Methods collect "15 pictures per species", but *Giraffa camelopardalis* has 16 and *Canis lupus* 14; the total, 930, still holds.
- **Mismatch 2:** README.txt calls `id` a "Unique ID", but 59 ids (e.g. CC_1) are used once each by two species. Species + id is unique.

## Observations (reported, not corrected)
- Eye size of *Cynictis penicillata* is the *Suricata suricatta* value; its reference cell reads "Value taken from Suricatta suricata" (misspelt as printed).
- 45 rows are noted "Caspar et al. (2023)" (*Oryctolagus cuniculus* 15, *Felis silvestris* 12, *Equus quagga* 7, *Lama guanicoe* 7, *Sus scrofa* 4); the source of these photographs is not explained further.
- Latitudes are species-range values, not the latitude of the photograph; the article uses the median latitude as the predictor.

**Human visual check of snapshot:** not applicable (tabulated and digital already).

Reader: AI assistant (Copilot), Python mirror of the R script, 8 Dec 2026; R NOT RUN - run `Rscript Streitferdt_Caspar_2026_DatasetMammalPeri-iridalColoration.R` to confirm.
