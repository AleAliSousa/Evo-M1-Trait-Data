# Felleman_VanEssen_1991_Table5 — Connectivity table for visual areas

Felleman, D. J., & Van Essen, D. C. (1991). Distributed hierarchical processing in the primate
cerebral cortex. *Cerebral Cortex*, 1(1), 1–47. [Article](https://doi.org/10.1093/cercor/1.1.1)

## What one row represents

Each of the 184 rows represents a **pair of macaque visual areas**. Read the Outputs
columns from `from_area` to `to_area`, and the Inputs columns in the reverse
direction. For the V1 / V2 row, Outputs describe V1 → V2 and Inputs describe
V2 → V1. The relationship and number of levels crossed apply to the pair. The
authors explain this convention on p. 16 and in the Table 5 caption on p. 24.

## Source pages and frozen representation

The snapshot preserves all 18 columns in printed order. Each data row joins the core page to its facing reference page. Area labels appear at
the start of each block. On p. 20 the printed V3A continuation label spans two lines,
recorded as `V3A (cont'd)` in its two heading cells. The reader fills the area
within each block and exposes the two endpoints once per analysis row.

| Analysis observations (first data row = 1) | Pathway pairs on page | Core columns 1–12 | Facing references, columns 13–18 |
| --- | ---: | ---: | ---: |
| 1–55 | 55 | p. 18 | p. 19 |
| 56–104 | 49 | p. 20 | p. 21 |
| 105–157 | 53 | p. 22 | p. 23 |
| 158–184 | 27 | p. 24 | p. 25 |

The printed and PDF page numbers match. To locate the studies underlying a pair,
find its row under the column headings on the left page and read across the facing
page. The reference key starts below the caption on p. 24 and continues on p. 25.
The retained file and SHA-256 are identified below.

## Snapshot layout checks

The 2026-11-27 correction restored the side-by-side grid, printed group blanks,
and the first 23 previously omitted `Levels crossed` values. On 2026-12-02 the
four core page images were aligned to the snapshot rows. This restored two
missing V3A pairs and corrected 19 cells in the 182 previously captured pairs.
The errata below identify each change. Rebuild the local CSV and public TSV from
the repository root with `Rscript Felleman_VanEssen_1991/Felleman_VanEssen_1991_Table5.R`.

## Reading the scan

The PDF text layer drops laminar codes and misreads reference abbreviations and years.
The core transcription was read from the printed grid. The six reference columns were
read from page images, block by block, and aligned using the area pairs on the facing
page. Continuation lines within a citation cell stay with that cell.

## Coding in the Table 5 caption and accompanying text (pp. 16, 24)

- **Origin** (S, B, I): supragranular / bilaminar / infragranular.
- **Termination** (F, C, M): layer-4 predominant / columnar / multilayer avoiding layer 4.
- **Direction** (A, L, D): ascending / lateral / descending.
- **"u"**: the pathway has been demonstrated but its laminar features (hence direction) are
  unknown.
- **"?"** suffix on any code: uncertain.
- **Slash-joined codes** (e.g. "S/B", "F/C", "A/L?"): reported as one or the other across
  sources, or the pattern itself is split/ambiguous — printed verbatim, not resolved to one
  value.
- **HierRel**: "A-D" marks a pair where the laminar patterns in both directions are consistent
  with an ascending-descending hierarchical relationship. “L-L” indicates two lateral directions. "NR"/"NR?" marks a (or uncertain)
  non-reciprocal pathway; "NC"/"NC?" marks a pair whose laminar evidence cannot be classified
  (or is uncertain) into a consistent hierarchical relationship.
- **Levels**: the number of hierarchical levels the pathway crosses in the paper's Fig. 4
  diagram. The source gives a value for each pair, including pairs whose `HierRel` cell is blank.

## Facing-page evidence

The printed headings put Output References in columns 13–15 and Input References in
columns 16–18 on all four pages. For each direction the subheadings are Origin,
Termination and Special. The p. 24 caption reverses the words “input” and “output”
when describing columns 13–18. The reader follows the repeated page headings and
the output/input direction shown on the core pages. The special codes are E for
existence without laminar detail, R for rare, S for sparse and A for absent.
The authors include absences only when they regard them as controversial.

The [printed reference key](reference_tables/Felleman_VanEssen_1991_Table5_reference_key.csv)
contains all 52 entries in source order with their page numbers. Paired asterisks
preserve italics, which footnote a identifies as an abstract or unpublished observation.
Semicolons separate citations or successive qualifiers as printed. Line wraps, spaces
after commas and apostrophe typography are normalised. A blank means no citation was
printed in that field.

The 7a → STP output-termination cell on p. 25 prints `SGR, '88`. The key lists
`SG, '88` and supplies no entry for `SGR, '88`. Both spellings are preserved.
The printed key omits the comma in its SP ’84 and SP ’87 codes. The CIT → STPp
input-origin cell italicises SP ’84, while the key sets it upright. The CIT → TH
and CITv → TF input-origin cells set SP ’87 upright, while the key italicises it.
These are differences in the publication. The analysis keeps each cell as read.

## Source verification on 2026-12-02

| Reference page | Matched area pairs | Populated citation cells | Blank citation cells | Citation mentions |
| ---: | ---: | ---: | ---: | ---: |
| 19 | 55 | 145 | 185 | 147 |
| 21 | 49 | 119 | 175 | 125 |
| 23 | 53 | 111 | 207 | 114 |
| 25 | 27 | 63 | 99 | 74 |
| **Total** | **184** | **438** | **666** | **460** |

All 1,104 cell positions were checked against the source. The 460 mentions count
repeated citations at each occurrence. They do not represent 460 independent studies.
The reader preserves the previous ten analysis fields and appends six citation fields.
The local CSV and public TSV agree in all 184 rows and 16 fields. Human visual signoff
is tracked separately.

## Original-study citation audit

The [citation audit](reference_tables/Felleman_VanEssen_1991_Table5_citation_audit.csv) traces each printed mention to its area pair, direction, attributed feature and source check. Of 460 mentions, 367 link to a located observation in one of 46 registered primary items. The remaining 93 retain the reported value, the available source or retrieval location and the reason a native observation could not be linked. The [study index](reference_tables/Felleman_VanEssen_1991_Table5_citation_sources.csv) includes the unused Barbas 1986 key and the unkeyed `SGR, '88` variant. The source wording and case results belong to the linked paper folders.

| Printed column | Mentions | Verified | Partial | Contradicted | Unresolved | Unpublished |
| --- | ---: | ---: | ---: | ---: | ---: | ---: |
| 13 · Output origin | 117 | 47 | 51 | 6 | 12 | 1 |
| 14 · Output termination | 90 | 23 | 46 | 0 | 17 | 4 |
| 15 · Output special | 41 | 5 | 30 | 0 | 6 | 0 |
| 16 · Input origin | 113 | 29 | 52 | 4 | 27 | 1 |
| 17 · Input termination | 71 | 34 | 27 | 1 | 7 | 2 |
| 18 · Input special | 28 | 5 | 7 | 5 | 11 | 0 |
| **Total** | **460** | **143** | **213** | **16** | **80** | **8** |

**Verified** means the linked original supports the attributed direction, anatomical field and feature at the stated resolution. An explicitly acknowledged full report can supply the missing detail from a preliminary report. **Partial** indicates that the source establishes only part of the claim, for example a projection to an undivided field or one of several reported layers. **Contradicted** records an incompatible observation, a reversed tracer direction or an attribution to the wrong experimental series. **Unresolved** records unavailable evidence or a claim that the inspected source could not establish. **Unpublished** identifies author observations for which an original record could not be inspected. Six citation cells have a printed reference and a blank corresponding laminar code. Their values remain blank.

### Counting observations

The [count-once index](reference_tables/Felleman_VanEssen_1991_Table5_count_once.csv) contains 142 distinct primary record groups supporting 143 verified mentions. The audit links 302 distinct groups in total, of which 56 recur across mentions. Each secondary citation has `additional_review_weight = 0`. For a verified-only analysis, select the primary records named in the index, or filter the audit on `select_primary_record_once = 1`. For an inventory of the main primary records linked to the claims, filter on `select_linked_record_once = 1`. This includes original evidence at a broader resolution, contradictory results and alternative sources. Use those primary tables at their own anatomical and experimental resolution. In the index, `native_from`, `native_to` and `native_feature` describe the original, and `reviewed_pathways` lists all verified Table 5 pathways that use it. A group can identify several tracer-case rows. Counts of animals, hemispheres or independent cohorts require the underlying sample identifiers.

- Gattass et al. (1997, pp. 110, 113) identify the 1983 conference report as preliminary. The V2→V3 and V2→V4 terminal-layer results have two separate primary identifiers, both owned by the full paper. The 1983 abstract adds zero. [Primary item](../Gattass_etal_1997/Gattass_etal_1997_Connectivity.README.md)
- Boussaoud et al. (1990, p. 465) report one undivided MST column for FST injections. The same native observations appear under MSTd and MSTl in the review. For TF→MSTd, the three retrograde tracer rows are `s`, `=`, `s` in the primary table, whereas the review gives `I`. Keep the original tracer observations and their shared animal identifiers. [Primary item](../Boussaoud_etal_1990/Boussaoud_etal_1990_Connectivity.README.md)
- Two V4–MT claims cite Ungerleider and Desimone (1986a), whose injections were in V1 and V2. The MT injection series is in 1986b. The audit retains the printed citation and links the alternative original with its own record IDs. [1986a item](../Ungerleider_Desimone_1986_a/Ungerleider_Desimone_1986_a_Connectivity.README.md) · [1986b item](../Ungerleider_Desimone_1986_b/Ungerleider_Desimone_1986_b_Connectivity.README.md)
- Felleman et al. (1997, p. 22) describe partial reuse of material reported by Burkhalter et al. (1986). The audit retains that warning wherever the later paper informs a 1984 abstract claim. Case correspondence remains open. [1997 case series](../Felleman_etal_1997/Felleman_etal_1997_Connectivity.README.md)

- The Van Essen et al. symposium chapter (pp. 687–689) describes bilaminar PIT and predominantly infragranular CIT inputs to V4. Its Figs. 2B–C and 5 show case 85I-L. Four distinct endpoint claims share this hemisphere. FST is named as an input without a specified layer. The 1986 abstract gives no case IDs. The chapter’s Fig. 4 shows a separate retinotopy case, 85G-R. [Case 85I-L and source passages](../VanEssen_etal_1990/VanEssen_etal_1990_Connectivity.README.md)

Shiwa’s published abstract supports four observations at the resolution of TEO, TE and the grouped parahippocampal input. Ten mentions have partial support and six remain unresolved. The full maps are needed to assess subdivisions, direction and layers. [Shiwa primary item](../Shiwa__1987/Shiwa__1987_Connectivity.README.md)

### Originals to request first

These four requests cover 34 citation mentions. Row numbers refer to the 184-row analysis. The arrows below follow the projection direction, including for the printed input columns.

| Priority | Original to request | Table 5 entries the original could resolve |
| --- | --- | --- |
| 1 | T. Shiwa (1987), *Corticocortical projections to the monkey temporal lobe with particular reference to the visual processing pathways*, *Archives Italiennes de Biologie* 125, pp. 139–154. [Article record](https://pubmed.ncbi.nlm.nih.gov/2821945/) | **16 origins.** The six unresolved claims are CITd/CITv/AITd/AITv → PITv (rows 146–149) and AITd/AITv → CITv (158–159). The maps could also refine the ten partially supported PIT, CIT, TF and TH origins in rows 143, 145, 147, 149–151, 157, 159, 180–181. |
| 2 | S. B. Fenstemaker (1986), *The organization and connections of visual cortical area TEO in the macaque*, Princeton dissertation. [Princeton catalog](https://catalog.princeton.edu/catalog/993017643506421) | **8 mentions.** V4 → AITv origin and AITv → V4 existence (84), PITd/CITd/CITv/STPa → AITd origins (144, 156, 158, 177), and TF/TH → AITd existence (178–179). |
| 3 | D. J. Felleman, E. A. DeYoe, J. J. Knierim, J. Olavarria and D. C. Van Essen (1988), *Compartmental organization of projections from V2 to extrastriate areas V3, V3A, and V4t in macaque monkeys*, *IOVS* 29, supplement p. 115. Request the Felleman-first abstract. [ARVO archive requests](https://arvohelp.crisp.help/en/article/abstract-submission-faqs-1tfg924/) | **6 origins into V4t.** V2, V3, V4, MT, MSTd and FST project into V4t in rows 16, 28, 74, 89, 90 and 92, respectively. The original page is needed to see which source layers and injections were actually reported. |
| 4 | D. R. Brady (1985), *The posterior parahippocampal cortex of the monkey: organization and analysis of major association projections*, University of Iowa dissertation. [Iowa thesis retrieval guide](https://www.lib.uiowa.edu/sc/archives/faq/faqtheses/) | **4 origins.** TF/TH → STPp (171–172) and TF/TH → STPa (174–175). Check whether the source distinguishes both STP subdivisions and identifies infragranular origins for each. |

### Reading and rebuilding the audit

`mention_id` gives the Table 5 data row, printed column and within-cell position. `citation_page` and `page_row` locate the mention on a facing page. `from_area` and `to_area` are oriented in projection direction. `reported` is the printed laminar code or special qualifier, including an inherited qualifier in a multi-citation cell. Printed codes and unresolved attributions remain visible alongside the primary interpretation.

`source_locator`, `source_url`, `primary_observation` and `sample` describe the check, including whether it used an abstract, a full report or a catalog record. `link_relationship` identifies a cited original, an acknowledged full report, an alternative study or a candidate identification. Join `source_item` and `source_record` to the registered primary item. `linked_source_url` points to that item’s publication or archive. `other_mentions` and `first_verified_use` identify reuse of the native record. `additional_source_record` links companion evidence when case identity across publications is unresolved. `overlap_note` covers shared subjects, preliminary reporting or uncertainty about cross-study identity. `next_action` records what evidence would resolve each open question.

Run `python3 Felleman_VanEssen_1991/verify_table5_citations.py` from the project root to check every mention against the frozen grid and the 184-row analysis table, resolve the native records, and verify the study and count-once indexes. After editing curated decisions in the audit, run the same command with `--refresh` to regenerate derived fields and indexes.

## Files

- `Felleman_VanEssen_1991_Table5_snapshot.csv` preserves the 18-column source grid and group blanks.
- `Felleman_VanEssen_1991_Table5.csv` and its public TSV contain one row per area pair.
- The [analysis definitions](reference_tables/Felleman_VanEssen_1991_Table5_definitions.csv) describe the six citation fields.

## Data role

The laminar evidence synthesizes 52 studies, as described on p. 16. The reference
key also identifies the authors’ own unpublished observations on pp. 24–25. The authors
assign the direction and hierarchical relationships and report the number of levels
between areas in their own hierarchy. Treat laminar evidence as a compilation
when combining this table with the underlying studies.

## Reference-panel retry (2026-11-28)

The four facing reference pages (printed/PDF pp. 19, 21, 23, 25) were inspected again. The local PDF text layer misreads citation codes (for example, `FDKOV, '88` as `FDKOV, W` and `UD, '86a` as `UD, '66a`). An OCR draft was kept outside the repository and was not promoted to a snapshot. Institutional copies from NYU and Georgia Tech have the same ABBYY text layer as the local PDF. That retry identified the need for direct source-image transcription, subsequently completed on 2026-12-02.

## Single retained PDF (2026-11-28)

`Felleman-1991-Distributed hierarchical process.pdf` is now the sole local PDF.
It is the owner's fresh `1-1-1.pdf` download from the publisher, renamed to the
existing source filename (SHA-256
`d390101b688e70a8ab86db75980f544270f9cdd4476296d5352afcc3a7ec2ebe`).
Its 47 decoded 300-dpi page images match those in
the older local publisher copy and in the new `1-1-1-AcrobatOCR.pdf` on every
page. The publisher copy has a searchable ABBYY text layer on all 47 pages.

Acrobat's new OCR added text but worsened the reference-panel citation codes
and row layout: for example, it read `FBV, '87` as `FBV, '81` on PDF p. 21 and
split many codes across lines. The older 2.8 MB JBIG2 copy had somewhat
cleaner OCR on p. 19, but no extracted text on reference pp. 21, 23, or 25;
its page images were not the exact publisher CCITT images. A prior hybrid used
that one page and the publisher copy elsewhere. Because the visual source is
the authority and none of the OCR layers is reliable enough to transcribe the
six reference columns unaided, the hybrid and all redundant PDFs were removed.
The December 2 transcription used the retained page images for all six reference columns.

<!-- errata:begin -->
## Errata

Generated from `reference_tables/Felleman_VanEssen_1991_errata.csv` by `_tools/dataset_builder/render_errata.R` -- edit the CSV, not this block. See `_tools/dataset_builder/ERRATA_CONVENTION.md`.

| id | variable | where printed | printed | repo value before | issue | proposed | status | evidence | note |
|---|---|---|---|---|---|---|---|---|---|
| Felleman_VanEssen_1991-E001 | Levels | Table 5, p. 18, V3 / PIP | 1 |  | repo_transcription_error | 1 | confirmed | Retained publisher page image, Table 5 columns 1–12. |  |
| Felleman_VanEssen_1991-E002 | Levels | Table 5, p. 18, V3A / V4 | 1 |  | repo_transcription_error | 1 | confirmed | Retained publisher page image, Table 5 columns 1–12. |  |
| Felleman_VanEssen_1991-E003 | Levels | Table 5, p. 18, V3A / MT | 1 |  | repo_transcription_error | 1 | confirmed | Retained publisher page image, Table 5 columns 1–12. |  |
| Felleman_VanEssen_1991-E004 | Levels | Table 5, p. 18, V3A / PO | 1 |  | repo_transcription_error | 1 | confirmed | Retained publisher page image, Table 5 columns 1–12. |  |
| Felleman_VanEssen_1991-E005 | Levels | Table 5, p. 18, V3A / DP | 2 |  | repo_transcription_error | 2 | confirmed | Retained publisher page image, Table 5 columns 1–12. |  |
| Felleman_VanEssen_1991-E006 | Levels | Table 5, p. 18, V3A / MSTd | 3 |  | repo_transcription_error | 3 | confirmed | Retained publisher page image, Table 5 columns 1–12. |  |
| Felleman_VanEssen_1991-E007 | Term_out | Table 5, p. 18, VP / MT | F |  | repo_transcription_error | F | confirmed | Retained publisher page image, Table 5 columns 1–12. |  |
| Felleman_VanEssen_1991-E008 | Term_out | Table 5, p. 18, VP / FST | F |  | repo_transcription_error | F | confirmed | Retained publisher page image, Table 5 columns 1–12. |  |
| Felleman_VanEssen_1991-E009 | to_area | Table 5, p. 18, V3A / MSTl | MSTl | [row omitted] | repo_transcription_error | MSTl | confirmed | Retained publisher page image, Table 5 columns 1–12. | Restored the full area-pair record before the p. 20 continuation. |
| Felleman_VanEssen_1991-E010 | to_area | Table 5, p. 18, V3A / FST | FST | [row omitted] | repo_transcription_error | FST | confirmed | Retained publisher page image, Table 5 columns 1–12. | Restored the full area-pair record before the p. 20 continuation. |
| Felleman_VanEssen_1991-E011 | Origin_out | Table 5, p. 20, PO / V4t | [blank] | B | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E012 | Dir_out | Table 5, p. 20, PO / V4t | [blank] | u | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E013 | Origin_in | Table 5, p. 20, PO / MSTl | [blank] | B | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E014 | Origin_in | Table 5, p. 20, V4t / MSTl | [blank] | B | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E015 | Term_in | Table 5, p. 20, V4t / MSTl | [blank] | M | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E016 | Dir_in | Table 5, p. 20, V4t / MSTl | [blank] | D? | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E017 | Origin_in | Table 5, p. 22, DP / MSTl | [blank] | B | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E018 | Term_in | Table 5, p. 22, FST / TF | [blank] | A? | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E019 | Origin_in | Table 5, p. 24, AITd / TF | [blank] | I | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E020 | Origin_in | Table 5, p. 24, AITd / TH | [blank] | I | repo_transcription_error | [blank] | confirmed | Retained publisher page image, Table 5 columns 1–12. | Blank cells retain their printed meaning. |
| Felleman_VanEssen_1991-E021 | Dir_in | Table 5, p. 22, FST / TF | A? |  | repo_transcription_error | A? | confirmed | Retained publisher page image, Table 5 columns 1–12. |  |

21 recorded, 0 open (proposed), 21 confirmed, 0 withdrawn.
<!-- errata:end -->
