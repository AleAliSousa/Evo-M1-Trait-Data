## Kojima__1990_audiogram_replot.R — replot the digitised 800-ms contours
## from the built analysis CSV (base graphics; no extra packages).
## Run from the item folder:
##   source("Kojima__1990_audiogram_replot.R")
##   Kojima__1990_audiogram_replot(dir = ".")

Kojima__1990_audiogram_replot <- function(dir = ".") {
  d <- read.csv(file.path(dir, "Kojima__1990_audiogram.csv"),
                stringsAsFactors = FALSE)
  d$x <- log2(d$frequency_kHz)
  cols <- c(Pen = "steelblue", Popo = "darkorange", "S.K." = "forestgreen")
  png(file.path(dir, "Kojima__1990_audiogram_replot.png"),
      width = 900, height = 600)
  plot(range(d$x), range(d$threshold_dB_SPL), type = "n",
       xlab = "log2 frequency (kHz)", ylab = "threshold (dB SPL)",
       main = "Kojima 1990 Fig. 2, 800-ms contour (absolute threshold)")
  grid()
  for (subj in c("Pen", "Popo", "S.K.")) {
    sub <- d[d$series_as_printed == subj, ]
    sub <- sub[order(sub$x), ]
    lines(sub$x, sub$threshold_dB_SPL, col = cols[[subj]], lwd = 2)
    points(sub$x, sub$threshold_dB_SPL, col = cols[[subj]], pch = 19)
  }
  legend("topleft", legend = c("Pen (chimpanzee)", "Popo (chimpanzee)",
                               "S.K. (human)"),
         col = unname(cols), lty = 1, lwd = 2, pch = 19, bty = "n")
  dev.off()
  message("wrote Kojima__1990_audiogram_replot.png")
  invisible(NULL)
}
