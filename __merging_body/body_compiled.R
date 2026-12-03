# body_compiled.R  --  body merge: species body mass + basal metabolic rate.
#
# Split 2026-11-21 from body_ecology_compiled.R (the old __merging_body_ecology merge),
# which pooled four measure classes in one script. The split keeps, unchanged, the two
# classes that describe the body itself:
#
#   mass              Body_Mass (g)            -- every source table carrying a species body-mass
#                                                 column, auto-detected (see pick_column)
#   metabolic (body)  BMR_wholeanimal (mL O2/h), BMR_massspecific (mL O2/h/g, derived per row)
#
# The other two classes moved out in the same split: diet_ecology (Wilman 2014
# EltonTraits + the Galan-Acedo 2019 Activity_pattern gap-fill) now lives in
# __merging_ecology/ecology_compiled.R, and the life_history measures now join
# __merging_life_history as additional sources (Option A). Pooling, veto and
# species-resolution code is the old script's, verbatim; only the harvest blocks
# for the departed classes, the output folder and the output file names changed.
# One visible consequence: the long table's species_printed / species_basis
# columns summarise the unfiltered rows OF THIS MERGE (they used to summarise
# all four classes), so they are narrower than in the old combined merge.
#
# Pipeline:
#   1. pick the species-level body-mass column + unit per source -> body_source_columns.csv (audit)
#   2. harvest -> resolve species -> canonical unit              -> body_unfiltered.csv
#   3. team-dedupe (same collection = one value), then pool across teams, primary preferred
#                                                                -> body_long.csv / body_wide.csv
#   4. dedupe / disagreement report                              -> body_dedupe_report.csv
#   (values not served, with the reason for each               -> body_not_served.csv)
#
# PanTHERIA's missing-value code: PanTHERIA (Jones et al. 2009) writes -999 where it has no
# value. Until 24 November 2026 that code was read as a body mass of -999 g and averaged in
# (1,069 served body masses were negative). It is now read as "no value" and each such record
# is listed in body_not_served.csv with status "missing_value_code".
#
# Imputed values are not served (owner decisions of 24 November 2026): EltonTraits body
# masses inferred from genus or family typical values (BodyMass_SpecLevel 0) or
# phylogenetically imputed (BodyMass_SpecLevel 2, Jetz & Freckleton, EltonTraits Ref_178)
# are left out in section 1 and listed in body_not_served.csv.
#
# HISTORY. Before the split this was __merging_body_ecology/body_ecology_compiled.R,
# itself the 2026-08-07 consolidation of a retired Python builder
# (build_body_ecology_merge.py); see git history there for the pre-split record.

`%||%` <- function(a, b) if (is.null(a) || length(a) == 0) b else a

## ---- repo root: self-locating (Rscript, source(), or RStudio) --------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  of <- tryCatch(sys.frames()[[1]]$ofile, error = function(e) NULL)
  if (!is.null(of) && nzchar(of)) return(normalizePath(of))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  NA_character_
})
repo <- local({
  d <- if (!is.na(.sp)) dirname(.sp) else normalizePath(getwd())
  while (dirname(d) != d && !dir.exists(file.path(d, "__Public"))) d <- dirname(d)
  if (dir.exists(file.path(d, "__Public"))) d
  else if (dir.exists("__Public")) "." else ".."   # legacy cwd fallback
})
pub <- file.path(repo, "__Public", "comparative-data")
out <- file.path(repo, "__merging_body")

norm    <- function(h) tolower(trimws(gsub('"', "", h)))
body_rx <- "(body.?mass|body.?weight|bodyweight|bo[wm]ass|bow_g|body_?wt)"
EXCLUDE <- c("source","ref","note","_sd"," sd","sem","dimorph","log","raw",
             "spinal","brain","assoc",": data","original")
SKIP    <- c("10.1016%2Fj.jhevol.2008.08.004_Table7.tsv", # body-mass dimorphism (a ratio)
             "10.1159%2F000021575_Table1.tsv", # Simmen1998 secondary body covariates
             "10.1186%2F1741-7007-5-20_AdditionalFile1.tsv", # Lindenfors2007 reused body masses
             "10.1098%2Frspb.2026.2257_TableS2.tsv") # Dupont2026 TableS2: fossil specimens, literature body-mass estimates; fossils stay out of this extant pool
FACTOR  <- c(g = 1, kg = 1000, mg = 0.001)
# 1 mL O2 = 20.1 J; 1 kcal = 4184 J  =>  kcal/day -> mL O2/h
KCAL_DAY_TO_MLO2H <- 4184 / 20.1 / 24

# ---- lookups ---------------------------------------------------------------
manifest <- read.csv(file.path(repo, "__ShinyApp", "data", "source_manifest.csv"),
                     stringsAsFactors = FALSE, check.names = FALSE)
xwalk <- read.csv(file.path(repo, "_keys", "team_grouping_crosswalk.csv"),
                  stringsAsFactors = FALSE, check.names = FALSE)
