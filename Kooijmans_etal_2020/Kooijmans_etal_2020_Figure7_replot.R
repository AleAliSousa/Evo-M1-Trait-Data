# Visual check of the extracted CSV; base R only. No extraction or data writes.
# Run from the repository root: Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure7_replot.R
# Also supports source(".../Kooijmans_etal_2020_Figure7_replot.R").
# Figure 7 panels A, B and C (PV, CB, CR rows): each violin is drawn as a vertical bar from its read bottom tip to
# its read top tip (plot extents) with the read mean as a black horizontal line; light colours = mouse, saturated =
# macaque. The violin widths (population fractions) were not read and are not drawn.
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

  saturated <- c("PV" = "#007F40", "CB" = "#FF6766", "CR" = "#00407E")
  light     <- c("PV" = "#8CC5A6", "CB" = "#FFB3B2", "CR" = "#8DA4C4")
  colour_of <- function(r) if (!is.na(r$species_as_published) && r$species_as_published == "Mouse")
    light[[r$cbp_as_published]] else saturated[[r$cbp_as_published]]
  draw <- function(rr, x, main, labels, at) {
    plot(NA, xlim = range(x) + c(-0.8, 0.8), ylim = c(5, 30), xaxt = "n", las = 1, xlab = "",
         ylab = "Size (um)", main = main, yaxs = "i")
    axis(1, at = at, labels = labels, tick = FALSE)
    for (i in seq_len(nrow(rr))) {
      r <- rr[i, ]
      if (!is.na(r$plot_extent_top) && !is.na(r$plot_extent_bottom))
        rect(x[i] - 0.08, r$plot_extent_bottom, x[i] + 0.08, r$plot_extent_top, col = colour_of(r), border = "black")
      else if (!is.na(r$plot_extent_bottom))
        rect(x[i] - 0.08, r$plot_extent_bottom, x[i] + 0.08, r$value, col = colour_of(r), border = "black", lty = 2)
      segments(x[i] - 0.25, r$value, x[i] + 0.25, r$value, lwd = 3)
    }
  }
  png(file.path(folder, paste0(item_name, "_replot.png")), width = 1500, height = 2000, res = 150)
  on.exit(dev.off())
  layout(matrix(c(1, 2, 3, 3, 4, 4, 5, 5), ncol = 2, byrow = TRUE))
  par(mar = c(3, 4.5, 2.2, 1), oma = c(0, 0, 1.5, 0))
  a <- d[d$panel == "A", ]
  draw(a, 1:3, "A", a$cbp_as_published, 1:3)
  b <- d[d$panel == "B", ]
  xb <- c(0.7, 1.3, 2.7, 3.3, 4.7, 5.3)
  draw(b, xb, "B", c("PV", "CB", "CR"), c(1, 3, 5))
  layers <- c("I", "II/III", "IV", "V", "VI")
  for (cbp in c("PV", "CB", "CR")) {
    cc <- d[d$panel == "C" & d$cbp_as_published == cbp, ]
    xc <- match(cc$layer, layers) * 2 + ifelse(cc$species_as_published == "Mouse", -0.3, 0.3)
    draw(cc, xc, paste("C", cbp), layers, (1:5) * 2)
  }
  mtext("Kooijmans et al. 2020 Fig. 7 replot: read means (black) and violin tips (bar ends; plot extents, not data range).",
        outer = TRUE, cex = 0.8)
})
