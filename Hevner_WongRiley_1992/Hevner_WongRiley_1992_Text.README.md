# Hevner_WongRiley_1992_Text

**2026-11-26 public completion.** The item now has an exact row in the main `__ReadMe.xlsx` registry. Running `LANG=en_US.UTF-8 LC_ALL=en_US.UTF-8 Rscript --vanilla Hevner_WongRiley_1992/Hevner_WongRiley_1992_Text.R` wrote `__Public/comparative-data/10.1002%2Fcne.903260310_Text.tsv`. Earlier “not registered” or “public TSV pending” statements below describe the initial build date. Human source review remains as separately recorded.


**Item name** `Hevner_WongRiley_1992_Text` · **Item number** `Text` (mirroring WongRiley_etal_1993_Text / Kennedy_etal_1978_Text) · **Item encoded** `10.1002%2Fcne.903260310_Text` (derived; the registry is the authority) — the owner's existing registry row for this paper has a blank Item number; a NEW row for this item is in `Hevner_WongRiley_1992_Text_registry_row.xlsx` (and one for the sibling `_OrdinalLaminar`).

Hevner, R. F., & Wong-Riley, M. T. T. (1992). Entorhinal cortex of the human, monkey, and rat: Metabolic map as revealed by cytochrome oxidase. *Journal of Comparative Neurology*, 326(3), 451–469. <https://doi.org/10.1002/cne.903260310>

**Item full original title:** Values printed in running text: ABSTRACT (p. 451), MATERIALS AND METHODS (p. 452) and RESULTS (pp. 453, 455, 459). The paper prints no table.

## Source

PDF held in the private source repository: `Hevner_WongRiley_1992/Hevner-1992-Entorhinal cortex of the human, mo.pdf` (Wiley scan with OCR text layer, 19 pages = journal pp. 451–469). DOI verified against the page-head stamp and CrossRef on 2026-11-18 (J Comp Neurol 326: 451–469, 1992; Hevner & Wong-Riley). All 19 pages inspected: Figs. 1–9 are photomicrographs; no table, no plot, no densitometry — the paper is qualitative.

## What quantitative content the paper has

- **Tables:** none. **Densitometry:** none — the paper is qualitative ("checked" on all 19 pages). **Figures:** Figs. 1–9 photomicrographs (Nissl, CO histochemistry, CO immunohistochemistry; cross and tangential sections); scale bars 0.5 / 1 / 2 mm are not data and are not rowed.
- **Text:** 39 printed numeric lexemes — specimens and methods (p. 452), the abstract's island count (p. 451), field counts (p. 453), island diameter (p. 455) and the dark-spot / island counts (p. 459). All laminar CO statements are ordinal and live in `Hevner_WongRiley_1992_OrdinalLaminar`.

### Specimens (value_status = demographic; METHODS p. 452)

| row | p. | quantity | species as printed | group | value | unit |
|---|---|---|---|---|---|---|
| 2 | 452 | number of animals | Sprague-Dawley rats | adult male | Seven | rats |
| 3 | 452 | body weight | Sprague-Dawley rats | adult male | 300-400 | g |
| 11 | 452 | number of animals | macaques | adult male and female | six | macaques |
| 12 | 452 | number of animals | Macaca fascicularis | adult | two | animals |
| 13 | 452 | number of animals | M. radiata | adult | two | animals |
| 14 | 452 | number of animals | M. mulatta | adult | two | animals |
| 15 | 452 | body weight | macaques | adult male and female | 2.7-6.7 | kg |
| 23 | 452 | number of hemispheres | human | all specimens | six | hemispheres |
| 24 | 452 | number of individuals | human | all specimens | four | individuals |
| 25 | 452 | age (youngest) | human | all specimens | 3 | days |
| 26 | 452 | age (oldest) | human | all specimens | 80 | years |

Human: "obtained at autopsy (12–24 hours postmortem) from normal individuals without evidence of neurological disease ... Specimens from six hemispheres from four individuals (ages 3 days to 80 years) were found acceptable" — **sex of the human cases is not printed**; the 3-day-old is mentioned again on p. 453 (same essential features as adults; only adult tissue illustrated). Fixation: rats perfused (4 % paraformaldehyde, postfix 1 h); monkey EC blocks and human specimens immersion-fixed 4–6 h in cold buffered 4 % paraformaldehyde ("exactly as described above for monkey tissue"), human EC processed in parallel with striate cortex as a CO-integrity control.

### Methods values (value_status = method)

| row | quantity | species | value | unit |
|---|---|---|---|---|
| 4 | anesthetic concentration (chloral hydrate) | Sprague-Dawley rats | 4 | % |
| 5 | anesthetic dose (chloral hydrate, i.p.) | Sprague-Dawley rats | 10 | ml/kg |
| 6 | perfusion volume (warm phosphate-buffered saline) | Sprague-Dawley rats | 30 | ml |
| 7 | perfusion volume (cold buffered fixative) | Sprague-Dawley rats | 100 | ml |
| 8 | fixative concentration (paraformaldehyde) | Sprague-Dawley rats | 4 | % |
| 9 | postfixation duration (immersion) | Sprague-Dawley rats | 1 | hour |
| 10 | cryoprotectant concentration (sucrose) | Sprague-Dawley rats | 4-30 | % |
| 16 | anesthetic dose (ketamine, i.m.) | macaques | 20 | mg/kg |
| 17 | anesthetic dose (sodium pentobarbital, i.v.) | macaques | 30 | mg/kg |
| 18 | anesthetic dose (sodium pentobarbital, i.p., in addition to i.v.) | macaques | 30 | mg/kg |
| 19 | anesthetic dose (sodium pentobarbital, i.v., alternative regimen) | macaques | 65 | mg/kg |
| 20 | fixation duration (immersion) | macaques | 4-6 | hours |
| 21 | fixative concentration (paraformaldehyde) | macaques | 4 | % |
| 22 | postmortem interval before fixation | human | 12-24 | hours |
| 27 | section thickness | rat | 30 | µm |
| 28 | section thickness | monkey | 30-40 | µm |
| 29 | section thickness | human | 40-60 | µm |
| 30 | antibody dilution (anti-CO), most concentrated | all species | 1000 | dilution factor (1:x) |
| 31 | antibody dilution (anti-CO), most dilute | all species | 4000 | dilution factor (1:x) |

