## Kooijmans_etal_2020_Figure4_internal_check.R -- Figure 4 checked against Figures 3 and 5 (build HOWTO sec. 7b)
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068
##
## Reads only the Figure 3, 4 and 5 snapshots; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Kooijmans_etal_2020_Figure4_internal_check.csv (one row per check, table_checks columns):
##   fig4_sum_vs_fig3_*  the 5 layer bars of a class summed (percent of all cells) vs the Fig 3 species slice;
##   fig5_vs_fig4_*      each Fig 5 species segment (class share within a layer) vs the Fig 4 bar of that class divided by
##                       the sum of the 7 Fig 4 bars of the layer.
## Tolerance = reading half-widths only (summed or propagated; bars not visible add their detection limit). Fig 4 bars are
## means across sections while Figs 3 and 5 describe pooled cells, so a difference can also come from averaging.
## Built 2026-12-05 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the committed CSV was written by a
## Python mirror of this script. Run it from a clean R session to confirm it is reproduced identically.

options(scipen = 0)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))   # Kooijmans_etal_2020_Figure4
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
rdsnap <- function(n) {
  f <- file.path(folder, sprintf("Kooijmans_etal_2020_Figure%d_snapshot.csv", n))
  if (!file.exists(f)) stop("snapshot missing: ", basename(f), call. = FALSE)
  s <- utils::read.csv(f, colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
  s[s$row_type == "data", , drop = FALSE]
}
F3 <- rdsnap(3); F4 <- rdsnap(4); F5 <- rdsnap(5)
num <- function(s) if (nzchar(s)) as.numeric(s) else NA_real_
one <- function(d, ok) { i <- which(ok); if (length(i) != 1L) stop("lookup failed", call. = FALSE); d[i, ] }
F3r <- function(d, c) one(F3, F3$donut_as_printed == d & F3$class_as_printed == c)
s3 <- function(d, c) num(F3r(d, c)$slice_percent_read)
h3 <- function(d, c) { r <- F3r(d, c); if (nzchar(r$slice_percent_read)) num(r$reading_halfwidth_percent) else num(r$detection_limit_percent) }
F4r <- function(sp, L, c) one(F4, F4$species_as_printed == sp & F4$layer_as_printed == L & F4$class_as_printed == c)
f4 <- function(sp, L, c) num(F4r(sp, L, c)$fraction_read)
h4 <- function(sp, L, c) { r <- F4r(sp, L, c); if (nzchar(r$fraction_read)) num(r$reading_halfwidth_fraction) else num(r$detection_limit_fraction) }
F5r <- function(st, L, c) one(F5, F5$stack_as_printed == st & F5$layer_as_printed == L & F5$class_as_printed == c)
f5 <- function(st, L, c) num(F5r(st, L, c)$fraction_read)
h5 <- function(st, L, c) { r <- F5r(st, L, c); if (nzchar(r$fraction_read)) num(r$reading_halfwidth_fraction) else num(r$detection_limit_fraction) }
LAYERS <- c("I", "II/III", "IV", "V", "VI")
ALL7   <- c("PV", "CB", "CR", "PV+CB", "CB+CR", "CR+PV", "CB+CR+PV")

sig6 <- function(x) if (is.na(x)) NA_real_ else as.numeric(sprintf("%.6g", x))
tc <- list()
add <- function(id, basis, observed, printed, tolerance, status, note) {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = id, basis = basis, observed = sig6(observed), printed = sig6(printed),
    difference = sig6(observed - printed), tolerance = sig6(tolerance), status = status, note = note,
    stringsAsFactors = FALSE)
}
numeric_check <- function(id, basis, observed, printed, tolerance, note = "") {
  if (is.na(observed)) return(add(id, basis, NA_real_, printed, NA_real_, "not_evaluable", note))
  add(id, basis, observed, printed, tolerance,
      if (abs(observed - printed) <= tolerance + 1e-9) "pass" else "mismatch", note)
}
ssum <- function(vals, hws, labs) {            # sequential sums; a value not visible adds its detection limit
  s <- 0; t <- 0; miss <- character()
  for (i in seq_along(vals)) {
    if (is.na(vals[i])) { t <- t + hws[i]; miss <- c(miss, labs[i]) } else { s <- s + vals[i]; t <- t + hws[i] }
  }
  list(s = s, t = t, miss = miss)
}
NOTE_AVG <- paste("Fig 4 bars are means across sections; Figs 3 and 5 describe the pooled cells, so a difference beyond the",
  "reading tolerance can come from averaging rather than reading")

## 1. class totals of Fig 4 (sum over layers) vs the Fig 3 species slices
for (sp in c("Mouse", "Macaque")) for (c in ALL7) {
  s <- ssum(sapply(LAYERS, function(L) f4(sp, L, c)), sapply(LAYERS, function(L) h4(sp, L, c)), LAYERS)
  id <- sprintf("fig4_sum_vs_fig3_%s_%s", sp, c)
  basis <- sprintf("Fig 4 %s %s bars summed over the 5 layers (percent of all cells) vs the Fig 3 %s %s slice", sp, c, sp, c)
  if (is.na(s3(sp, c))) {
    add(id, basis, 100 * s$s, NA_real_, NA_real_, "not_evaluable",
        sprintf("Fig 3 slice not visible (detection limit %s%%)", F3r(sp, c)$detection_limit_percent))
    next
  }
  numeric_check(id, basis, 100 * s$s, s3(sp, c), 100 * s$t + h3(sp, c),
    paste0("tolerance: bar reading half-widths and detection limits of bars not visible (",
      if (length(s$miss)) paste(s$miss, collapse = ", ") else "none", ") + slice reading half-width; ", NOTE_AVG))
}
## 2. Fig 5 species composition within each layer vs the Fig 4 bars of that layer
for (sp in c("Mouse", "Macaque")) for (L in LAYERS) {
  tot <- ssum(sapply(ALL7, function(c) f4(sp, L, c)), sapply(ALL7, function(c) h4(sp, L, c)), ALL7)
  for (c in ALL7) {
    id <- sprintf("fig5_vs_fig4_%s_%s_%s", sp, gsub("/", "", L), c)
    basis <- sprintf("Fig 5 %s layer %s %s segment vs Fig 4 %s bar / sum of the 7 Fig 4 bars of layer %s", sp, L, c, c, L)
    a <- f4(sp, L, c); b <- f5(sp, L, c)
    if (is.na(a) || is.na(b)) {
      add(id, basis, b, if (is.na(a)) NA_real_ else a / tot$s, NA_real_, "not_evaluable",
          paste(paste(c("Fig 4 bar", "Fig 5 segment")[c(is.na(a), is.na(b))], collapse = " and "), "not visible"))
      next
    }
    ratio <- a / tot$s
    numeric_check(id, basis, b, ratio, h5(sp, L, c) + h4(sp, L, c) / tot$s + ratio * tot$t / tot$s,
      paste0("tolerance: segment reading half-width + propagated bar reading half-widths; ", NOTE_AVG))
  }
}

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as read", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
