## Heffner_Heffner_1985_b_audiogram_internal_check.R — digitised values vs
## text-stated facts from Heffner & Heffner 1985.
##
## Checks the built analysis CSV against the quantitative statements in the
## paper's abstract, text (pp. 86-87) and Fig. 1 caption. Hearing-range
## limits at fixed levels are recomputed from the digitised mean curve by
## linear interpolation on the log2-frequency axis. Writes
## Heffner_Heffner_1985_b_audiogram_internal_check.csv next to this script.
## Run from the item folder:
##   source("internal_checks/Heffner_Heffner_1985_b_audiogram_internal_check.R")
##   Heffner_Heffner_1985_b_audiogram_internal_check(dir = ".")

Heffner_Heffner_1985_b_audiogram_internal_check <- function(dir = ".") {
  csv_file <- file.path(dir, "Heffner_Heffner_1985_b_audiogram.csv")
  out_file <- file.path(dir, "internal_checks",
                        "Heffner_Heffner_1985_b_audiogram_internal_check.csv")
  d <- read.csv(csv_file, stringsAsFactors = FALSE)

  M <- d[d$series_as_printed == "mean", ]
  A <- d[d$series_as_printed == "A", ]
  B <- d[d$series_as_printed == "B", ]
  N <- d[d$series_as_printed == "N", ]
  M <- M[order(M$frequency_kHz), ]

  ## frequency (kHz) at which the mean curve crosses `level` dB, on the
  ## rising (side = "low") or falling-sensitivity (side = "high") limb
  cross_at <- function(level, side) {
    x <- log2(M$frequency_kHz); y <- M$value_dB_SPL
    for (i in seq_len(length(y) - 1L)) {
      if (side == "low"  && y[i] >= level && y[i + 1] <= level) {
        return(2^(x[i] + (y[i] - level) / (y[i] - y[i + 1]) * (x[i + 1] - x[i])))
      }
      if (side == "high" && y[i] <= level && y[i + 1] >= level) {
        return(2^(x[i] + (level - y[i]) / (y[i + 1] - y[i]) * (x[i + 1] - x[i])))
      }
    }
    NA_real_
  }
  ## mean-curve threshold interpolated at frequency f (kHz)
  interp_at <- function(f) {
    x <- log2(M$frequency_kHz); y <- M$value_dB_SPL
    approx(x, y, xout = log2(f))$y
  }

  checks <- list()
  add <- function(check, text_stated, digitised, tolerance, pass) {
    checks[[length(checks) + 1L]] <<- data.frame(
      check = check, text_stated = text_stated, digitised = digitised,
      tolerance = tolerance, result = if (pass) "pass" else "FAIL",
      stringsAsFactors = FALSE)
  }

  ## 1. Hearing range at 70 dB SPL: 48 Hz - 85 kHz (abstract; p. 86).
  lo70 <- cross_at(70, "low") * 1000; hi70 <- cross_at(70, "high")
  add("hearing range at 70 dB SPL",
      "48 Hz to 85 kHz (abstract; p. 86)",
      sprintf("digitised mean curve crosses 70 dB at %.1f Hz and %.1f kHz",
              lo70, hi70),
      "+/-10% on each limit",
      abs(lo70 - 48) / 48 <= 0.10 && abs(hi70 - 85) / 85 <= 0.10)

  ## 2. Average threshold at 45 Hz is 75 dB SPL (p. 86).
  m45 <- M$value_dB_SPL[M$frequency_kHz == 0.045]
  add("average threshold at 45 Hz", "75 dB SPL (p. 86)",
      sprintf("digitised mean %.1f dB", m45), "+/-1.5 dB",
      abs(m45 - 75) <= 1.5)

  ## 3. Cat A's 45 Hz threshold is 76 dB (Fig. 1 caption, p. 86).
  a45 <- A$value_dB_SPL[A$frequency_kHz == 0.045]
  add("cat A threshold at 45 Hz", "76 dB in both sessions (Fig. 1 caption, p. 86)",
      sprintf("digitised glyph %.1f dB", a45), "+/-1 dB",
      abs(a45 - 76) <= 1.0)

  ## 4. Average threshold at 91 kHz is 80 dB SPL (p. 86).
  m91 <- M$value_dB_SPL[M$frequency_kHz == 91]
  add("average threshold at 91 kHz", "80 dB SPL (p. 86)",
      sprintf("digitised mean dot %.1f dB", m91), "+/-1.5 dB",
      abs(m91 - 80) <= 1.5)

  ## 5. Hearing range at 60 dB SPL: 55 Hz - 78 kHz (p. 87).
  lo60 <- cross_at(60, "low") * 1000; hi60 <- cross_at(60, "high")
  add("hearing range at 60 dB SPL",
      "55 Hz to 78 kHz, 10.5 octaves (p. 87)",
      sprintf("digitised mean curve crosses 60 dB at %.1f Hz and %.1f kHz (%.2f octaves)",
              lo60, hi60, log2(hi60 * 1000 / lo60)),
      "+/-3 Hz / +/-3 kHz",
      abs(lo60 - 55) <= 3 && abs(hi60 - 78) <= 3)

  ## 6. The two studies' averages agree within 5 dB at 62.5 Hz (p. 87).
  n0625 <- N$value_dB_SPL[N$frequency_kHz == 0.0625]
  m0063 <- M$value_dB_SPL[M$frequency_kHz == 0.063]
  add("agreement at 62.5 Hz",
      "average thresholds of the two studies are within 5 dB (p. 87)",
      sprintf("present mean %.1f dB vs Neff & Hind %.1f dB; difference %.1f dB",
              m0063, n0625, abs(m0063 - n0625)),
      "difference <= 5 dB", abs(m0063 - n0625) <= 5)

  ## 7. The two audiograms differ by 14 dB at 4 kHz and 13 dB at 8 kHz (p. 87).
  d4 <- M$value_dB_SPL[M$frequency_kHz == 4] - N$value_dB_SPL[N$frequency_kHz == 4]
  d8 <- M$value_dB_SPL[M$frequency_kHz == 8] - N$value_dB_SPL[N$frequency_kHz == 8]
  add("difference at 4 kHz", "14 dB (p. 87)",
      sprintf("digitised difference %.1f dB", d4), "+/-1.5 dB",
      abs(d4 - 14) <= 1.5)
  add("difference at 8 kHz", "13 dB (p. 87)",
      sprintf("digitised difference %.1f dB", d8), "+/-1.5 dB",
      abs(d8 - 13) <= 1.5)

  ## 8. Neff & Hind's average threshold at 60 kHz was 33 dB (p. 87).
  n60 <- N$value_dB_SPL[N$frequency_kHz == 60]
  add("Neff & Hind threshold at 60 kHz", "33 dB (p. 87)",
      sprintf("digitised glyph %.1f dB", n60), "+/-1.5 dB",
      abs(n60 - 33) <= 1.5)

  ## 9. Present study's interpolated threshold at 60 kHz was 29 dB (p. 87).
  p60 <- interp_at(60)
  add("present threshold at 60 kHz (interpolated)", "29 dB (p. 87)",
      sprintf("digitised mean curve interpolates to %.1f dB", p60), "+/-2 dB",
      abs(p60 - 29) <= 2)

  ## 10. Broad range of good hearing from 500 Hz to 32 kHz (p. 86).
  band <- M[M$frequency_kHz >= 0.5 & M$frequency_kHz <= 32, ]
  add("good hearing 500 Hz - 32 kHz",
      "a very broad range of good hearing from 500 Hz to 32 kHz (p. 86)",
      sprintf("digitised mean thresholds in the band run %.1f to %.1f dB",
              min(band$value_dB_SPL), max(band$value_dB_SPL)),
      "all band thresholds <= 12 dB", max(band$value_dB_SPL) <= 12)

  ## 11. Cat B at 64 kHz: Fig. 1 example sessions gave 36 and 39 dB.
  b64 <- B$value_dB_SPL[B$frequency_kHz == 64]
  add("cat B threshold at 64 kHz",
      "36 dB (filled) and 39 dB (open) in the two example sessions (Fig. 1 caption, p. 86)",
      sprintf("digitised Fig. 2 glyph %.1f dB (final thresholds, sessions combined)", b64),
      "within 4 dB of the lower session value",
      abs(b64 - 36) <= 4)

  res <- do.call(rbind, checks)
  dir.create(dirname(out_file), showWarnings = FALSE, recursive = TRUE)
  write.csv(res, out_file, row.names = FALSE, na = "")
  message("internal checks: ", sum(res$result == "pass"), " pass, ",
          sum(res$result != "pass"), " fail (of ", nrow(res), ")")
  print(res)
  invisible(res)
}
