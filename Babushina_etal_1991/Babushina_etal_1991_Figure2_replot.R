# Replot the extracted fur-seal points from Figure 2; no digitization rerun.
script <- normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]))
folder <- dirname(script)
item <- sub("_replot[.]R$", "", basename(script))
d <- read.csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE)
stopifnot(nrow(d) == 11, all(d$curve_as_labelled == 1))
png(file.path(folder, paste0(item, "_replot.png")), width = 1350, height = 900, res = 150)
par(mar = c(5, 6, 4, 2))
plot(d$lg_f_kHz_as_plotted, d$threshold_as_plotted, pch = 16,
     xlim = c(-1.1, 1.5), ylim = c(0, 80), xaxs = "i", yaxs = "i",
     xlab = "lg f [kHz]", ylab = "P, dB re 0.0002 dyne/cm2 (dB SPL)",
     main = "Babushina et al. (1991), Figure 2: northern fur seal in air")
legend("topright", "curve 1: northern fur seal", pch = 16, bty = "n")
mtext("Other species and the drawn smooth curve were not extracted.", 3, line = 0.2, cex = 0.75)
dev.off()