team_ay <- list()                                   # (first_author, year) -> team
for (i in seq_len(nrow(xwalk))) {
  it <- xwalk[[1]][i]; tm <- xwalk[[2]][i]
  m <- regmatches(it, regexec("([A-Za-z]+).*?_((?:19|20)[0-9]{2})", it))[[1]]
  if (length(m) == 3 && nzchar(tm)) team_ay[[paste(tolower(m[2]), m[3])]] <- tm
}
vc <- read.csv(file.path(repo, "_keys", "variable_catalog.csv"),
               stringsAsFactors = FALSE, check.names = FALSE)
role_ay <- list()                                   # (first_author, year) -> role, body-mass rows
for (i in seq_len(nrow(vc))) {
  if (vc$measure_class[i] != "mass") next
  t <- tolower(paste(vc$Code[i], vc$Definition[i]))
  if (!grepl("body", t) || grepl("brain", t)) next
  m <- regmatches(vc$paper[i], regexec("([A-Za-z]+).*?((?:19|20)[0-9]{2})", vc$paper[i]))[[1]]
  # a blank/NA role in the catalog must not be recorded: %||% below only defaults NULL, and an NA role
  # makes any(d_role == "primary") NA in pool_one() (Pirlot_Kamiya_1982, Ridgway__1990 as of 2026-10-19)
  if (length(m) == 3 && !is.na(vc$role[i]) && nzchar(vc$role[i])) { k <- paste(tolower(m[2]), m[3]); if (is.null(role_ay[[k]])) role_ay[[k]] <- vc$role[i] }
}
## Species identity: the shared resolver (_keys/resolve_species.R; SPECIES_NAMING.md v1). Replaces the
## former inline hub-then-first-key lookup (2026-09-28): rows are keyed by (paper folder, printed
## variant) and carry a basis; unresolved names fall back to the cleaned printed string as before.
source(file.path(repo, "_keys", "resolve_species.R"))
# public TSV file -> paper folder, via the registry (Item encoded -> Item name), read from __ReadMe.xlsx
reg_folder <- tryCatch({
  r <- as.data.frame(readxl::read_excel(file.path(repo, "__ReadMe.xlsx"), sheet = "Sheet1",
                                        col_types = "text", .name_repair = "minimal"),
                     stringsAsFactors = FALSE, check.names = FALSE)
  r <- r[!is.na(r[["Item encoded"]]) & nzchar(r[["Item encoded"]]), , drop = FALSE]
  setNames(paper_folder_of_item(r[["Item name"]], repo), paste0(r[["Item encoded"]], ".tsv"))
}, error = function(e) { message("body_ecology: registry not readable (", conditionMessage(e),
                                 ") -> species resolved without paper scope"); character() })
folder_of_file <- function(fn) { f <- unname(reg_folder[fn]); if (is.null(f) || !length(f)) NA_character_ else f }
clean_sp <- species_normalise
# Vectorised: the Wilman table alone is 5,403 rows; resolve_species() is vectorised over x.
resolve <- function(x, fn = NA_character_) resolve_species(x, source_publication = folder_of_file(fn))

# ---- readers ---------------------------------------------------------------
read_tsv_rows <- function(path) {                   # -> list of character vectors, header first
  lines <- readLines(path, warn = FALSE)
  if (!length(lines)) return(NULL)
  strsplit(lines, "\t", fixed = TRUE)
}
cell <- function(rows, i) {                         # column i of the data rows, unquoted+trimmed
  vapply(rows, function(r) if (length(r) >= i) trimws(gsub('"', "", r[i])) else NA_character_,
         character(1))
}

pick_column <- function(headers) {
  cand <- headers[grepl(body_rx, norm(headers), perl = TRUE)]
  cand <- cand[!vapply(cand, function(h) any(vapply(EXCLUDE, function(e) grepl(e, norm(h), fixed = TRUE), logical(1))), logical(1))]
  cand <- cand[!grepl("^n[ _]", norm(cand)) & !grepl("sample_size", norm(cand))]
  if (!length(cand)) return(list(col = NA_character_, unit = NA_character_))
  # A printed-text column ("..._printed", "..._as_published", "..._text...") is the as-printed copy of a
  # value the table also gives as a number; take the number (3 December 2026: the text copy in
  # UMI9901872 Table 2-1 holds kilograms and was read as grams).
  num <- cand[!grepl("printed|as_published|_text", norm(cand))]
  if (length(num)) cand <- num
  cand <- cand[!grepl("pct|percent", norm(cand))]   # % of body weight is not a mass (Elia 1992, Grande 1950)
  if (!length(cand)) return(list(col = NA_character_, unit = NA_character_))
  if (any(grepl("(g)", norm(cand), fixed = TRUE))) cand <- cand[!grepl("(mg)", norm(cand), fixed = TRUE)]
  sp <- cand[grepl("species", norm(cand))]
  pick <- if (length(sp)) sp[1] else { c2 <- cand[!grepl("male|female", norm(cand))]; if (length(c2)) c2[1] else cand[1] }
  n <- norm(pick)
  list(col = pick,
       unit = if (grepl("kg", n)) "kg" else if (grepl("\\bmg\\b|\\(mg\\)|_mg", n)) "mg" else "g")
}

