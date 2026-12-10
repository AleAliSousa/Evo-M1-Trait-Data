# Evo-M1 Comparative Brain-Trait Data — Shiny app

A public web app to **search, filter, plot, and download** the comparative
brain-trait data compiled in this project.

This is the single reference for the app: how to update it, how it gets its
data, and how to run it locally.

---

## Exploring measurements

- **Species explorer:** find traits, then select a row under **Values & sources** to see source items, publication links, and original references where retained.
- **Plot & data:** replaces the separate Compiled database and Regression tabs. Start with X and Y; use **Adjustments & phylogeny** for controls and PGLS. The plot, model, inclusion audit, and table share species/order/cohort filters. Hollow points indicate source reports differing by more than 2x. Small samples still show a scatter even when no model can be fitted.
- **Data & sources:** initially shows X, Y, and controls. Uncheck that option to browse every measurement. Expand **Filter table / choose columns** for domain, class, dataset, source/item search, and the useful original table columns. These table filters do not change the regression; the shared species filters do. Downloads include definitions, item tokens, contributors, and retained source details. Select a row to open its source panel.
- **Brain structures → Scatterplot / regression:** choose two kinds of measurement. Points pair the same stated anatomical structure within each species. Ambiguous matches are excluded until the series selectors identify one value on each axis. Added species can overlay on common axes or use separate panels with free scales. OLS statistics are calculated per species on the plotted scale; empty/insufficient overlap is reported. Select a paired row to inspect its two measurements. Astrocyte-specific measures are offered only where the compilation actually has them; non-neuronal counts are not relabelled as astrocyte counts.
- **Compare sources:** optional agreement checks, formerly Reconcile sources. Select a candidate pair to inspect species differences. **Preview preferred values** is a temporary first-available selection, not a database edit. Exact unit changes (1 mL = 1,000 mm³) are distinct from differences in anatomy or measurement method.
- **Old labels:** a label that was renamed or retired in step 34 or later is listed in `__compiled/label_renames.csv`. Typing the old name in
  **Compare sources → Variable contains**, or opening the app with `?label=OLD` (several: `OLD|OLD2`), finds the label that serves the trait now and says so.

“Additional published datasets” replaces the vague “Supplementary sources” label. It covers source-specific traits outside the main subject merges, including primary observations and literature compilations. It does not mean all records are secondary or redundant. Source panels display the registry's item role and earlier-source notes when available. Exact item matches and publication/contributor-only candidates are labelled separately; a candidate is not asserted to be the originating item. The source catalogue includes item names for searching.

## Rebuilding taxonomy and checking changes

The taxonomy builder reads the canonical `__merging_*/*_long.csv` outputs, the species reference, the dated offline NCBI snapshot, existing name keys, and genus/family lookups. It no longer depends on deleted copies under `__ShinyApp/data`. It preserves species labels while classifying recognized aliases. `_keys/genus_taxonomy_fallbacks.csv` supplies documented fossil-genus classifications when NCBI has no entry; `Order_basis` records the route in the app's **Selected species** table. Conflicting genus mappings are not propagated. Missing common-name and non-mammal classifications remain explicit.

```bash
python3 _keys/build_species_taxonomy.py
Rscript __ShinyApp/build_data.R
Rscript _checks/shiny_usability.R
```

The source manifest now carries exact registry item names, publication identifiers, team, data role, item title, and earlier-source notes. Rebuild and push this manifest together with app changes. The two generated files under `data/` remain the only bundled derived tables; taxonomy is read from `_keys/species_taxonomy.csv`.

## Updating the app after you change data

Whenever you change any data in this repo (a spreadsheet, a merge, a source
table), run the updater and it will refresh the live app for you.

- **macOS** — double-click **`Update_ShinyApp.command`** in the repo root
- **Windows** — double-click **`Update_ShinyApp.bat`** in the repo root

Or, from a terminal in the repo root:

```bash
Rscript update_shinyapp.R
```

That's it. A window opens and shows its progress, then says `✅ Finished`.

### What it does (three steps)

1. **Rebuild** the derived data (`__ShinyApp/build_data.R`).
2. **Push** the changes to GitHub — this is what actually updates the **live
   data**, because the app reads its data straight from GitHub at runtime.
   Only the app and the data it reads are staged (`__ShinyApp/`, `__merging_*/`,
   `_keys/`, `__Public/`, plus `____EvoM1_TraitTable/` and `__ReadMe.xlsx`, which
   `build_data.R` reads). Any other change in the repo is left for you to commit,
   and the updater reports how many files it left out.
3. **Deploy** the app to shinyapps.io (only strictly needed when the app code or
   its offline fallback data changes; done every run to be safe).

