## Replot of the Fig. 2 audiograms from the analysis CSV.
local({
  d <- read.csv("Heffner_Heffner_1993_audiogram.csv", stringsAsFactors = FALSE)
  png("Heffner_Heffner_1993_audiogram_replot.png", width = 1200, height = 800)
  plot(NULL, xlim = log2(c(8, 16000)), ylim = c(90, 0),
       xlab = "Frequency (Hz, log scale)", ylab = "Threshold (dB SPL)",
       main = "Heffner & Heffner 1993, Fig. 2 - naked mole rat audiograms",
       xaxt = "n")
  fr <- c(8, 16, 32, 63, 125, 250, 500, 1000, 2000, 4000, 8000, 16000)
  axis(1, at = log2(fr), labels = fr)
  abline(h = 60, lty = 2, col = "grey50")
  for (a in c("A", "B", "C", "D")) {
    s <- d[d$series_as_printed == a, ]
    s <- s[order(s$frequency_Hz), ]
    lines(log2(s$frequency_Hz), s$threshold_dB_SPL, col = "grey60")
    text(log2(s$frequency_Hz), s$threshold_dB_SPL, labels = a)
  }
  dev.off()
})
