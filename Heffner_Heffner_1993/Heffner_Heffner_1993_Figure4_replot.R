## Replot of Fig. 4 (localization vs duration) from the analysis CSV.
local({
  d <- read.csv("Heffner_Heffner_1993_Figure4.csv", stringsAsFactors = FALSE)
  png("Heffner_Heffner_1993_Figure4_replot.png", width = 1100, height = 800)
  plot(NULL, xlim = c(0, 1050), ylim = c(0, 1),
       xlab = "Noise-burst duration (ms)",
       ylab = "Performance: Hits - (FA*Hits)",
       main = "Heffner & Heffner 1993, Fig. 4 - localization of single noise burst, 180 deg")
  abline(h = 0.352, lty = 2, col = "grey50")
  text(1030, 0.37, "chance", adj = 1, col = "grey40")
  for (a in c("A", "B", "C", "D")) {
    s <- d[d$series_as_printed == a, ]
    s <- s[order(s$duration_ms), ]
    lines(s$duration_ms, s$performance, col = "grey60")
    text(s$duration_ms, s$performance, labels = a)
  }
  dev.off()
})
