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
# Three source panels, using the extracted item rows without fitting lines.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Carlo_Stevens_2013_Figure2'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
d <- d[order(d$point_id), ]
symbols <- c(mouse = 1, rat = 0, cat = 2, monkey = 5)
cols <- c('cells_per_mm2', 'neurons_per_mm2', 'glia_per_mm2')
titles <- c('A  All cells', 'B  Neurons', 'C  Glia')
png(file.path(folder, paste0(item, '_replot.png')), width = 850, height = 1500, res = 150)
par(bty = "l", las = 1, xaxs = "i", yaxs = "i", mfrow = c(3, 1), mar = c(4, 5, 2, 1), oma = c(1, 0, 0, 0))
for (i in seq_along(cols)) {
  plot(NA, xlim = c(0, 3), ylim = c(0, 200),
       xlab = 'Cortical thickness (mm)',
       ylab = paste(c('Cells', 'Neurons', 'Glia')[i], 'under 1 mm² (thousands)'), main = titles[i])
  # Published coefficients, Fig. 2 caption (p. 1489), on the plotted thousands scale.
  abline(a = c(121, 94, 23)[i], b = c(18.8, -2.7, 21.1)[i],
         col = "grey45", lty = if (i == 2) 2 else 1)
  # The solid horizontal in B is the 94.0 thousand mean reported on p. 1490.
  if (i == 2) abline(h = 94, col = "grey35")
  for (s in names(symbols)) {
    j <- d$species_as_published == s
    points(d$cortical_thickness_mm[j], d[[cols[i]]][j] / 1000,
           pch = symbols[s], cex = 1.15)
  }
  legend(if (i == 1) 'bottomright' else 'topleft', legend = names(symbols), pch = symbols,
                     bty = 'n', cex = 0.8)
}
dev.off()
