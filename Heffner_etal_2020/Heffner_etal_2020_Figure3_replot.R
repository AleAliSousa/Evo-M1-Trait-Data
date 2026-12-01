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
d <- figure_read_csv(file.path(dir, 'Heffner_etal_2020_Figure3.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_etal_2020_Figure3_replot.png'), width = 1300, height = 820, res = 125)
shapes <- c(circle=21,square=22,triangle=24,diamond=23,star=8)
bg <- c(black='black',grey='grey70',white='white')[d$source_marker_fill]
plot(d$functional_interaural_distance_us,d$high_freq_hearing_limit_60dB_kHz,
     log='xy',pch=shapes[d$source_marker_shape],bg=bg,cex=.9,
     xlim=c(35,4000),ylim=c(4.5,200),xlab='Functional interaural distance (microseconds)',
     ylab='High-frequency hearing limit at 60 dB SPL (kHz)',main='Heffner et al. 2020, Fig. 3')
legend('topright',legend=c('circle','bat','subterranean','rabbit','aquatic'),
       pch=c(21,22,23,8,24),pt.bg='white',bty='n',cex=.7)
dev.off()
