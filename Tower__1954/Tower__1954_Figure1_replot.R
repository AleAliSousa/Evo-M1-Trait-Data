## Tower__1954_Figure1_replot.R -- visual check of the Figure 1 extraction.
## Reads only the analysis CSV and redraws the log-log scatter in the figure's
## shape: caption brain weights on x, read neurone densities on y, one symbol per
## series, taxa labelled. No refit, no smoothing; the paper's regression lines are
## not redrawn (their intercepts are not printed). Base R only.
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("_replot$", "", tools::file_path_sans_ext(basename(.sp)))
d <- utils::read.csv(file.path(folder, paste0(item_name, ".csv")), stringsAsFactors = FALSE)

pch_for <- function(series, symbol) {
  if (symbol == "cross") 4L else
  if (symbol == "filled circle") 16L else
  if (symbol == "circle with centre point") 10L else 1L
}
pch <- mapply(pch_for, d$series_as_printed, d$plot_symbol)

grDevices::png(file.path(folder, paste0(item_name, "_replot.png")),
               width = 1400, height = 1000, res = 150)
op <- graphics::par(mar = c(4.5, 5, 3, 1.5))
graphics::plot(d$brain_weight_g, d$value / 1000, log = "xy", pch = pch, cex = 1.3,
               xlim = c(0.3, 10000), ylim = c(3, 250),
               xlab = "BRAIN WEIGHT - IN GRAMS",
               ylab = "THOUSANDS OF NEURONES PER CU. MM.",
               main = "Tower 1954, Fig. 1 -- replot of the extracted points")
graphics::text(d$brain_weight_g, d$value / 1000, labels = toupper(d$taxon_as_published),
               pos = 3, cex = 0.62, offset = 0.45)
graphics::legend("topright", bty = "n", cex = 0.8,
                 legend = c("Tower and Elliott ('52a) and present study",
                            "Shariff ('53)", "Sugita ('18a)", "von Economo ('26)"),
                 pch = c(4, 16, 10, 1))
graphics::par(op)
grDevices::dev.off()
message(item_name, "_replot.png written from ", nrow(d), " extracted points")
