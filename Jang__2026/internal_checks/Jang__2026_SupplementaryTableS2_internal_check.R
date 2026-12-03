## Jang__2026_SupplementaryTableS2_internal_check.R -- cross-item check (__HOWTO_build_a_dataset_file.md 7b)
##
## Source: Jang, Y.-J. (2026). Dendritic caliber scales with brain mass across mammals. Brain Structure and Function, 232, 3. https://doi.org/10.1007/s00429-026-03243-0
##
## Does the per-neuron list (Table S2) add up to the per-species tables? For each species: Table S2
## rows vs Table S1 n and Table S3 primary Neurons; Table S2 rows by neocortical region and by depth
## vs the Table S3 Cortical region (n) and Cortical depth (n) cells. Depth classes for Table S2:
## 'Brain region' ending in 'superficial' or containing 'layer 2-3' = superficial (the human
## Warling et al. 2021 neurons); ending in 'deep' = deep; otherwise unspecified.
##
## Reads only frozen snapshots in the paper folder:
##   Jang__2026_SupplementaryTableS2_snapshot.xlsx (own snapshot)
##   Jang__2026_SupplementaryTableS1_snapshot.csv, Jang__2026_SupplementaryTableS3_snapshot.csv (siblings)
## Writes ONLY: internal_checks/Jang__2026_SupplementaryTableS2_internal_check.csv (one row per check; same columns as
## table_checks). It never writes a snapshot, analysis CSV or TSV and never changes a value:
## a mismatch is warned and kept as printed.
##
## Built 2026-12-03 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the
## committed CSV was written by a Python parity of this script (same rules, same output
## format). Run it once in R to confirm that its output is unchanged.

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
check_dir <- dirname(.sp)                                              # <Paper>/internal_checks
folder    <- dirname(check_dir)                                        # <Paper>
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
read_snap <- function(item) utils::read.csv(file.path(folder, paste0(item, "_snapshot.csv")), header = FALSE,
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")

num <- function(x) {                       # printed number -> numeric; dashes and blanks -> NA
  x <- trimws(gsub(",", "", x, fixed = TRUE))
  x[x %in% c("", "-", "\u2013", "\u2014")] <- NA_character_
  as.numeric(x)
}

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

## Table S1 species rows and summary row; Table S3 species rows (header tiers, caption and
## continuation heading dropped) -- read from the frozen snapshots only.
s1      <- read_snap("Jang__2026_SupplementaryTableS1")
s1_body <- s1[3:(nrow(s1) - 1L), , drop = FALSE]
s1_sum  <- s1_body[s1_body[[1]] == "All species", , drop = FALSE]
s1_sp   <- s1_body[s1_body[[1]] != "All species", , drop = FALSE]
s1_note <- s1[nrow(s1), 1]
s3      <- read_snap("Jang__2026_SupplementaryTableS3")
s3_tier <- function(r) r[3] %in% c("Primary dataset", "Neurons") && r[1] %in% c("", "Species")
s3_drop <- vapply(seq_len(nrow(s3)), function(i) {
  r <- unname(unlist(s3[i, ]))
  i == 1L || s3_tier(r) || r[1] == "Supplementary Table S3 (continued)"
}, logical(1))
s3_sp   <- s3[!s3_drop, , drop = FALSE]
pairs <- function(x, paren) {
  if (x %in% c("\u2013", "-", "")) return(NULL)
  rx <- if (paren) "^(.+) \\(([0-9,]+)\\)$" else "^(.+) ([0-9,]+)$"
  parts <- trimws(strsplit(x, ";", fixed = TRUE)[[1]])
  if (!all(grepl(rx, parts, perl = TRUE))) stop("Unparsed cell: ", x, call. = FALSE)
  stats::setNames(as.numeric(gsub(",", "", sub(rx, "\\2", parts, perl = TRUE), fixed = TRUE)),
                  sub(rx, "\\1", parts, perl = TRUE))
}
key_of <- function(s) gsub("^_+|_+$", "", gsub("[^A-Za-z0-9]+", "_", s))
out <- list()
add <- function(...) out[[length(out) + 1L]] <<- tc(...)

## Table S2 (own snapshot)
raw <- suppressMessages(readxl::read_excel(file.path(folder, paste0(item_name, "_snapshot.xlsx")),
  sheet = "Table S2", col_names = FALSE, col_types = "text"))
raw <- as.data.frame(raw, stringsAsFactors = FALSE)
h <- which(raw[[1]] == "NeuroMorpho neuron name")
if (length(h) != 1L) stop("Table S2 header row not found.", call. = FALSE)
d <- raw[(h + 1L):nrow(raw), 1:6, drop = FALSE]
d <- d[rowSums(!is.na(d) & nzchar(trimws(as.matrix(d)))) > 0, , drop = FALSE]
binom  <- d[[3]]
region <- vapply(strsplit(d[[5]], " ", fixed = TRUE), `[`, character(1), 2L)
depth  <- ifelse(grepl(" deep$", d[[5]]), "deep",
          ifelse(grepl(" superficial$", d[[5]]) | grepl("layer 2-3", d[[5]], fixed = TRUE), "superficial",
                 "unspecified"))
depth_rule <- paste("Table S2 Brain region ending 'superficial' or containing 'layer 2-3' = superficial;",
                    "ending 'deep' = deep; otherwise unspecified")
not_printed <- "label not printed in Table S3 (printed taken as 0)"

## CHECKS -----------------------------------------------------------------------------
add("species_in_S1", "binomials in Table S2 found in Table S1 vs number of Table S1 species rows",
    length(intersect(unique(binom), s1_sp[[2]])), nrow(s1_sp), 0,
    paste(length(unique(binom)), "binomials in Table S2"))
add("total_vs_S1", "Table S2 rows vs Table S1 All species n", nrow(d), num(s1_sum[[6]]), 0)
for (i in seq_len(nrow(s1_sp)))
  add(paste0("n_S1_", key_of(s1_sp[[1]][i])),
      paste0(s1_sp[[1]][i], " (", s1_sp[[2]][i], "): Table S2 rows vs Table S1 n"),
      sum(binom == s1_sp[[2]][i]), num(s1_sp[[6]][i]), 0)
for (i in seq_len(nrow(s3_sp))) {
  sp_i <- s3_sp[[1]][i]; b_i <- s3_sp[[2]][i]; k_i <- key_of(sp_i); n_i <- sum(binom == b_i)
  basis_n <- paste0(sp_i, " (", b_i, "): Table S2 rows vs Table S3 primary Neurons")
  if (!grepl("^[0-9,]+$", s3_sp[[3]][i])) {
    add(paste0("n_S3_", k_i), basis_n, n_i, NA_real_, 0,
        paste0("Table S3 prints '", s3_sp[[3]][i], "' for the primary dataset; Table S2 has ", n_i, " rows"))
    next
  }
  add(paste0("n_S3_", k_i), basis_n, n_i, num(s3_sp[[3]][i]), 0)
  pr   <- pairs(s3_sp[[5]][i], FALSE)
  labs <- c(names(pr), setdiff(unique(region[binom == b_i]), names(pr)))
  for (l in labs)
    add(paste0("region_", k_i, "_", l),
        paste0(sp_i, ": Table S2 rows with Brain region 'neocortex ", l, " ...' vs Table S3 Cortical region (n)"),
        sum(binom == b_i & region == l), if (l %in% names(pr)) pr[[l]] else 0, 0,
        if (l %in% names(pr)) "" else not_printed)
  pd   <- pairs(s3_sp[[6]][i], FALSE)
  labs <- c(names(pd), setdiff(unique(depth[binom == b_i]), names(pd)))
  for (l in labs)
    add(paste0("depth_", k_i, "_", l),
        paste0(sp_i, ": Table S2 rows classed '", l, "' vs Table S3 Cortical depth (n)"),
        sum(binom == b_i & depth == l), if (l %in% names(pd)) pd[[l]] else 0, 0,
        if (l %in% names(pd)) depth_rule else paste0(depth_rule, "; ", not_printed))
}

## WRITE ------------------------------------------------------------------------------
internal_check <- do.call(rbind, out)
utils::write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")),
  row.names = FALSE, na = "", fileEncoding = "UTF-8")
message(item_name, " internal check: ", sum(internal_check$status == "pass"), " pass, ",
        sum(internal_check$status == "mismatch"), " mismatch, ",
        sum(internal_check$status == "not_evaluable"), " not evaluable")
for (k in which(internal_check$status == "mismatch"))
  warning(internal_check$check_id[k], ": observed ", internal_check$observed[k], ", printed ",
          internal_check$printed[k], call. = FALSE)
