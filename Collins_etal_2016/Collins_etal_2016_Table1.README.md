# Collins et al. 2016 — Table 1 (one chimpanzee)

Collins CE, Turner EC, Sawyer EK, Reed JL, Young NA, Flaherty DK, Kaas JH (2016). *Cortical cell and
neuron density estimates in one chimpanzee hemisphere.* PNAS 113(3):740–745.
doi:10.1073/pnas.1524208113 · Team **Kaas** (Vanderbilt) · isotropic/flow fractionator.

Registry (`__ReadMe.xlsx`): Item **`Collins_etal_2016_Table1`**, encoded
`10.1073%2Fpnas.1524208113_Table1`.

## What the data are
Cell/neuron numbers and densities for **one hemisphere of one chimpanzee** (*Pan troglodytes*, female,
53 y, Texas Biomedical Research Institute), by cortical region: whole cerebral cortex (right, 341 cm²,
9.51 B cells, 3.71 B neurons, 39% neurons) plus V1, V2, a somatosensory block, M1, a premotor block,
and prefrontal cortex. 8 rows (one region per row; V1 also has a left-hemisphere serial-section volume).

## Source → Snapshot → Data readable
Values transcribed from the paper text/figures to `Collins_etal_2016_text_snapshot.xlsx`, frozen as
`Collins_etal_2016_Table1_snapshot.xlsx`. `Collins_etal_2016_Table1.R` →
`Collins_etal_2016_Table1.csv` (**use this**): counts converted to absolute numbers
(9.51 billion → 9.51e9), non-breaking spaces stripped, `% neurons` kept as a fraction. Columns in
`reference_tables/Collins_etal_2016_Table1_definitions.csv`. Rebuild the local CSV and the registered
public TSV from the repository root with `Rscript Collins_etal_2016/Collins_etal_2016_Table1.R`.

### Right prefrontal block, row 9 of Sheet1

