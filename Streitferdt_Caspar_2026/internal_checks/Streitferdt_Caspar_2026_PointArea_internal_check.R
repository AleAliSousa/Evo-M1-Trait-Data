## Streitferdt_Caspar_2026_PointArea_internal_check.R -- point_area.csv against the article, README.txt and the main dataset
##
## Streitferdt, C. S., & Caspar, K. R. (2026). Photoprotective demands predict external eye pigmentation in terrestrial
##   mammals. Ecology and Evolution, 16, e74783. https://doi.org/10.1002/ece3.74783 (data: https://doi.org/10.17605/OSF.IO/VMPYC)
##
## Checks point_area.csv against Methods 2.2 ("we coded images from six species using both methods and calculated a linear
## regression for the data (n = 90; species considered were Cynictis penicillata, Didelphis virginiana, Hemigalus derbyanus,
## Macropus giganteus, Tapirus terrestris, Tragulus kanchil) ... The coefficient of determination (adjusted R2) was found to
## be 0.92"; Fig. A1), README.txt (4 variables, 90 rows) and the sibling file dataset_mammal_peri-iridal_coloration.csv
## (the 'point' values should be the brightness values of the same species there).
##
## Outputs of 2026-12-08 were written by a Python mirror of this script: R NOT RUN (Python parity).

options(scipen = 999)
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
check_dir <- dirname(.sp)                                     # <Paper>/internal_checks
folder    <- dirname(check_dir)                               # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))
rd <- function(f, enc) {
  p <- file.path(folder, f)
  if (!file.exists(p)) stop("missing: ", p, call. = FALSE)
  utils::read.table(p, sep = ";", header = TRUE, quote = "\"", colClasses = "character", check.names = FALSE, fileEncoding = enc,
                    comment.char = "", na.strings = character(0), strip.white = FALSE, blank.lines.skip = TRUE, stringsAsFactors = FALSE)
}
txt <- function(x) { x <- trimws(gsub("[[:space:]]+", " ", gsub("\u00a0", " ", x, fixed = TRUE))); x[!is.na(x) & x == ""] <- NA_character_; x }
ck <- list()
add <- function(check_id, basis, observed, printed, difference, tolerance, ok, note = "")
  ck[[length(ck) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = difference, tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
count_check <- function(id, basis, obs, prn, note = "") add(id, basis, as.character(obs), as.character(prn), obs - prn, 0, obs == prn, note)
## a statistic passes when it rounds to the printed value: tolerance = half a unit of the printed last decimal
stat_check <- function(id, basis, x, printed, note = "") {
  p <- as.numeric(printed); d <- nchar(sub("^[^.]*[.]?", "", printed)); tol <- 0.5 * 10^(-d)
  add(id, basis, sprintf("%.4f", x), printed, round(x - p, 4), tol, abs(x - p) < tol + 1e-9, note)
}

p <- rd("point_area.csv", "UTF-8"); d <- rd("dataset_mammal_peri-iridal_coloration.csv", "CP1252")
psp <- txt(p[["species"]]); pt <- as.numeric(p[["point"]]); ar <- as.numeric(p[["area"]])
count_check("text_n_90", "rows vs 'n = 90' (Methods 2.2; Fig. A1 legend)", nrow(p), 90L)
named <- c("Cynictis penicillata", "Didelphis virginiana", "Hemigalus derbyanus", "Macropus giganteus", "Tapirus terrestris", "Tragulus kanchil")
add("text_six_species", "species vs the six named in Methods 2.2", paste(sort(unique(psp), method = "radix"), collapse = "; "), paste(named, collapse = "; "), NA_real_, NA_real_,
    identical(sort(unique(psp), method = "radix"), sort(named, method = "radix")), "")
fit <- stats::lm(ar ~ pt)
stat_check("figA1_adjusted_r2", "adjusted R2 of the linear regression of area on point vs '0.92' (Methods 2.2; Fig. A1 legend)",
           summary(fit)$adj.r.squared, "0.92", "symmetric: point on area gives the same value")
dsp <- txt(d[["species"]]); db <- as.numeric(d[["peri-iridal_brightness"]])
for (s in sort(unique(psp), method = "radix")) {
  a <- sort(pt[psp == s]); b <- sort(db[dsp == gsub(" ", "_", s)])
  add(paste0("point_equals_dataset_", gsub(" ", "_", s)),
      paste0("the 15 'point' values of ", s, " = its peri-iridal_brightness values in dataset_mammal_peri-iridal_coloration.csv (as sets)"),
      as.character(sum(a %in% b)), as.character(length(a)), NA_real_, 0, length(a) == length(b) && all(a == b),
      "compared as sorted values; the files share no photograph key")
}
count_check("readme_variables_4", "columns vs 'Number of variables: 4' (README.txt)", ncol(p), 4L)
count_check("readme_rows_90", "data rows vs 'Number of individuals/rows: 90' (README.txt)", nrow(p), 90L)

internal_checks <- do.call(rbind, ck)
write.csv(internal_checks, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (any(internal_checks$status == "mismatch"))
  warning(sum(internal_checks$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_checks$status)), table(internal_checks$status), sep = " = ", collapse = ", "))
