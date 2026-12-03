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
# Independent visible child points and adult reference lines from 2014 Figure S1b/c.
script <- sub('^--file=', '', grep('^--file=', commandArgs(FALSE), value=TRUE)[1])
folder <- dirname(normalizePath(script))
item <- 'Kuzawa_etal_2014_FigureS1bc'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')))
refs <- figure_read_csv(file.path(folder, paste0(item, '_adult_lines.csv')))
png(file.path(folder, paste0(item, '_replot.png')), width=1000, height=1200, res=150)
par(bty="l", las=1, mfrow=c(2,1), mar=c(4,5,3,1))
for (p in c('b','c')) {
  z <- d[d$panel==p, ]; a <- refs[refs$panel==p, ]
  plot(z$age_years_from_abscissa, z$glucose_uptake_umol_100g_min,
       pch=1, cex=.65, xaxt="n", xlim=c(-0.35,15.4), ylim=c(-1.8,54), xaxs='i', yaxs='i',
       xlab='Age (yrs)', ylab='Glucose uptake (umol/100 g/min)',
       main=paste('Figure S1',p,unique(z$region_as_printed)))
  axis(1, at=c(0,5,10,15))
  abline(h=a$glucose_uptake_umol_100g_min, col='firebrick3',
         lty=ifelse(a$line_as_captioned=='adult mean',1,2))
}
dev.off()
