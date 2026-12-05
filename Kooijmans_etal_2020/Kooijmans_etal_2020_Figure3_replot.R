# Visual check of the extracted CSV; base R only. No extraction or data writes.
# Run from the repository root: Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure3_replot.R
# Also supports source(".../Kooijmans_etal_2020_Figure3_replot.R").
# Draws the six donuts of Figure 3 from the read slice percentages, clockwise from 12 o'clock in the source's
# drawing order; slices that were not visible (empty value) are left out; white labels are the printed ones.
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
  # layout of the source (centre x, centre y, outer radius; y downwards as in the bitmap)
  layout <- list("Mouse" = c(393, 477, 372), "Mouse 1" = c(190, 1159, 186), "Mouse 2" = c(598, 1159, 186),
    "Macaque" = c(1332, 477, 372), "Monkey A" = c(1139, 1159, 186), "Monkey R" = c(1545, 1159, 186))
  png(file.path(folder, paste0(item_name, "_replot.png")), width = 1750, height = 1500, res = 150)
  on.exit(dev.off())
  par(mar = c(0, 0, 2.5, 0))
  plot.new()
  plot.window(xlim = c(0, 1750), ylim = c(1500, 0), asp = 1)
  for (dn in names(layout)) {
    p <- layout[[dn]]
    s <- d[d$donut_as_published == dn, ]
    s <- s[order(s$clockwise_order), ]
    a0 <- 0
    for (i in seq_len(nrow(s))) {
      if (is.na(s$value[i])) next
      a1 <- a0 + s$value[i] * 3.6
      t <- seq(a0, a1, length.out = max(2, ceiling((a1 - a0) * 2))) * pi / 180
      polygon(c(p[1] + p[3] * sin(t), rev(p[1] + p[3] / 2 * sin(t))),
              c(p[2] - p[3] * cos(t), rev(p[2] - p[3] / 2 * cos(t))),
              col = colours[[s$class_as_published[i]]], border = "black", lwd = 0.6)
      lbl <- s$percent_label_as_published[i]
      if (!is.na(lbl) && nzchar(lbl)) {
        tm <- (a0 + a1) / 2 * pi / 180
        text(p[1] + 0.75 * p[3] * sin(tm), p[2] - 0.75 * p[3] * cos(tm), lbl, col = "white", font = 2,
             cex = if (p[3] > 300) 1.3 else 0.9)
      }
      a0 <- a1
    }
    text(p[1], p[2] - p[3] - 35, dn, cex = if (p[3] > 300) 1.8 else 1.2)
  }
  text(c(30, 990), c(30, 30), c("A", "B"), font = 2, cex = 2)
  legend(x = 60, y = 1400, legend = names(colours), fill = colours, horiz = TRUE, bty = "n", cex = 0.9)
  mtext("Kooijmans et al. 2020 Fig. 3 replot: read slice angles; slices not visible are omitted; labels as printed.",
        side = 3, line = 0.8, cex = 0.8)
})
