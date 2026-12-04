# NeuroMorpho.Org — Jacobs archive, one row per neuron (`Ascoli_etal_2007_database`)

Ascoli, G. A., Donohue, D. E., & Halavi, M. (2007). *NeuroMorpho.Org: A central resource for neuronal morphologies.* Journal of Neuroscience 27(35), 9247–9251. doi:[10.1523/JNEUROSCI.2055-07.2007](https://doi.org/10.1523/JNEUROSCI.2055-07.2007). This is the resource paper. The item itself is the database ([neuromorpho.org](https://neuromorpho.org), RRID:SCR_002145), not a table in that paper. Registry: `__ReadMe.xlsx` Sheet1 row 1370, moved from the primary-data candidates list (D07) on 3 Dec 2026.

## What this item is
There is one row per reconstruction in the **Jacobs archive** of NeuroMorpho.Org. This is the Jacobs laboratory's collection of Golgi-stained neurons from many mammals. Each row holds two things:
- **The neuron's metadata as NeuroMorpho.Org records it:** species, age, sex, body weight, brain-region labels, cell-type labels, stain, protocol, condition, section plane and thickness, objective and magnification, shrinkage, which parts were traced, completeness, and the PubMed ID and DOI of the original article.
- **The 21 morphometric measures NeuroMorpho.Org computes for each neuron:** soma surface; numbers of stems, bifurcations and branches; width, height and depth; average diameter; total length, surface and volume; maximum Euclidean and path distance; maximum branch order; contraction; fragmentation; partition asymmetry; Rall's ratio; local and remote bifurcation angles; and fractal dimension.

**Scope.** The item takes the whole Jacobs archive (API query `q=archive:Jacobs`): every species, region, cell type and imaging set-up. The 1,733 neurons that Jang (2026) analysed are a subset (`Jang__2026` Table S2). Of those, 821 neurons in 21 species are labelled primary motor. Other laboratories' archives are not included. If you want them, add each as its own item; never pool absolute sizes across archives.

## Status on 3 Dec 2026: scripts written, no data yet
NeuroMorpho.Org cannot be reached from Copilot, so the download has to run on your Mac. Nothing in this folder holds values yet.

Pipeline: Source (online database) ✅ → Snapshot ⏳ (download pending) → Data readable ⏳ → Public TSV ⏳ (**R NOT RUN**)

## How to build it (on the Mac)
1. **Optional test (about a minute).** Open `Ascoli_etal_2007_database_snapshot.R`, set `test_n <- 5L` and source it. Look at `Ascoli_etal_2007_database_snapshot_TEST.csv`, then delete it and set `test_n <- NA_integer_` again.
2. **Download.** In R or RStudio, `source(".../Ascoli_etal_2007/Ascoli_etal_2007_database_snapshot.R")` and answer `y`. Or, in Terminal from the repo root: `Rscript Ascoli_etal_2007/Ascoli_etal_2007_database_snapshot.R --download`.
   - It makes one request per neuron (several thousand) with 0.3-s pauses, so expect about an hour.
   - If it stops, run it again. Finished requests are kept in R's user cache folder (`tools::R_user_dir("EvoM1", "cache")`, outside the repo) and deleted once the snapshot is written.
   - If neuromorpho.org does not answer, set `api_base` to the documented alternative `http://cngpro.gmu.edu:8080/api` and run again. When Copilot checked on 3 Dec 2026, neuromorpho.org pages showed the title "Service Interruption Notice".
   - Before running, you can type the release shown on neuromorpho.org into `release_seen`.
3. **Build.** Run `Rscript Ascoli_etal_2007/Ascoli_etal_2007_database.R`, or the sweep (`bash _run_all_scripts.sh --list Ascoli_etal_2007`, then the same command without `--list`). This writes `Ascoli_etal_2007_database.csv` and the public TSV `10.1523%2FJNEUROSCI.2055-07.2007_database.tsv`. It also prints the table checks, any columns left out because they are empty, and any snapshot fields it does not use.
4. **Cross-check (restricted repo).** Run `restricted_checks/_cross_table/Ascoli_etal_2007_database_vs_Jang__2026/Ascoli_etal_2007_database_vs_Jang__2026.R`.
5. **Registry.** Run `_tools/file_list.R` so column L fills. Then set column S (frozen date = download date) and column T (`Frozen`).

Until the snapshot exists, the sweep logs the snapshot script and the reader as FAILED, with the message "No snapshot yet". The sweep never starts the download, because a non-interactive run stops instead.

## File size: where each file goes
The repo keeps files of at most 100 MiB, the largest file GitHub accepts in a push (`AGENTS.md`, "File size and GitHub"). The Jacobs archive should stay far below that. Estimated from the saved 90-neuron reply, each file is about 1.6–2.4 MiB for Jang's 1,733 neurons, and a file would reach 100 MiB only at about 72,000 neurons or more. So all three files are expected in the repo:
- snapshot: `Ascoli_etal_2007/Ascoli_etal_2007_database_snapshot.csv`
- analysis CSV: `Ascoli_etal_2007/Ascoli_etal_2007_database.csv`
- public TSV: `__Public/comparative-data/10.1523%2FJNEUROSCI.2055-07.2007_database.tsv`

While the download runs, finished requests are kept in R's cache folder on the Mac, outside OneDrive and Git. That cache is deleted once the snapshot is written.

Both scripts still check each file they write. A file over 100 MiB goes to the OneDrive large-file folder instead, at `Evo-M1-Trait-Data-large/Evo-M1-Trait-Data/<same path>`. The scripts find that folder through `EVOM1_LARGE`, or else beside `Evo-M1-Trait-Data-restricted`. In the repo, a note named `<file>.OUTSIDE_REPO.txt` is left in the file's place with its location, size and SHA-256. The reader and the restricted cross-check read a moved file through that note. A public TSV over 100 MiB would be missing from GitHub, so the reader warns: slice the item instead.

## Snapshot: `Ascoli_etal_2007_database_snapshot.csv` (written by `Ascoli_etal_2007_database_snapshot.R`)
Each row is one neuron, and the values are kept as the API sends them.
- **Neuron record fields** keep the API's own names. List fields (`brain_region`, `cell_type`, `experiment_condition`, `reference_pmid`, `reference_doi`) are joined with ` | ` in API order.
- **Morphometry fields** get the prefix `morphometry_` and come from `api/morphometry/id/<neuron_id>`. The column `morphometry_status` reads `ok` or `not available (HTTP 404)`.
- **`snapshot_*` provenance columns** record the query, the `totalElements` the API reported, the download start time (UTC), the release you typed and the reply of `api/health`.

The snapshot is frozen. It is written once and never overwritten, and later runs do not use the network. With `refresh <- TRUE` the script downloads again and compares the result with the frozen snapshot, ignoring the provenance columns. Any difference goes to `..._snapshot_NEW.csv` and the run stops for your decision.

The snapshot is a digital download, so no human visual check of it applies: `Not applicable: tabulated and digital already`.

## Reader: `Ascoli_etal_2007_database.R` → `Ascoli_etal_2007_database.csv` + public TSV
The reader:
- renames API fields to house names. Each column, with its API field and unit, is in `reference_tables/Ascoli_etal_2007_database_definitions.csv`.
- keeps text as published and turns numbers stored as text into numbers. "Not reported", "Not applicable" and similar values become empty.
- also splits the label lists into `brain_region_1..3` and `cell_type_label_1..3`, each with a `_more` column for any extra labels.
- adds five flags:
  - `region_label_m1`: a label contains "primary motor" or is M1, area 4 or Brodmann area 4.
  - `region_label_v1`
  - `cell_type_pyramidal`
  - `cell_type_betz_gigantopyramidal`
  - `imaging_60x_oil`: the single imaging protocol Jang used.
- replaces tabs and line breaks inside text with spaces.
- leaves out any column that has no value in any row.

Nothing is averaged: one row is one reconstruction.

## Checks
**Table checks in the reader** (14, results pending). These are relations the source implies; failures are counted, not corrected.
- Rows equal the API's `totalElements`.
- `neuron_id` values are unique.
- Every row is from the Jacobs archive.
- Every neuron has morphometry.
- Branches = stems + 2 × bifurcations.
- Path distance ≥ Euclidean distance.
- 0 < contraction ≤ 1.
- Minimum age ≤ maximum age, and minimum weight ≤ maximum weight.
- Soma surface, surface and volume agree (within 0.5%) between the neuron record and the morphometry record.
- Every value meant as a number reads as one.
- Every API field the reader maps is present.

**Cross-check against Jang (2026)** (restricted repo, `_cross_table/Ascoli_etal_2007_database_vs_Jang__2026`; result pending). It checks:
- whether all 1,733 Table S2 neurons are in the download;
- whether their species, brain-region and cell-type labels agree, and whether the per-species counts equal Table S1;
- whether Jang's stated inclusion rules, applied to the whole archive, give 1,733 neurons in 25 species.

## Cautions for use
- **The same neurons are already in this repo as summaries.** The Jacobs-laboratory Golgi papers (for example `Jacobs_etal_1997`, `Jacobs_etal_2001`, `Jacobs_etal_2015`, `Jacobs_etal_2018`, `Nguyen_etal_2019`, `Reyes_etal_2016`) and `Jang__2026` report means of these tracings. Match neurons by `original_article_doi` and never add both the neurons and the summaries.
- **Use one archive and one protocol.** Do not pool absolute sizes across archives. Jang (2026, citing Scorcioni et al. 2004) shows that differences between laboratories in diameter can exceed differences between cell types. Within this archive, objective and magnification vary (for example 40× dry against 60× oil). Use `imaging_60x_oil`, `physical_integrity_as_published` and the shrinkage fields to keep comparable neurons together.
- **`diameter_mean_um` is not Jang's caliber.** It is NeuroMorpho.Org's average diameter, not the length-weighted dendritic caliber.
- **Standardized reconstructions are rotated to their principal axes.** `width_um`, `height_um` and `depth_um` therefore follow those axes.
- **There are no spine measures.** For spines, use the printed Jacobs tables.
- **The database changes between releases.** Release 8.7 (29 Oct 2026) added 40,417 reconstructions. This item is frozen at its download date.
- **`body_weight_*_g` is body weight, not brain mass.**

## Licence and citation
- **Licence.** Downloads from NeuroMorpho.Org are listed as CC BY 4.0 in the INCF infrastructure catalogue. The site's own Terms of Use page could not be opened from Copilot, so **confirm the terms before pushing the snapshot, CSV or TSV to GitHub.**
- **Citation.** Cite NeuroMorpho.Org (RRID:SCR_002145), the resource paper (Ascoli et al. 2007) and the original article of every neuron used (`original_article_doi` / `original_article_pmid`).

## Provenance
- **API details.** The endpoints, the 500-record page limit and the record layout come from the official NeuroMorpho.Org API reference, read 3 Dec 2026 on its mirror (cng.gmu.edu:8080/neuroMorpho/apiReference.html). Field names and list fields were checked against a saved API reply of 90 neurons (`BallesterosYáñez_etal_2006/reference_tables/BenavidesPiccione_etal_2006_NeuroMorpho_90_metadata.json`).
- **Who wrote it.** The scripts, definitions and this README were written by Microsoft Copilot (AI assistant) on 3 Dec 2026. The same day, after the owner asked for a file-size rule, the size check was added to both scripts and to the cross-check; its limit was first 25 MiB and then 100 MiB (owner decision, same day). **R NOT RUN.**
- **Who reads the values.** The download script will read the values from the API. No person or AI transcribes any value.

## For the owner
1. Run the download and the build (steps 1–5 above).
2. After the build, look at the printed table checks, any columns left out, and which labels `region_label_m1` catches (it should agree with the 821 primary-motor neurons of Jang Table S2; the cross-check reports this).
3. Confirm the NeuroMorpho.Org licence terms before the first push.
4. After the download, propose species-key rows for NeuroMorpho.Org's species names (for example 'giraffe', 'Baboon', 'clouded leopard') in `_keys`.
5. Decide whether other archives are wanted, each as a separate item.