# Tables that carry no per-row species column because every row is the same
# species (documented in the source itself, not inferrable from headers).
# 10.1111%2Fj.1749-6632.2011.05978.x_TableS3.tsv (Zilles et al. 2011, "Three
# brain collections") is titled "Zilles-Amunts collection Homo sapiens" in
# its own supplementary-table caption -- a developmental series of
# prenatal/perinatal human specimens (catalogue numbers "H <n>/<year>"), not
# a multi-species table. Before this override existed, species_col()'s
# fallback to column 1 (source_row, 1..152) silently mislabeled every row's
# species as a row-index number.
SPECIES_OVERRIDE <- c(
  "10.1111%2Fj.1749-6632.2011.05978.x_TableS3.tsv" = "Homo sapiens"
)

binom <- "^[A-Z][a-z]+ [a-z][a-z-]+"
check_species_names <- function(species) {
  duplicate <- !is.na(species) & grepl("^([A-Z][a-z]+) \\1 ", species, perl = TRUE)
  if (any(duplicate)) stop("Repeated genus in harvested species names: ",
    paste(head(unique(species[duplicate]), 6), collapse = "; "),
    ". Check source-column assembly before pooling.", call. = FALSE)
  invisible(TRUE)
}
species_col <- function(headers, sample) {
  # Which column holds the binomial? Score every column on the sample rows by how often its value
  # looks like "Genus species"; >= 0.5 wins. Otherwise Genus + Species epithet, otherwise a named
  # column, otherwise column 1. Returns a function(rows) -> character vector.
  score <- function(i) {
    v <- vapply(sample, function(r) if (length(r) >= i) trimws(gsub('"', "", r[i])) else "", character(1))
    v <- v[nzchar(v)]; if (!length(v)) 0 else mean(grepl(binom, v))
  }
  sc <- vapply(seq_along(headers), score, numeric(1)); best <- which.max(sc)
  if (length(best) && sc[best] >= 0.5) { i <- best; return(function(rows) cell(rows, i)) }
  g <- which(norm(headers) == "genus"); s <- which(norm(headers) %in% c("species", "species epithet"))
  if (length(g) && length(s)) { gi <- g[1]; si <- s[1]
    # Species can be a full underscore-separated name, not just an epithet.
    # Inspect each row, but return its original text for the shared resolver.
    # Do not strip repeated words from accepted names or change other sources'
    # column-selection rules here.
    return(function(rows) {
      genus <- cell(rows, gi); species <- cell(rows, si)
      normalised <- trimws(gsub("[[:space:]]+", " ", gsub("_", " ", species, fixed = TRUE)))
      full <- !is.na(species) & grepl(binom, normalised)
      absent <- is.na(species) | !nzchar(species) | tolower(species) %in% c("na", "none")
      answer <- trimws(paste(genus, species))
      answer[full] <- species[full]
      answer[absent] <- NA_character_
      answer
    }) }
  h <- which(norm(headers) %in% c("species","scientific","scientific name","taxon","binomial",
                                  "genus species","species name","species_name","animal"))
  if (length(h)) { i <- h[1]; return(function(rows) cell(rows, i)) }
  # No species-identifying column found. Column 1 is whatever the source
  # happens to start with (often a row index or catalogue number, not a
  # taxon) -- returning it as "species" fabricates a label rather than
  # reporting one. Blank so keep_rows() drops these rows instead of
  # mislabeling them; add a SPECIES_OVERRIDE entry for a genuinely
  # single-species table with no per-row column.
  function(rows) rep(NA_character_, length(rows))
}

# Wraps species_col() with SPECIES_OVERRIDE: some source files are known to be
# single-species with no per-row species column at all (see SPECIES_OVERRIDE
# above), so check the override before falling back to header-sniffing.
get_species <- function(fn, headers, sample, rows) {
  if (fn %in% names(SPECIES_OVERRIDE)) return(rep(unname(SPECIES_OVERRIDE[[fn]]), length(rows)))
  species_col(headers, sample)(rows)
}

