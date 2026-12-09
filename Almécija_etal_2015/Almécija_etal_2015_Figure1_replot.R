## Almécija_etal_2015_Figure1_replot.R -- visual check for the Figure 1b digitisation:
## replot of the five fossil readings against a crop of the source render around the markers.
## Not a dataset input; run manually after the reader.
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("_replot$", "", tools::file_path_sans_ext(basename(.sp)))
built <- utils::read.csv(file.path(folder, paste0(item_name, ".csv")),
  check.names = FALSE, fileEncoding = "UTF-8")
snap <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
dat <- snap[snap$row_type == "data", ]
src_png <- file.path(folder, "reference_tables", paste0(item_name, "_source.png"))

out <- file.path(folder, paste0(item_name, "_replot.png"))
grDevices::png(out, width = 1800, height = 1200, res = 150)
op <- graphics::par(mfrow = c(2, 1), mar = c(4, 12, 3, 2))
## top: replot of the fossil readings with reading intervals
y <- rev(seq_len(nrow(built)))
graphics::plot(built$value, y, xlim = c(0.35, 0.85), ylim = c(0.4, nrow(built) + 0.6),
               yaxt = "n", ylab = "", xlab = "Relative thumb length (intrinsic)",
               main = "Replot: fossil values read from Figure 1b")
graphics::axis(2, at = y, labels = built$Species, las = 1, cex.axis = 0.8)
graphics::segments(as.numeric(dat$reading_low), y, as.numeric(dat$reading_high), y, lwd = 2)
graphics::points(built$value, y, pch = 19)
graphics::text(built$value, y + 0.32, labels = format(built$value, nsmall = 3), cex = 0.8)
## bottom: crop of the source render around the fossil markers (x 2750-4200, y 3250-5300 px);
## drawn only where the png package is available -- the crop itself is reproduced by the
## digitisation points file, and the full render is kept in reference_tables/.
if (requireNamespace("png", quietly = TRUE)) {
  img <- png::readPNG(src_png)
  graphics::par(mar = c(1, 1, 2, 1))
  h <- dim(img)[1]; w <- dim(img)[2]
  graphics::plot.new(); graphics::plot.window(xlim = c(0, 1), ylim = c(0, 1), xaxs = "i", yaxs = "i")
  graphics::rasterImage(img, 2750 / w, 1 - 5300 / h, 4200 / w, 1 - 3250 / h, interpolate = FALSE)
  graphics::title("Source render crop: the two grey projection lines and the three ticks", cex.main = 0.9)
}
graphics::par(op); grDevices::dev.off()
message(item_name, ": replot written to ", out)
