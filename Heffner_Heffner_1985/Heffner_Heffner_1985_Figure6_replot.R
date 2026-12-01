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
d <- figure_read_csv(file.path(dir, 'Heffner_Heffner_1985_Figure6.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_Heffner_1985_Figure6_replot.png'), width = 1300, height = 820, res = 125)
hi <- d[d$measure=='audible_freq_high_60dB_khz',]
lo <- d[d$measure=='audible_freq_low_60dB_khz',]
j <- match(hi$label_as_printed,lo$label_as_printed)
plot(hi$value_khz,lo$value_khz[j],log='xy',xlab='High-frequency limit (kHz)',ylab='Low-frequency limit (kHz)',pch=NA,main='Heffner & Heffner 1985, Fig. 6')
text(hi$value_khz,lo$value_khz[j],labels=hi$label_as_printed,cex=.65)
dev.off()
