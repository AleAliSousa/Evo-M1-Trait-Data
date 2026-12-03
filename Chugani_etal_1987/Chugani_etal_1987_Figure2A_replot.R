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
# Extracted individual cortical lCMRGlc points, panel A only.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Chugani_etal_1987_Figure2A'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
x <- ifelse(d$age_as_printed == 'adult group', 17.3, d$age_years_from_abscissa)
symbols <- c(square = 15, circle = 16, open_circle = 1, triangle = 17)
# Child x positions use the measured source abscissae; Table1 slots are inferred, not patient identities.
# The source encodes adult SEM as symbol height, rather than separate whiskers.
# Center on the caption-linked printed Table2 mean; retain digitized means in the CSV.
adult_symbols <- function(z) {
  z <- z[z$subject_slot == 'Adult', ]
  for (i in seq_len(nrow(z))) {
    h <- z$adult_sem_Table2_umol_min_100g[i]
    ym <- z$adult_mean_Table2_umol_min_100g[i]
    w <- h * diff(par('usr')[1:2]) / diff(par('usr')[3:4]) * par('pin')[2] / par('pin')[1]
    shape <- z$plot_symbol[i]
    if (shape == 'square') rect(17.3-w/2, ym-h/2, 17.3+w/2, ym+h/2, col='black')
    if (shape %in% c('circle', 'open_circle')) {
      theta <- seq(0, 2*pi, length.out=61)
      polygon(17.3+w/2*cos(theta), ym+h/2*sin(theta),
              col=if (shape=='circle') 'black' else 'white')
    }
    if (shape == 'triangle') polygon(17.3+c(-w/2,0,w/2), ym+c(-h/2,h/2,-h/2), col='black')
  }
}
png(file.path(folder, paste0(item, '_replot.png')), width = 1150, height = 750, res = 150)
par(bty = 'l', las = 1, mar = c(5, 5, 2, 1))
plot(NA, xlim = c(0, 18), ylim = c(0, 72), xaxt = 'n',
     xlab = 'Age (years; adult group at right)',
     ylab = 'lCMRGlc (µmol/min/100 g)', main = 'A')
axis(1, at = c(seq(0, 16, 2), 17.3), labels = c(seq(0, 16, 2), 'Adult'))
for (s in names(symbols)) {
  j <- d$plot_symbol == s & d$subject_slot != 'Adult'
  points(x[j], d$lCMRGlc.umol_min_100g[j], pch = symbols[s], cex = 0.8)
}
adult_symbols(d)
  legend('topright', legend = c('Frontal', 'Parietal', 'Temporal', 'Occipital'),
       pch = c(15, 16, 1, 17), bty = 'n', cex = 0.75)
dev.off()
