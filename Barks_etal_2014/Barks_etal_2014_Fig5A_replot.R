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
# Visual check of the extracted CSV; base R only.
# Run: Rscript --vanilla Barks_etal_2014/Barks_etal_2014_Fig5A_replot.R
local({
  script <- local({
    for (i in rev(seq_len(sys.nframe()))) {
      p <- sys.frame(i)$ofile
      if (!is.null(p)) return(normalizePath(p))
    }
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
    stop("Run the saved script with Rscript or source().")
  })
  folder <- dirname(script)
  item_name <- sub("_replot[.]R$", "", basename(script))
  d <- figure_read_csv(file.path(folder, paste0(item_name, ".csv")))
  d <- d[match(c("Gorilla beringei", "Gorilla gorilla"), d$Species), ]
  # Raw cm3 columns are in source order; exclude derived mm3 aggregates.
  columns <- grep("_cm3$", names(d), value = TRUE)
  columns <- columns[!grepl("_plus1SD_upper_cm3$", columns)]
  heights <- as.matrix(d[, columns])
  upper <- as.matrix(d[, sub("_cm3$", "_plus1SD_upper_cm3", columns)])
  labels <- gsub("_", " ", sub("_cm3$", "", columns))
  labels <- sub("Claustrum", "Claustrum area", labels)

  png(file.path(folder, paste0(item_name, "_replot.png")),
      width = 2000, height = 1100, res = 140)
  on.exit(dev.off())
  par(mar = c(12, 5, 5, 1))
  colours <- c("grey65", "black")
  mids <- barplot(heights, beside = TRUE, space = c(0, 0.6), col = colours,
          border = "black", names.arg = labels, las = 2, cex.names = 0.75,
          ylim = c(0, 45), yaxs = "i", yaxt = "n",
          ylab = expression("Mean volume (" * cm^3 * ")"),
          main = "Barks et al. (2014), Figure 5A - absolute volumes, adults only")
  arrows(as.vector(mids), as.vector(heights), as.vector(mids), as.vector(upper),
         angle = 90, code = 2, length = 0.025, lwd = 1)
  axis(2, at = seq(0, 45, 5), las = 1)
  legend("topright", legend = d$Species, fill = colours, bty = "n")
  mtext("Approximate source bar tops and upper +1 SD endpoints; panel A only.",
        side = 3, line = 0.5, cex = 0.8)
})
