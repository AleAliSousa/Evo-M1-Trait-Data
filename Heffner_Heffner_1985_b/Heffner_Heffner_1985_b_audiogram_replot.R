## Heffner_Heffner_1985_b_audiogram_replot.R — replot the digitised Fig. 2
## series from the built analysis CSV (base graphics; no extra packages).
## Run from the item folder:
##   source("Heffner_Heffner_1985_b_audiogram_replot.R")
##   Heffner_Heffner_1985_b_audiogram_replot(dir = ".")

Heffner_Heffner_1985_b_audiogram_replot <- function(dir = ".") {
  d <- read.csv(file.path(dir, "Heffner_Heffner_1985_b_audiogram.csv"),
                stringsAsFactors = FALSE)
  d$x <- log2(d$frequency_kHz)
  png(file.path(dir, "Heffner_Heffner_1985_b_audiogram_replot.png"),
      width = 900, height = 600)
  plot(range(d$x), c(-20, 90), type = "n",
       xlab = "log2 frequency (kHz)", ylab = "intensity (dB re 20 uN/m2)",
       main = "Heffner & Heffner 1985 Fig. 2, Felis catus (digitised)")
  grid()
  draw <- function(series, col, pch, lty = 1) {
    sub <- d[d$series_as_printed == series, ]
    sub <- sub[order(sub$x), ]
    lines(sub$x, sub$value_dB_SPL, col = col, lwd = 2, lty = lty)
    points(sub$x, sub$value_dB_SPL, col = col, pch = pch)
  }
  draw("mean", "black", 19)
  draw("A", "firebrick", 65)
  draw("B", "steelblue", 66)
  draw("N", "darkorange", 78)
  noise <- d[d$series_as_printed == "noise", ]
  points(noise$x, noise$value_dB_SPL, col = "purple", pch = 20, cex = 0.7)
  legend("topright",
         legend = c("mean of cats A and B", "cat A", "cat B",
                    "Neff & Hind (1955) average", "background noise"),
         col = c("black", "firebrick", "steelblue", "darkorange", "purple"),
         lty = c(1, 1, 1, 1, NA), lwd = 2,
         pch = c(19, 65, 66, 78, 20), bty = "n")
  dev.off()
  message("wrote Heffner_Heffner_1985_b_audiogram_replot.png")
  invisible(NULL)
}
