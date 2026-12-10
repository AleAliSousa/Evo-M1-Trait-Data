## Heffner__1983_audiogram_replot.R -- visual check of the digitised audiograms (no extraction, no fitting)
## Reads Heffner__1983_audiogram.csv only. Letters are drawn as printed in Fig. 3 and joined per dog,
## in the paper's own arrangement, so the replot can be compared with the printed figure at a glance.
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder <- dirname(.sp)
item <- sub("_replot[.]R$", "", basename(.sp))
d <- read.csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE, stringsAsFactors = FALSE)
stopifnot(nrow(d) == 46)
png(file.path(folder, paste0(item, "_replot.png")), width = 1300, height = 800, res = 150)
par(bty = "l", las = 1, mar = c(5, 5, 4, 2))
plot(log2(d$frequency_kHz), d$threshold_dB_SPL, type = "n",
     xlim = log2(c(0.03, 70)), ylim = c(-10, 80), xaxt = "n", xaxs = "i", yaxs = "i",
     xlab = "Frequency (in kHz)", ylab = "Intensity (in dB SPL)",
     main = "Heffner (1983), Fig. 3: audiograms of four dogs")
axis(1, at = log2(c(0.03125, 0.0625, 0.125, 0.25, 0.5, 1, 2, 4, 8, 16, 32, 64)),
     labels = c(".031", ".063", ".125", ".250", ".500", "1", "2", "4", "8", "16", "32", "64"))
for (dog in c("dog A", "dog B", "dog C", "dog E")) {
  dd <- d[d$animal_id == dog, ]
  dd <- dd[order(dd$frequency_kHz), ]
  lines(log2(dd$frequency_kHz), dd$threshold_dB_SPL, col = "grey60")
  text(log2(dd$frequency_kHz), dd$threshold_dB_SPL, sub("dog ", "", dd$animal_id), font = 2)
}
mtext("Letters = individual dogs (A Chihuahua, B Dachshund, C Poodle, E Saint Bernard) at the tested frequencies.", 3, line = 0.3, cex = 0.75)
dev.off()
