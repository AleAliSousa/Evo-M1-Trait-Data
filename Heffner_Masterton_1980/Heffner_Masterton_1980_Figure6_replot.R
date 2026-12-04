## Heffner_Masterton_1980_Figure6_replot.R -- visual check of the extracted letters (no extraction, no fitting)
## Reads Heffner_Masterton_1980_Figure6.csv only. Letters are drawn as printed; the paper's mean line is not redrawn.
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder <- dirname(.sp)
item <- sub("_replot[.]R$", "", basename(.sp))
d <- read.csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE, stringsAsFactors = FALSE)
stopifnot(nrow(d) == 17)
png(file.path(folder, paste0(item, "_replot.png")), width = 1300, height = 800, res = 150)
par(bty = "l", las = 1, mar = c(5, 5, 4, 2))
plot(log2(d$frequency_kHz), d$threshold_dB_SPL, type = "n",
     xlim = log2(c(0.025, 80)), ylim = c(0, 80), xaxt = "n", xaxs = "i", yaxs = "i",
     xlab = "Frequency (in kHz)", ylab = "Intensity (in dB SPL)",
     main = "Heffner & Masterton (1980), Fig. 6: kangaroo rat")
axis(1, at = log2(c(0.031, 0.0625, 0.125, 0.25, 0.5, 1, 2, 4, 8, 16, 32, 64)), labels = c(".031", ".062", ".125", ".250", ".500", "1", "2", "4", "8", "16", "32", "64"))
text(log2(d$frequency_kHz), d$threshold_dB_SPL, d$series_as_printed, font = 2,
     col = ifelse(d$data_role == "secondary", "grey45", "black"))
mtext("B, C = this study; W (grey) = Webster and Webster; mean line not redrawn.", 3, line = 0.3, cex = 0.75)
dev.off()