### Options

Add any of these after the command (they also work on the double-click
launchers if you run them from a terminal):

| Option | Effect |
|--------|--------|
| `--no-deploy` | Just refresh the data on GitHub; skip the shinyapps.io upload. Good for a plain data update — the live app picks it up automatically. |
| `--no-push` | Rebuild + deploy, but don't commit/push to GitHub. |
| `--no-build` | Skip the data rebuild; push/deploy what's already on disk. |
| `--all` | Stage every change in the repo for the commit, as the updater did before. Use it when you do want everything pushed. |
| `--help` | Show the built-in help. |

Example — refresh the live data without re-uploading the app:

```bash
Rscript update_shinyapp.R --no-deploy
```

### First-time setup (once per computer)

1. Install **R**: https://cran.r-project.org
2. The updater installs any missing R packages for you the first time it runs.
3. Configure your shinyapps.io account **once** (needed only for the deploy
   step). Log in at https://www.shinyapps.io → **Account → Tokens → Show →
   "Show secret" → Copy to clipboard**, then paste the copied line into R:

   ```r
   rsconnect::setAccountInfo(name = "...", token = "...", secret = "...")
   ```

   If you skip this, the updater still refreshes the data on GitHub and just
   reminds you to do the setup before it can deploy.

---

## What the app contains

- **Species explorer** — start with Order → Genus → one or more species, or
  search a scientific species name directly. Leave species blank to inspect
  every species in the selected order or genera. The **Explore Ctenomys
  (tuco-tucos)** button loads the full genus. View traits present in **any** or
  **every** selected species, narrow by domain, compare values side by side
  (up to 60 species), inspect sources, and download values or trait coverage.
  Missing cells stay missing; numeric zero and categorical values count as
  available. Counts refer to compiled measurements, not every raw source table.
  Where a species lacks an Order, a unique Order recorded for its genus is used
  for navigation and explicitly marked in **Selected species**. Ambiguous or
  unmatched cases remain **Unknown**. Genus selection never pools trait values.
- **Regression** — numeric response and predictor, with body size, brain size
  (one explicitly selected measurement basis), both, or additional covariates.
  **Use these species in Regression** transfers the explorer's species set.
  Scope, X/Y availability, completeness, and log/tree eligibility counts show
  the sample losses; **Data coverage** lists and exports individual exclusions.
  **Before and after adjustment** fits unadjusted and adjusted models on the
  same species. OLS and optional PGLS are supported. Constant and exactly
  collinear predictors return an explanatory message. The partial scatter uses
  OLS residuals and an OLS line; PGLS coefficients are reported separately.
- **Compiled database** — harmonized long tables including
  **brain-structure volumes**, **cell counts**, and the **EvoM1 trait table**
  (behavioural, ecological, life-history, and cellular traits — dexterity,
  corticospinal tract, gyrification, interlaminar astrocytes, locomotion, gait,
  manipulation, handedness, diet & foraging, vocal repertoire, V1 synapse /
  mitochondria / neuron density, and more). Filter by dataset, species, measurement,
  and source; download the current selection; scatter any two numeric variables
  (log-log with fit line).
- **Source tables** — every per-publication TSV in `__Public/comparative-data`,
  each shown with its full citation and linked to its DOI / PubMed /
  ISBN / dissertation record (the identifier is the clickable link text), with
  source notes where available.
- **About tab** — dataset summary plus a CC BY 4.0 license and attribution
  notice.

Run the species-explorer and regression checks from the repo root:

```bash
Rscript _checks/shiny_species_regression.R
```

These checks read local data and do not rebuild it. Local mode also reads the
phylogeny from `_keys/mammal_tree.*` without attempting a network fetch.

### Taxonomic orders and references in plot downloads

Rebuild navigation taxonomy with `python3 _keys/build_species_taxonomy.py`.
It uses the current compiled species universe, the species reference and NCBI
snapshot, explicit taxonomy in the checked-in AnAge, amniote, metabolic-rate
and dispersal databases, and agreement among source-label keys. Exact labels
are preferred; unambiguous family/genus classifications fill gaps. Each result
retains `Order_basis`; `Genus` prevents common-name words such as "Tree" from
being treated as genera. This classification does not rename or pool species.
Unmatched or conflicting labels retain `Unknown` in the app.
The regression checks write `_checks/shiny_taxonomy_unresolved.csv` with these
labels and their originating datasets for curation.

