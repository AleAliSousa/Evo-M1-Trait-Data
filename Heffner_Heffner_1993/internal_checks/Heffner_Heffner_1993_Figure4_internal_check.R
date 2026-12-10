## Heffner_Heffner_1993_Figure4_internal_check.R — digitised values from
## Heffner_Heffner_1993_Figure4.csv against the facts stated in the text
## (p. 423). Writes Heffner_Heffner_1993_Figure4_internal_check.csv.
## Run from the internal_checks folder after the reader has been run.

local({
  item_dir <- ".."
  d <- read.csv(file.path(item_dir, "Heffner_Heffner_1993_Figure4.csv"),
                stringsAsFactors = FALSE)
  chance <- 0.352  # dashed chance line, digitised on the same calibration
  at <- function(animal, ms) d$performance[d$animal_id == animal &
                                           d$duration_ms == ms]
  res <- list()
  add <- function(check, expected, observed, tolerance, pass) {
    res[[length(res) + 1L]] <<- data.frame(
      check = check, expected = expected, observed = observed,
      tolerance = tolerance, pass = pass, stringsAsFactors = FALSE)
  }

  long <- d$performance[d$duration_ms >= 700]
  add("All animals localize bursts of 700 ms or longer above 0.80 (text p. 423)",
      "all 12 values > 0.80", sprintf("min %.3f", min(long)), "structural",
      all(long > 0.80))
  below <- c(at("mole rat A", 100), at("mole rat A", 200),
             at("mole rat C", 100), at("mole rat C", 200))
  add("Animals A and C unable to localize bursts shorter than 300 ms: 100/200 ms performances below the digitised chance line (0.352)",
      "all 4 below 0.352", paste(round(below, 3), collapse = ", "),
      "structural", all(below < chance))
  above <- c(at("mole rat B", 100), at("mole rat D", 100))
  add("Animals B and D localize the 100 ms burst above chance (Fig. 4 caption; D only marginally, 0.375 vs 0.352, within reading precision of the line)",
      "both above 0.352", paste(round(above, 3), collapse = ", "),
      "structural", all(above > chance))
  cnt <- table(d$animal_id)
  add("Row counts as printed: 9 durations x 4 animals",
      "9/9/9/9", paste(cnt, collapse = "/"), "structural", all(cnt == 9L))
  out <- do.call(rbind, res)
  write.csv(out, "Heffner_Heffner_1993_Figure4_internal_check.csv",
            row.names = FALSE)
  print(out)
})
