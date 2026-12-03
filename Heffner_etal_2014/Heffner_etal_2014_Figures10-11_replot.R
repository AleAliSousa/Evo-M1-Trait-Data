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
d <- figure_read_csv(file.path(dir, 'Heffner_etal_2014_Figures10-11.csv'), stringsAsFactors = FALSE)
labels <- read.csv(file.path(dir, 'Heffner_etal_2014_Figures10-11_snapshot.csv'))
png(file.path(dir, 'Heffner_etal_2014_Figures10-11_replot.png'), width=1850, height=1300, res=145)
par(mfrow=c(1,2), mar=c(1,.5,3,.5))
for (fig in c('Figure 10', 'Figure 11')) {
  z <- labels[labels$figure == fig, ]
  angular <- fig == 'Figure 10'
  log_axis <- if (angular) '' else 'y'
  lim <- if (angular) c(0,35) else c(40,4000)
  ticks <- if (angular) seq(0,35,5) else c(50,100,200,500,1000,2000,4000)
  title <- if (angular) 'Sound localization threshold (degrees)' else 'Functional interaural distance (µs)'
  plot(NA, xlim=c(-1,1), ylim=lim, log=log_axis, axes=FALSE, xlab='', ylab='', main=title)
  rect(-.085, min(lim), .085, max(lim), col='grey90')
  text(0, ticks, ticks, cex=.75)
  # A source label may name multiple species sharing one tick.
  members <- strsplit(z$label_as_printed, ', *')
  values <- if (angular) d$sound_localization_threshold_deg else d$functional_interaural_distance_us
  vals <- vapply(members, function(m) {
    hit <- match(m, d$species_as_published)
    if (all(is.na(hit))) return(NA_real_)
    values[na.omit(hit)[1]]
  }, numeric(1))
  # Use the original row for labels abbreviated or footnoted differently in the species table.
  vals[is.na(vals)] <- z$value[is.na(vals)]
  o <- order(z$px_attach_row)
  scaled <- if (angular) vals else log(vals)
  yy <- approx(z$px_attach_row[o], scaled[o], xout=z$px_label_row, ties=mean, rule=2)$y
  if (!angular) yy <- exp(yy)
  side <- ifelse(grepl('both', z$cue_group), -1, 1)
  segments(side*.085, vals, side*.15, vals)
  segments(side*.15, vals, side*.18, yy)
  first <- match(vapply(members, '[', character(1), 1), d$species_as_published)
  font <- ifelse(side < 0, 1, ifelse(grepl('italic', d$printed_type_style[first]), 4, 2))
  for (side_value in c(-1,1)) {
    j <- side == side_value
    text(side_value*.19, yy[j], z$label_as_printed[j],
         adj=if (side_value < 0) 1 else 0, font=font[j], cex=.72)
  }
}
dev.off()
