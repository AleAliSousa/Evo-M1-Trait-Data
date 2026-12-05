# Visual check of the extracted CSV; base R only. No extraction or data writes.
# Run from the repository root: Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure5_replot.R
# Also supports source(".../Kooijmans_etal_2020_Figure5_replot.R").
# Six stacked-bar groups as in Figure 5 (Mouse, Macaque, Mouse 1, Mouse 2, Monkey A, Monkey R), each segment drawn
# between its read cumulative bounds; layer I hatched as in the source; segments not visible are not drawn.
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
  d <- utils::read.csv(file.path(folder, paste0(item_name, ".csv")), stringsAsFactors = FALSE,
    check.names = FALSE, fileEncoding = "UTF-8")

  colours <- c("PV" = "#007F40", "CB" = "#FF6766", "CR" = "#00407E", "PV+CB" = "#FDFF67", "CB+CR" = "#6865FE",
    "CR+PV" = "#66CCFD", "CB+CR+PV" = "#B3B3B3")
  layers <- c("I", "II/III", "IV", "V", "VI")
  png(file.path(folder, paste0(item_name, "_replot.png")), width = 2000, height = 1000, res = 130)
  on.exit(dev.off())
  par(mfrow = c(1, 6), mar = c(3, 2.6, 2, 0.4), oma = c(2.5, 2, 2, 0))
  for (st in c("Mouse", "Macaque", "Mouse 1", "Mouse 2", "Monkey A", "Monkey R")) {
    plot(NA, xlim = c(0.4, 5.6), ylim = c(0, 1), xaxt = "n", xlab = "", ylab = "", main = st, las = 1)
    axis(1, at = 1:5, labels = layers, cex.axis = 0.8)
    s <- d[d$stack_as_published == st & !is.na(d$value), ]
    for (i in seq_len(nrow(s))) {
      x <- match(s$layer[i], layers)
      rect(x - 0.4, s$cumulative_lower[i], x + 0.4, s$cumulative_upper[i], col = colours[[s$class_as_published[i]]],
           border = "black", lwd = 0.5)
      if (isTRUE(s$hatched[i]))
        rect(x - 0.4, s$cumulative_lower[i], x + 0.4, s$cumulative_upper[i], density = 10, angle = 45,
             col = "white", border = NA)
    }
  }
  mtext("Fraction of cells", side = 2, outer = TRUE, line = 0.5, cex = 0.8)
  par(fig = c(0, 1, 0, 1), oma = c(0, 0, 0, 0), mar = c(0, 0, 0, 0), new = TRUE)
  plot.new()
  legend("bottom", legend = names(colours), fill = colours, horiz = TRUE, bty = "n", cex = 0.85)
  mtext("Kooijmans et al. 2020 Fig. 5 replot: read segments between their cumulative bounds; segments not visible omitted.",
        side = 3, line = -1.2, cex = 0.8)
})