`_tools/update_navigation_taxonomy.py` starts with NCBI and automatically
continues missing Orders through MDD (mammal names and synonyms), GBIF, ITIS,
and PBDB for fossils. NCBI absence or a service error is not a terminal outcome.
Source-reviewed spellings/abbreviations and specialist evidence support the
remaining labels without changing species identity. Full instructions and the
handoff rules are in `_keys/README_navigation_taxonomy.md` and root `AGENTS.md`.
It requires network access; the normal taxonomy rebuild uses checked-in files
only. Source references and match bases remain explicit in `Order_basis`.

The **Plot & data → Species** table and species CSV include source reports,
source items, full references and publication URLs separately for Y, X and
every control, plus the taxonomic order's basis. Bibliography is attached after
fitting and follows only the finite records supplying each species value.
The **Data & sources** table and its download also include references and URLs.
Only exact item/file or publication matches supply bibliography; a contributor
name alone is not enough to assign a reference. Unresolved citations stay blank
while their original source text is retained. Compilation references identify
the reporting publication, which may itself cite earlier original studies.

Brain-mass item links are the compiled table's `Items` (since step 28 the data
points of `__compiled/item_columns.csv`; the selection label copies the Items of
the basis it selects, `__compiled/derived_traits.csv`). Points not served (point
decisions, same data, other bases) do not enter that bibliography.

## Files

```
repo root/
  update_shinyapp.R         the updater: build -> push -> deploy
  Update_ShinyApp.command   macOS double-click launcher for the updater
  Update_ShinyApp.bat       Windows double-click launcher for the updater

__ShinyApp/
  app.R                     the whole app (single file)
  build_data.R              regenerates the two derived files
  DEPLOY.md                 this file
  PHYLO_SETUP.md            optional mammal tree for PGLS
  data/                     <-- ONLY files that exist nowhere else (see below)
    evom1_traits_long.csv   DERIVED: melted from ____EvoM1_TraitTable/*.xlsx
    source_manifest.csv     DERIVED: source-table catalogue + citations
```

### Why `data/` holds only two files

Until 2026-09-22 this folder also carried 22 byte-identical copies of files
whose real home is `_keys/` or `__merging_*/`, as an offline fallback. They were
removed deliberately.

The problem was not the 13 MB — it was that the duplication could go stale
*silently*. When a copy drifted from its source, the app served the copy and
said so only via `message()`, which lands in the shinyapps.io log, not the UI.
A visitor would see old numbers with nothing on screen indicating it. The
duplication also doubled these files in git history for every commit.

Now every file has exactly one canonical copy. If GitHub is unreachable the app
**stops with an explicit error** naming the file and the reason, rather than
quietly serving data of unknown vintage. It recovers by itself once GitHub is
reachable again.

`build_data.R` enforces this: it aborts if any file in `data/` also exists in
`_keys/` or `__merging_*/`, so the copies cannot creep back unnoticed. The one
functional trade-off is that PGLS silently disables during an outage, because
`mammal_tree.nwk` is now fetched from `_keys/` rather than bundled.

## Where the data comes from (GitHub, single source of truth)

At runtime the app reads its data over HTTP from the public GitHub repo
(`raw.githubusercontent.com/AleAliSousa/Evo-M1-Trait-Data/main/…`):

| Data | Fetched from (GitHub) |
|------|-----------------------|
| Every trait value (built from the merges) | `__compiled/compiled_long.csv.gz` |
| Source-table catalogue (derived) | `__ShinyApp/data/source_manifest.csv` |
| The source tables | `__Public/comparative-data/…` (fetched on demand) |

The keys are read from `_keys/` the same way. Of the two files in `data/`, the
app itself reads `source_manifest.csv`; `evom1_traits_long.csv` is an input of
the compiled table.

Every trait value the app shows comes from ONE file,
`__compiled/compiled_long.csv.gz`, which the app reads at start-up through the
same GitHub-or-local route as its keys (TraitExplorer reads the same file).
`__compiled/build_compiled.R` builds it from the merge outputs listed in
`_keys/app_feeds.csv`; the loader that used to run inside `app.R` lives there
now. The table also carries vocabulary id columns (step 31) and five Region Comparison columns (step 39) for other readers; the app names the
columns it reads and ignores the rest. `build_data.R` runs the builder as its last step, so the updater rebuilds
the file before every push. A change to a merge or to a key the builder uses
reaches the live app only when the rebuilt file is pushed;
`_checks/check_compiled_current.R` fails if the committed file is stale. If the
file cannot be read the app stops at start-up with an error naming it.

Because it reads the repo directly, **nothing is duplicated in the app**, and
updating the data is just a `git push` — no redeploy needed. If GitHub is
unreachable the app stops with an explicit error rather than falling back to a
possibly-stale copy; see "Why `data/` holds only two files" above.

Only two files are genuinely *derived* (the trait table is melted from `.xlsx`;
the manifest joins filenames to citations in `__ReadMe.xlsx`), so a small build
step is still needed. The updater above handles this. To do it by hand:

