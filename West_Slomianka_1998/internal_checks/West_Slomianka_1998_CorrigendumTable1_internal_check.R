## West_Slomianka_1998_CorrigendumTable1_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Corrigendum Table 1 (Hippocampus 8(4):426; the item's frozen snapshot
## West_Slomianka_1998_CorrigendumTable1_snapshot.csv) with the article's own Table 3 (printed p. 80), which the
## corrigendum supersedes and which is kept untouched as a reference snapshot in the paper folder:
## reference_tables/West_Slomianka_1998_Table3_superseded_snapshot.csv (same layout as the corrigendum table).
## Checks: each article value / corrected value fits the stated correction factor within the rounding of both
## printed values; one factor fits all 25 donor cells; the CVs and mean CEs are unchanged; and, as a transcription
## check of the reference snapshot, its layers add up to its printed donor totals.
## The stated factor is typed below with its locus (constant, not data): corrigendum text (Hippocampus 8(4):426):
## the disector height was 16.6 um, not 10 um, so the article's estimates are "1.66 times" too large; CVs and
## CEs are unchanged.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/West_Slomianka_1998_CorrigendumTable1_internal_check.csv (one row per check).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical).

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))

## ---- 1. Corrigendum Table 1 (own snapshot) and the article's Table 3 (reference snapshot), parsed as in
## West_Slomianka_1998_CorrigendumTable1.R ----
superseded_csv <- file.path(folder, "reference_tables", "West_Slomianka_1998_Table3_superseded_snapshot.csv")
if (!file.exists(superseded_csv)) stop("Reference snapshot of the article's Table 3 missing: ",
  "re-transcribe it from the PDF in this folder (printed p. 80).", call. = FALSE)
read_grid <- function(path) {
  g <- read.csv(path, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                colClasses = "character", encoding = "UTF-8")
  stopifnot(ncol(g) == 6L, nrow(g) == 10L, g[1, 1] == "Subject", all(unlist(g[1, -1]) == ""),
            identical(unname(unlist(g[2, ])), c("Layer", "II", "III", "V", "VI", "Total")),
            identical(g[-(1:2), 1], c(as.character(1:5), "Group mean", "CV (group)", "Mean CE")),
            g[10, 6] == "")
  body <- g[-(1:2), ]
  names(body) <- c("row_label", "II", "III", "V", "VI", "Total")
  rownames(body) <- NULL
  body
}
corr <- read_grid(file.path(folder, paste0(item_name, "_snapshot.csv")))
orig <- read_grid(superseded_csv)
layers <- c("II", "III", "V", "VI", "Total")
num  <- function(g, r, l) as.numeric(g[g$row_label == r, l])
subj <- as.character(1:5)

## ---- 2. Value printed elsewhere (typed here; constant, not data) ----
## Corrigendum text (Hippocampus 8(4):426): the article's estimates are "1.66 times" too large (16.6 / 10 um).
correction_factor <- 1.66

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "")
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = round(observed, 6),
    printed = printed, difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)

## the correction: article value / corrigendum value = 1.66 (both printed values rounded).
## For each cell, the ratios consistent with the rounding of both printed values form an
## interval; the check reports the ratio in that interval closest to the stated 1.66, and passes
## when it prints as 1.66 (1.655-1.665).
half_unit <- function(txt) 0.5 * 10^(-nchar(sub("^[^.]*[.]?", "", txt)))
ratio_range <- function(o_txt, c_txt) {
  o <- as.numeric(o_txt); k <- as.numeric(c_txt)
  c((o - half_unit(o_txt)) / (k + half_unit(c_txt)), (o + half_unit(o_txt)) / (k - half_unit(c_txt)))
}
lo <- -Inf; hi <- Inf
for (r in c(subj, "Group mean")) for (l in layers) {
  rr <- ratio_range(orig[orig$row_label == r, l], corr[corr$row_label == r, l])
  if (r %in% subj) { lo <- max(lo, rr[1]); hi <- min(hi, rr[2]) }
  add_check(paste("correction", r, l),
            "article Table 3 / corrigendum value: ratio within rounding closest to the stated 1.66",
            min(max(correction_factor, rr[1]), rr[2]), correction_factor, 0.005,
            sprintf("ratios %.4f-%.4f fit the rounding of both printed values", rr[1], rr[2]))
}
tc[[length(tc) + 1L]] <- data.frame(check_id = "correction common factor",
  basis = "one factor fits all 25 subject cells within rounding (intersection of the ratio ranges)",
  observed = round(hi - lo, 6), printed = 0, difference = round(hi - lo, 6), tolerance = NA,
  status = ifelse(hi >= lo, "pass", "mismatch"),
  note = sprintf("common factor %.4f-%.4f; the corrigendum states 1.66 (16.6 / 10 um)", lo, hi),
  stringsAsFactors = FALSE)
for (r in c("CV (group)", "Mean CE")) for (l in layers) {
  o <- orig[orig$row_label == r, l]; k <- corr[corr$row_label == r, l]
  if (o == "" && k == "") next
  add_check(paste("unchanged", r, l), "corrigendum: CVs and CEs are not changed", as.numeric(k),
            as.numeric(o), 0)
}
## the superseded reference snapshot: its own in-table relations (transcription check)
for (s in subj)
  add_check(paste("article sum subject", s), "article Table 3: II + III + V + VI vs printed Total",
            sum(sapply(layers[1:4], function(l) num(orig, s, l))), num(orig, s, "Total"), 0.07,
            "Total printed to one decimal: 0.05 + 4 x 0.005")

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
