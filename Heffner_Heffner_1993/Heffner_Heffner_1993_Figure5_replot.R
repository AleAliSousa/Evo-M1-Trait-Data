## Replot of Fig. 5 (localization vs hearing level) from the analysis CSV.
local({
  d <- read.csv("Heffner_Heffner_1993_Figure5.csv", stringsAsFactors = FALSE)
  png("Heffner_Heffner_1993_Figure5_replot.png", width = 1100, height = 900)
  par(mfrow = c(2, 2))
  chance <- c(A = 0.406, B = 0.399, C = 0.416, D = 0.408)
  for (a in c("A", "B", "C", "D")) {
    s <- d[d$series_as_printed == a, ]
    plot(NULL, xlim = range(s$hearing_level_dB) + c(-2, 2), ylim = c(0, 1),
         xlab = "Hearing level (dB)", ylab = "Performance",
         main = paste("Mole Rat", a))
    abline(h = chance[[a]], lty = 2, col = "grey50")
    for (dur in c(1.0, 0.1)) {
      ss <- s[s$duration_s == dur, ]
      ss <- ss[order(ss$hearing_level_dB), ]
      lines(ss$hearing_level_dB, ss$performance, col = "grey60")
      points(ss$hearing_level_dB, ss$performance,
             pch = ifelse(dur == 1.0, 16, 1), cex = 1.4)
    }
    legend("right", legend = c("1.0 s", "0.1 s"), pch = c(16, 1), bty = "n")
  }
  dev.off()
})
