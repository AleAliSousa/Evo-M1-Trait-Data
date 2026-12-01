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
png(file.path(dir, 'Hutsler_etal_2005_Figure3_replot.png'), width = 1300, height = 820, res = 125)
par(mfrow=c(1,2),mar=c(10,4,3,1))
z <- d # item table retains the source's species order
barplot(z$total_cortical_thickness_um,names.arg=z$common_name_printed,las=2,ylab='Total thickness (micrometres)',main='Absolute thickness',col='grey70')
plot(c(1,nrow(z)),c(0,1),type='n',xaxt='n',xlab='',ylab='Proportion of total',main='Extracted laminar groups')
axis(1,at=seq_len(nrow(z)),labels=z$common_name_printed,las=2,cex.axis=.65)
points(seq_len(nrow(z)),z$supragranular_II_III_proportion,pch=16,col='steelblue4')
points(seq_len(nrow(z)),z$infragranular_V_VI_proportion,pch=17,col='firebrick3')
legend('topright',legend=c('II/III','V/VI'),pch=c(16,17),col=c('steelblue4','firebrick3'),bty='n',cex=.65)
dev.off()
