# Heiss_etal_1984_TABLE1_internal_check.R ------------------------------------
#
# Cross-item internal check for Heiss et al. (1984), J Cereb Blood Flow
# Metab 4: 212-223. Reads the frozen TABLE 1 and TABLE 3 snapshots (never
# writes them) and tests three sets of statements the paper makes about its
# own tables:
#   1. The Abstract's ranges for k1, k2, k3 and for kinetic CMRglu against
#      the tables' Mean of both sides / Both sides (mean) values.
#   2. The correlation coefficients printed in the Abstract and Results
#      (r between the three rate constants and kinetic CMRglu, "across the
#      entire brain") recomputed from the 22 regions' both-sides means.
#   3. TABLE 2's four maximum-likelihood cluster mean vectors against the
#      means of TABLE 1's both-sides values over each cluster's member
#      regions (membership as printed in TABLE 2, p. 219).
# Printed comparison values are typed here, in the check script, with their
# page locations; every observed value is computed from the snapshots.
# Mismatches are warned and kept; nothing is changed.
#
# Writes Heiss_etal_1984_TABLE1_internal_check.csv beside this script.

.sp <- local({
  me <- "Heiss_etal_1984_TABLE1_internal_check.R"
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

t1 <- read_snapshot(file.path(paper_dir, "Heiss_etal_1984_TABLE1_snapshot.csv"))
t3 <- read_snapshot(file.path(paper_dir, "Heiss_etal_1984_TABLE3_snapshot.csv"))

regions_of <- function(snap) {
  rows <- 5:47
  first <- rows[nzchar(snap[rows, 1])]
  trimws(sub("\\s*\\(\\d+\\)\\s*$", "", gsub("\n", " ", snap[first, 1], fixed = TRUE)))
}
reg1 <- regions_of(t1); reg3 <- regions_of(t3)
stopifnot(identical(reg1, reg3), length(reg1) == 22L)
first1 <- (5:47)[nzchar(t1[5:47, 1])]; first3 <- (5:47)[nzchar(t3[5:47, 1])]
both <- data.frame(
  region = reg1,
  k1 = num_of(t1[first1, 4]), k2 = num_of(t1[first1, 9]), k3 = num_of(t1[first1, 14]),
  cmr_kinetic = num_of(t3[first3, 6]),
  stringsAsFactors = FALSE)
stopifnot(!anyNA(both[, -1]))

chk <- function(id, basis, observed, printed, tol, note = NA_character_) {
  ok <- !is.na(observed) & !is.na(printed)
  data.frame(check_id = id, basis = basis, observed = observed, printed = printed,
             difference = observed - printed, tolerance = tol,
             status = ifelse(!ok, "not_evaluable", ifelse(abs(observed - printed) <= tol + 1e-9, "pass", "mismatch")),
             note = note, stringsAsFactors = FALSE)
}

## 1. Abstract ranges (Abstract, p. 212) --------------------------------------
extrema <- rbind(
  chk("abstract_k1_min", "Abstract: k1 lowest in the oval center (0.0485); observed = smallest TABLE 1 k1 Mean of both sides",
      min(both$k1), 0.0485, 5e-5),
  chk("abstract_k1_max", "Abstract: k1 highest in the primary visual cortex (0.0990); observed = largest TABLE 1 k1 Mean of both sides",
      max(both$k1), 0.0990, 5e-5),
  chk("abstract_k2_min", "Abstract: k2 lowest in the temporal white matter (0.1198); observed = smallest TABLE 1 k2 Mean of both sides",
      min(both$k2), 0.1198, 5e-5),
  chk("abstract_k2_max", "Abstract: k2 highest in the cerebellar dentate nucleus (0.1472); observed = largest TABLE 1 k2 Mean of both sides",
      max(both$k2), 0.1472, 5e-5),
  chk("abstract_k3_min", "Abstract: k3 lowest in temporal white matter (0.0386); observed = smallest TABLE 1 k3 Mean of both sides",
      min(both$k3), 0.0386, 5e-5),
  chk("abstract_k3_max", "Abstract: k3 highest in the caudate nucleus (0.0823); observed = largest TABLE 1 k3 Mean of both sides",
      max(both$k3), 0.0823, 5e-5,
      note = "TABLE 1 prints the caudate both-sides mean as 0.0822; the Abstract's 0.0823 differs by one unit of the last decimal (the Abstract's figure was presumably computed from unrounded pooled data). Kept as printed in both places."),
  chk("abstract_cmr_min", "Abstract: CMRglu kinetic lowest in the occipital white matter (17.0); observed = smallest TABLE 3 kinetic Both sides (mean)",
      min(both$cmr_kinetic), 17.0, 0.05),
  chk("abstract_cmr_max", "Abstract: CMRglu kinetic highest in the frontolateral cortex (41.1); observed = largest TABLE 3 kinetic Both sides (mean)",
      max(both$cmr_kinetic), 41.1, 0.05)
)

## 2. Correlations (Abstract p. 212; Results pp. 219-220) ----------------------
cors <- rbind(
  chk("cor_k1_k2", "Abstract/Results: r(k1, k2) = 0.79 across the entire brain; recomputed over the 22 regions' both-sides means",
      cor(both$k1, both$k2), 0.79, 0.01),
  chk("cor_k1_k3", "Abstract/Results: r(k1, k3) = 0.59; recomputed over the 22 regions' both-sides means",
      cor(both$k1, both$k3), 0.59, 0.01),
  chk("cor_k2_k3", "Results p. 220: r(k2, k3) = 0.33 (not significant); recomputed over the 22 regions' both-sides means",
      cor(both$k2, both$k3), 0.33, 0.01),
  chk("cor_k1_cmr", "Abstract/Results: r(k1, CMRglu kinetic) = 0.88; recomputed over the 22 regions",
      cor(both$k1, both$cmr_kinetic), 0.88, 0.01),
  chk("cor_k3_cmr", "Abstract/Results: r(k3, CMRglu kinetic) = 0.90; recomputed over the 22 regions",
      cor(both$k3, both$cmr_kinetic), 0.90, 0.01),
  chk("cor_k2_cmr", "Abstract/Results: r(k2, CMRglu kinetic) = 0.56; recomputed over the 22 regions",
      cor(both$k2, both$cmr_kinetic), 0.56, 0.01)
)

## 3. TABLE 2 cluster mean vectors (p. 219) ------------------------------------
clusters <- list(
  cluster1 = list(members = c("Pons", "Midbrain", "Cerebral peduncle", "Frontal white matter",
                              "Temporal white matter", "Occipital white matter", "Oval center"),
                  printed = c(k1 = 0.0599, k2 = 0.1287, k3 = 0.0467)),
  cluster2 = list(members = c("Cerebellar cortex", "Dentate nucleus", "Vermis",
                              "Hippocampal structures"),
                  printed = c(k1 = 0.0895, k2 = 0.1443, k3 = 0.0490)),
  cluster3 = list(members = c("Thalamus", "Cingulate gyrus", "Frontomesial cortex",
                              "Insular cortex", "Temporal cortex", "Parietal cortex",
                              "Occipital cortex"),
                  printed = c(k1 = 0.0886, k2 = 0.1371, k3 = 0.0685)),
  cluster4 = list(members = c("Lentiform nucleus", "Caudate nucleus", "Frontolateral cortex",
                              "Primary visual cortex"),
                  printed = c(k1 = 0.0922, k2 = 0.1384, k3 = 0.0746))
)
stopifnot(sort(unlist(lapply(clusters, `[[`, "members"))) == sort(both$region))
centroids <- do.call(rbind, lapply(names(clusters), function(cl) {
  sub <- both[both$region %in% clusters[[cl]]$members, ]
  do.call(rbind, lapply(c("k1", "k2", "k3"), function(k) {
    chk(paste0("table2_", cl, "_", k),
        sprintf("TABLE 2 %s mean vector, %s; observed = mean of TABLE 1 %s Mean of both sides over the cluster's %d regions",
                cl, k, k, nrow(sub)),
        mean(sub[[k]]), clusters[[cl]]$printed[[k]], 1e-4)
  }))
}))

table_checks <- rbind(extrema, cors, centroids)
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
