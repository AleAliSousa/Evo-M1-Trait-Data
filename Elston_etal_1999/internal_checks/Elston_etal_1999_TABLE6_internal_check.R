## Elston_etal_1999_TABLE6_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the "Average dendritic field area (x 10^3 um^2)" that TABLE 6 prints for V1, V2, MT, DM and DA (the item's
## frozen snapshot, Elston_etal_1999_TABLE6_snapshot.csv) with the basal dendritic field areas that TABLE 1 prints by
## case (mean, x 10^4 um^2; its frozen snapshot Elston_etal_1999_TABLE1_snapshot.csv), averaged across the cases that
## sampled each area (unweighted mean of the case means). Every value comes from a snapshot; none is typed in the code.
## Tolerance: half a unit of TABLE 6's last printed digit plus half a unit of TABLE 1's (carried by the average);
## compared in whole um^2 and reported in x 10^3 um^2.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Elston_etal_1999_TABLE6_internal_check.csv (one row per check).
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
read_snapshot <- function(file) utils::read.csv(file.path(folder, file), header = FALSE,
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")

## ---- 1. TABLE 6 (the item's frozen snapshot; rows 3-7, one per visual area; copied from its reader) ----
snapshot <- read_snapshot(paste0(item_name, "_snapshot.csv"))
data <- snapshot[3:7, , drop = FALSE]
if (!identical(data[[1]], c("V1", "V2", "MT", "DM", "DA"))) stop("Snapshot rows differ.", call. = FALSE)
if (snapshot[2, 3] != "Average dendritic field area (\u00d710\u00b3 \u00b5m\u00b2)")
  stop("TABLE 6 heading differs (x 10^3 um^2 expected).", call. = FALSE)

## ---- 2. TABLE 1: "Case <label>" heading rows, then one row per visual area (copied from its reader) ----
t1_snapshot <- read_snapshot(paste0(paper, "_TABLE1_snapshot.csv"))
body <- t1_snapshot[3:(nrow(t1_snapshot) - 1L), , drop = FALSE]
if (!identical(unname(unlist(t1_snapshot[2, 1:2])), c("Visual area", "n"))) stop("TABLE 1 snapshot header differs.", call. = FALSE)
if (t1_snapshot[2, 3] != "Mean (\u00d710\u2074)") stop("TABLE 1 mean heading differs (x 10^4 expected).", call. = FALSE)
is_case <- startsWith(body[[1]], "Case ")
case_label <- sub("^Case ", "", body[[1]][is_case])[cumsum(is_case)]
t1 <- body[!is_case, , drop = FALSE]; case_label <- case_label[!is_case]
if (nrow(t1) != 17L) stop("TABLE 1: expected 17 area rows.", call. = FALSE)
names(t1) <- c("visual_area", "n", "mean", "sd", "sem", "minimum", "maximum")
t1$case_label <- case_label

## ---- 3. Checks ----
## Printed numbers become whole um^2 before they are compared, so floating point cannot blur a result
## (build HOWTO sec. 7a); reported in x 10^3 um^2, TABLE 6's scale.
dec  <- function(x) ifelse(grepl(".", x, fixed = TRUE), nchar(sub("^[^.]*\\.", "", x)), 0)
um2  <- function(x, p10) round(as.numeric(x) * 10^dec(x)) * 10^(p10 - dec(x))   # value printed 'x 10^p10', in um^2
half <- function(x, p10) 0.5 * 10^(p10 - dec(x))                                 # half a unit of its last digit, um^2
tc <- list()
add_check <- function(check_id, basis, observed, printed, difference, tolerance, note = "") {
  status <- if (is.na(difference)) "not_evaluable" else if (abs(difference) <= tolerance + 1e-12) "pass" else "mismatch"
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = difference, tolerance = tolerance, status = status, note = note, stringsAsFactors = FALSE)
}
for (k in seq_len(nrow(data))) {
  area <- data[[1]][k]; p_txt <- data[[3]][k]
  r1 <- t1[t1$visual_area == area, , drop = FALSE]
  o <- if (nrow(r1)) sum(um2(r1$mean, 4)) / nrow(r1) else NA_real_
  p <- um2(p_txt, 3)
  tol <- half(p_txt, 3) + if (nrow(r1)) sum(half(r1$mean, 4)) / nrow(r1) else 0
  add_check(paste0("avg_dendritic_field_", area, "_vs_TABLE1"),
            paste0("TABLE 6 average dendritic field area, ", area, " (", p_txt, " x 10^3 um^2) vs the unweighted mean of the TABLE 1 case means for ",
                   area, " (", paste0("case ", r1$case_label, ": ", r1$mean, collapse = "; "), "; x 10^4 um^2)"),
            o / 1000, p / 1000, (o - p) / 1000, tol / 1000,
            "x 10^3 um^2; half a unit of TABLE 6's last printed digit plus half a unit of TABLE 1's (carried by the average)")
}

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
