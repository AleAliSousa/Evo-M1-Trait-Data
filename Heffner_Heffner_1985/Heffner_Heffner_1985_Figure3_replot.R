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
d <- figure_read_csv(file.path(dir, 'Heffner_Heffner_1985_Figure3.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_Heffner_1985_Figure3_replot.png'), width = 1300, height = 820, res = 125)
d <- subset(d, is.finite(frequency_khz) & is.finite(value_db_spl))
freq <- ifelse(grepl('digitised', d$frequency_basis),
               d$frequency_khz_digitised, d$frequency_khz)
plot(NA, xlim = c(0.013, 80), ylim = c(-20, 90), log = 'x', xaxt = 'n',
     bty = 'l', las = 1, xlab = 'Frequency (kHz)', ylab = 'Intensity (dB re 20 µN/m²)',
     main = 'Least Weasel')
ticks <- 2^(-6:6)
axis(1, at = ticks, labels = c(".016",".031",".062",".125",".250",".500","1","2","4","8","16","32","64"))
for (s in unique(d$series_as_printed)) {
  j <- which(d$series_as_printed == s)
  j <- j[order(freq[j])]
  if (s == 'mean (line)') {
    lines(freq[j], d$value_db_spl[j], type = 'o', pch = 16, cex = 0.55)
  } else if (s == 'background noise (dots)') {
    points(freq[j], d$value_db_spl[j], pch = 16, cex = 0.45)
  } else {
    text(freq[j], d$value_db_spl[j], labels = s, cex = 0.8)
  }
}
dev.off()
