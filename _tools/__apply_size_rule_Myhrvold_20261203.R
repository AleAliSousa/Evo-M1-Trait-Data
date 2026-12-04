## =============================================================================
## __apply_size_rule_Myhrvold_20261203.R -- one-off (owner request, 3 Dec 2026)
## Applies AGENTS.md "File size and GitHub" to Myhrvold_etal_2015: no file Git tracks over 25 MiB.
##
## DRY RUN by default: it only checks and reports. To act, run from the repo root:
##     Rscript _tools/__apply_size_rule_Myhrvold_20261203.R --apply
## Safe to run again: a step whose work is already done says so and is skipped. In the sweep it
## runs as a dry run.
##
## Before -- eight files over 25 MiB, all tracked by Git:
##   Myhrvold_etal_2015/Myhrvold_etal_2015_AmnioteDatabaseAug2015.csv                         32.3 MiB
##   Myhrvold_etal_2015/Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv.csv           33.1 MiB
##   Myhrvold_etal_2015/Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv.csv                  72.9 MiB
##   Myhrvold_etal_2015/Myhrvold_etal_2015_AmnioteSparseTableAug2015_snapshot.csv             32.8 MiB
##   Myhrvold_etal_2015/Data_Files/Amniote_Sparse_Table_Aug_2015.csv                          32.8 MiB
##   __Public/comparative-data/10.1890%2F15-0846r.1_AmnioteDatabaseAug2015.tsv                32.1 MiB
##   __Public/comparative-data/10.1890%2F15-0846r.1_AmnioteDatabaseReferencesAug2015.csv.tsv  33.1 MiB
##   __Public/comparative-data/10.1890%2F15-0846r.1_AmnioteSparseTableAug2015.csv.tsv         72.9 MiB
## After -- the three single items are split into ten (registered in __ReadMe.xlsx 3 Dec 2026):
##   AmnioteDatabaseAug2015{Aves,Mammalia,Reptilia}, AmnioteDatabaseReferencesAug2015{Aves,Mammalia,
##   Reptilia} and AmnioteSparseTableAug2015{AvesNonPasseriformes,AvesPasseriformes,Mammalia,Reptilia},
##   every file 25 MiB or less; the sparse table's frozen source is cut into four parts
##   (Myhrvold_etal_2015_AmnioteSparseTableAug2015_slices.csv) and the whole download is kept in the
##   OneDrive large-file folder, with Data_Files/Amniote_Sparse_Table_Aug_2015.csv.OUTSIDE_REPO.txt here.
##
## Steps (1-2 always; 3-6 only with --apply, and 5-6 only when 3-4 passed):
##   1. The four sparse-table parts match the slice map (bytes, SHA-256) and rebuild the published
##      file byte for byte.
##   2. __ReadMe.xlsx has the ten new items, each with an Item encoded.
##   3. Run the ten new item scripts, then Myhrvold_etal_2015_references.R (now reads the parts):
##      its references table must come out unchanged.
##   4. Each family's new CSVs and TSVs hold exactly the lines of the single item's CSV and TSV
##      (same header, same rows), and every new file is 25 MiB or less.
##   5. Retire the three single items: their scripts, READMEs and definitions go to
##      Myhrvold_etal_2015/archive/ (the sweep skips archive/); their CSVs, TSVs and the whole
##      sparse snapshot are deleted (rebuildable, and Git history keeps them).
##   6. Move Data_Files/Amniote_Sparse_Table_Aug_2015.csv to the OneDrive large-file folder
##      (EVOM1_LARGE, else Evo-M1-Trait-Data-large beside Evo-M1-Trait-Data-restricted) and leave
##      its .OUTSIDE_REPO.txt note.
## Needs R packages readxl, readr, dplyr, tidyr (the item scripts) and, for SHA-256, digest or
## openssl (else the macOS shasum command).
##
## Written 2026-12-03 by Microsoft Copilot (AI assistant). R NOT RUN in that session.
## =============================================================================

