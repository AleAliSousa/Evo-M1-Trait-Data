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
# Replot the six numbers printed above the bars in Figure 3C.
script <- normalizePath(sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE)[1]))
folder <- dirname(script)
item <- sub("_replot[.]R$", "", basename(script))
d <- figure_read_csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE)
areas <- c("M2", "S2", "V2L/TeA")
dimensions <- c("3-D", "2-D")
stopifnot(nrow(d) == 6)
heights <- sapply(areas, function(a) sapply(dimensions, function(dim)
  d$total_basal_spines_estimated[d$area_as_published == a & d$analysis_dimension == dim]))
png(file.path(folder, paste0(item, "_replot.png")), width = 1250, height = 900, res = 150)
par(mar = c(5, 6, 4, 2))
at <- barplot(heights / 1000, beside = TRUE, col = c("black", "white"),
              border = "black", names.arg = areas, ylim = c(0, 5), yaxs = "i",
              ylab = "Total spines (x 1000)",
              main = "Ballesteros-Yanez et al. (2006), Figure 3C: basal spines")
text(at, heights / 1000 + 0.13, labels = as.vector(heights), cex = 0.85)
legend("topright", dimensions, fill = c("black", "white"), border = "black", bty = "n")
dev.off()