The count refers to the high-density dorsomedial block within presumptive granular frontal cortex in this animal's right hemisphere. On printed p. 742 (PDF p. 3), the final sentence under *Prefrontal Cortex* reads “515 cells and 181 million neurons.” Coauthor Emily Turner's dissertation reproduces the article in Chapter 2 and repeats that wording on printed p. 34 (PDF p. 49). Both local workbooks are curator transcriptions. Each retains the printed phrase in G9 and gives “515 million” in M9. The analysis carries 515,000,000 in `n_cells` with the inferred multiplier flagged in `note`. [Collins et al., Results and figures](https://pmc.ncbi.nlm.nih.gov/articles/PMC4725503/) · [Turner, Chapter 2](https://ir.vanderbilt.edu/handle/1803/11720)

The block must contain at least its 181 million neurons and at most the whole hemisphere's 9.51 billion cells. If the printed digits 515 are correct, “million” is the only multiplier among one, thousand, million and billion that fits. Dividing the neuronal count by the reported 36% gives about 503 million cells. Multiplying the block's 13.11 cm² by the reported mean density of 30 million cells/cm² gives about 393 million cells. The authors measured individual pieces. A mean density across pieces need not equal the area-weighted density of the entire block. Neither calculation recovers the reported digits independently. [Collins et al., Results and Methods](https://pmc.ncbi.nlm.nih.gov/articles/PMC4725503/)

Figure 1B maps density intervals, Figure 2B shows estimated marginal mean densities, and Figure 3B plots piece densities against position. None supplies the piece-level cell counts or the exact paired densities and areas needed to sum this block. Miller et al. measured V1 in this animal, and Young et al. measured M1 in a probable specimen match. [Collins et al., Figs. 1–3](https://pmc.ncbi.nlm.nih.gov/articles/PMC4725503/) · [Miller et al.](https://doi.org/10.3389/fnana.2014.00036) · [Young et al.](https://pmc.ncbi.nlm.nih.gov/articles/PMC3583034/)

The Vanderbilt deposit lists the thesis PDF alone. Europe PMC records no supplement or dataset, and the Crossref record lists no correction. Searches by linked DOI (DataCite and Figshare), DOI suffix (Dryad) and article title (DataCite) found no matching deposit. To verify the exact count, obtain the original right-hemisphere worksheet with prefrontal piece assignments and total cell counts, a dated author tabulation, or an author correction for this block. [Vanderbilt deposit](https://ir.vanderbilt.edu/handle/1803/11720) · [Europe PMC record](https://www.ebi.ac.uk/europepmc/webservices/rest/search?query=EXT_ID%3A26729880&resultType=core&format=json) · [Crossref record](https://api.crossref.org/works/10.1073/pnas.1524208113) · [DataCite DOI search](https://api.datacite.org/dois?query=relatedIdentifiers.relatedIdentifier%3A%2210.1073%2Fpnas.1524208113%22) · [Figshare DOI search](https://api.figshare.com/v2/articles?resource_doi=10.1073%2Fpnas.1524208113) · [Dryad search](https://datadryad.org/api/v2/search?q=1524208113)

## Specimen flag — registered as `KAAS-PAN-11_38`

Public dissertation evidence closes the Collins identity link: Turner describes
the same 53-year-old female Texas Biomedical chimpanzee and right flattened
cortex, while Miller identifies her left-hemisphere V1 series as case `11_38`.
Those three source rows are `matched` in
`_keys/specimen_crosswalk/specimen_crosswalk.csv`.

Young et al. 2013 remains a high-confidence **probable** link to the same chimp,
not an accession-confirmed one: Young prints the Kaas lab's single Texas
chimpanzee but omits age, sex, and case number. Its M1 surface area is 2700 mm²
versus 2497 mm² here, consistent with different M1 boundaries. **Do not count
the Young and Collins chimp rows as independent without resolving that flag.**

## Merge note — WIRED into `__merging_cortical_areas` (2026-08-25, owner decision)
The dedupe hold is resolved: whole-cortex surface (341 cm² → 34,100 mm²), V1 (3,504 mm²) and V2
(2,869 mm²) enter as active values; **M1 (2,497 mm²) enters as `superseded_by_Young_etal_2013`** —
same specimen as Young 2013's chimp (boundary difference, 2,700 mm² there), Young is the
M1-dedicated paper, the two are never averaged. The "somatosensory/premotor block" and "Prefrontal
Cortex" rows are dissection blocks — provenance only, not wired. The left-hemisphere V1
serial-section row is a volume and is excluded by the merge's area filter. Cell/neuron **counts**
were wired into `__merging_cell_counts_isotropic_fractionator` on 2026-11-24 (team Kaas): the
right-hemisphere neocortex, V1 and V2 — numbers as the 2 × both-hemisphere estimate (marked) and as
measured (`_right_`), % neurons, and densities per g (served per mg). Since step 7b (2026-11-24,
owner decision of that day) the per-cm² densities are served per mm² (`C.p.mm2`, `N.p.mm2`) and the
**M1 row is wired**: the animal is Young 2013's chimpanzee (`KAAS-PAN-11_38`), so the M1 measures
both tables give are counted once (served from Young; the values here are recorded as the same
data) and the M1 cell and neuron numbers, which only this table gives, are served. The dissection
blocks and the left V1 volume are not served; each has a status and reason in
`__merging_cell_counts_isotropic_fractionator/not_served.csv`
(`__merging_cell_counts_isotropic_fractionator/WIRING_into_cell_counts_isotropic_fractionator.md`).

Pipeline: Source → Snapshot ✅ → Data readable ✅ → Species note ✅ → Online database ✅ → Merge (areas) ✅

## Table snapshot scope audit (2026-11-27)

The local six-page article has no printed Table 1. This workbook is an
analysis-oriented compilation from the paper's prose and figures, as described
above. It is outside the table/matrix snapshot-layout batch; no source-table
layout is claimed. No data cells were changed in this audit.