# One harvested block. `value` is already in the canonical unit.
blk <- function(species_raw, value, raw_value, raw_unit, mclass, measure, units,
                fn, author, year, team, role) {
  rs <- resolve(species_raw, fn)
  data.frame(Species = rs$accepted_name, Species_raw = species_raw,
             measure_class = mclass, Measure = measure, Units = units,
             Value_canonical = as.character(value), raw_value = raw_value, raw_unit = raw_unit,
             Source = fn, first_author = author, Year = year, Team = team, role = role,
             species_printed = species_raw, accepted_name = rs$accepted_name,
             species_basis = rs$species_basis, reidentified = rs$reidentified,
             stringsAsFactors = FALSE)
}
keep_rows <- function(d) {                          # drop unusable species labels
  # NB is.na first: nzchar(NA_character_) is TRUE, so an NA species would otherwise survive.
  d[!is.na(d$Species) & nzchar(d$Species) & !(tolower(d$Species) %in% c("na", "none")), , drop = FALSE]
}
# Author and year: the app's source manifest (__ShinyApp/data/source_manifest.csv), else the registry
# (__ReadMe.xlsx, by Item encoded). The manifest is written by __ShinyApp/build_data.R and lacked 175
# public tables on 3 December 2026; without the fallback each such table counted as its own team.
reg_meta <- tryCatch({
  r <- as.data.frame(readxl::read_excel(file.path(repo, "__ReadMe.xlsx"), sheet = "Sheet1",
                                        col_types = "text", .name_repair = "minimal"),
                     stringsAsFactors = FALSE, check.names = FALSE)
  r <- r[!is.na(r[["Item encoded"]]) & nzchar(r[["Item encoded"]]), , drop = FALSE]
  data.frame(file = paste0(r[["Item encoded"]], ".tsv"), first_author = r[["1st Author"]], year = r[["year"]],
             stringsAsFactors = FALSE)
}, error = function(e) data.frame(file = character(), first_author = character(), year = character()))
src_meta <- function(fn) {
  mi <- match(fn, manifest$file)
  author <- if (!is.na(mi)) manifest$first_author[mi] else ""
  year   <- if (!is.na(mi)) as.character(manifest$year[mi]) else ""
  ri <- match(fn, reg_meta$file)
  if (is.na(mi) && !is.na(ri) && !is.na(reg_meta$first_author[ri])) {
    author <- reg_meta$first_author[ri]; year <- if (is.na(reg_meta$year[ri])) "" else reg_meta$year[ri]
  }
  list(author = author, year = year, ay = paste(tolower(author), year))
}

uf <- list(); colmap <- list(); not_served <- list()

# ---- 1. body mass, every table that has a body column ----------------------
# COLUMN_OVERRIDE: tables whose body-mass column body_rx cannot see. Faurby
# et al. 2018 (PHYLACINE 1.2) calls it simply "mass_g" -- no body token for
# the regex to match -- so the file was skipped entirely. Named explicitly
# here rather than widening body_rx, which would change the harvest of every
# other table. Unit g as printed (no conversion). Role stays the default
# "secondary": PHYLACINE is a compilation, and ~970 of its 5,831 masses are
# model-estimated rather than reported (its mass_method column); the merge
# already carries extinct taxa from other sources (e.g. Thylacinus
# cynocephalus via PanTHERIA), so its extinct species are wired too rather
# than silently filtered out.
COLUMN_OVERRIDE <- c("10.1002%2Fecy.2443_Traitdata.tsv" = "mass_g")
# UNIT_OVERRIDE: a unit the column name does not say. Herberstein et al. 2022 (AnimalTraits) call the
# column "body mass" and give its unit in their column "body mass - units": kg on every row (checked
# below; the build stops if a row with a value says otherwise). Read as g before 3 December 2026.
UNIT_OVERRIDE <- c("10.1038%2Fs41597-022-01364-9_Observations.tsv" = "kg")
UNIT_COLUMN   <- c("10.1038%2Fs41597-022-01364-9_Observations.tsv" = "body mass - units")
# SEX_MEAN (owner, 3 December 2026): a source that prints male and female means and no species mean
# gives the mean of the two as its species value (derived; both stay in the source CSV, and raw_value
# keeps them). Where it prints one sex only for a species, it gives no value for that species.
SEX_MEAN <- list(
  "10.1006%2Fjhev.1996.0122_Table5.tsv"             = c("male_body_mass_kg", "female_body_mass_kg", "kg"),  # Smith & Jungers 1997
  "10.1098%2Frstb.2012.0341_S2.tsv"                 = c("Male_body_mass_g",  "Female_body_mass_g",  "g"),   # Kamilar 2013
  "10.1046%2Fj.1420-9101.2002.00422.x_TableA2.tsv"  = c("male_body_mass_g",  "female_body_mass_g",  "g"),   # Lindenfors 2002
  "10.1111%2Fj.1558-5646.1985.tb00395.x_Table1.tsv" = c("male_body_mass_g",  "female_body_mass_g",  "g"),   # Harvey & Clutton-Brock 1985
  "10.1002%2Fajpa.23427_SupplementaryTable1.tsv"    = c("Male_body_mass_g",  "Female_body_mass_g",  "g"))   # Nunn 2018
WILMAN_BODY <- "10.1890%2F13-1917.1_MamFuncDat.tsv"     # EltonTraits (Wilman et al. 2014)
PANTHERIA_BODY <- "10.1890%2F08-1494.1_PanTHERIA1-0WR93Aug2008.txt.tsv"   # -999 = no value
IMPUTED_BODY <- c("0" = "inferred from genus or family typical values (EltonTraits BodyMass-SpecLevel 0)",
                  "2" = "phylogenetically imputed (EltonTraits BodyMass-SpecLevel 2; Ref_178, Jetz & Freckleton)")
