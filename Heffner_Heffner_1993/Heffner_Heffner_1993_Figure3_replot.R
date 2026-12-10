## Replot of Fig. 3 (temporal summation) from the analysis CSV.
local({
  d <- read.csv("Heffner_Heffner_1993_Figure3.csv", stringsAsFactors = FALSE)
  png("Heffner_Heffner_1993_Figure3_replot.png", width = 1000, height = 800)
  plot(NULL, xlim = c(0.5, 4.5), ylim = c(15, 70), xaxt = "n",
       xlab = "Noise-burst duration (ms)", ylab = "Threshold (dB SPL)",
       main = "Heffner & Heffner 1993, Fig. 3 - temporal summation")
  axis(1, at = 1:4, labels = c(100, 400, 600, 1000))
  pos <- c("100" = 1, "400" = 2, "600" = 3, "1000" = 4)
  for (sp in unique(d$animal_id)) {
    s <- d[d$animal_id == sp, ]
    s <- s[order(s$duration_ms), ]
    x <- pos[as.character(s$duration_ms)] +
      ifelse(grepl("chinchilla", sp), 0.15, -0.05)
    lines(x, s$threshold_dB_SPL, col = "grey60")
    text(x, s$threshold_dB_SPL,
         labels = sub(".* ", "", s$animal_id))
  }
  legend("topright", legend = c("mole rats (left)", "chinchillas (right)"),
         bty = "n")
  dev.off()
})
