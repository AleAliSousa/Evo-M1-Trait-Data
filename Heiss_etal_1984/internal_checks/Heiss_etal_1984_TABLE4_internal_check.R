# Heiss_etal_1984_TABLE4_internal_check.R ------------------------------------
#
# Cross-item internal check for Heiss et al. (1984), J Cereb Blood Flow
# Metab 4: 212-223. TABLE 4's first column ("Present study") reprints the
# present study's autoradiographic CMRglu as mean / coefficient of
# variation, recalculated from TABLE 3 (Results, p. 218: "Table 4 shows
# standardized estimates of regional CMRglu autoradiographic and the
# respective coefficients of variation recalculated from data published in
# the literature" - and the Present study column is TABLE 3's own
# autoradiographic column). This script reads the frozen TABLE 3 and
# TABLE 4 snapshots (never writes them) and compares, for all 22 regions,
# TABLE 4's Present study mean with TABLE 3's CMRglu autoradiographic
# (mean) and TABLE 4's CV with TABLE 3's autoradiographic Av. CV.
# Mismatches are warned and kept; nothing is changed.
#
# Writes Heiss_etal_1984_TABLE4_internal_check.csv beside this script.

.sp <- local({
  me <- "Heiss_etal_1984_TABLE4_internal_check.R"
  ## 1) Sourced with source references kept (source() / RStudio Source):
  ##    the innermost calling expression that carries a srcfile wins.
  for (k in rev(seq_len(sys.nframe()))) {
    sr <- get0("srcref", envir = sys.frame(k), inherits = FALSE)
    if (!is.null(sr)) {
      sf <- attr(sr, "srcfile")
      if (!is.null(sf) && !is.null(sf$filename) &&
          identical(basename(sf$filename), me))
        return(normalizePath(sf$filename))
    }
  }
  ## 2) Rscript direct run: --file= names this script.
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) {
    f0 <- sub("^--file=", "", a[1])
    if (identical(basename(f0), me)) return(normalizePath(f0))
  }
  ## 3) sys.source() by the dataset builder: its call names the file
  ##    (a literal path or a variable holding one).
  calls <- sys.calls()
  for (k in rev(seq_along(calls))) {
    cl <- calls[[k]]
    if (!is.call(cl) || !identical(deparse(cl[[1L]]), "sys.source")) next
    f <- tryCatch(eval(cl[[2L]], envir = sys.frame(k)), error = function(e) NULL)
    if (is.null(f) || !is.character(f)) f <- cl[[2L]]
    if (is.character(f) && length(f) == 1L && nzchar(f) &&
        identical(basename(f), me))
      return(normalizePath(f))
  }
  ## 4) RStudio: the editor's active document.
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p) && identical(basename(p), me)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp)                 # <Paper>/internal_checks
paper_dir <- dirname(folder)
item_name <- sub("_internal_check\\.R$", "", basename(.sp))
base <- item_name

read_snapshot <- function(file) {
  x <- utils::read.csv(file, header = FALSE, colClasses = "character", na.strings = character(0),
                check.names = FALSE, encoding = "UTF-8")
  x <- as.matrix(x); dimnames(x) <- NULL; x
}
num_of <- function(x) suppressWarnings(as.numeric(x))

t3 <- read_snapshot(file.path(paper_dir, "Heiss_etal_1984_TABLE3_snapshot.csv"))
t4 <- read_snapshot(file.path(paper_dir, "Heiss_etal_1984_TABLE4_snapshot.csv"))

rows3 <- 5:47; first3 <- rows3[nzchar(t3[rows3, 1])]
reg3 <- t3[first3, 1]
auto_mean <- num_of(t3[first3, 10]); auto_cv <- num_of(t3[first3, 11])
rows4 <- 4:25
reg4 <- t4[rows4, 1]
stopifnot(identical(reg3, reg4), length(reg4) == 22L)
present <- t4[rows4, 2]
p_mean <- num_of(sub("/.*$", "", present))
p_cv <- num_of(sub("^.*/", "", present))
stopifnot(!anyNA(p_mean), !anyNA(p_cv), !anyNA(auto_mean), !anyNA(auto_cv))

chk <- function(id, basis, observed, printed, tol, note = NA_character_) {
  ok <- !is.na(observed) & !is.na(printed)
  data.frame(check_id = id, basis = basis, observed = observed, printed = printed,
             difference = observed - printed, tolerance = tol,
             status = ifelse(!ok, "not_evaluable", ifelse(abs(observed - printed) <= tol + 1e-9, "pass", "mismatch")),
             note = note, stringsAsFactors = FALSE)
}

table_checks <- do.call(rbind, lapply(seq_along(reg4), function(i) {
  rbind(
    chk(paste0("present_mean_", gsub("[^A-Za-z0-9]+", "_", reg4[i])),
        sprintf("%s: TABLE 4 Present study mean vs TABLE 3 CMRglu autoradiographic (mean)", reg4[i]),
        p_mean[i], auto_mean[i], 0.05),
    chk(paste0("present_cv_", gsub("[^A-Za-z0-9]+", "_", reg4[i])),
        sprintf("%s: TABLE 4 Present study CV vs TABLE 3 autoradiographic Av. CV", reg4[i]),
        p_cv[i], auto_cv[i], 0.05)
  )
}))

utils::write.csv(table_checks, file.path(folder, paste0(base, "_internal_check.csv")),
          row.names = FALSE, na = "NA", fileEncoding = "UTF-8")
tally <- table(factor(table_checks$status, c("pass", "mismatch", "not_evaluable")))
message(item_name, " internal check: pass=", tally[["pass"]], "  mismatch=", tally[["mismatch"]],
        "  not_evaluable=", tally[["not_evaluable"]], "  of ", nrow(table_checks))
if (tally[["mismatch"]] > 0L) {
  bad <- table_checks[table_checks$status == "mismatch", ]
  for (i in seq_len(nrow(bad)))
    warning(sprintf("%s: %s observed %.6g vs printed %.6g (diff %.3g, tol %.3g)",
                    bad$check_id[i], bad$basis[i], bad$observed[i], bad$printed[i],
                    bad$difference[i], bad$tolerance[i]), call. = FALSE)
}
