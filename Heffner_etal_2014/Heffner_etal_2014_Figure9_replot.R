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
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', grep('^--file=', args, value = TRUE)[1])
dir <- dirname(normalizePath(script))
d <- figure_read_csv(file.path(dir, 'Heffner_etal_2014_Figure9.csv'), stringsAsFactors = FALSE)
labels <- read.csv(file.path(dir, 'Heffner_etal_2014_Figure9_snapshot.csv'))
values <- d$localization_threshold_deg[match(labels$label_as_printed, d$label_as_printed)]
stopifnot(!anyNA(values))
# Read the displaced label position on the same (logarithmic) scale as its tick.
o <- order(labels$px_attach_row)
label_y <- exp(approx(labels$px_attach_row[o], log(values[o]),
                      xout = labels$px_label_row, rule = 2)$y)
png(file.path(dir, 'Heffner_etal_2014_Figure9_replot.png'), width=960, height=1250, res=150)
par(mar=c(1, 0.5, 3, 0.5))
plot(NA, xlim=c(-1,1), ylim=c(.85,205), log='y', axes=FALSE, xlab='', ylab='',
     main='Noise localization (minimum audible angle)')
rect(-.085, .92, .085, 197, col='grey90')
ticks <- c(1, 5, 10, 20, 50, 100, 180)
text(0, ticks, paste0(ticks, '°'), cex=.83)
side <- ifelse(grepl('left', labels$scale_side), -1, 1)
segments(side*.085, values, side*.15, values)
segments(side*.15, values, side*.18, label_y)
for (side_value in c(-1,1)) {
  j <- side == side_value
  text(side_value*.19, label_y[j], labels$label_as_printed[j],
       adj=if (side_value < 0) 1 else 0, cex=.77)
}
dev.off()
