## Heffner_Heffner_1993_Figure5_internal_check.R — digitised values from
## Heffner_Heffner_1993_Figure5.csv against the Fig. 5 caption and text
## (pp. 423-424). Writes Heffner_Heffner_1993_Figure5_internal_check.csv.
## Run from the internal_checks folder after the reader has been run.

local({
  item_dir <- ".."
  d <- read.csv(file.path(item_dir, "Heffner_Heffner_1993_Figure5.csv"),
                stringsAsFactors = FALSE)
  chance <- c("mole rat A" = 0.406, "mole rat B" = 0.399,
              "mole rat C" = 0.416, "mole rat D" = 0.408)
  res <- list()
  add <- function(check, expected, observed, tolerance, pass) {
    res[[length(res) + 1L]] <<- data.frame(
      check = check, expected = expected, observed = observed,
      tolerance = tolerance, pass = pass, stringsAsFactors = FALSE)
  }

  short <- d[d$duration_s == 0.1, ]
  over <- short$performance - chance[short$animal_id]
  add("The animals could not localize the 0.1 s burst above chance regardless of intensity (Fig. 5 caption): every 0.1 s performance at or below its panel's digitised chance level (.01 level)",
      "all 8 margins <= 0", sprintf("margins %s", paste(round(over, 3), collapse = ", ")),
      "+0.005", all(over <= 0.005))
  long <- d[d$duration_s == 1.0, ]
  margin <- long$performance - chance[long$animal_id]
  add("The 1.0 s burst was localized well above chance at both intensities (caption/text): every 1.0 s performance at least 0.25 above its panel's chance level",
      "all 8 margins >= 0.25", sprintf("min margin %.3f", min(margin)),
      "structural", all(margin >= 0.25))
  hl <- tapply(d$hearing_level_dB, d$animal_id,
               function(x) paste(sort(unique(x)), collapse = "/"))
  hl_obs <- paste(hl[c("mole rat A", "mole rat B", "mole rat C", "mole rat D")],
                  collapse = "; ")
  add("Hearing levels as labelled under the panels (A 18/28, B 19/30, C 19/25, D 23/30 dB)",
      "18/28; 19/30; 19/25; 23/30", hl_obs, "structural",
      identical(hl_obs, "18/28; 19/30; 19/25; 23/30"))
  cnt <- table(d$animal_id)
  add("Row counts as printed: 2 durations x 2 hearing levels x 4 animals",
      "4/4/4/4", paste(cnt, collapse = "/"), "structural", all(cnt == 4L))
  out <- do.call(rbind, res)
  write.csv(out, "Heffner_Heffner_1993_Figure5_internal_check.csv",
            row.names = FALSE)
  print(out)
})
