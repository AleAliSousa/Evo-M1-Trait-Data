# Common figure-matrix fields; retain legacy calculation names internally.
local({
  a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
  p <- if (length(a)) sub('^--file=','',a[1]) else NULL
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { p <- fr$ofile; break }
  if (is.null(p)) stop('Run this saved figure script with Rscript or source().')
  d <- dirname(normalizePath(p))
  while (!file.exists(file.path(d,'_helpers','figure_matrix_format.R')) && dirname(d)!=d) d <- dirname(d)
  source(file.path(d,'_helpers','figure_matrix_format.R'),local=.GlobalEnv)
})
# Replot the extracted water and air markers from Figure 3.
script <- normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]))
folder <- dirname(script)
item <- sub("_replot[.]R$", "", basename(script))
d <- figure_read_csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE)
stopifnot(nrow(d) == 24, setequal(d$medium, c("water", "air")))
png(file.path(folder, paste0(item, "_replot.png")), width = 1350, height = 700, res = 150)
par(bty = 'l', las = 1, mar = c(5, 6, 4, 2))
plot(NA, xlim = c(-1.1, 1.7), ylim = c(-115, -20), xaxs = "i", yaxs = "i",
     xlab = "lg f [kHz]", ylab = "I, dB re 1 microwatt/cm2",
     main = "Babushina et al. (1991), Figure 3: northern fur seal")
for (medium in c("water", "air")) {
  z <- d[d$medium == medium, ]
  points(z$lg_f_kHz_as_plotted, z$threshold_as_plotted,
         pch = if (medium == "water") 16 else 1, cex = 1.15)
}
legend("top", c("water, curve 1", "air, curve 2"), pch = c(16, 1), bty = "n")
mtext("The source's drawn curves were not extracted.", 3, line = 0.2, cex = 0.75)
dev.off()
