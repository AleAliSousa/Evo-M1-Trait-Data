## Elston_etal_1999_TABLE1_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the number of neurones (n) that TABLE 1 prints for each case x visual area row (the item's frozen snapshot,
## Elston_etal_1999_TABLE1_snapshot.csv; basal dendritic field areas) with the n that TABLE 5 prints for the same case
## and area (its frozen snapshot, Elston_etal_1999_TABLE5_snapshot.csv; somal areas of the same layer III pyramidal
## neurones). Counts, so they must agree exactly. Every value comes from a snapshot; none is typed in the code.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Elston_etal_1999_TABLE1_internal_check.csv (one row per check).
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
paper     <- sub("_[^_]+$", "", item_name)                               # prefix shared by the paper's items

## ---- 1. TABLE 1 (own snapshot) and TABLE 5 (sibling): "Case <label>" heading rows, then one row per visual area
## with n, mean, SD, SEM, minimum and maximum as printed; the last row is the footnote (copied from their readers) ----
case_table <- function(file) {
  snapshot <- utils::read.csv(file.path(folder, file), header = FALSE,
    colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
  body <- snapshot[3:(nrow(snapshot) - 1L), , drop = FALSE]
  if (!identical(unname(unlist(snapshot[2, 1:2])), c("Visual area", "n"))) stop(file, ": snapshot header differs.", call. = FALSE)
  is_case <- startsWith(body[[1]], "Case ")
  case_label <- sub("^Case ", "", body[[1]][is_case])[cumsum(is_case)]
  data <- body[!is_case, , drop = FALSE]; case_label <- case_label[!is_case]
  if (nrow(data) != 17L) stop(file, ": expected 17 area rows.", call. = FALSE)
  names(data) <- c("visual_area", "n", "mean", "sd", "sem", "minimum", "maximum")
  data$case_label <- case_label
  data
}
t1 <- case_table(paste0(item_name, "_snapshot.csv"))
t5 <- case_table(paste0(paper, "_TABLE5_snapshot.csv"))

## ---- 2. Checks: n per case x area row (counts, no rounding allowed) ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, difference, tolerance, note = "") {
  status <- if (is.na(difference)) "not_evaluable" else if (abs(difference) <= tolerance + 1e-12) "pass" else "mismatch"
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = difference, tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}
for (k in seq_len(nrow(t1))) {
  r5 <- t5[t5$case_label == t1$case_label[k] & t5$visual_area == t1$visual_area[k], , drop = FALSE]
  o <- if (nrow(r5) == 1L) as.numeric(r5$n) else NA_real_
  p <- as.numeric(t1$n[k])
  add_check(paste0("n_", t1$case_label[k], "_", t1$visual_area[k]),
            paste0("TABLE 1 n vs TABLE 5 n, case ", t1$case_label[k], ", ", t1$visual_area[k]),
            o, p, o - p, 0, "counts; no rounding allowed; the same neurones in both tables")
}

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
