## Heffner_Heffner_1993_Figure3_internal_check.R — digitised values from
## Heffner_Heffner_1993_Figure3.csv against the facts stated in the text
## (pp. 422-423). Writes Heffner_Heffner_1993_Figure3_internal_check.csv.
## Run from the internal_checks folder after the reader has been run.

local({
  item_dir <- ".."
  d <- read.csv(file.path(item_dir, "Heffner_Heffner_1993_Figure3.csv"),
                stringsAsFactors = FALSE)
  mm <- function(sp, ms) mean(d$threshold_dB_SPL[d$species_as_published == sp &
                                                 d$duration_ms == ms])
  res <- list()
  add <- function(check, expected, observed, tolerance, pass) {
    res[[length(res) + 1L]] <<- data.frame(
      check = check, expected = expected, observed = observed,
      tolerance = tolerance, pass = pass, stringsAsFactors = FALSE)
  }

  imp <- mm("mole rat", 100) - mm("mole rat", 1000)
  add("Mole-rat temporal integration: mean 100 ms threshold minus mean 1000 ms threshold (text p. 422: 1000 ms threshold averaging 8.5 dB lower)",
      "8.5 dB", sprintf("%.1f dB", imp), "+/-1 dB", abs(imp - 8.5) <= 1)
  impc <- mm("chinchilla", 100) - mm("chinchilla", 1000)
  add("Chinchilla temporal integration (text p. 423: improved only 2 dB)",
      "2 dB", sprintf("%.1f dB", impc), "+/-1 dB", abs(impc - 2) <= 1)
  g1000 <- mm("mole rat", 1000) - mm("chinchilla", 1000)
  add("Sensitivity gap at 1000 ms (text p. 423: chinchillas 35-40 dB more sensitive at all durations)",
      "35-40 dB", sprintf("%.2f dB", g1000),
      "+/-1 dB on the stated range edges (the text's range is rounded; each mean carries ~0.5 dB reading precision)",
      g1000 >= 34 && g1000 <= 41)
  g100 <- mm("mole rat", 100) - mm("chinchilla", 100)
  add("Sensitivity gap at 100 ms vs the same stated 35-40 dB range (documented soft discrepancy: the digitised gap is about 2 dB wider than the text's rounded range)",
      "35-40 dB", sprintf("%.1f dB", g100), "35-40 dB",
      g100 >= 35 && g100 <= 40)
  cnt <- table(d$animal_id)
  add("Row counts as printed: mole rats 4 durations x 4 animals; chinchillas 2 durations x 2 animals",
      "4/4/4/4 and 2/2", paste(cnt, collapse = "/"), "structural",
      sum(cnt) == 20L && all(cnt[paste("mole rat", c("A", "B", "C", "D"))] == 4L) &&
        all(cnt[paste("chinchilla", c("A", "B"))] == 2L))
  out <- do.call(rbind, res)
  write.csv(out, "Heffner_Heffner_1993_Figure3_internal_check.csv",
            row.names = FALSE)
  print(out)
})
