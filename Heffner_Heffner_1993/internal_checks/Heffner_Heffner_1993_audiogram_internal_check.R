## Heffner_Heffner_1993_audiogram_internal_check.R — digitised values from
## Heffner_Heffner_1993_audiogram.csv against the facts stated in the
## paper's text (pp. 418, 422 and abstract). Writes the results table to
## Heffner_Heffner_1993_audiogram_internal_check.csv (this folder).
## Run from the internal_checks folder after the reader has been run.

local({
  item_dir <- ".."
  d <- read.csv(file.path(item_dir, "Heffner_Heffner_1993_audiogram.csv"),
                stringsAsFactors = FALSE)
  m <- function(khz) mean(d$threshold_dB_SPL[d$frequency_kHz == khz])
  res <- list()
  add <- function(check, expected, observed, tolerance, pass) {
    res[[length(res) + 1L]] <<- data.frame(
      check = check, expected = expected, observed = observed,
      tolerance = tolerance, pass = pass, stringsAsFactors = FALSE)
  }

  add("Best sensitivity: mean of A/B/C/D at 4 kHz (text pp. 418, 422: average best sensitivity 35 dB at 4 kHz)",
      "35 dB", sprintf("%.1f dB", m(4)), "+/-2 dB", abs(m(4) - 35) <= 2)
  means <- tapply(d$threshold_dB_SPL, d$frequency_kHz, mean)
  add("Mean audiogram minimum at the stated best frequency (4 kHz)",
      "4 kHz", paste0(names(which.min(means)), " kHz"), "structural",
      names(which.min(means)) == "4")
  lf <- 63 * 2^((m(0.063) - 60) / (m(0.063) - m(0.125)))
  add("Low-frequency limit at 60 dB (log-interpolation of the 63/125 Hz means), text: 65 Hz",
      "65 Hz", sprintf("%.1f Hz", lf), "+/-4 Hz", abs(lf - 65) <= 4)
  add("High-frequency limit bracketed: mean at 11.2 kHz below 60 dB, mean at 16 kHz above 60 dB (stated limit 12.8 kHz)",
      "bracket", sprintf("11.2 kHz %.1f dB; 16 kHz %.1f dB", m(11.2), m(16)),
      "structural", m(11.2) < 60 && m(16) > 60)
  hf <- 11.2 * 2^((60 - m(11.2)) / (m(16) - m(11.2)))
  add("High-frequency limit by log-interpolation of the 11.2/16 kHz means vs the stated 12.8 kHz (documented discrepancy: the authors computed the limit from raw thresholds; the compiled dataset's second-hand value via Heffner & Heffner 1992 is 11.48 kHz, close to the interpolated 11.7 kHz)",
      "12.8 kHz", sprintf("%.2f kHz", hf), "+/-0.5 kHz", abs(hf - 12.8) <= 0.5)
  mid <- means[c("0.125", "0.25", "0.5", "1", "2")]
  add("Midrange means, 125 Hz-2 kHz (text p. 422: thresholds 'averaging around 40 dB' in the midrange)",
      "each within 38-47 dB",
      paste(sprintf("%s kHz %.1f", names(mid), mid), collapse = "; "),
      "38-47 dB", all(mid >= 38 & mid <= 47))
  cnt <- table(d$animal_id)
  add("Animals responded at both range extremes (text p. 422: 8 Hz to 16 kHz): 13 rows per animal including 8 Hz and 16 kHz",
      "13 rows x 4 animals", paste(cnt, collapse = "/"), "structural",
      all(cnt == 13L) &&
        all(c(8, 16000) %in% d$frequency_Hz[d$animal_id == "mole rat A"]))
  out <- do.call(rbind, res)
  write.csv(out, "Heffner_Heffner_1993_audiogram_internal_check.csv",
            row.names = FALSE)
  print(out)
})