options(stringsAsFactors = FALSE, warn = 1)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (f in rev(sys.frames())) {
    p <- f$ofile
    if (is.character(p) && length(p) == 1L && file.exists(p)) return(normalizePath(p))
  }
  stop("Run with Rscript _tools/__apply_size_rule_Myhrvold_20261203.R [--apply], or source() it.", call. = FALSE)
})
root <- dirname(dirname(.sp))
if (!file.exists(file.path(root, "__ReadMe.xlsx"))) stop("No __ReadMe.xlsx at ", root, call. = FALSE)
APPLY <- "--apply" %in% commandArgs(trailingOnly = TRUE)
paper <- file.path(root, "Myhrvold_etal_2015")
pub   <- file.path(root, "__Public", "comparative-data")
limit <- 25 * 1024^2
say <- function(...) cat(..., "\n", sep = "")
say("Myhrvold_etal_2015: file-size rule -- ", if (APPLY) "APPLY" else "DRY RUN (add --apply to act)")

sha256 <- function(p) {
  if (requireNamespace("digest", quietly = TRUE)) return(digest::digest(file = p, algo = "sha256"))
  if (requireNamespace("openssl", quietly = TRUE)) { con <- file(p, "rb"); on.exit(close(con)); return(as.character(openssl::sha256(con))) }
  h <- tryCatch(system2("shasum", c("-a", "256", shQuote(p)), stdout = TRUE, stderr = FALSE), error = function(e) character())
  if (length(h) && grepl("^[0-9a-f]{64}", h[1])) return(substr(h[1], 1L, 64L))
  stop("No way to compute SHA-256: install.packages(\"digest\")", call. = FALSE)
}
mib <- function(p) sprintf("%.1f MiB", file.size(p) / 1024^2)

## ---- names ------------------------------------------------------------------------------------
FAM <- list(
  db     = list(stem = "Myhrvold_etal_2015_AmnioteDatabaseAug2015", parts = c("Aves", "Mammalia", "Reptilia"),
                old_item = "Myhrvold_etal_2015_AmnioteDatabaseAug2015",
                old_tsv = "10.1890%2F15-0846r.1_AmnioteDatabaseAug2015.tsv"),
  refs   = list(stem = "Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015", parts = c("Aves", "Mammalia", "Reptilia"),
                old_item = "Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv",
                old_tsv = "10.1890%2F15-0846r.1_AmnioteDatabaseReferencesAug2015.csv.tsv"),
  sparse = list(stem = "Myhrvold_etal_2015_AmnioteSparseTableAug2015",
                parts = c("AvesNonPasseriformes", "AvesPasseriformes", "Mammalia", "Reptilia"),
                old_item = "Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv",
                old_tsv = "10.1890%2F15-0846r.1_AmnioteSparseTableAug2015.csv.tsv"))
new_items <- unlist(lapply(FAM, function(f) paste0(f$stem, f$parts)), use.names = FALSE)
RETIRE_TO_ARCHIVE <- c(
  "Myhrvold_etal_2015_AmnioteDatabaseAug2015.R",
  "Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv.R",
  "Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv.R",
  "Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv.README.md",
  "Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv.README.md",
  "reference_tables/Myhrvold_etal_2015_AmnioteDatabaseAug2015_definitions.csv",
  "reference_tables/Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv_definitions.csv",
  "reference_tables/Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv_definitions.csv")
whole_rel   <- file.path("Data_Files", "Amniote_Sparse_Table_Aug_2015.csv")
whole_file  <- file.path(paper, whole_rel)
whole_note  <- paste0(whole_file, ".OUTSIDE_REPO.txt")
old_snapshot <- file.path(paper, "Myhrvold_etal_2015_AmnioteSparseTableAug2015_snapshot.csv")

