## Jang__2026_SupplementaryMaterialReferences_internal_check.R -- cross-item check (__HOWTO_build_a_dataset_file.md 7b)
##
## Source: Jang, Y.-J. (2026). Dendritic caliber scales with brain mass across mammals. Brain Structure and Function, 232, 3. https://doi.org/10.1007/s00429-026-03243-0
##
## Is the supplement's reference list complete for its tables? Every source cited in Table S1
## (Brain source column and Note) and Table S3 (both Source publication columns) must have exactly
## one entry in the reference list, and every entry must be cited by one of those tables.
##
## Reads only frozen snapshots in the paper folder:
##   Jang__2026_SupplementaryMaterialReferences_snapshot.csv (own snapshot)
##   Jang__2026_SupplementaryTableS1_snapshot.csv, Jang__2026_SupplementaryTableS3_snapshot.csv (siblings)
## Writes ONLY: internal_checks/Jang__2026_SupplementaryMaterialReferences_internal_check.csv (one row per check; same columns as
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

## Reference list (own snapshot): same 'Author ... (year)' rule as the item reader
refs    <- read_snap(item_name)[-1, 1]
ref_re  <- "^(.+?) \\(([0-9]{4})\\) (.+)$"
authors <- sub(ref_re, "\\1", refs, perl = TRUE)
year    <- sub(ref_re, "\\2", refs, perl = TRUE)
au      <- strsplit(authors, ", ", fixed = TRUE)
first   <- sub(" .*$", "", authors)
ref_key <- vapply(seq_along(authors), function(i) {
  if (endsWith(authors[i], " et al") || length(au[[i]]) >= 3L) {
    paste0(first[i], " et al. ", year[i])
  } else if (length(au[[i]]) == 2L) {
    paste0(first[i], " and ", sub(" .*$", "", au[[i]][2]), " ", year[i])
  } else {
    paste0(first[i], " ", year[i])
  }
}, character(1))

## Citations in the sibling tables, in order of first appearance
cites <- data.frame(key = character(), where = character(), stringsAsFactors = FALSE)
cite  <- function(k, w) cites <<- rbind(cites, data.frame(key = k, where = w, stringsAsFactors = FALSE))
for (x in s1_sp[[5]]) for (k in trimws(strsplit(x, ";", fixed = TRUE)[[1]])) cite(k, "Table S1 Brain source")
note_re <- "([A-Z][A-Za-z-]+ et al\\.) \\(?([0-9]{4})\\)?"
for (m in regmatches(s1_note, gregexpr(note_re, s1_note, perl = TRUE))[[1]])
  cite(sub(paste0("^", note_re, "$"), "\\1 \\2", m, perl = TRUE), "Table S1 Note")
where_lab <- c(`4` = "Table S3 Source publication (primary)", `9` = "Table S3 Source publication (without 60x criterion)")
for (i in seq_len(nrow(s3_sp))) for (j in c(4L, 9L)) {
  p <- pairs(s3_sp[[j]][i], TRUE)
  if (!is.null(p)) for (k in names(p)) cite(k, where_lab[[as.character(j)]])
}
cited <- unique(cites$key)
where_of <- function(k) paste(unique(cites$where[cites$key == k]), collapse = "; ")

## CHECKS -----------------------------------------------------------------------------
for (k in cited)
  add(paste0("cited_", key_of(k)), paste0("'", k, "' cited in ", where_of(k), ": entries in the reference list"),
      sum(ref_key == k), 1, 0, "expected exactly one reference-list entry")
for (k in ref_key)
  add(paste0("listed_", key_of(k)), paste0("reference-list entry '", k, "': cited in Table S1 or S3"),
      as.numeric(k %in% cited), 1, 0,
      paste0("cited in: ", if (k %in% cited) where_of(k) else "(not cited in Table S1 or S3)"))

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