for (path in sort(list.files(pub, pattern = "\\.tsv$", full.names = TRUE))) {
  fn <- basename(path)
  rows <- read_tsv_rows(path); if (is.null(rows)) next
  headers <- gsub('"', "", rows[[1]])
  if (!(fn %in% names(COLUMN_OVERRIDE)) && !any(grepl(body_rx, norm(headers), perl = TRUE))) next
  pc <- if (fn %in% SKIP) list(col = NA_character_, unit = NA_character_)
        else if (fn %in% names(COLUMN_OVERRIDE)) list(col = COLUMN_OVERRIDE[[fn]], unit = "g")
        else pick_column(headers)
  if (fn %in% names(SEX_MEAN))
    pc <- list(col = paste0("mean(", SEX_MEAN[[fn]][1], ", ", SEX_MEAN[[fn]][2], ")"), unit = SEX_MEAN[[fn]][3])
  if (fn %in% names(UNIT_OVERRIDE)) pc$unit <- UNIT_OVERRIDE[[fn]]
  m <- src_meta(fn)
  colmap[[length(colmap) + 1L]] <- data.frame(
    file = fn, first_author = m$author, year = m$year,
    chosen_column = if (is.na(pc$col)) "(none/skipped)" else pc$col,
    unit = if (is.na(pc$unit)) "" else pc$unit,
    all_body_columns = paste(headers[grepl(body_rx, norm(headers), perl = TRUE)], collapse = "; "),
    stringsAsFactors = FALSE)
  if (is.na(pc$col)) next
  drows <- rows[-1]; if (!length(drows)) next
  if (fn %in% names(SEX_MEAN)) {
    sx <- match(SEX_MEAN[[fn]][1:2], headers)
    if (anyNA(sx)) stop("body: ", fn, " lacks ", paste(SEX_MEAN[[fn]][1:2], collapse = " or "), call. = FALSE)
    mv <- cell(drows, sx[1]); fv <- cell(drows, sx[2])
    val <- (suppressWarnings(as.numeric(mv)) + suppressWarnings(as.numeric(fv))) / 2
    raw <- ifelse(is.na(val), NA_character_, paste0("male ", mv, "; female ", fv))
  } else {
    ci <- match(pc$col, headers)
    raw <- cell(drows, ci); val <- suppressWarnings(as.numeric(raw))
  }
  ok <- !is.na(val)
  if (fn %in% names(UNIT_COLUMN)) {
    ui <- match(UNIT_COLUMN[[fn]], headers)
    if (is.na(ui) || any(cell(drows, ui)[ok] != UNIT_OVERRIDE[[fn]]))
      stop("body: ", fn, ": column '", UNIT_COLUMN[[fn]], "' is not ", UNIT_OVERRIDE[[fn]], " on every row with a value", call. = FALSE)
  }
  if (fn == "10.1159%2F000142809_TableI.tsv" && "merge_eligible" %in% headers)
    ok <- ok & toupper(cell(drows, match("merge_eligible", headers))) %in% c("TRUE", "1", "YES")
  if (!any(ok)) next
  sp <- get_species(fn, headers, drows[seq_len(min(length(drows), 59))], drows)
  if (fn == PANTHERIA_BODY) {                        # PanTHERIA's missing-value code (header note)
    miss <- ok & val == -999
    if (any(miss)) {
      rs <- resolve(sp[miss], fn)
      not_served[[length(not_served) + 1L]] <- data.frame(
        Reference = "Jones_etal_2009_PanTHERIA1-0WR93Aug2008.txt", Species_printed = sp[miss],
        Species = rs$accepted_name, Measure = "Body_Mass", Value_as_published = raw[miss],
        status = "missing_value_code", code = "-999",
        reason = "PanTHERIA writes -999 where it has no value", stringsAsFactors = FALSE)
    }
    ok <- ok & !miss
    if (!any(ok)) next
  }
  # Imputed values are not served (owner decisions, 24 November 2026: genus and family
  # averages, and "the 547 phylogenetically imputed body masses should not be served").
  # EltonTraits codes each body mass: 1 = species-level data, 0 = inferred from genus or
  # family typical values, 2 = phylogenetically imputed (Ref_178, Jetz & Freckleton).
  # Codes 0 and 2 are left out and listed in body_not_served.csv with status "imputed".
  if (fn == WILMAN_BODY) {
    ki <- match("BodyMass_SpecLevel", headers)
    if (is.na(ki)) stop("body: column BodyMass_SpecLevel not found in ", fn, call. = FALSE)
    lev <- cell(drows, ki)
    imp <- ok & lev %in% names(IMPUTED_BODY)
    if (any(imp)) {
      rs <- resolve(sp[imp], fn)
      not_served[[length(not_served) + 1L]] <- data.frame(
        Reference = "Wilman_etal_2014_MamFuncDat", Species_printed = sp[imp],
        Species = rs$accepted_name, Measure = "Body_Mass", Value_as_published = raw[imp],
        status = "imputed", code = paste0("SpecLevel ", lev[imp]),
        reason = unname(IMPUTED_BODY[lev[imp]]), stringsAsFactors = FALSE)
    }
    ok <- ok & !imp
    if (!any(ok)) next
  }
  team <- team_ay[[m$ay]] %||% (if (nzchar(m$author)) m$author else fn)
  role <- role_ay[[m$ay]] %||% "secondary"
  if (fn == "10.1159%2F000142809_TableI.tsv" && "data_role" %in% headers) {
    row_role <- cell(drows, match("data_role", headers))[ok]
    role <- ifelse(!is.na(row_role) & nzchar(row_role), row_role, role)
  }
  uf[[length(uf) + 1L]] <- keep_rows(blk(sp[ok], val[ok] * FACTOR[[pc$unit]], raw[ok], pc$unit,
                                         "mass", "Body_Mass", "g", fn, m$author, m$year, team, role))
}

