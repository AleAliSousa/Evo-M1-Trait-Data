## Heffner_Heffner_1993_Figure6_internal_check.R — digitised values from
## Heffner_Heffner_1993_Figure6.csv against the facts stated in the text
## (p. 424). Writes Heffner_Heffner_1993_Figure6_internal_check.csv.
## Run from the internal_checks folder after the reader has been run.

local({
  item_dir <- ".."
  d <- read.csv(file.path(item_dir, "Heffner_Heffner_1993_Figure6.csv"),
                stringsAsFactors = FALSE)
  crossing <- function(panel) {
    sub <- d[d$panel == panel, ]
    mm <- tapply(sub$performance, sub$angle_deg, mean)
    ang <- as.numeric(names(mm))
    i <- which(mm[-length(mm)] < 0.50 & mm[-1] >= 0.50)[1]
    ang[i] + (ang[i + 1] - ang[i]) * (0.50 - mm[i]) / (mm[i + 1] - mm[i])
  }
  res <- list()
  add <- function(check, expected, observed, tolerance, pass) {
    res[[length(res) + 1L]] <<- data.frame(
      check = check, expected = expected, observed = observed,
      tolerance = tolerance, pass = pass, stringsAsFactors = FALSE)
  }

  cA <- crossing("A")
  add("Average localization threshold for the train of three 700 ms bursts (text p. 424: 28 degrees), recomputed as the 0.50 crossing of the digitised per-angle means",
      "28 deg", sprintf("%.1f deg", cA), "+/-3 deg", abs(cA - 28) <= 3)
  cB <- crossing("B")
  add("Average localization threshold for the single 400 ms burst (text p. 424: 63 degrees), recomputed as the 0.50 crossing of the digitised per-angle means",
      "63 deg", sprintf("%.1f deg", cB), "+/-3 deg", abs(cB - 63) <= 3)
  m80 <- mean(d$performance[d$panel == "B" & d$angle_deg == 80])
  add("Panel B printed mean dot at 80 degrees (digitised at 0.675, not extracted) vs the mean of the four digitised letters",
      "0.675", sprintf("%.3f", m80), "+/-0.02", abs(m80 - 0.675) <= 0.02)
  m45 <- mean(d$performance[d$panel == "B" & d$angle_deg == 45])
  m45cb <- mean(d$performance[d$panel == "B" & d$angle_deg == 45 &
                              d$animal_id %in% c("mole rat C", "mole rat B")])
  add("Panel B printed mean dot at 45 degrees (digitised at 0.269, not extracted): the mean of the three plotted letters is 0.361; the dot equals the mean of the C and B letters alone, or of all four animals with A at 0.0 (no A letter is plotted at 45 degrees) - documented in the README",
      "0.269 (dot)", sprintf("3-letter mean %.3f; C/B mean %.3f", m45, m45cb),
      "documented", abs(m45cb - 0.269) <= 0.02)
  nA <- sum(d$panel == "A"); nB <- sum(d$panel == "B")
  add("Row counts as printed: panel A 30 points, panel B 20 points",
      "30 / 20", sprintf("%d / %d", nA, nB), "structural", nA == 30L && nB == 20L)
  out <- do.call(rbind, res)
  write.csv(out, "Heffner_Heffner_1993_Figure6_internal_check.csv",
            row.names = FALSE)
  print(out)
})
