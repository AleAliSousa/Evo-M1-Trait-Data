# Burger et al. 2019 — Supplementary Data SD1 (brain & body mass)

Burger JR, George MA Jr, Leadbetter C, Shaikh F (2019). *The allometry of brain size in mammals.*
Journal of Mammalogy 100(2):276-283. doi:10.1093/jmammal/gyz043

Supplementary Data **SD1** — brain-size data for **1,552 mammal species**: mean brain mass and
mean body mass (grams), sample sizes, sex, and one or two primary literature references per
brain-mass value. SD2 (`gyz043_suppl_supplement_material.docx`) holds the full reference list.

## What we built
A house-style build was missing (the folder had only the raw supplement + a hand-placed public
TSV). Now built to convention:

- **Frozen source (digital-native):** the journal download
  `gyz043_suppl_Supplement_Data.csv` (14 columns, 1,552 rows) is machine-readable, so it **is** the
  frozen source — kept verbatim, never edited (see `__HOWTO_build_a_dataset_file.md` §0a invariant 1).
  A legacy `_snapshot.xlsx` remains in the folder. Its 1,553 × 14 worksheet
  grid was checked cell for cell against the journal CSV on 2026-11-27; the
  reader continues to use the journal CSV directly.
- **Reformat:** `Burger_etal_2019_SupplementaryDataSD1.R` reads the source CSV directly, adds the accepted
  binomial as `species_sci` (using the documented release mapping; printed
  `Binomial` preserved), and writes:
  - `Burger_etal_2019_SupplementaryDataSD1.csv` (analysis-ready)
  - `__Public/comparative-data/10.1093%2Fjmammal%2Fgyz043_SupplementaryDataSD1.tsv`
    (public, DOI-encoded — **regenerated with `species_sci`**, replacing the earlier hand-placed
    copy that lacked it)
- **Definitions:** `reference_tables/Burger_etal_2019_SupplementaryDataSD1_definitions.csv`.

## Data role
**Secondary (compilation).** Each brain-mass value carries its own primary reference
(`BrainReference1/2`); the underlying primaries are the merge-worthy sources. Body mass and brain
mass are both compiled here.

## Quality caveats (from the source)
- `Brain.resid` / `T_resid` are **not reproducible** — the authors could not reproduce them and
  advise deriving residuals anew from a current phylogeny. Kept for provenance, flagged
  `do not use as-is` in the definitions.
- Volumes were converted at **1 cm³ = 1 g** where a source reported volume (per Burger et al.,
  following Isler & van Schaik 2009).
- Subspecies were pooled to species by sample-size-weighted means (source methods).
- A few body-mass values look anomalous in the source itself (e.g. *Aotus lemurinus* 9,026 g,
  *Tapirus bairdii* 14,260 g) — these are in SD1 as published and are surfaced by the
  `__merging_body_ecology` disagreement report, not introduced here.

## Species names
The frozen journal CSV retains Wilson and Reeder's (2005) `Binomial` labels
with underscores. The analysis reader keeps that source column. It uses spaces
for the `species_sci` analysis label and applies 52 spelling or name mappings
from the project's November 2026 release. The mappings are keyed by the exact
source label. [Analysis name mapping](reference_tables/Burger_etal_2019_SupplementaryDataSD1_analysis_names.csv)

The mapping reproduces the item-specific analysis labels at commit
`d7ece16996408a9d0a937ccf9567137ba2e83403`. On 2026-12-02 the assistant
read all 1,552 source rows using the project keys and item reader from that
revision, applying the release's fallback to the space-separated printed name
when a key had an empty accepted name. All 1,552 labels matched the approved
public TSV. The analysis-name file records only the 52 exceptions to the
space-separated spelling. Both exports now use this same mapping, including
the 231 labels formerly blank in the local CSV. Current taxonomic resolution
for comparisons remains available through the project species keys.

## Registry
Already registered in `__ReadMe.xlsx` Sheet1 (row 27): Publication `Burger_etal_2019`, 1st Author
Burger, year 2019, DOI 10.1093/jmammal/gyz043, Item `Supplementary Data SD1`, encoded
`10.1093%2Fjmammal%2Fgyz043_SupplementaryDataSD1` (matches the public TSV). Progress stage set to
FINISHED.

## Downstream use
Body mass feeds `__merging_body_ecology` (secondary role). Brain mass is a candidate for a
brain-mass / volumes cross-check. Both are all-mammal (1,552 species).

## Checks
- Analysis CSV = 1,552 rows (one per species; no duplicate binomials). First-party compilation;
  no independent curated copy to audit against.

## 2026-10-29: measured versus estimated mass

The source's `Mean_brain_mass_g` is a mixture of direct mass measurements and volume-derived mass estimates. In the currently audited harvest, at least 617 of 1,552 species entries (39.8%) trace to endocranial capacity, including the now-read Mace methods. This is a lower bound; remaining untraced records are not thereby established as weighed masses. The brain-mass merge retains known calculations in separate estimated-mass traits, preserves their reported gram values and source basis, and keeps unresolved cases in review. Burger's 1 g/cm3 convention does not justify reversing a copied value that may already include an earlier compiler's conversion. See `__merging_brain_mass/README__merging.md`.

## Reference linkage

`BrainReference1` and `BrainReference2` retain the source's exact abbreviated
labels, including compressed spelling (e.g. `Stephanetal.1981`). The journal
CSV is the frozen source. `reference_tables/Burger_etal_2019_SupplementaryDataSD1_references.csv`
indexes individual printed labels to entries in the supplied SD2 bibliography;
multiple labels can map to the same entry. `reference_columns.csv` declares
both fields as sources for `Mean_brain_mass_g`, and the derived `source_match`
files record row-level links. These are reported source attributions, not proof
that every cited study is primary or that it measured each value directly.

Rebuild the reference index from the two journal downloads with
`python3 Burger_etal_2019/Burger_etal_2019_references.py`, then run
`source('_tools/dataset_builder/source_match.R'); build_source_match('Burger_etal_2019', 'Burger_etal_2019_SupplementaryDataSD1')`
from the repository root. The index matches first author and year against SD2,
with explicit aliases for the primate Isler label, von Bonin and PanTHERIA.
Labels without a unique SD2 match are left unresolved, including SD1/SD2 year
disagreements; these are not silently equated. The `value_without_key` issues
for an empty optional `BrainReference2` are expected. Source-match's
punctuation-tolerant matching can attribute synonymous spellings to one of the
listed keys; the `key_cell_as_printed` column preserves the original cell.
