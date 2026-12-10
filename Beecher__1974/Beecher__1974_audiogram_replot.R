## Beecher__1974_audiogram_replot.R — replot the digitised audibility
## functions from the built analysis CSV (base graphics; no extra packages).
## Run from the item folder:
##   source("Beecher__1974_audiogram_replot.R")
##   Beecher__1974_audiogram_replot(dir = ".")

Beecher__1974_audiogram_replot <- function(dir = ".") {
  d <- read.csv(file.path(dir, "Beecher__1974_audiogram.csv"),
                stringsAsFactors = FALSE)
  d$x <- log2(d$frequency_kHz)
  png(file.path(dir, "Beecher__1974_audiogram_replot.png"),
      width = 900, height = 600)
  plot(range(d$x), c(-10, 90), type = "n",
       xlab = "log2 frequency (kHz)", ylab = "threshold (dB SPL)",
       main = "Beecher 1974 Fig. 1, audibility functions (owl monkey)")
  grid()
  filled <- d[d$series_as_printed == "filled-circle subject", ]
  filled <- filled[order(filled$x), ]
  lines(filled$x, filled$threshold_dB_SPL, col = "black", lwd = 2)
  points(filled$x, filled$threshold_dB_SPL, col = "black", pch = 19)
  open_ <- d[d$series_as_printed == "open-circle subject", ]
  open_ <- open_[order(open_$x), ]
  lines(open_$x, open_$threshold_dB_SPL, col = "grey40", lwd = 2)
  points(open_$x, open_$threshold_dB_SPL, col = "grey40", pch = 1, lwd = 2)
  legend("topleft", legend = c("filled-circle subject", "open-circle subject"),
         col = c("black", "grey40"), lty = 1, lwd = 2, pch = c(19, 1), bty = "n")
  dev.off()
  message("wrote Beecher__1974_audiogram_replot.png")
  invisible(NULL)
}
