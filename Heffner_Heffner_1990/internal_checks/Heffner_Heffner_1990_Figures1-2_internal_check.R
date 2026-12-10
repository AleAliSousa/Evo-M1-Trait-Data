## Heffner_Heffner_1990_Figures1-2_internal_check.R — digitised values from
## Heffner_Heffner_1990_Figures1-2.csv against the facts stated in the
## paper's text (pp. 233-234 and abstract). Writes the results table to
## Heffner_Heffner_1990_Figures1-2_internal_check.csv (this folder).
## Run from the internal_checks folder after the reader has been run.

local({
  item_dir <- ".."
  d <- read.csv(file.path(item_dir, "Heffner_Heffner_1990_Figures1-2.csv"),
                stringsAsFactors = FALSE)
  snap <- read.csv(file.path(item_dir, "Heffner_Heffner_1990_Figures1-2_snapshot.csv"),
                   stringsAsFactors = FALSE)

  m <- function(sp, khz) mean(d$threshold_dB_SPL[d$Species == sp & d$frequency_kHz == khz],
                              na.rm = TRUE)
  interp <- function(sp, f1, f2) {
    m1 <- m(sp, f1); m2 <- m(sp, f2)
    f1 * 2^((m1 - 60) / (m1 - m2))
  }
  res <- list()
  add <- function(check, expected, observed, tolerance, pass) {
    res[[length(res) + 1L]] <<- data.frame(
      check = check, expected = expected, observed = observed,
      tolerance = tolerance, pass = pass, stringsAsFactors = FALSE)
  }

  add("Pig best sensitivity (mean of A/B/C at 8 kHz), text p. 233 / abstract",
      "9 dB", sprintf("%.2f dB", m("Sus scrofa", 8)), "+/-2 dB",
      abs(m("Sus scrofa", 8) - 9) <= 2)
  add("Goat best sensitivity (mean of A/B at 2 kHz), text p. 234 / abstract",
      "-11 dB", sprintf("%.2f dB", m("Capra hircus", 2)), "+/-2 dB",
      abs(m("Capra hircus", 2) - (-11)) <= 2)
  lf_pig <- interp("Sus scrofa", 0.032, 0.063) * 1000
  add("Pig low-frequency limit at 60 dB (log-interpolation of the 32/63 Hz means), text: 42 Hz",
      "42 Hz", sprintf("%.1f Hz", lf_pig), "+/-3 Hz", abs(lf_pig - 42) <= 3)
  lf_goat <- interp("Capra hircus", 0.063, 0.125) * 1000
  add("Goat low-frequency limit at 60 dB (log-interpolation of the 63/125 Hz means), text: 78 Hz",
      "78 Hz", sprintf("%.1f Hz", lf_goat), "+/-3 Hz", abs(lf_goat - 78) <= 3)
  add("Pig high-frequency limit bracketed: mean at 32 kHz below 60 dB, responder mean at 45 kHz above 60 dB (stated limit 40.5 kHz)",
      "bracket", sprintf("32 kHz %.1f dB; 45 kHz %.1f dB", m("Sus scrofa", 32), m("Sus scrofa", 45)),
      "structural", m("Sus scrofa", 32) < 60 && m("Sus scrofa", 45) > 60)
  add("Goat high-frequency limit bracketed: mean at 32 kHz below 60 dB, mean at 45 kHz above 60 dB (stated limit 37 kHz)",
      "bracket", sprintf("32 kHz %.1f dB; 45 kHz %.1f dB", m("Capra hircus", 32), m("Capra hircus", 45)),
      "structural", m("Capra hircus", 32) < 60 && m("Capra hircus", 45) > 60)
  nr <- snap[snap$response == "no response", ]
  add("Pig C no response at 45 kHz (parenthesised); text p. 233: unable to hear 45 kHz at 84 dB",
      "one no-response row; centre within one letter height (3.8 dB) of 84 dB",
      sprintf("%d row(s); digitised centre %.1f dB", nrow(nr), nr$threshold_db_spl),
      "+/-3.8 dB", nrow(nr) == 1 && abs(nr$threshold_db_spl - 84) <= 3.8)
  add("No pig heard 64 kHz at 74 dB (text p. 233): Fig. 1 plots no 64 kHz letters",
      "0 rows at 64 kHz", sprintf("%d rows", sum(d$frequency_kHz == 64)),
      "structural", !any(d$frequency_kHz == 64))
  add("Per-animal minima at the stated best frequencies (8 kHz pigs; 2 kHz goats)",
      "5 of 5 animals",
      sprintf("%d of 5 animals", sum(sapply(split(d[d$response == "threshold", ],
        d$animal_id[d$response == "threshold"]), function(s) {
          want <- if (grepl("pig", s$animal_id[1])) 8 else 2
          s$frequency_kHz[which.min(s$threshold_dB_SPL)] == want }))),
      "structural",
      all(sapply(split(d[d$response == "threshold", ], d$animal_id[d$response == "threshold"]),
        function(s) {
          want <- if (grepl("pig", s$animal_id[1])) 8 else 2
          s$frequency_kHz[which.min(s$threshold_dB_SPL)] == want })))

  out <- do.call(rbind, res)
  write.csv(out, "Heffner_Heffner_1990_Figures1-2_internal_check.csv", row.names = FALSE)
  print(out)
  message("internal check: ", sum(out$pass), " of ", nrow(out), " pass")
})