# ---- 2. BMR (whole-animal, plus mass-specific derived per row) -------------
# All four sources are compilations -> role "secondary".
BMR <- list(
  c("10.1016%2Fj.jhevol.2008.08.004_TableS3.tsv", "BMR (ml O2/h)",        "mlO2h",    "Body mass (g)", "g"),
  c("10.1016%2Fj.jhevol.2017.09.003_Table1.tsv",  "BMR_kcal_day",         "kcal_day", "BM_g",          "g"),
  c("10.1111%2Fbrv.12350_TableS2.tsv",            "BMR.mlO2_h",           "mlO2h",    "Body_mass.g",   "g"),
  c("10.1371%2Fjournal.pbio.1002000_TableS1.tsv", "Basal_metabolic_rate", "mlO2h",    "Body_weight",   "g"))
for (s in BMR) {
  fn <- s[1]; bcol <- s[2]; bunit <- s[3]; bmcol <- s[4]; bmunit <- s[5]
  path <- file.path(pub, fn); if (!file.exists(path)) next
  rows <- read_tsv_rows(path); if (is.null(rows)) next
  headers <- gsub('"', "", rows[[1]]); if (!(bcol %in% headers)) next
  bi <- match(bcol, headers); mi <- match(bmcol, headers)
  drows <- rows[-1]; if (!length(drows)) next
  raw <- cell(drows, bi); bval <- suppressWarnings(as.numeric(raw))
  ok <- !is.na(bval); if (!any(ok)) next
  wa <- if (bunit == "kcal_day") bval * KCAL_DAY_TO_MLO2H else bval
  sp <- get_species(fn, headers, drows[seq_len(min(length(drows), 59))], drows)
  m <- src_meta(fn); team <- team_ay[[m$ay]] %||% (if (nzchar(m$author)) m$author else fn)
  uf[[length(uf) + 1L]] <- keep_rows(blk(sp[ok], wa[ok], raw[ok], bunit, "metabolic (body)",
                                         "BMR_wholeanimal", "mL O2/h", fn, m$author, m$year, team, "secondary"))
  if (!is.na(mi)) {                                  # mass-specific = whole-animal / body mass
    bm <- suppressWarnings(as.numeric(cell(drows, mi)))
    ok2 <- ok & !is.na(bm) & bm > 0
    if (any(ok2))
      uf[[length(uf) + 1L]] <- keep_rows(blk(sp[ok2], wa[ok2] / bm[ok2], raw[ok2],
                                             paste0(bunit, "/", bmunit), "metabolic (body)",
                                             "BMR_massspecific", "mL O2/h/g", fn, m$author, m$year,
                                             team, "secondary"))
  }
}

uf <- do.call(rbind, uf)
colmap <- do.call(rbind, colmap)
check_species_names(uf$Species)

## ---- value vetoes: body_value_flags.csv (in this folder) ----------------------------------------
## Same schema and `skip` action as __merging_volumes/volumes_select_value_flags.csv, plus n_expected:
## a veto must match exactly that many harvested rows or the build stops. Species "*" = all.
## Vetoed rows leave the pool and body_unfiltered.csv; they are listed in body_vetoed_rows.csv.
vetoed <- uf[0, , drop = FALSE]; vetoed$veto_flag <- character(0)
vpath <- file.path(out, "body_value_flags.csv")
if (file.exists(vpath)) {
  fl <- read.csv(vpath, stringsAsFactors = FALSE, colClasses = "character", check.names = FALSE)
  bad <- setdiff(unique(trimws(fl$action)), "skip")
  if (length(bad)) stop("body_value_flags.csv: unknown action(s) ", paste(bad, collapse = ", "), ". Only `skip` is implemented.", call. = FALSE)
  for (i in seq_len(nrow(fl))) {
    fsp <- trimws(fl$Species[i]); frv <- trimws(fl$raw_value[i])
    sel <- uf$Source == trimws(fl$Source[i])
    if (fsp != "*") sel <- sel & uf$Species == fsp
    if (nzchar(frv)) sel <- sel & uf$raw_value == frv
    if (sum(sel) != as.integer(fl$n_expected[i]))
      stop(sprintf("body_value_flags.csv row %d (%s / %s / %s) matched %d harvested rows, expected %s.",
                   i, fl$Source[i], fsp, if (nzchar(frv)) frv else "*", sum(sel), fl$n_expected[i]), call. = FALSE)
    vetoed <- rbind(vetoed, cbind(uf[sel, , drop = FALSE], veto_flag = fl$flag[i]))
    uf <- uf[!sel, , drop = FALSE]
  }
  message("value vetoes: dropped ", nrow(vetoed), " row(s) from the pool")
}


