#!/usr/bin/env Rscript
# =============================================================================
# build_data.R  --  regenerate the Shiny app's derived data from the canonical
# repo files. data/ holds ONLY the file that exists nowhere else:
#   * source_manifest.csv    (DERIVED: source-table catalogue + citations)
#   (evom1_traits_long.csv, the melted trait tables, retired in step 30.)
#
# Everything else the app needs is read from its canonical home over GitHub at
# runtime -- there are no fallback copies, by design; see section 1 below. The
# trait values come from ONE file, __compiled/compiled_long.csv.gz, which this
# script rebuilds as its last step (__compiled/build_compiled.R). Re-run
# whenever the merge or trait tables change, then commit + push:
#
#     Rscript __ShinyApp/build_data.R
#
# Requires: readxl  (install.packages("readxl"))
# =============================================================================

suppressWarnings(suppressMessages(library(readxl)))

# ---- locate repo root (parent of this script's folder) ----------------------
args     <- commandArgs(trailingOnly = FALSE)
file_arg <- sub("^--file=", "", args[grep("^--file=", args)])
app_dir  <- if (length(file_arg)) dirname(normalizePath(file_arg)) else getwd()
repo     <- normalizePath(file.path(app_dir, ".."))
out      <- file.path(app_dir, "data")
dir.create(out, recursive = TRUE, showWarnings = FALSE)
message("repo: ", repo)
message("out:  ", out)

trim <- function(x) trimws(as.character(x))

# ---- 1. no copies live here ------------------------------------------------
# 2026-09-22: data/ used to hold 22 byte-identical copies of files whose real
# home is _keys/ or __merging_*/ -- an offline fallback for the deployed app.
# They were removed deliberately. The reason is not disk space (13 MB) but
# silence: when a copy drifted from its source, the app served the stale copy
# and said so only in the server log, so the UI showed old numbers with nothing
# on screen to say they were old. Reading one canonical copy per file means a
# GitHub outage now fails loudly instead of quietly serving data of unknown
# vintage. See DEPLOY.md "Why data/ holds only two files".
#
# Anything added back here must be a file that exists NOWHERE else in the repo.
# The guard below enforces that, so the copies cannot creep back unnoticed.
canonical_elsewhere <- function(fn) {
  hits <- c(file.path(repo, "_keys", fn),
            Sys.glob(file.path(repo, "__merging_*", fn)))
  hits[file.exists(hits)]
}
dupes <- Filter(function(fn) length(canonical_elsewhere(fn)) > 0,
                setdiff(list.files(out), c("source-tables", ".DS_Store")))
if (length(dupes))
  stop("data/ must not duplicate canonical repo files, but these do:\n  ",
       paste(sprintf("%s  (canonical: %s)", dupes,
                     vapply(dupes, function(f)
                       paste(sub(paste0("^", repo, "/"), "", canonical_elsewhere(f)),
                             collapse = ", "), character(1))),
             collapse = "\n  "),
       "\nDelete them from data/ and let the app read the canonical copy.")

# ---- 2. (step 30) no trait-table melt ----------------------------------------
# The EvoM1 trait tables (____EvoM1_TraitTable/*.xlsx) were melted here into data/evom1_traits_long.csv,
# with per-column vetoes in ____EvoM1_TraitTable/traits_select_value_flags.csv. Since step 30 their values
# are read as data points from the source items they copy (__compiled/item_columns.csv, dataset
# "EvoM1 traits" and the topical datasets), so nothing is melted and the file is gone.

# read_excel() surfaces a malformed workbook as a bare XML-parser message with no
# file name (sweep 2026-09-25 halted on just "Error: expected ="). The trait
# workbook (__ReadMe.xlsx) can briefly be a partial write or a cloud-only placeholder
# on a OneDrive-synced folder. So: retry a few
# times, then stop naming the workbook and the parser's own message.
read_sheet_text <- function(path, sheet, tries = 3L, wait = 3) {
  for (k in seq_len(tries)) {
    res <- tryCatch(
      as.data.frame(read_excel(path, sheet = sheet, col_types = "text",
                               .name_repair = "minimal"),
                    stringsAsFactors = FALSE, check.names = FALSE),
      error = function(e) e)
    if (!inherits(res, "error")) return(res)
    if (k < tries) Sys.sleep(wait)
  }
  stop(sprintf(paste0("could not read %s (sheet '%s'): %s\n  The workbook is unreadable ",
                      "or was mid-sync. Open it in Excel and re-save, then re-run build_data.R."),
               sub(paste0("^", repo, "/"), "", path), sheet, conditionMessage(res)),
       call. = FALSE)
}

# ---- 3. index the public source tables (served from GitHub, not copied) -----
pub  <- file.path(repo, "__Public", "comparative-data")
tsvs <- sort(list.files(pub, pattern = "\\.tsv$"))
mds  <- list.files(pub, pattern = "\\.README\\.md$")
message("source tables indexed (served from GitHub): ", length(tsvs))

