## Campi_Krubitzer_2010_Table2_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Table 2 ("Brain and Body Weight Information", printed p. 4495; the item's frozen snapshot
## Campi_Krubitzer_2010_Table2_snapshot.csv) with values the same paper prints elsewhere, typed below with
## their locus (constants, not data):
##   - Materials and Methods (printed p. 4493): the number of animals in each group (6, 6, 5, 4);
##   - Table 4 (printed p. 4499): the df of the per-animal one-way ANOVAs (Brain-to-Body, Hemispheres-to-brain, EQ);
##   - Results, "Brain-to-body weight comparisons" (printed p. 4496): mean +/- SEM of the per-animal
##     brain-to-body ratios (%) and EQs.
## Checks: each printed average is possible for n animals spanning the printed range; the Table 4 df imply the
## animals of the Methods; the ratio and EQ from the Table 2 averages agree with the Results within 2 SEMs.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Campi_Krubitzer_2010_Table2_internal_check.csv (one row per check).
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

## ---- 1. Table 2 (the item's frozen snapshot), parsed as in Campi_Krubitzer_2010_Table2.R ----
dash <- "\u2013"                          # en dash between the printed range limits
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8", na.strings = character(0))
labels <- c("Laboratory Norway rat (Long Evans; Rattus norvegicus)",
            "Wild-caught Norway rat (Rattus norvegicus)",
            "California ground squirrel (Spermophilus beecheyi)",
            "Easter gray squirrel (Sciurus carolinensis)")
stopifnot(ncol(snap) == 5L, nrow(snap) == 6L,
          identical(unname(unlist(snap[1, ])), c("", "Brain weight (g)", "", "Body weight (g)", "")),
          identical(unname(unlist(snap[2, ])), c("", "Average", "Range", "Average", "Range")),
          identical(snap[3:6, 1], labels))
d <- snap[3:6, ]
rownames(d) <- NULL
group <- c("laboratory Norway rat (Long Evans)", "wild-caught Norway rat",       # group labels of the reader
           "California ground squirrel", "Eastern gray squirrel")
measures <- data.frame(measure = c("brain weight", "body weight"), avg_col = c(2L, 4L), range_col = c(3L, 5L),
                       stringsAsFactors = FALSE)
num <- function(x) {                       # "1.65" -> 1.65; anything unreadable stops
  out <- suppressWarnings(as.numeric(x))
  if (anyNA(out)) stop("Unreadable number(s) in the snapshot: ", paste(x[is.na(out)], collapse = ", "),
                       call. = FALSE)
  out
}
long <- do.call(rbind, lapply(seq_len(nrow(measures)), function(m) data.frame(
  gi = seq_len(nrow(d)), measure = measures$measure[m],
  average_as_printed = d[[measures$avg_col[m]]], range_as_printed = d[[measures$range_col[m]]],
  stringsAsFactors = FALSE)))
long <- long[order(long$gi), ]
rownames(long) <- NULL
rng <- strsplit(long$range_as_printed, dash, fixed = TRUE)
stopifnot(all(lengths(rng) == 2L))
long$range_min_as_printed <- vapply(rng, function(z) z[1], "")
long$range_max_as_printed <- vapply(rng, function(z) z[2], "")
long$average   <- num(long$average_as_printed)
long$range_min <- num(long$range_min_as_printed)
long$range_max <- num(long$range_max_as_printed)

## ---- 2. Values printed elsewhere in the paper (typed here; constants, not data) ----
## Materials and Methods (printed p. 4493): "12 hemispheres from six (three male) Norway rats (laboratory ...),
## 12 hemispheres from six (three male) Norway rats (wild-caught ...), nine hemispheres from five (two male)
## wild-caught California ground squirrels ..., and eight hemispheres from four (one male) wild-caught Eastern gray
## squirrels"; animals per group in the order of the Table 2 rows:
n_animals <- c(6L, 6L, 5L, 4L)
## Table 4 (printed p. 4499), rows Brain-to-Body (3,17), Hemispheres-to-brain (3,17) and EQ (3,18):
t4 <- data.frame(label = c("Brain-to-Body", "Hemispheres-to-brain", "EQ"),
                 df1 = c(3, 3, 3), df2 = c(17, 17, 18), stringsAsFactors = FALSE)
## Results, "Brain-to-body weight comparisons" (printed p. 4496): mean +/- SEM of the per-animal brain-to-body
## ratio (%) and EQ per group (gi = Table 2 row), as printed:
txt <- data.frame(gi = rep(1:4, 2), what = rep(c("brain-to-body ratio (%)", "EQ"), each = 4),
                  mean = c("0.6", "0.9", "0.7", "1", "0.88", "1.21", "1.41", "1.96"),
                  sem = c("0.1", "0.04", "0.07", "0.03", "0.12", "0.04", "0.10", "0.06"),
                  stringsAsFactors = FALSE)

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "")
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = round(observed, 6),
    printed = printed, difference = round(observed - printed, 6), tolerance = round(tolerance, 6),
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
half_unit <- function(s)                   # half a unit of the last printed digit of "1.65", "680"
  0.5 * 10^(-ifelse(grepl(".", s, fixed = TRUE), nchar(sub("^[^.]*[.]", "", s)), 0))

## average, range and n: if the printed extremes are two of the n animals, the average must lie
## between (min + max + (n - 2) min) / n and (min + max + (n - 2) max) / n
for (i in seq_len(nrow(long))) {
  n  <- n_animals[long$gi[i]]
  lo <- long$range_min[i]
  hi <- long$range_max[i]
  L  <- (lo + hi + (n - 2) * lo) / n
  U  <- (lo + hi + (n - 2) * hi) / n
  add_check(paste("feasible", group[long$gi[i]], long$measure[i]),
            "printed average vs the averages possible for n animals spanning the printed range (midpoint +/- half-width)",
            long$average[i], (L + U) / 2,
            (U - L) / 2 + half_unit(long$average_as_printed[i]) + half_unit(long$range_min_as_printed[i]),
            sprintf("n = %d (Methods); possible averages %.3f to %.3f; + half a unit of the average and of the range limits",
                    n, L, U))
}
## Table 4 df of the per-animal ANOVAs vs the 21 animals of the Methods
for (i in seq_len(nrow(t4)))
  add_check(paste("t4 df", t4$label[i]), "animals in the four groups (Methods) vs Table 4 df (df1 + df2 + 1)",
            sum(n_animals), t4$df1[i] + t4$df2[i] + 1, 0,
            if (t4$df2[i] != 17) "the EQ row prints (3,18), i.e. 22 animals; brain-to-body and hemispheres-to-brain print (3,17)" else "")
## Results text: Table 2 holds group averages only, so the ratio of the averages is compared, allowing 2 SEMs
## (a mean of ratios is not a ratio of means). EQ = brain / (0.026 x body^(3/4)), weights in g.
avg <- function(gi, m) long$average[long$gi == gi & long$measure == m]
for (i in seq_len(nrow(txt))) {
  br <- avg(txt$gi[i], "brain weight")
  bo <- avg(txt$gi[i], "body weight")
  obs <- if (txt$what[i] == "EQ") br / (0.026 * bo^0.75) else 100 * br / bo
  add_check(paste("text", txt$what[i], group[txt$gi[i]]),
            paste0("Results p. 4496: mean ", txt$what[i], " ", txt$mean[i], " +/- ", txt$sem[i],
                   " (SEM) vs the same quantity from the Table 2 averages (cross-check)"),
            obs, as.numeric(txt$mean[i]), 2 * as.numeric(txt$sem[i]),
            "2 printed SEMs: the text averages per-animal values")
}

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