# ---- pool: team-dedupe, then across teams (primary preferred) --------------
# Group on (Species, measure_class, Measure, Units). Numeric groups pool by mean (median also
# reported); categorical groups pool by MODE. Within a group, each Team contributes one value
# (its own mean), so a collection measured in several papers is not counted more than once; if any
# team is `primary`, only the primary teams are pooled.
gkey <- paste(uf$Species, uf$measure_class, uf$Measure, uf$Units, sep = "\r")
tkey <- paste(gkey, uf$Team, sep = "\r")
val  <- suppressWarnings(as.numeric(uf$Value_canonical))
is_num_row <- !is.na(val)
gi <- split(seq_len(nrow(uf)), gkey)                 # index vectors per group
gi <- gi[order(names(gi), method = "radix")]         # byte order, so runs are reproducible

# per_source is a diagnostic string, so its numbers are rendered the way Python's str(float) does
# ("2500.0", not "2500") — that keeps the column byte-comparable against the frozen fixture in
# _checks/, which is the only reason the formatting matters.
py_num <- function(x) { s <- as.character(x); ifelse(grepl("[.eE]", s), s, paste0(s, ".0")) }

pool_one <- function(ix) {
  d_team <- uf$Team[ix]; d_role <- uf$role[ix]
  if (length(ix) == 1L) {                # fast path: most groups are a single Wilman/Lewitus row
    one <- if (is_num_row[ix]) as.character(round(val[ix], 4)) else uf$Value_canonical[ix]
    return(list(Value = one, Value_median = one, n_sources = 1L, n_teams = 1L,
                n_teams_primary = as.integer(d_role == "primary"),
                Teams = d_team, roles = d_role,
                value_min = if (is_num_row[ix]) one else "",
                value_max = if (is_num_row[ix]) one else "",
                spread = "", flag = "",
                per_source = sprintf("%s%s(%s,%s)=%s", uf$first_author[ix], uf$Year[ix], d_team,
                                     d_role, if (is_num_row[ix]) py_num(round(val[ix], 3))
                                             else uf$Value_canonical[ix])))
  }
  teams <- unique(d_team)
  team_primary <- vapply(teams, function(t) any(d_role[d_team == t] == "primary"), logical(1))
  numeric_grp <- all(is_num_row[ix])
  if (numeric_grp) {
    v <- val[ix]
    team_val <- vapply(teams, function(t) mean(v[d_team == t]), numeric(1))
    used <- if (any(team_primary)) team_val[team_primary] else team_val
    pooled <- round(mean(used), 4); pooled_med <- round(median(used), 4)
    vmin <- as.character(round(min(v), 4)); vmax <- as.character(round(max(v), 4))
    spread <- if (min(v) > 0) max(v) / min(v) else NA_real_
    flag <- if (!is.na(spread) && spread > 2) "DISAGREEMENT>2x" else ""
    spread_out <- if (!is.na(spread)) as.character(round(spread, 2)) else ""
    per <- py_num(round(v, 3))
    pooled <- as.character(pooled); pooled_med <- as.character(pooled_med)
  } else {
    s <- uf$Value_canonical[ix]
    keep <- if (any(team_primary)) d_team %in% teams[team_primary] else rep(TRUE, length(ix))
    # levels in first-appearance order so a tie goes to the value seen first, as Counter does
    tb <- table(factor(s[keep], levels = unique(s[keep])))
    pooled <- names(tb)[which.max(tb)]
    pooled_med <- pooled; vmin <- ""; vmax <- ""
    flag <- if (length(unique(s)) > 1) "MULTIPLE" else ""
    spread_out <- ""; per <- s
  }
  list(Value = pooled, Value_median = pooled_med,
       n_sources = length(ix), n_teams = length(teams), n_teams_primary = sum(team_primary),
       # radix = C byte order, so team/role lists don't reorder with the machine's locale
       Teams = paste(sort(enc2utf8(teams), method = "radix"), collapse = "; "),
       roles = paste(sort(enc2utf8(unique(d_role)), method = "radix"), collapse = "; "),
       value_min = vmin, value_max = vmax, spread = spread_out, flag = flag,
       per_source = paste(sprintf("%s%s(%s,%s)=%s", uf$first_author[ix], uf$Year[ix],
                                  d_team, d_role, per), collapse = " | "))
}
P <- lapply(gi, pool_one)
k <- do.call(rbind, strsplit(names(gi), "\r", fixed = TRUE))
g <- function(f) vapply(P, function(p) as.character(p[[f]]), character(1))
gn <- function(f) vapply(P, function(p) as.integer(p[[f]]), integer(1))

