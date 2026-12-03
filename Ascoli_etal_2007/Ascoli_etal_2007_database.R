## Ascoli_etal_2007_database.R -- frozen NeuroMorpho.Org snapshot -> analysis CSV + public TSV
##
## Source: Ascoli, G. A., Donohue, D. E., & Halavi, M. (2007). NeuroMorpho.Org: A central resource
##         for neuronal morphologies. Journal of Neuroscience, 27(35), 9247-9251.
##         https://doi.org/10.1523/JNEUROSCI.2055-07.2007 -- the item is the database itself
##         (https://neuromorpho.org; RRID:SCR_002145), Jacobs archive only.
## Input : Ascoli_etal_2007_database_snapshot.csv, written once from the API by
##         Ascoli_etal_2007_database_snapshot.R (frozen; digital download, so no visual check applies)
## Output: Ascoli_etal_2007_database.csv and __Public/comparative-data/<Item encoded>.tsv
##         (Item encoded looked up in __ReadMe.xlsx Sheet1 by Item name). A file over 25 MiB goes to the
##         OneDrive large-file folder instead, with <file>.OUTSIDE_REPO.txt left in the repo (AGENTS.md,
##         "File size and GitHub"); about 2 MiB each is expected for the Jacobs archive.
##
## What this reader changes (the snapshot keeps every API field as sent):
##   - one row per neuron, ordered by neuron_id; API field names replaced by house names
##     (reference_tables/Ascoli_etal_2007_database_definitions.csv lists each column and its API field);
##   - text kept as published (*_as_published); a value made only of blanks becomes empty;
##   - numbers parsed from text (ages, body weights, slice thickness, magnification, shrinkage values,
##     morphometry); 'Not reported', 'Not applicable' and the like become empty;
##   - list fields kept joined with " | " and also split in API order: brain_region_1..3 (+ _more)
##     and cell_type_label_1..3 (+ _more);
##   - five derived flags (rules in the definitions): region_label_m1, region_label_v1,
##     cell_type_pyramidal, cell_type_betz_gigantopyramidal, imaging_60x_oil;
##   - tabs and line breaks inside text become one space (one line per neuron in the TSV);
##   - a column with no value in any row is left out (the run names it).
## Units as served by NeuroMorpho.Org: um, um2, um3 and degrees; body weight in g; age in the unit of
## age_scale_as_published. Nothing is pooled or averaged here: one row = one reconstruction.
##
## Written 2026-12-03 by Microsoft Copilot (AI assistant). R NOT RUN: the snapshot did not exist in
## that session (NeuroMorpho.Org could not be reached). Run it after the snapshot script.

