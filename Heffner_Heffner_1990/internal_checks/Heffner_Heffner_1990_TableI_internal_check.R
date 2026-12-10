## Heffner_Heffner_1990_TableI_internal_check.R — cross-item check: the pig
## and goat rows of Table I against the digitised audiograms of the
## Heffner_Heffner_1990_Figures1-2 item (their primary source in this paper).
## Writes Heffner_Heffner_1990_TableI_internal_check.csv (this folder).
## Run from the internal_checks folder after both readers have been run.

local({
  item_dir <- ".."
  tab <- read.csv(file.path(item_dir, "Heffner_Heffner_1990_TableI.csv"),
                  stringsAsFactors = FALSE)
  fig <- read.csv(file.path(item_dir, "Heffner_Heffner_1990_Figures1-2.csv"),
                  stringsAsFactors = FALSE)
  m <- function(sp, khz) mean(fig$threshold_dB_SPL[fig$Species == sp & fig$frequency_kHz == khz],
                              na.rm = TRUE)
  interp <- function(sp, f1, f2) {
    m1 <- m(sp, f1); m2 <- m(sp, f2)
    f1 * 2^((m1 - 60) / (m1 - m2))
  }
  tv <- function(sp_pub, measure) tab$value[tab$species_as_published == sp_pub & tab$measure == measure]

  res <- list()
  add <- function(check, table_value, figure_value, tolerance, pass) {
    res[[length(res) + 1L]] <<- data.frame(
      check = check, table_I_value = table_value, figures_item_value = figure_value,
      tolerance = tolerance, pass = pass, stringsAsFactors = FALSE)
  }

  add("Pig lowest threshold = pig mean threshold at the best frequency (8 kHz)",
      tv("Pig", "lowest threshold"), round(m("Sus scrofa", 8), 2), "+/-2 dB",
      abs(tv("Pig", "lowest threshold") - m("Sus scrofa", 8)) <= 2)
  add("Goat lowest threshold = goat mean threshold at the best frequency (2 kHz)",
      tv("Goat", "lowest threshold"), round(m("Capra hircus", 2), 2), "+/-2 dB",
      abs(tv("Goat", "lowest threshold") - m("Capra hircus", 2)) <= 2)
  best_freq <- function(sp) {
    fr <- sort(unique(fig$frequency_kHz[fig$Species == sp]))
    fr[which.min(sapply(fr, function(f) m(sp, f)))]
  }
  add("Pig best frequency = frequency of the pig mean minimum",
      tv("Pig", "best frequency"), best_freq("Sus scrofa"), "exact",
      tv("Pig", "best frequency") == best_freq("Sus scrofa"))
  add("Goat best frequency = frequency of the goat mean minimum",
      tv("Goat", "best frequency"), best_freq("Capra hircus"), "exact",
      tv("Goat", "best frequency") == best_freq("Capra hircus"))
  lf_pig <- interp("Sus scrofa", 0.032, 0.063) * 1000
  add("Pig low-frequency limit vs log-interpolation of the digitised means",
      tv("Pig", "low-frequency limit at 60 dB"), round(lf_pig, 1), "+/-3 Hz",
      abs(tv("Pig", "low-frequency limit at 60 dB") - lf_pig) <= 3)
  lf_goat <- interp("Capra hircus", 0.063, 0.125) * 1000
  add("Goat low-frequency limit vs log-interpolation of the digitised means",
      tv("Goat", "low-frequency limit at 60 dB"), round(lf_goat, 1), "+/-3 Hz",
      abs(tv("Goat", "low-frequency limit at 60 dB") - lf_goat) <= 3)
  add("Pig high-frequency limit bracketed by the digitised means (32 kHz < 60 dB < 45 kHz)",
      tv("Pig", "high-frequency limit at 60 dB"),
      sprintf("32 kHz %.1f dB; 45 kHz %.1f dB", m("Sus scrofa", 32), m("Sus scrofa", 45)),
      "structural", m("Sus scrofa", 32) < 60 && m("Sus scrofa", 45) > 60)
  add("Goat high-frequency limit bracketed by the digitised means (32 kHz < 60 dB < 45 kHz)",
      tv("Goat", "high-frequency limit at 60 dB"),
      sprintf("32 kHz %.1f dB; 45 kHz %.1f dB", m("Capra hircus", 32), m("Capra hircus", 45)),
      "structural", m("Capra hircus", 32) < 60 && m("Capra hircus", 45) > 60)

  out <- do.call(rbind, res)
  write.csv(out, "Heffner_Heffner_1990_TableI_internal_check.csv", row.names = FALSE)
  print(out)
  message("Table I cross-item check: ", sum(out$pass), " of ", nrow(out), " pass")
})