long <- data.frame(Species = k[, 1], measure_class = k[, 2], Measure = k[, 3], Units = k[, 4],
                   Value = g("Value"), Value_median = g("Value_median"),
                   n_sources = gn("n_sources"), n_teams = gn("n_teams"),
                   n_teams_primary = gn("n_teams_primary"),
                   primary_used = gn("n_teams_primary") > 0,
                   Teams = g("Teams"), roles = g("roles"),
                   value_min = g("value_min"), value_max = g("value_max"),
                   stringsAsFactors = FALSE, row.names = NULL)
## Species naming columns (SPECIES_NAMING.md v1): long is pooled per species x measure, so
## species_printed / species_basis list the distinct printed names / bases of the unfiltered rows that
## resolved to this Species; accepted_name == Species; reidentified = any such row was a reident.
sp_cols <- as.data.frame(species_columns_summary(uf, "Species"))
ix <- match(long$Species, sp_cols$Species)
long$species_printed <- sp_cols$species_printed[ix]; long$accepted_name <- long$Species
long$species_basis   <- sp_cols$species_basis[ix];   long$reidentified  <- sp_cols$reidentified[ix]

multi <- long$n_sources > 1
dedupe <- data.frame(Species = long$Species[multi], Measure = long$Measure[multi],
                     Units = long$Units[multi], n_sources = long$n_sources[multi],
                     n_teams = long$n_teams[multi], pooled = long$Value[multi],
                     spread_max_over_min = g("spread")[multi], flag = g("flag")[multi],
                     per_source = g("per_source")[multi],
                     stringsAsFactors = FALSE, row.names = NULL)
dedupe <- dedupe[order(-dedupe$n_sources), ]

# ---- write -----------------------------------------------------------------
write.csv(colmap, file.path(out, "body_source_columns.csv"), row.names = FALSE)
write.csv(vetoed, file.path(out, "body_vetoed_rows.csv"), row.names = FALSE, na = "")
write.csv(uf,     file.path(out, "body_unfiltered.csv"),     row.names = FALSE, na = "")
write.csv(long,   file.path(out, "body_long.csv"),           row.names = FALSE, na = "")
write.csv(dedupe, file.path(out, "body_dedupe_report.csv"),  row.names = FALSE, na = "")
ns <- if (length(not_served)) do.call(rbind, not_served) else
  data.frame(Reference = character(), Species_printed = character(), Species = character(),
             Measure = character(), Value_as_published = character(), status = character(),
             code = character(), reason = character(), stringsAsFactors = FALSE)
write.csv(ns,     file.path(out, "body_not_served.csv"),     row.names = FALSE, na = "")

# wide: one column per Measure, canonical unit in the name
WCOL <- c(Body_Mass = "Body_Mass.g", BMR_wholeanimal = "BMR_wholeanimal.mLO2h",
          BMR_massspecific = "BMR_massspecific.mLO2hg")
wide_cols <- c("Body_Mass.g","BMR_wholeanimal.mLO2h","BMR_massspecific.mLO2hg")
wname <- unname(ifelse(long$Measure %in% names(WCOL), WCOL[long$Measure], long$Measure))
spp <- unique(long$Species)
wide <- data.frame(Species = spp, stringsAsFactors = FALSE)
ri <- match(long$Species, spp)
for (cn in wide_cols) {
  v <- rep(NA_character_, length(spp)); sel <- wname == cn
  v[ri[sel]] <- long$Value[sel]; wide[[cn]] <- v
}
write.csv(wide, file.path(out, "body_wide.csv"), row.names = FALSE, na = "")

cat(sprintf("body-mass sources: %d\nunfiltered rows: %d  |  long rows: %d  |  species: %d\n",
            sum(colmap$chosen_column != "(none/skipped)"), nrow(uf), nrow(long), nrow(wide)))
tb <- table(paste0(long$measure_class, " / ", long$Measure, " (", long$Units, ")"))
for (nm in sort(names(tb))) cat(sprintf("   %5d  %s\n", tb[[nm]], nm))
cat(sprintf("disagreement>2x flags: %d\n", sum(dedupe$flag == "DISAGREEMENT>2x")))
cat(sprintf("not served: %d EltonTraits imputed body masses (SpecLevel 0: %d, SpecLevel 2: %d); %d PanTHERIA -999 codes\n",
            sum(ns$status == "imputed"), sum(ns$code == "SpecLevel 0"), sum(ns$code == "SpecLevel 2"),
            sum(ns$status == "missing_value_code")))
