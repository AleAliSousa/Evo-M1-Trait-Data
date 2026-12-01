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
# Replot the frozen contour geometry carried in the item CSV. No segmentation rerun.
a <- grep('^--file=', commandArgs(FALSE), value=TRUE)
folder <- dirname(normalizePath(sub('^--file=', '', a[1])))
item <- 'Heffner_etal_2007_Figure4'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names=FALSE)
loops <- function(s, scale) {
  parts <- lapply(strsplit(s, '|', fixed=TRUE)[[1]], function(loop) {
    pts <- do.call(rbind, lapply(strsplit(loop, ';', fixed=TRUE)[[1]], function(x)
      as.numeric(strsplit(x, ',', fixed=TRUE)[[1]])))
    rbind(cbind(pts[,1]/scale, -pts[,2]/scale), c(NA_real_,NA_real_))
  })
  out <- do.call(rbind, parts)
  out[-nrow(out), , drop=FALSE]
}
png(file.path(folder, paste0(item, '_replot.png')), width=1400, height=800, res=160)
par(mfrow=c(1,2), mar=c(3,1,3,1))
for (i in seq_len(nrow(d))) {
  scale <- d$scale_bar_px[i]
  outline <- loops(d$trace_outline_xy_px[i], scale)
  xr <- range(outline[,1], na.rm=TRUE); yr <- range(outline[,2], na.rm=TRUE)
  plot(NA, xlim=xr+c(-.12,.12)*diff(xr), ylim=yr+c(-.2,.06)*diff(yr),
       asp=1, axes=FALSE, xlab='', ylab='', main=d$species_as_published[i])
  for (zone in c('outline','ge25','ge50','ge75','optic_disc')) {
    xy <- loops(d[[paste0('trace_',zone,'_xy_px')]][i], scale)
    color <- c(outline='white', ge25='grey90', ge50='grey70', ge75='black', optic_disc='white')[zone]
    polypath(xy[,1], xy[,2], col=color, border='grey25', lwd=.7, rule='evenodd')
  }
  ybar <- yr[1]-.12*diff(yr)
  segments(xr[1], ybar, xr[1]+1, ybar, lwd=3)
  text(xr[1]+.5, ybar-.06*diff(yr), '1 mm', cex=.85)
  mtext('Light grey ≥25%; mid grey ≥50%; black ≥75%', side=1, line=1, cex=.67)
}
dev.off()
