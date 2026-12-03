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
d <- figure_read_csv(file.path(dir, 'Heffner_etal_1994_c_Figure7.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Heffner_etal_1994_c_Figure7_replot.png'), width = 980, height = 780, res = 125)
plot(d$interaural_distance_us,d$localization_threshold_deg,log='xy',bty='l',las=1,pch=NA,xlab='Interaural distance (microseconds)',ylab='Localization threshold (degrees)',main='Heffner et al. 1994, Fig. 7 left panel')
# Approximate published line read from the page; see pixel anchors beside the item.
source(file.path(dir, "..", "_helpers", "figure_reference_lines.R"))
draw_figure_reference_lines(file.path(dir, "reference_tables",
                                      "Heffner_etal_1994_c_Figure7_reference_lines.csv"))
text(d$interaural_distance_us,d$localization_threshold_deg,labels=d$species_code_as_published,cex=.8)
dev.off()