# ---- 4. build source_manifest.csv (filenames + citations from __ReadMe.xlsx) -
readme <- read_sheet_text(file.path(repo, "__ReadMe.xlsx"), sheet = "Sheet1")
enc_col  <- "Item encoded"
cit_col  <- "Citation (APA 7th-Annotated)"
auth_col <- "1st Author"; year_col <- "year"
readme[[enc_col]] <- as.character(readme[[enc_col]])
by_enc   <- readme[!is.na(readme[[enc_col]]) & nzchar(readme[[enc_col]]), ]
enc_pref <- sub("_.*$", "", by_enc[[enc_col]])

rows <- lapply(tsvs, function(fn) {
  base <- sub("\\.tsv$", "", fn)
  if (grepl("_", base)) {
    label     <- sub("^.*_([^_]*)$", "\\1", base)
    ident_enc <- sub("^(.*)_[^_]*$", "\\1", base)
  } else { label <- ""; ident_enc <- base }
  ident <- utils::URLdecode(ident_enc)

  url <- ""; kind <- "Other"
  if (startsWith(ident, "10.")) {
    url <- paste0("https://doi.org/", ident); kind <- "DOI"
  } else if (grepl("^https?://", ident)) {
    url <- ident; kind <- "Repository"
  } else if (grepl("^PMID", ident, ignore.case = TRUE)) {
    url  <- paste0("https://pubmed.ncbi.nlm.nih.gov/", gsub("[^0-9]", "", ident), "/")
    kind <- "PubMed"
  } else if (grepl("^UMI", ident, ignore.case = TRUE)) {
    kind <- "Dissertation (ProQuest)"
  }

  hit <- which(by_enc[[enc_col]] == base)
  item_name <- if (length(hit)) trim(by_enc[["Item name"]][hit[1]]) else ""
  item_field <- function(name) {
    v <- if (length(hit) && name %in% names(by_enc)) trim(by_enc[[name]][hit[1]]) else ""
    if (is.na(v)) "" else v
  }
  team <- item_field("Team")
  role <- item_field("Data role (primary/secondary/both)")
  upstream_source <- item_field("Source (if secondary)")
  source_title <- item_field("Item full original title")
  publication <- if (nzchar(item_name)) sub("_[^_]+$", "", item_name) else ""
  if (!length(hit)) hit <- which(enc_pref == ident_enc)
  cit <- auth <- yr <- ""
  if (length(hit)) {
    h <- hit[1]
    cit  <- trim(by_enc[[cit_col]][h]);  if (is.na(cit)  || cit  == "NA") cit  <- ""
    auth <- trim(by_enc[[auth_col]][h]); if (is.na(auth) || auth == "NA") auth <- ""
    yr   <- trim(by_enc[[year_col]][h]); if (is.na(yr)   || yr   == "NA") yr   <- ""
  }
  short <- if (nzchar(auth) && nzchar(yr)) sprintf("%s et al. (%s)", auth, yr)
           else if (nzchar(auth)) auth
           else if (nzchar(cit)) substr(strsplit(cit, ".", fixed = TRUE)[[1]][1], 1, 60)
           else ident

  rm <- ""
  for (cand in c(paste0(base, ".README.md"), paste0(ident_enc, ".README.md")))
    if (cand %in% mds) { rm <- cand; break }

  # Count rows/cols and read the header via readLines — robust to ragged rows
  # and stray quotes/tabs that make read.delim throw "more columns than names".
  ln <- readLines(file.path(pub, fn), warn = FALSE, encoding = "UTF-8")
  ln <- ln[nzchar(ln)]
  hdr <- if (length(ln)) strsplit(ln[1], "\t", fixed = TRUE)[[1]] else character(0)
  hdr <- gsub('^"|"$', "", hdr)                 # strip surrounding quotes
  # Quoted multiline references are one record, not one record per physical line.
  record_count <- tryCatch(nrow(read.delim(file.path(pub, fn), check.names = FALSE,
                       colClasses = "character", na.strings = NULL)),
                       error = function(e) max(0L, length(ln) - 1L))
  data.frame(file = fn, item_name = item_name, publication = publication, team = team, role = role, upstream_source = upstream_source, source_title = source_title, identifier = ident, id_type = kind, table_label = label,
             url = url, readme = rm,
             n_rows = record_count, n_cols = length(hdr),
             columns = paste(hdr, collapse = "; "),
             citation = cit, citation_short = short,
             first_author = auth, year = yr,
             stringsAsFactors = FALSE)
})
manifest <- do.call(rbind, rows)
write.csv(manifest, file.path(out, "source_manifest.csv"),
          row.names = FALSE, fileEncoding = "UTF-8")
message("manifest rows: ", nrow(manifest),
        " | with citation: ", sum(nzchar(manifest$citation)))
# Combined brain size is a derived trait of the one route (__compiled/derived_traits.csv; step 28): no separate build.
# Rebuild the one table both apps read (__compiled/compiled_long.csv.gz), last,
# so it is built from the sources as they now stand.
status <- system2(file.path(R.home("bin"), "Rscript"),
                  shQuote(file.path(repo, "__compiled", "build_compiled.R")))
if (status != 0L) stop("Compiled-table build failed (__compiled/build_compiled.R); no deployment should proceed.")
message("DONE -> ", out)
