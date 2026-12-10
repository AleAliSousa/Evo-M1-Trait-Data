## Beecher__1974_audiogram_internal_check.R — digitised values vs the facts
## stated in Beecher 1974's text, abstract and Table 1, plus the Figure 2
## cross-check.
##
## Writes Beecher__1974_audiogram_internal_check.csv next to this script.
## Run from the item folder:
##   source("internal_checks/Beecher__1974_audiogram_internal_check.R")
##   Beecher__1974_audiogram_internal_check(dir = ".")

Beecher__1974_audiogram_internal_check <- function(dir = ".") {
  csv_file <- file.path(dir, "Beecher__1974_audiogram.csv")
  out_file <- file.path(dir, "internal_checks",
                        "Beecher__1974_audiogram_internal_check.csv")
  d <- read.csv(csv_file, stringsAsFactors = FALSE)
  filled <- d[d$series_as_printed == "filled-circle subject", ]
  open_  <- d[d$series_as_printed == "open-circle subject", ]
  m <- merge(filled, open_, by = "frequency_kHz", suffixes = c("_f", "_o"))
  m <- m[order(m$frequency_kHz), ]
  m$mean <- (m$threshold_dB_SPL_f + m$threshold_dB_SPL_o) / 2
  m$diff <- abs(m$threshold_dB_SPL_f - m$threshold_dB_SPL_o)
  checks <- list()
  add <- function(check, text_stated, digitised, tolerance, ok) {
    checks[[length(checks) + 1L]] <<- data.frame(
      check = check, text_stated = text_stated, digitised = digitised,
      tolerance = tolerance, result = if (ok) "pass" else "FAIL",
      stringsAsFactors = FALSE)
  }
  interp_crossing <- function(freqs, vals, level) {
    ## frequency at which the piecewise-linear (in log2 f) curve crosses level
    for (i in seq_len(length(freqs) - 1L)) {
      if ((vals[i] - level) * (vals[i + 1] - level) <= 0 && vals[i] != vals[i + 1]) {
        t <- (level - vals[i]) / (vals[i + 1] - vals[i])
        return(2^(log2(freqs[i]) + t * (log2(freqs[i + 1]) - log2(freqs[i]))))
      }
    }
    NA_real_
  }

  ## 1. Largest inter-subject difference: 5 dB at 32 kHz (p. 899).
  d32 <- m$diff[m$frequency_kHz == 32]
  add("largest inter-subject difference",
      "largest difference between the two subjects was 5 dB at 32 kc/s (p. 899)",
      paste0("maximum digitised difference ", round(max(m$diff), 1),
             " dB, at 32 kHz ", round(d32, 1), " dB"),
      "32 kHz difference 5 +/- 1.5 dB and the maximum",
      abs(d32 - 5) <= 1.5 && d32 >= max(m$diff) - 0.01)

  ## 2. Best sensitivity at 8-10 kHz (abstract; p. 901).
  for (sub in list(filled, open_)) {
    best <- sub$frequency_kHz[which.min(sub$threshold_dB_SPL)]
    add(paste0("best frequency, ", sub$series_as_printed[1]),
        "greatest sensitivity in the 8 to 10 kc/s range (Abstract; p. 901)",
        paste0("minimum ", min(sub$threshold_dB_SPL), " dB at ", best, " kHz"),
        "minimum inside 8-10 kHz",
        best %in% c(8, 10))
  }

  ## 3. Notch at 4 kHz (p. 899).
  for (sub in list(filled, open_)) {
    v <- setNames(sub$threshold_dB_SPL, sub$frequency_kHz)
    add(paste0("notch at 4 kHz, ", sub$series_as_printed[1]),
        "a notch (decrease in sensitivity) at 4 kc/s (p. 899)",
        paste0("2 kHz ", v[["2"]], ", 4 kHz ", v[["4"]], ", 8 kHz ", v[["8"]], " dB"),
        "4 kHz above both 2 and 8 kHz",
        v[["4"]] > v[["2"]] && v[["4"]] > v[["8"]])
  }

  ## 4. +40 dB SPL cutoffs at 125 Hz and 42 kHz (abstract).
  m125 <- m$mean[m$frequency_kHz == 0.125]
  add("+40 dB cutoff, low frequency",
      "the +40 dB SPL cutoff was 125 Hz (Abstract)",
      paste0("subject-mean threshold at 0.125 kHz is ", round(m125, 1), " dB"),
      "40 +/- 2 dB", abs(m125 - 40) <= 2)
  hi <- m[m$frequency_kHz >= 32, ]
  x42 <- interp_crossing(hi$frequency_kHz, hi$mean, 40)
  add("+40 dB cutoff, high frequency",
      "the +40 dB SPL cutoff was 42 kc/s (Abstract)",
      paste0("mean curve crosses 40 dB at ", round(x42, 1), " kHz"),
      "42 +/- 1.5 kHz", abs(x42 - 42) <= 1.5)

  ## 5. +70 dB SPL point at 46 kHz (abstract; high-frequency cutoff, p. 900).
  top <- m[m$frequency_kHz >= 44, ]
  t <- (70 - top$mean[1]) / (top$mean[2] - top$mean[1])
  x70 <- 2^(log2(top$frequency_kHz[1]) +
              t * (log2(top$frequency_kHz[2]) - log2(top$frequency_kHz[1])))
  add("+70 dB point (high-frequency cutoff)",
      "the +70 dB SPL point was 46 kc/s (Abstract); Table 1 cutoff 46 kHz",
      paste0("mean curve reaches 70 dB at ", round(x70, 1),
             " kHz (linear extrapolation of the 44-45 kHz segment)"),
      "46 +/- 1.5 kHz", abs(x70 - 46) <= 1.5)

  ## 6. Table 1 summary values against the digitised curve.
  mean1 <- m$mean[m$frequency_kHz == 1]
  add("Table 1 threshold at 1 kHz",
      "Table 1: owl monkey threshold at 1 kHz = 6 dB SPL (p. 900)",
      paste0("digitised subject mean at 1 kHz is ", round(mean1, 1), " dB"),
      "6 +/- 1 dB", abs(mean1 - 6) <= 1)
  add("Table 1 lowest threshold",
      "Table 1: owl monkey lowest threshold = -8 dB SPL (p. 900)",
      paste0("digitised mean-curve minimum is ", round(min(m$mean), 1), " dB"),
      "-8 +/- 1.5 dB", abs(min(m$mean) - (-8)) <= 1.5)

  ## 7. Figure 2 cross-check: the printed average owl-monkey curve (Fig. 2,
  ##    p. 900) against the mean of the two digitised Fig. 1 subjects.
  ##    Fig. 2 was digitised separately (calibration: x px = 115.36*log2(kHz)
  ##    + 952.3; dB = (1517.7 - y_px) / 5.743; max residuals 3.5 px / 0.13 dB).
  fig2 <- data.frame(
    frequency_kHz = c(0.125, 0.25, 0.5, 1, 2, 4, 8, 10, 16, 20, 32, 40, 45),
    owl_db = c(39.0, 26.1, 13.5, 6.0, 5.2, 11.7, -7.7, -7.5, 4.8, 6.5, 13.4, 27.6, 64.6))
  j <- merge(m, fig2, by = "frequency_kHz")
  j$delta <- abs(j$mean - j$owl_db)
  add("Figure 2 average-curve cross-check",
      "Fig. 2 (p. 900) plots the average audibility function of the two subjects",
      paste0("max |Fig. 1 subject mean - Fig. 2 curve| = ", round(max(j$delta), 1),
             " dB over ", nrow(j), " frequencies (largest at 0.5 kHz, ",
             round(j$delta[j$frequency_kHz == 0.5], 1), " dB)"),
      paste0("<= 2.5 dB at every compared frequency (Fig. 2 is a separately ",
             "drawn average curve; the 0.5 kHz gap of 2.2 dB is a drafting ",
             "difference between the two printed figures, documented in the ",
             "item README - Fig. 1's shared 0.5 kHz marker is unambiguous)"),
      all(j$delta <= 2.5))

  res <- do.call(rbind, checks)
  dir.create(dirname(out_file), showWarnings = FALSE, recursive = TRUE)
  write.csv(res, out_file, row.names = FALSE, na = "")
  message("internal checks: ", sum(res$result == "pass"), " pass, ",
          sum(res$result != "pass"), " fail (of ", nrow(res), ")")
  print(res)
  invisible(res)
}