## ---- 1. sparse-table parts ----------------------------------------------------------------------
say("\n1. Sparse-table parts")
smap <- read.csv(file.path(paper, "Myhrvold_etal_2015_AmnioteSparseTableAug2015_slices.csv"), colClasses = "character",
                 check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
whole_row <- smap[smap$file == "Data_Files/Amniote_Sparse_Table_Aug_2015.csv", , drop = FALSE]
parts_map <- smap[nzchar(smap$item_name), , drop = FALSE]
if (nrow(whole_row) != 1L || nrow(parts_map) != 4L) stop("The slice map should list four parts and the whole file.", call. = FALSE)
rows_of <- function(spec) unlist(lapply(strsplit(strsplit(spec, ";", fixed = TRUE)[[1]], "-", fixed = TRUE),
                                         function(r) seq.int(as.integer(r[1]), as.integer(r[2]))))
recs <- character(as.integer(whole_row$n_records)); header <- NULL
for (i in seq_len(nrow(parts_map))) {
  f <- file.path(paper, parts_map$file[i])
  if (!file.exists(f)) stop("Missing part: ", parts_map$file[i], call. = FALSE)
  if (file.size(f) != as.numeric(parts_map$bytes[i]) || sha256(f) != parts_map$sha256[i])
    stop(parts_map$file[i], " differs from the slice map (bytes or SHA-256).", call. = FALSE)
  con <- file(f, "rb"); l <- readLines(con, warn = FALSE); close(con)
  if (is.null(header)) header <- l[1] else if (!identical(header, l[1])) stop("Parts have different header lines.", call. = FALSE)
  r <- rows_of(parts_map$source_data_rows[i])
  if (length(r) != length(l) - 1L) stop(parts_map$file[i], ": record count differs from source_data_rows.", call. = FALSE)
  recs[r] <- l[-1]
  say("   ok  ", parts_map$file[i], "  ", length(r), " records, ", mib(f))
}
if (any(!nzchar(recs))) stop("The parts leave ", sum(!nzchar(recs)), " records of the published file uncovered.", call. = FALSE)
tmp_whole <- tempfile(fileext = ".csv")
con <- file(tmp_whole, "wb"); writeLines(c(header, recs), con, sep = "\r\n", useBytes = TRUE); close(con)
if (sha256(tmp_whole) != whole_row$sha256) stop("The parts do not rebuild the published file (SHA-256 differs).", call. = FALSE)
say("   ok  the four parts rebuild Amniote_Sparse_Table_Aug_2015.csv byte for byte (SHA-256 ", substr(whole_row$sha256, 1, 12), "...)")
if (file.exists(whole_file)) {
  if (sha256(whole_file) != whole_row$sha256) stop(whole_rel, " in the repo differs from the slice map.", call. = FALSE)
  say("   ok  ", whole_rel, " (still in the repo) is the same file")
}

## ---- 2. registry ----------------------------------------------------------------------------------
say("\n2. Registry")
reg <- readxl::read_excel(file.path(root, "__ReadMe.xlsx"), sheet = "Sheet1")
enc <- setNames(as.character(reg$`Item encoded`), as.character(reg$`Item name`))
missing <- new_items[!new_items %in% names(enc) | is.na(enc[new_items]) | grepl("_$", enc[new_items])]
if (length(missing)) stop("Not registered (or no Item encoded) in __ReadMe.xlsx: ", paste(missing, collapse = ", "),
                          ". Let OneDrive finish syncing __ReadMe.xlsx and run again.", call. = FALSE)
say("   ok  all ten new items are registered")

if (!APPLY) say("\nDry run finished: nothing was built, moved or deleted. Run again with --apply.")

apply_steps <- function() {
## ---- 3. build -------------------------------------------------------------------------------------
say("\n3. Build the ten items")
rscript <- file.path(R.home("bin"), "Rscript")
run <- function(script) {
  out <- suppressWarnings(system2(rscript, shQuote(script), stdout = TRUE, stderr = TRUE))
  st <- attr(out, "status"); ok <- is.null(st) || st == 0
  cat(paste0("      ", utils::tail(out, 3)), sep = "\n")
  if (!ok) stop(basename(script), " failed (exit ", st, "); nothing was moved or deleted.", call. = FALSE)
}
for (it in new_items) { say("   ", it, ".R"); run(file.path(paper, paste0(it, ".R"))) }
ref_out <- file.path(paper, "reference_tables", "Myhrvold_etal_2015_references.csv")
ref_counts <- function() {                       # the column the parts feed: records per reference key
  if (!file.exists(ref_out)) return(NULL)
  d <- read.csv(ref_out, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
  if (!all(c("ref_key_norm", "n_sparse_rows") %in% names(d))) return(NULL)
  d <- d[order(d$ref_key_norm, method = "radix"), c("ref_key_norm", "n_sparse_rows")]; rownames(d) <- NULL; d
}
ref_before <- ref_counts()
say("   Myhrvold_etal_2015_references.R (reads the parts now)")
run(file.path(paper, "Myhrvold_etal_2015_references.R"))
if (!is.null(ref_before) && !identical(ref_counts(), ref_before))
  stop("Records per reference key (n_sparse_rows in Myhrvold_etal_2015_references.csv) changed when counted from the ",
       "parts; nothing was moved or deleted. Compare it with the committed version (git diff).", call. = FALSE)
say("   ok  records per reference key unchanged (n_sparse_rows)")

## ---- 4. compare with the single items -------------------------------------------------------------
say("\n4. Compare with the single items")
lines_of <- function(p) { con <- file(p, "rb"); on.exit(close(con)); readLines(con, warn = FALSE) }
same_lines <- function(old, new, label) {
  o <- lines_of(old); n <- lapply(new, lines_of)
  if (!all(vapply(n, function(x) identical(x[1], o[1]), logical(1)))) stop(label, ": header differs from the single item's.", call. = FALSE)
  body <- unlist(lapply(n, `[`, -1L))
  if (length(body) != length(o) - 1L || !identical(sort(body, method = "radix"), sort(o[-1], method = "radix")))
    stop(label, ": the new files do not hold exactly the single item's rows (", length(body), " vs ", length(o) - 1L,
         "); nothing was moved or deleted.", call. = FALSE)
  say("   ok  ", label, ": ", length(body), " rows, the same as the single item")
}
for (k in names(FAM)) {
  f <- FAM[[k]]; items <- paste0(f$stem, f$parts)
  new_csv <- file.path(paper, paste0(items, ".csv")); new_tsv <- file.path(pub, paste0(enc[items], ".tsv"))
  for (p in c(new_csv, new_tsv)) {
    if (!file.exists(p)) stop("Not written: ", p, call. = FALSE)
    if (file.size(p) > limit) stop(basename(p), " is ", mib(p), ", over 25 MiB.", call. = FALSE)
  }
  old_csv <- file.path(paper, paste0(f$old_item, ".csv")); old_tsv <- file.path(pub, f$old_tsv)
  if (file.exists(old_csv)) same_lines(old_csv, new_csv, paste0(basename(old_csv), " (CSV)")) else say("   --  ", basename(old_csv), " already removed")
  if (file.exists(old_tsv)) same_lines(old_tsv, new_tsv, paste0(basename(old_tsv), " (TSV)")) else say("   --  ", basename(old_tsv), " already removed")
}

## ---- 5. retire the three single items ---------------------------------------------------------------
say("\n5. Retire the three single items")
arch <- file.path(paper, "archive")
dir.create(arch, showWarnings = FALSE)
for (r in RETIRE_TO_ARCHIVE) {
  src <- file.path(paper, r); dst <- file.path(arch, basename(r))
  if (!file.exists(src)) { say("   --  ", r, " already moved"); next }
  if (file.exists(dst)) stop("archive/", basename(r), " already exists; check it by hand.", call. = FALSE)
  if (!file.rename(src, dst)) stop("Could not move ", r, call. = FALSE)
  say("   moved to archive/  ", r)
}
for (f in FAM) {
  for (p in c(file.path(paper, paste0(f$old_item, ".csv")), file.path(pub, f$old_tsv))) {
    if (file.exists(p)) { unlink(p); say("   deleted  ", basename(p)) } else say("   --  ", basename(p), " already removed")
  }
}
if (file.exists(old_snapshot)) {
  if (sha256(old_snapshot) != whole_row$sha256) stop(basename(old_snapshot), " is not the published file; check it by hand.", call. = FALSE)
  unlink(old_snapshot); say("   deleted  ", basename(old_snapshot), " (a copy of the published file; the four parts replace it)")
} else say("   --  ", basename(old_snapshot), " already removed")
readme_arch <- file.path(arch, "README.md")
if (!file.exists(readme_arch)) writeLines(c(
  "# Myhrvold_etal_2015/archive",
  "",
  "Retired on the owner's request of 3 Dec 2026 under AGENTS.md, \"File size and GitHub\".",
  "These are the scripts, READMEs and definitions of three single items whose files were over 25 MiB:",
  "Myhrvold_etal_2015_AmnioteDatabaseAug2015, Myhrvold_etal_2015_AmnioteDatabaseReferencesAug2015.csv",
  "and Myhrvold_etal_2015_AmnioteSparseTableAug2015.csv. They are replaced by ten items, one per class",
  "(birds in the sparse table also split into Passeriformes and other orders), whose rows are exactly",
  "theirs. Their CSVs and TSVs were deleted (Git history keeps them). The sweep skips archive/.",
  "Moved here by _tools/__apply_size_rule_Myhrvold_20261203.R."), readme_arch)

## ---- 6. the whole published file goes to the OneDrive large-file folder ------------------------------
say("\n6. Whole published sparse table -> OneDrive large-file folder")
large <- Sys.getenv("EVOM1_LARGE", "")
large <- if (nzchar(large)) path.expand(large) else file.path(dirname(dirname(root)), "Evo-M1-Trait-Data-large")
dest  <- file.path(large, basename(root), "Myhrvold_etal_2015", whole_rel)
if (!file.exists(whole_file) && file.exists(whole_note)) {
  say("   --  already moved (", basename(whole_note), " is here)")
} else {
  if (!dir.exists(large)) stop("No large-file folder at ", large, ". Let OneDrive sync Evo-M1-Trait-Data-large, or set ",
                               "EVOM1_LARGE in ~/.Renviron, and run again (steps 1-5 are done).", call. = FALSE)
  dir.create(dirname(dest), recursive = TRUE, showWarnings = FALSE)
  if (!file.exists(dest) || sha256(dest) != whole_row$sha256)
    if (!file.copy(whole_file, dest, overwrite = TRUE)) stop("Could not copy to ", dest, call. = FALSE)
  if (sha256(dest) != whole_row$sha256) stop("The copy in the large-file folder differs; the repo copy was kept.", call. = FALSE)
  writeLines(c(
    "Amniote_Sparse_Table_Aug_2015.csv is kept outside Git because it is over 25 MiB (AGENTS.md, \"File size and GitHub\").",
    paste0("location: Evo-M1-Trait-Data-large/", basename(root), "/Myhrvold_etal_2015/Data_Files/Amniote_Sparse_Table_Aug_2015.csv",
           " (owner's OneDrive; EVOM1_LARGE overrides)"),
    paste0("bytes: ", whole_row$bytes),
    paste0("sha256: ", whole_row$sha256),
    "md5: 03253b795e400f629b823e730cd7f75a",
    paste0("written: ", format(Sys.Date())),
    paste("rebuild: from the four parts listed in Myhrvold_etal_2015_AmnioteSparseTableAug2015_slices.csv",
          "(the header line, then every part's records in source_data_rows order), or download it again from",
          "Ecological Archives E096-269 (https://doi.org/10.1890/15-0846R.1)")), whole_note)
  unlink(whole_file)
  say("   moved  ", whole_rel, " -> ", dest)
  say("   wrote  ", basename(whole_note))
}

}
if (APPLY) apply_steps()

if (APPLY) {
say("\nDone. Next, from the repo root:")
say("   Rscript _tools/file_list.R")
say("   Rscript __merging_life_history/life_history_compiled.R")
say("   Rscript __merging_supplementary/supplementary_compiled.R")
say("   python3 _keys/build_species_taxonomy.py")
say("   python3 _checks/check_file_sizes.py")
say("then commit: the eight large files leave Git (they stay in its history).")
}
