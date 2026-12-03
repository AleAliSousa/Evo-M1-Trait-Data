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
d <- figure_read_csv(file.path(dir, 'Hutsler_etal_2005_Figure3.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Hutsler_etal_2005_Figure3_replot.png'), width=1380, height=1150, res=145)
par(mfrow=c(2,1), mar=c(7,5,2,1), mgp=c(3,.7,0))
# The paper orders species differently in its absolute and proportional panels.
order_b <- c('Human','Gorilla','Chimp.','Sq.Mon.','Rh.Mac.','Ferret','Cat','Dog',
             'Rat','Mouse','Capy.','Wdc.','G.Pig','Por.')
short <- c('Human','Gorilla','Chimp.','Rh.Mac.','Sq.Mon.','Dog','Ferret','Cat',
           'Wdc.','Por.','Capy.','Rat','G.Pig','Mouse')
for (panel in c('A','B')) {
  idx <- if (panel == 'A') seq_len(nrow(d)) else match(order_b, short)
  z <- d[idx, ]
  absolute <- panel == 'A'
  total <- if (absolute) z$total_cortical_thickness_um else rep(100, nrow(z))
  deep <- if (absolute) z$infragranular_V_VI_thickness_um else 100*z$infragranular_V_VI_proportion
  upper <- if (absolute) z$supragranular_II_III_thickness_um else 100*z$supragranular_II_III_proportion
  remaining <- total - deep - upper
  stopifnot(all(remaining >= 0))
  barplot(rbind(deep, remaining, upper), names.arg=short[idx], las=2,
          col=c('grey65','white','black'), ylim=c(0, if (absolute) 3000 else 100),
          ylab=if (absolute) 'Absolute thickness (µm)' else 'Proportional thickness (%)',
          main=paste(panel, '   V/VI (grey), combined remaining layers (white), II/III (black)'))
}
dev.off()
