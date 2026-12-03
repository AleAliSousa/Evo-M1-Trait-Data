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
d <- figure_read_csv(file.path(dir, 'Shultz_Dunbar_2010_Figure1.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Shultz_Dunbar_2010_Figure1_replot.png'), width = 950, height = 930, res = 125)
ss <- unique(d$task_legend)
pch <- setNames(c(18,3,2,8,1,4,25,16),c('Delay','Detour','Displace','LS','Oddity','Reversal','Reverse','String'))
cols <- ifelse(d$task_legend %in% c('Delay','Reversal'),'grey55','black')
plot(d$log10_hippocampus_digitized,d$ability_digitized,pch=pch[d$task_legend],
     col=cols,bg='black',xaxt='n', yaxt='n', xaxs='i', yaxs='i', xlim=c(2.17,3.84),ylim=c(-.08,1.58),
     xlab='log10 hippocampus volume (mm3)',ylab='Ability (author plotted scale)',
     main='Shultz & Dunbar 2010, Fig. 1')
axis(1, at=seq(2.4,3.6,.3))
axis(2, at=seq(0,1.4,.2), las=1)
# Approximate published line read from the page; see pixel anchors beside the item.
source(file.path(dir, "..", "_helpers", "figure_reference_lines.R"))
draw_figure_reference_lines(file.path(dir, "reference_tables",
                                      "Shultz_Dunbar_2010_Figure1_reference_lines.csv"))
points(d$log10_hippocampus_digitized,d$ability_digitized,pch=pch[d$task_legend],bg='black',col=cols)
legend('bottomright',legend=ss,pch=pch[ss],bty='n',cex=.7)
dev.off()
