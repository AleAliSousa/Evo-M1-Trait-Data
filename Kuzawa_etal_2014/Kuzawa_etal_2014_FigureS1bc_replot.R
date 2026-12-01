# Independent visible child points and adult reference lines from 2014 Figure S1b/c.
script <- sub('^--file=', '', grep('^--file=', commandArgs(FALSE), value=TRUE)[1])
folder <- dirname(normalizePath(script))
item <- 'Kuzawa_etal_2014_FigureS1bc'
d <- read.csv(file.path(folder, paste0(item, '.csv')))
refs <- read.csv(file.path(folder, paste0(item, '_adult_lines.csv')))
png(file.path(folder, paste0(item, '_replot.png')), width=1000, height=1200, res=150)
par(mfrow=c(2,1), mar=c(4,5,3,1))
for (p in c('b','c')) {
  z <- d[d$panel==p, ]; a <- refs[refs$panel==p, ]
  plot(z$age_years_from_abscissa, z$glucose_uptake_umol_100g_min,
       pch=1, xlim=c(-0.35,15.4), ylim=c(-1.8,54), xaxs='i', yaxs='i',
       xlab='Age (yrs)', ylab='Glucose uptake (umol/100 g/min)',
       main=paste('Figure S1',p,unique(z$region_as_printed)))
  abline(h=a$glucose_uptake_umol_100g_min, col='brown',
         lty=ifelse(a$line_as_captioned=='adult mean',1,2))
}
dev.off()
