## Heffner_Masterton_1980_Figure1_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the digitised letters of Fig. 1 (audiograms of two domestic rabbits, letters A and B; printed p. 1586;
## the item's frozen constructed snapshot) with values stated in the text of the paper, typed below with their locus (constants, not data):
##   - p. 1586, Results: "the domestic rabbit's range of hearing at 60 dB SPL extends from 96 Hz to about 49 kHz" ->
##     the 60-dB crossings of the mean audiogram (mean of the letters at each tested frequency, interpolated linearly
##     in log2 frequency; rounded to 0.01 Hz or kHz);
##   - p. 1586: "the largest difference occurring at 63 Hz, the lowest frequency tested" -> the tested frequency with
##     the largest A-B difference.
## The digitised values are readings of a printed figure (about +/-1 dB), so every check has a tolerance (unchanged
## from the former check block of the item reader); observed = digitised, printed = stated in the text.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Heffner_Masterton_1980_Figure1_internal_check.csv (one row per check).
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

## ---- 1. Fig. 1 (the item's own snapshot): one row per printed letter ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(nrow(snap) == 24L, all(snap$row_type == "data"), !anyDuplicated(snap$point_id))
pts <- data.frame(series_as_printed = snap$series_as_printed, frequency_kHz = as.numeric(snap$frequency_khz_nominal),
                  threshold_dB_SPL = as.numeric(snap$threshold_db_spl), stringsAsFactors = FALSE)
stopifnot(!anyNA(pts$frequency_kHz), !anyNA(pts$threshold_dB_SPL))
pts$data_role <- ifelse(pts$series_as_printed == "W", "secondary", "primary")   # Webster & Webster letters (W)
mean_curve <- aggregate(threshold_dB_SPL ~ frequency_kHz, data = pts[pts$data_role == "primary", ], FUN = mean)
limit60 <- function(mc, side) {
  mc <- mc[order(mc$frequency_kHz), ]
  y <- mc$threshold_dB_SPL; x <- log2(mc$frequency_kHz)
  i <- if (side == "low") which(y[-length(y)] >= 60 & y[-1] < 60)[1] else rev(which(y[-length(y)] < 60 & y[-1] >= 60))[1]
  if (is.na(i)) return(NA_real_)
  2^(x[i] + (60 - y[i]) * (x[i + 1] - x[i]) / (y[i + 1] - y[i]))
}
pick <- function(f, a = NULL) {
  r <- pts[abs(pts$frequency_kHz - f) < 1e-9, ]
  if (!is.null(a)) r <- r[r$series_as_printed %in% a, ]
  r$threshold_dB_SPL
}

## ---- 2. Text of the paper (printed p. 1586, Results) ----
stated_low_Hz   <- 96              # "range of hearing at 60 dB SPL extends from 96 Hz ..."
stated_high_kHz <- 49              # "... to about 49 kHz"
stated_diff_Hz  <- 63              # "the largest difference occurring at 63 Hz"

## ---- 3. Checks (same rule as the former reader block: pass if |digitised - stated| <= tolerance) ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  if (length(observed) != 1L) observed <- NA_real_                       # letter missing or not unique
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(is.na(observed), "not_evaluable", ifelse(abs(observed - printed) <= tolerance, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
ab_range <- tapply(pts$threshold_dB_SPL, pts$frequency_kHz, function(v) diff(range(v)))
add_check("60-dB low limit (Hz)", "60-dB low-frequency limit of the mean audiogram (Hz)",
          round(1000 * limit60(mean_curve, "low"), 2), stated_low_Hz, 10, "p. 1586, Results: range at 60 dB SPL extends from 96 Hz")
add_check("60-dB high limit (kHz)", "60-dB high-frequency limit of the mean audiogram (kHz)",
          round(limit60(mean_curve, "high"), 2), stated_high_kHz, 2, "p. 1586: to about 49 kHz")
add_check("Freq of largest A-B difference (Hz)", "Frequency of the largest A-B difference (Hz)",
          1000 * as.numeric(names(ab_range))[which.max(ab_range)], stated_diff_Hz, 0.05,
          "p. 1586: largest difference occurring at 63 Hz")

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
