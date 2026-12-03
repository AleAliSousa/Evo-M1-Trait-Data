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
# Replot the extracted Figure 6 points without rerunning digitisation or fits.
args <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (length(args) != 1L) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", args[[1]])))
item <- "Koay_etal_1998_a_Figure6"
d <- figure_read_csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE,
              stringsAsFactors = FALSE)
x <- as.numeric(d$functional_interaural_distance_us)
y <- as.numeric(d$high_freq_hearing_limit_60dB_kHz)
keep <- is.finite(x) & is.finite(y) & x > 0 & y > 0
symbol <- c(filled_circle = 16, open_circle_bat = 1,
            filled_triangle_subterranean = 17, open_triangle_marine = 2)
png(file.path(folder, paste0(item, "_replot.png")), width = 1200, height = 900,
    res = 150)
par(bty = 'l', las = 1, xaxs = 'i', yaxs = 'i', mar = c(5, 5, 3, 2))
plot(x[keep], y[keep], type = "n", log = "xy", xlim = c(35, 4000),
     ylim = c(5, 160), xaxt = "n", yaxt = "n",
     xlab = "Functional interaural distance (µs)",
     ylab = "High-frequency hearing limit at 60 dB SPL (kHz)",
     main = "Koay et al. 1998a — Figure 6 extracted points")
axis(1, at = c(40, 50, 80, 100, 200, 300, 500, 1000, 2000, 4000))
axis(2, at = c(5, 8, 10, 20, 40, 60, 80, 100, 160), las = 1)
# Approximate published line read from the page; see pixel anchors beside the item.
source(file.path(folder, "..", "_helpers", "figure_reference_lines.R"))
draw_figure_reference_lines(file.path(folder, "reference_tables",
                                      "Koay_etal_1998_a_Figure6_reference_lines.csv"))
for (i in which(keep)) {
  points(x[i], y[i], pch = symbol[[d$marker[i]]], cex = 0.8)
  text(x[i], y[i], labels = d$figure_id[i], pos = 3, offset = 0.25, cex = 0.43)
}
legend("topright", legend = c("other mammals", "bats", "subterranean", "marine"),
       pch = symbol[c("filled_circle", "open_circle_bat",
                      "filled_triangle_subterranean", "open_triangle_marine")],
       bty = "n", cex = 0.8)
dev.off()
cat(item, ": ", sum(keep), " plotted points\n", sep = "")