```r
install.packages("readxl")            # one time
```
```bash
Rscript __ShinyApp/build_data.R
git add __ShinyApp/data/evom1_traits_long.csv __ShinyApp/data/source_manifest.csv
git commit -m "Refresh Shiny app data" && git push
```

> To point the app at a different branch or fork, set the `EVOM1_GH_BASE`
> environment variable (defaults to the `main` branch of this repo).

### Local repo or GitHub: `EVOM1_SOURCE`

The choice is made **once per run**, for every file, not per file. That matters
because these files are not independent: the compiled tables supply the variable
labels and `_keys/variable_definitions.csv` classifies them. Read the tables
from one vintage and the keys from another and every label the keys have not
caught up with shows as **"Unclassified → other"** — the data is there, the
meaning is missing. A per-file GitHub-then-local fallback produces exactly that
the moment a merge exists locally but has not been pushed.

| `EVOM1_SOURCE` | Reads |
|---|---|
| `auto` *(default)* | **local** when the app sits inside a repo checkout (`../_keys` exists) — that is the copy you are editing and the one `build_data.R` just wrote. **GitHub** otherwise, which is the deployed case on shinyapps.io. |
| `local` | The repo and `./data` only. Never touches the network. |
| `github` | GitHub only. `./data` supplies just the two derived files that live there; everything else must come from GitHub or the app stops. Use this to preview what the **live** app will show before you push. |

So: after changing data, `Rscript __ShinyApp/build_data.R` is enough to see it
locally, but **the live app only changes when you push** — it has no access to
your working copy. `EVOM1_SOURCE=github` locally is the honest preview of that.

If the keys do not cover the data, the app now says so instead of leaving stray
"Unclassified" rows in the picker: a count and the first few labels on the
console at startup, and a warning banner on the Data Directory tab naming which
source the keys came from.

## Run locally

To reopen the local preview at the same address used in this chat, run this
from the repo root and keep the R process running:

```bash
EVOM1_SOURCE=local Rscript -e 'shiny::runApp("__ShinyApp", host="127.0.0.1", port=3876, launch.browser=TRUE)'
```

The preview at `http://127.0.0.1:3876/` stops when its R process exits; it is
separate from the public shinyapps.io app. Restart R after code or data changes
and reload the browser. Species explorer and Regression open their filter
sidebars by default even in narrow panes; the sidebar arrow can collapse them.
If the entire **Species explorer** tab is absent from the public app, its app
code needs redeploying: pushing data or using `--no-deploy` does not update tabs
or controls.

```r
install.packages(c("shiny", "bslib", "DT", "ggplot2", "ape"))  # ape = optional, for PGLS
shiny::runApp("__ShinyApp")   # in a repo checkout: reads the repo (EVOM1_SOURCE=auto)
shiny::runApp(".") # use this if already in ./__ShinyApp
```
```bash
# preview exactly what the deployed app shows (i.e. what is pushed)
EVOM1_SOURCE=github Rscript -e 'shiny::runApp("__ShinyApp")'
```

**Phylogenetic regression (PGLS)** is an optional Plot feature — it activates
once a mammal tree is added; see `PHYLO_SETUP.md`.

## Deploying by hand

`update_shinyapp.R` is the supported path and does all of this for you. If you
ever need to deploy without it — say the updater itself is broken, or you're
publishing from a machine that only has the app folder:

1. **Push first.** The deployed app reads data from GitHub, so make sure your
   latest data (and the two derived files) are committed and pushed to `main`.
2. Set up your shinyapps.io account once, as under **First-time setup** above.
3. Deploy from the repo root (the folder that contains `__ShinyApp/`):

   ```r
   rsconnect::deployApp(
     appDir      = "__ShinyApp",
     appName     = "evo-m1-brain-traits",
     appTitle    = "Evo-M1 Comparative Brain-Trait Data",
     forceUpdate = TRUE
   )
   ```

   `rsconnect` scans `app.R`, installs shiny/bslib/DT/ggplot2 (and `ape`, if you
   installed it locally, for PGLS) on the server, uploads the two derived files
   in `data/`, and returns a public URL like
   `https://<your-account>.shinyapps.io/evo-m1-brain-traits/`.

To update later, re-run the same `deployApp(...)` call.

### Notes for shinyapps.io

- The free tier allows a limited number of active hours per month; the bundle
  here (~0.9 MB, the two derived `data/` files) is well within limits.
- No secrets or credentials are needed — all data is static and public.
- If you prefer an institutional server (Posit Connect / self-hosted Shiny
  Server), the same `__ShinyApp/` folder deploys there unchanged.
