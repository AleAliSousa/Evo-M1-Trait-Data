## Almécija_etal_2015_SupplementaryFigure1_replot.R -- visual check for the Supplementary
## Figure 1 digitisation: replot of the six fossil bars (stacked segments) against the source
## bitmap. Not a dataset input; run manually after the reader.
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("_replot$", "", tools::file_path_sans_ext(basename(.sp)))
snap <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
dat <- snap[snap$row_type == "data", ]
dat$relative_length_read <- as.numeric(dat$relative_length_read)
src_png <- file.path(folder, "reference_tables", paste0(item_name, "_source.png"))

seg_cols <- c("pollical metacarpal" = "#FC6B10", "pollical proximal phalanx" = "#F79D52",
              "pollical distal phalanx" = "#E86F6D", "fourth metacarpal" = "#168207",
              "fourth proximal phalanx" = "#7B9642", "fourth intermediate phalanx" = "#C1E57C")
taxa <- c("Ho. neanderthalensis", "Au. sediba", "Ar. ramidus L", "Ar. ramidus S",
          "Pr. heseloni", "Hi. laietanus")

out <- file.path(folder, paste0(item_name, "_replot.png"))
grDevices::png(out, width = 1800, height = 1250, res = 150)
op <- graphics::par(mfrow = c(2, 1), mar = c(4, 4, 3, 1))
## top: replot of the fossil bars from the snapshot readings (thumb bar, then fourth-ray bar)
graphics::plot.new(); graphics::plot.window(xlim = c(0, 14.6), ylim = c(0, 55), xaxs = "i", yaxs = "i")
graphics::axis(1); graphics::axis(2)
graphics::title(main = "Replot: fossil bars read from Supplementary Figure 1 (relative length)",
                xlab = "", ylab = "Relative length")
x0 <- 0.3
for (tx in taxa) {
  for (ry in c("thumb", "fourth")) {
    segs <- dat[dat$taxon_as_printed == tx & dat$ray == ry, ]
    base <- 0
    for (i in seq_len(nrow(segs))) {
      graphics::rect(x0, base, x0 + 0.8, base + segs$relative_length_read[i],
                     col = seg_cols[[segs$element_as_printed[i]]], border = "black", lwd = 0.5)
      base <- base + segs$relative_length_read[i]
    }
    x0 <- x0 + 1.0
  }
  graphics::text(x0 - 1.5, -4.5, labels = tx, cex = 0.75, xpd = TRUE)
  x0 <- x0 + 0.3
}
## bottom: the source bitmap itself (drawn only where the png package is available; the
## bitmap is kept in reference_tables/ either way)
if (requireNamespace("png", quietly = TRUE)) {
  img <- png::readPNG(src_png)
  graphics::par(mar = c(1, 1, 2, 1))
  graphics::plot.new(); graphics::plot.window(xlim = c(0, 1), ylim = c(0, 1), xaxs = "i", yaxs = "i")
  graphics::rasterImage(img, 0, 0, 1, 1, interpolate = FALSE)
  graphics::title("Source bitmap: Supplementary Figure 1 as embedded in the supplement PDF", cex.main = 0.9)
}
graphics::par(op); grDevices::dev.off()
message(item_name, ": replot written to ", out)