### Abstract / Results values

| row | p. | quantity | value | unit | qualifier |
|---|---|---|---|---|---|
| 1 | 451 | number of CO-reactive layer II islands | 200-250 | islands | ~ (approximately), range |
| 32 | 453 | age of youngest specimen | 3 | days | restatement of METHODS |
| 33 | 453 | number of EC fields (nomenclature) | seven | fields | count |
| 34 | 453 | number of EC fields visible in Figure 1 | Five | fields | count |
| 35 | 455 | CO island diameter | 200-800 | µm | range (mostly) |
| 36 | 455 | number of CO island groups | Two | groups | count |
| 37 | 459 | number of dark spots on the intact EC surface (one hemisphere, Fig. 3A) | 247 | dark spots | count (probable underestimate) |
| 38 | 459 | number of CO islands (one hemisphere, Fig. 3B) | 224 | CO islands | count (probable underestimate) |
| 39 | 459 | number of macaque species | three | species | count |

## Pipeline

```
Source (PDF)
  -> Hevner_WongRiley_1992_Text_snapshot.R   writes the frozen snapshot (hand-typed printed-text block)
  -> Hevner_WongRiley_1992_Text_snapshot.csv   FROZEN: 40 rows x 14 cols (header + 39 printed values)
  -> Hevner_WongRiley_1992_Text.R   parse + harmonise units + table checks
  -> Hevner_WongRiley_1992_Text.csv   39 rows x 31 cols  ("use this")
  -> internal_checks/Hevner_WongRiley_1992_Text_table_checks.csv   4 checks
  -> __Public/comparative-data/10.1002%2Fcne.903260310_Text.tsv   (written by the build once registered)
  -> reference_tables/Hevner_WongRiley_1992_Text_definitions.csv
```

## Who read the values, when, and how it was checked

**Hand transcription** (HOWTO method 5) by an AI assistant (Claude) on 2026-11-18 from 170–200 dpi renders of PDF pages 1, 2, 3, 5 and 9 (journal pp. 451, 452, 453, 455, 459; `pdfplumber`), typed as a verbatim printed-text block into `Hevner_WongRiley_1992_Text_snapshot.R` (freezes, refuses to overwrite a differing copy). The OCR layer interleaves the two columns and garbles µm ("km", "pm") and "ml/kg" ("mlikg"); every number was read from the page image. The build script contains no printed value; run with `Rscript` (conda env `evom1-r`, `LC_ALL=en_US.UTF-8`) from a clean session on 2026-11-18; it stops, as expected, at `Expected one registered item row for Hevner_WongRiley_1992_Text` (CSV and checks are written before that point).

### Constructed snapshot

One row per printed value lexeme with page, section, location and the quoted sentence. A printed range is ONE row (`value_printed` keeps the range; the build parses low/high and a DERIVED midpoint); number words are kept as printed and parsed in the build; "~" is kept in `stat_as_printed`; "ages 3 days to 80 years" is two rows because the units differ; antibody dilutions "1:1,000 to 1:4,000" are two rows with the dilution factor as value.

## Table checks

4 checks, result in `internal_checks/Hevner_WongRiley_1992_Text_table_checks.csv`: **4 pass, 0 mismatch** (run of 2026-11-18).

| check_id | basis | observed | printed | status |
|---|---|---|---|---|
| macaque_species_sum | two M. fascicularis + two M. radiata + two M. mulatta vs six macaques (p. 452) | 6 | 6 | pass |
| macaque_species_count | three macaque species (p. 459) vs the three binomials printed in METHODS | 3 | 3 | pass |
| island_count_abstract_low | abstract ~200-250 islands: counted 224 islands (p. 459) lies within the range | 1 | 1 | pass |
| hemispheres_ge_individuals | six hemispheres from four individuals (p. 452): hemispheres >= individuals | 1 | 1 | pass |

## Data role

**primary** for all rows (the authors' own specimens, procedures and counts). The 'seven fields' count is Amaral et al. (1987) nomenclature adopted by the authors (`value_status = nomenclature`), kept primary because it describes the parcellation used for this paper's own data.

## Species names

Printed: 'Sprague-Dawley rats', 'macaques' with 'Macaca fascicularis', 'M. radiata', 'M. mulatta', 'human', 'monkey', 'rat'. Nine variant rows (`source_publication = Hevner_WongRiley_1992`) were appended to `_keys/General/species_key.csv` on 2026-11-18 (macaque binomials to species taxids 9541 / 9548 / 9544; pooled 'macaques' / 'monkey' to `Macaca sp.` 9539; rats to *Rattus norvegicus* 10116; human 9606). The antibody-dilution rows apply to all species and carry `Species = NA`.

## Human visual check of snapshot

Pending human RA. A person still needs to lay the snapshot beside pp. 451, 452, 453, 455 and 459 and record `DDMMYYYY_initials` in the `Human visual check of snapshot` column.