## 0. PATHS (no setwd) ------------------------------------------------------------
.sp <- local({
  for (f in rev(sys.frames())) {                                      # source("file.R")
    p <- f$ofile
    if (is.character(p) && length(p) == 1L && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio editor
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, source() the file, or run it from the RStudio editor (save it first).",
       call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({                                                       # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
repo_root      <- base
size_limit_mib <- 25          # largest file kept in the repo (GitHub's browser limit); larger -> OneDrive

## 0b. FILE SIZE (AGENTS.md, "File size and GitHub") ---------------------------------
## A file over size_limit_mib is not kept in the repo. It goes to the OneDrive large-file folder at
## Evo-M1-Trait-Data-large/<repo folder name>/<same path>, and <file>.OUTSIDE_REPO.txt in the repo
## records its location, size and SHA-256. The folder is found through EVOM1_LARGE (~/.Renviron),
## else beside Evo-M1-Trait-Data-restricted, two levels above this repo.
large_root <- function() {
  env <- Sys.getenv("EVOM1_LARGE", "")
  d <- if (nzchar(env)) path.expand(env) else if (is.na(repo_root)) NA_character_ else
    file.path(dirname(dirname(repo_root)), "Evo-M1-Trait-Data-large")
  if (!is.na(d) && dir.exists(d)) normalizePath(d) else NA_character_
}
outside_note <- function(path) paste0(path, ".OUTSIDE_REPO.txt")
repo_rel     <- function(path) substring(path, nchar(repo_root) + 2L)  # path inside the repo
outside_path <- function(path) {                                       # NA when there is nowhere to put it
  root <- large_root()
  if (is.na(root) || is.na(repo_root)) NA_character_ else file.path(root, basename(repo_root), repo_rel(path))
}
file_sha256 <- function(p) {
  if (requireNamespace("digest", quietly = TRUE)) return(digest::digest(file = p, algo = "sha256"))
  h <- tryCatch(system2("shasum", c("-a", "256", shQuote(p)), stdout = TRUE, stderr = FALSE),
                error = function(e) character(), warning = function(w) character())
  if (length(h) && grepl("^[0-9a-f]{64}", h[1])) substr(h[1], 1L, 64L) else "not computed (install digest)"
}
## The file at path, or its copy in the large-file folder when the repo holds only the note
locate <- function(path) {
  if (file.exists(path) || !file.exists(outside_note(path))) return(path)
  alt <- outside_path(path)
  if (is.na(alt) || !file.exists(alt))
    stop(basename(path), " is kept outside the repo (", basename(outside_note(path)), ") but is not in the ",
         "large-file folder. Set EVOM1_LARGE in ~/.Renviron to that folder.", call. = FALSE)
  alt
}
## Put a finished temporary file at path, or in the large-file folder when it is over the limit
place_file <- function(tmp, path, rebuild) {
  bytes <- file.size(tmp)
  note  <- outside_note(path)
  if (bytes <= size_limit_mib * 1024^2) {
    if (!file.copy(tmp, path, overwrite = TRUE)) stop("Could not write ", path, call. = FALSE)
    if (file.exists(note)) {
      unlink(note)
      message(basename(path), " is back in the repo; an older copy may remain in the large-file folder.")
    }
    return(invisible(path))
  }
  dest <- outside_path(path)
  if (is.na(dest))
    stop(basename(path), " would be ", round(bytes / 1024^2, 1), " MiB, over the ", size_limit_mib,
         " MiB kept in the repo, and no large-file folder was found. Create Evo-M1-Trait-Data-large beside ",
         "Evo-M1-Trait-Data-restricted in OneDrive, or set EVOM1_LARGE in ~/.Renviron, and run again. ",
         "Nothing was written.", call. = FALSE)
  dir.create(dirname(dest), recursive = TRUE, showWarnings = FALSE)
  if (!file.copy(tmp, dest, overwrite = TRUE)) stop("Could not write ", dest, call. = FALSE)
  if (file.exists(path)) unlink(path)
  writeLines(c(
    paste0(basename(path), " is kept outside Git because it is over ", size_limit_mib,
           " MiB (AGENTS.md, \"File size and GitHub\")."),
    paste0("location: Evo-M1-Trait-Data-large/", basename(repo_root), "/", repo_rel(path),
           " (owner's OneDrive; EVOM1_LARGE overrides)"),
    paste0("bytes: ", format(bytes, scientific = FALSE)),
    paste0("sha256: ", file_sha256(dest)),
    paste0("written: ", format(Sys.Date())),
    paste0("rebuild: ", rebuild)), note)
  message(basename(path), " is ", round(bytes / 1024^2, 1), " MiB, so it was written to the large-file folder (",
          dest, "); ", basename(note), " records it here.")
  invisible(dest)
}

## 1. FROZEN INPUT ---------------------------------------------------------------------
snap_file <- file.path(folder, paste0(item_name, "_snapshot.csv"))
snap_path <- locate(snap_file)                          # in the repo, or in the large-file folder (0b)
if (!file.exists(snap_path))
  stop("No snapshot yet: run ", item_name, "_snapshot.R first (it downloads the Jacobs archive; see its header).",
       call. = FALSE)
s <- utils::read.csv(snap_path, colClasses = "character", na.strings = character(),
                     check.names = FALSE, fileEncoding = "UTF-8")
s <- s[order(as.numeric(s$neuron_id)), , drop = FALSE]
n <- nrow(s)

## 2. HELPERS --------------------------------------------------------------------------
used <- character()                                     # API fields read below (reported at the end)
pick <- function(...) {                                 # first of several spellings present in the snapshot
  x <- c(...)
  hit <- x[x %in% names(s)]
  if (length(hit)) hit[1] else x[1]
}
fld <- function(name) {                                 # snapshot column as text; absent column -> all empty
  used <<- c(used, name)
  x <- if (name %in% names(s)) s[[name]] else rep("", n)
  x[is.na(x) | !nzchar(trimws(x))] <- ""
  x
}
unparsed <- list()
missing_words <- "^(not reported|not applicable|n/?a|unknown|none|-)$"
num <- function(name) {                                 # text -> number; 'Not reported' etc. -> NA
  x <- trimws(fld(name))
  x[grepl(missing_words, x, ignore.case = TRUE)] <- ""
  out <- suppressWarnings(as.numeric(x))
  bad <- nzchar(x) & is.na(out)
  if (any(bad)) unparsed[[name]] <<- sum(bad)
  out
}
labels_of <- function(x) lapply(x, function(v) if (nzchar(v)) strsplit(v, " | ", fixed = TRUE)[[1]] else character())
split_labels <- function(x, k = 3L) {                   # "a | b | c | d" -> k columns + the rest
  parts <- labels_of(x)
  out <- lapply(seq_len(k), function(j) vapply(parts, function(p) if (length(p) >= j) p[j] else "", character(1)))
  out[[k + 1L]] <- vapply(parts, function(p) if (length(p) > k) paste(p[-seq_len(k)], collapse = " | ") else "",
                          character(1))
  out
}
any_label <- function(x, pattern, exclude = NULL) vapply(labels_of(x), function(p) {
  hit <- grepl(pattern, p, ignore.case = TRUE, perl = TRUE)
  if (!is.null(exclude)) hit <- hit & !grepl(exclude, p, ignore.case = TRUE, perl = TRUE)
  any(hit)
}, logical(1))

## 3. BUILD ----------------------------------------------------------------------------
region    <- fld("brain_region")
ctype     <- fld("cell_type")
br        <- split_labels(region)
ct        <- split_labels(ctype)
objective <- fld("objective_type")
mag       <- num("magnification")
release   <- fld("snapshot_release_seen")
stems     <- num("morphometry_n_stems")
bifs      <- num("morphometry_n_bifs")
branches  <- num("morphometry_n_branch")
euc       <- num("morphometry_eucDistance")
path_d    <- num("morphometry_pathDistance")
contr     <- num("morphometry_contraction")
soma_m    <- num("morphometry_soma_Surface")
surf_m    <- num("morphometry_surface")
vol_m     <- num("morphometry_volume")
age_min   <- num("min_age")
age_max   <- num("max_age")
wt_min    <- num("min_weight")
wt_max    <- num("max_weight")
soma_r    <- num("soma_surface")                        # the neuron record also carries these three
surf_r    <- num("surface")
vol_r     <- num("volume")
arch      <- fld("archive")
total_api <- num("snapshot_total_elements")[1]

final.dataframe <- data.frame(
  Reference                             = item_name,
  source_doi                            = "10.1523/JNEUROSCI.2055-07.2007",
  source_locus                          = "NeuroMorpho.Org REST API: neuron/select?q=archive:Jacobs and morphometry/id/<neuron_id>",
  source_file                           = basename(snap_file),
  downloaded_utc                        = fld("snapshot_downloaded_utc"),
  release_seen                          = ifelse(nzchar(release), release, "not recorded"),
  row_order                             = seq_len(n),
  neuron_id                             = num("neuron_id"),
  neuron_name                           = fld("neuron_name"),
  archive                               = arch,
  original_article_pmid                 = fld("reference_pmid"),
  original_article_doi                  = fld("reference_doi"),
  species_as_published                  = fld("species"),
  scientific_name_as_published          = fld("scientific_name"),
  strain_as_published                   = fld("strain"),
  sex_as_published                      = fld("gender"),
  age_classification_as_published       = fld("age_classification"),
  age_min                               = age_min,
  age_max                               = age_max,
  age_scale_as_published                = fld("age_scale"),
  body_weight_min_g                     = wt_min,
  body_weight_max_g                     = wt_max,
  brain_region_as_published             = region,
  brain_region_1                        = br[[1]],
  brain_region_2                        = br[[2]],
  brain_region_3                        = br[[3]],
  brain_region_more                     = br[[4]],
  cell_type_as_published                = ctype,
  cell_type_label_1                     = ct[[1]],
  cell_type_label_2                     = ct[[2]],
  cell_type_label_3                     = ct[[3]],
  cell_type_label_more                  = ct[[4]],
  region_label_m1                       = any_label(region, "primary motor|^(m1|(brodmann )?area 4)$"),
  region_label_v1                       = any_label(region, "primary visual|^(v1|(brodmann )?area 17)$"),
  cell_type_pyramidal                   = any_label(ctype, "(^|[^a-z])pyramidal", exclude = "non-?pyramidal"),
  cell_type_betz_gigantopyramidal       = any_label(ctype, "betz|gigantopyramidal"),
  experiment_condition_as_published     = fld("experiment_condition"),
  protocol_as_published                 = fld("protocol"),
  stain_as_published                    = fld("stain"),
  slicing_direction_as_published        = fld("slicing_direction"),
  slice_thickness_um                    = num(pick("slicing_thickness", "slice_thickness")),
  objective_type_as_published           = objective,
  magnification_x                       = mag,
  imaging_60x_oil                       = grepl("oil", objective, ignore.case = TRUE) & !is.na(mag) & mag == 60,
  reconstruction_software_as_published  = fld("reconstruction_software"),
  original_format_as_published          = fld("original_format"),
  shrinkage_reported_as_published       = fld("shrinkage_reported"),
  shrinkage_corrected_as_published      = fld("shrinkage_corrected"),
  shrinkage_reported_value              = num("reported_value"),
  shrinkage_reported_xy                 = num("reported_xy"),
  shrinkage_reported_z                  = num("reported_z"),
  shrinkage_corrected_value             = num("corrected_value"),
  shrinkage_corrected_xy                = num("corrected_xy"),
  shrinkage_corrected_z                 = num("corrected_z"),
  structural_domains_as_published       = fld("domain"),
  morphological_attributes_as_published = fld("attributes"),
  physical_integrity_as_published       = fld(pick("physical_Integrity", "Physical_Integrity", "physical_integrity")),
  deposition_date                       = fld("deposition_date"),
  upload_date                           = fld("upload_date"),
  note_as_published                     = fld("note"),
  morphometry_status                    = fld("morphometry_status"),
  soma_surface_um2                      = soma_m,
  n_stems                               = stems,
  n_bifurcations                        = bifs,
  n_branches                            = branches,
  width_um                              = num("morphometry_width"),
  height_um                             = num("morphometry_height"),
  depth_um                              = num("morphometry_depth"),
  diameter_mean_um                      = num("morphometry_diameter"),
  length_total_um                       = num("morphometry_length"),
  surface_total_um2                     = surf_m,
  volume_total_um3                      = vol_m,
  euclidean_distance_max_um             = euc,
  path_distance_max_um                  = path_d,
  branch_order_max                      = num("morphometry_branch_Order"),
  contraction_mean                      = contr,
  fragmentation_total                   = num("morphometry_fragmentation"),
  partition_asymmetry_mean              = num("morphometry_partition_asymmetry"),
  rall_ratio_mean                       = num("morphometry_pk_classic"),
  bifurcation_angle_local_mean_deg      = num("morphometry_bif_ampl_local"),
  bifurcation_angle_remote_mean_deg     = num("morphometry_bif_ampl_remote"),
  fractal_dimension                     = num("morphometry_fractal_Dim"),
  observation_level                     = "neuron: one NeuroMorpho.Org reconstruction (metadata and morphometry)",
  stringsAsFactors = FALSE, check.names = FALSE)

## tabs and line breaks inside text become one space, so the TSV keeps one line per neuron
chr <- vapply(final.dataframe, is.character, logical(1))
final.dataframe[chr] <- lapply(final.dataframe[chr], function(x) gsub("[\t\r\n]+", " ", x))

## a column with no value in any row is left out
is_empty_col <- function(x) if (is.character(x)) all(is.na(x) | !nzchar(x)) else all(is.na(x))
dropped <- names(final.dataframe)[vapply(final.dataframe, is_empty_col, logical(1))]
final.dataframe <- final.dataframe[, setdiff(names(final.dataframe), dropped), drop = FALSE]

## Table checks: relations the source itself implies, per neuron (none is corrected; failures are
## counted and kept as served). 'printed' = the value the API reports or the expected count.
## table_checks helper (__HOWTO_build_a_dataset_file.md 7a). With `scale`, the comparison is made
## in whole units of the last printed decimal (round(x * scale)) so floating point cannot blur it.
tc <- function(check_id, basis, observed, printed, tolerance, note = "", scale = NA_real_) {
  status <- if (is.na(observed) || is.na(printed)) "not_evaluable" else if (!is.na(scale)) {
    if (abs(round(observed * scale) - round(printed * scale)) <= round(tolerance * scale)) "pass" else "mismatch"
  } else if (abs(observed - printed) <= tolerance + 1e-9) "pass" else "mismatch"
  data.frame(check_id = check_id, basis = basis, observed = as.numeric(observed),
             printed = as.numeric(printed), difference = as.numeric(observed) - as.numeric(printed),
             tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}
differs <- function(a, b) sum(!is.na(a) & !is.na(b) & abs(a - b) > 0.005 * pmax(abs(b), 1))
status_m <- fld("morphometry_status")
ids      <- final.dataframe$neuron_id
expected <- unique(used[!startsWith(used, "snapshot_")])
absent   <- setdiff(expected, names(s))
table_checks <- rbind(
  tc("row_count", "neurons in the snapshot vs totalElements reported by the API for the query",
     n, total_api, 0),
  tc("neuron_id_unique", "duplicated neuron_id (expected 0)", sum(duplicated(ids)), 0, 0),
  tc("archive_jacobs", "neurons whose archive is not Jacobs (expected 0)", sum(arch != "Jacobs"), 0, 0),
  tc("morphometry_served", "neurons with a morphometry record vs all neurons", sum(status_m == "ok"), n, 0,
     "a shortfall = neurons for which NeuroMorpho.Org serves no measurements"),
  tc("branches_eq_stems_plus_2_bifurcations", "neurons where branches != stems + 2 x bifurcations (expected 0 for binary trees)",
     sum(!is.na(branches) & !is.na(stems) & !is.na(bifs) & branches != stems + 2 * bifs), 0, 0,
     "a multifurcation makes the identity fail; values kept as served"),
  tc("path_ge_euclidean", "neurons whose maximum path distance is shorter than the maximum Euclidean distance (expected 0)",
     sum(!is.na(path_d) & !is.na(euc) & path_d < euc - 0.01), 0, 0),
  tc("contraction_in_0_1", "neurons with contraction outside (0, 1] (expected 0)",
     sum(!is.na(contr) & (contr <= 0 | contr > 1)), 0, 0),
  tc("age_min_le_max", "neurons with age_min > age_max (expected 0)", sum(!is.na(age_min) & !is.na(age_max) & age_min > age_max), 0, 0),
  tc("weight_min_le_max", "neurons with body_weight_min_g > body_weight_max_g (expected 0)",
     sum(!is.na(wt_min) & !is.na(wt_max) & wt_min > wt_max), 0, 0),
  tc("soma_surface_record_vs_morphometry", "neurons whose soma surface in the neuron record differs from the morphometry record by > 0.5% (expected 0)",
     differs(soma_r, soma_m), 0, 0),
  tc("surface_record_vs_morphometry", "neurons whose total surface in the neuron record differs from the morphometry record by > 0.5% (expected 0)",
     differs(surf_r, surf_m), 0, 0),
  tc("volume_record_vs_morphometry", "neurons whose total volume in the neuron record differs from the morphometry record by > 0.5% (expected 0)",
     differs(vol_r, vol_m), 0, 0),
  tc("numbers_parsed", "non-empty values that did not read as numbers ('Not reported' etc. count as empty; expected 0)",
     sum(unlist(unparsed)), 0, 0, paste(sprintf("%s (%d)", names(unparsed), unlist(unparsed)), collapse = "; ")),
  tc("api_fields_present", "API fields this reader maps that are present in the snapshot",
     length(expected) - length(absent), length(expected), 0, paste(absent, collapse = ", ")))

## 4. WRITE: analysis CSV, then the public TSV named by the registry ----------------
tmp_csv <- tempfile(fileext = ".csv")
utils::write.csv(final.dataframe, tmp_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
place_file(tmp_csv, file.path(folder, paste0(item_name, ".csv")),
           paste0("run ", item_name, ".R (rebuilt from the frozen snapshot)"))
unlink(tmp_csv)
message("Rows: ", nrow(final.dataframe), " neurons, ", length(unique(final.dataframe$species_as_published)),
        " species (", sum(final.dataframe$region_label_m1), " labelled primary motor, ",
        sum(final.dataframe$region_label_v1), " primary visual)  CSV: ", item_name, ".csv")
if (length(dropped)) message("Columns with no value in any row (left out): ", paste(dropped, collapse = ", "))
unmapped <- setdiff(names(s), c(used, "png_url", "neuron_id"))
if (length(unmapped)) message("Snapshot fields not used by this reader: ", paste(unmapped, collapse = ", "))
if (exists("table_checks") && nrow(table_checks)) {
  bad <- table_checks[table_checks$status != "pass", , drop = FALSE]
  message("table_checks: ", sum(table_checks$status == "pass"), " pass, ",
          sum(table_checks$status == "mismatch"), " mismatch, ",
          sum(table_checks$status == "not_evaluable"), " not evaluable")
  if (any(bad$status == "mismatch")) for (k in which(bad$status == "mismatch"))
    warning("Table check ", bad$check_id[k], ": expected ", bad$printed[k], ", observed ",
            signif(bad$observed[k], 6), " (", bad$note[k], ")", call. = FALSE)
}
item_encoded <- NA_character_
if (!is.na(base)) {
  filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
}
if (!is.na(item_encoded) && nzchar(item_encoded)) {
  tsv_file <- file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
  tmp_tsv  <- tempfile(fileext = ".tsv")
  utils::write.table(final.dataframe, tmp_tsv,
    sep = "\t", row.names = FALSE, quote = FALSE, na = "", fileEncoding = "UTF-8")
  placed <- place_file(tmp_tsv, tsv_file, paste0("run ", item_name, ".R (rebuilt from the frozen snapshot)"))
  unlink(tmp_tsv)
  if (identical(placed, tsv_file)) {
    message("Wrote public file: ", item_encoded, ".tsv")
  } else {
    warning("The public TSV is over ", size_limit_mib, " MiB, so it was kept outside the repo and GitHub and ",
            "the app do not have it. Slice the item instead (AGENTS.md, \"File size and GitHub\").", call. = FALSE)
  }
} else {
  message("No registry row for ", item_name, " yet: analysis CSV only (no encoded name guessed).")
}
