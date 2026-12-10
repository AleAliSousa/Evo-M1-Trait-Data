## Heffner_Heffner_1990_Figures1-2_replot.R — replot of the digitised
## audiograms from the analysis CSV (Heffner_Heffner_1990_Figures1-2.csv).
## Two panels (pig, Fig. 1; goat, Fig. 2): individual animals as letters,
## the responder mean as a line, mirroring the printed figures. The
## parenthesised pig-C 45 kHz no-response point is shown as (C) at the
## digitised letter-centre position recorded in the snapshot (81.7 dB);
## the text value for that intensity is 84 dB (p. 233).
## Run from the item folder:
##   source("Heffner_Heffner_1990_Figures1-2_replot.R")

local({
  d <- read.csv("Heffner_Heffner_1990_Figures1-2.csv", stringsAsFactors = FALSE)
  snap <- read.csv("Heffner_Heffner_1990_Figures1-2_snapshot.csv", stringsAsFactors = FALSE)
  png("Heffner_Heffner_1990_Figures1-2_replot.png", width = 1400, height = 700, res = 150)
  par(mfrow = c(1, 2), mar = c(4.5, 4.5, 3, 1))
  for (sp in c("Sus scrofa", "Capra hircus")) {
    sub <- d[d$Species == sp, ]
    plot(NA, xlim = c(0.032, 64), ylim = c(90, -20), log = "x",
         xlab = "Frequency in Hz", ylab = "Threshold (in dB re 20 uN/m2)",
         main = if (sp == "Sus scrofa") "Fig. 1 - Pig (digitised)" else "Fig. 2 - Goat (digitised)",
         xaxt = "n")
    axis(1, at = c(0.032, 0.063, 0.125, 0.25, 0.5, 1, 2, 4, 8, 16, 32, 64),
         labels = c("32", "63", "125", "250", "500", "1k", "2k", "4k", "8k", "16k", "32k", "64k"))
    fr <- sort(unique(sub$frequency_kHz))
    means <- sapply(fr, function(f) mean(sub$threshold_dB_SPL[sub$frequency_kHz == f], na.rm = TRUE))
    lines(fr, means, lwd = 1.2)
    points(fr, means, pch = 16, cex = 0.7)
    resp <- sub[sub$response == "threshold", ]
    text(resp$frequency_kHz, resp$threshold_dB_SPL, resp$series_as_printed, cex = 1.1, font = 2)
    nrs <- snap[snap$response == "no response" &
                snap$species_as_published == if (sp == "Sus scrofa") "pig" else "goat", ]
    if (nrow(nrs) > 0) {
      text(as.numeric(nrs$frequency_khz_nominal), nrs$threshold_db_spl,
           paste0("(", nrs$series_as_printed, ")"), cex = 1.1, font = 2)
    }
  }
  dev.off()
  message("wrote Heffner_Heffner_1990_Figures1-2_replot.png")
})
