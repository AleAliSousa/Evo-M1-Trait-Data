## Heffner_Masterton_1980_Figure3_replot.R -- visual check of the extracted letters (no extraction, no fitting)
## Reads Heffner_Masterton_1980_Figure3.csv only. Letters are drawn as printed; the paper's mean line is not redrawn.
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder <- dirname(.sp)
item <- sub("_replot[.]R$", "", basename(.sp))
d <- read.csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE, stringsAsFactors = FALSE)
stopifnot(nrow(d) == 20)
png(file.path(folder, paste0(item, "_replot.png")), width = 1300, height = 800, res = 150)
par(bty = "l", las = 1, mar = c(5, 5, 4, 2))
plot(log2(d$frequency_kHz), d$threshold_dB_SPL, type = "n",
     xlim = log2(c(1.7, 100)), ylim = c(-20, 80), xaxt = "n", xaxs = "i", yaxs = "i",
     xlab = "Frequency (in kHz)", ylab = "Intensity (in dB SPL)",
     main = "Heffner & Masterton (1980), Fig. 3: feral house mouse")
axis(1, at = log2(c(2, 4, 8, 16, 32, 64, 91)), labels = c("2", "4", "8", "16", "32", "64", "91"))
text(log2(d$frequency_kHz), d$threshold_dB_SPL, d$series_as_printed, font = 2,
     col = ifelse(d$data_role == "secondary", "grey45", "black"))
mtext("Letters = individual mice A, B and C (C at 2 kHz printed as \"(C?)\"); mean line not redrawn.", 3, line = 0.3, cex = 0.75)
dev.off()
