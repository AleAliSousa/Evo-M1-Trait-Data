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
d <- figure_read_csv(file.path(dir, 'Heffner_etal_2003_Figure5.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_etal_2003_Figure5_replot.png'), width = 980, height = 780, res = 125)
symbol <- ifelse(d$marker_type=='open circle',1,
                 ifelse(d$marker_type=='open triangle',2,16))
plot(d$functional_interaural_distance_us,d$highest_audible_frequency_60dB_kHz,
     log='xy',xlim=c(32,4500),ylim=c(5,160),bty='l',las=1,type='n',xlab='Functional interaural distance (microseconds)',
     ylab='Highest audible frequency at 60 dB SPL (kHz)',main='Heffner et al. 2003, Fig. 5')
# Approximate published line read from the page; see pixel anchors beside the item.
source(file.path(dir, "..", "_helpers", "figure_reference_lines.R"))
draw_figure_reference_lines(file.path(dir, "reference_tables",
                                      "Heffner_etal_2003_Figure5_reference_lines.csv"), lwd=2.2)
points(d$functional_interaural_distance_us,d$highest_audible_frequency_60dB_kHz,pch=symbol)
dev.off()
