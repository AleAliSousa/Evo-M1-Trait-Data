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
d <- figure_read_csv(file.path(dir, 'Koay_etal_1998_b_Figure9.csv'), stringsAsFactors = FALSE)
png(file.path(dir, 'Koay_etal_1998_b_Figure9_replot.png'), width = 980, height = 780, res = 125)
p <- ifelse(d$point_drawn_as=='disc',16,NA)
plot(d$width_of_field_of_best_vision_deg,d$sound_localization_threshold_deg,log='xy',bty='l',las=1,pch=p,xlab='Width of field of best vision (degrees)',ylab='Sound-localization threshold (degrees)',main='Koay et al. 1998, Fig. 9')
# Approximate published line read from the page; see pixel anchors beside the item.
source(file.path(dir, "..", "_helpers", "figure_reference_lines.R"))
draw_figure_reference_lines(file.path(dir, "reference_tables",
                                      "Koay_etal_1998_b_Figure9_reference_lines.csv"))
points(d$width_of_field_of_best_vision_deg,d$sound_localization_threshold_deg,pch=p)
z <- d$point_drawn_as=='numeral'
text(d$width_of_field_of_best_vision_deg[z],d$sound_localization_threshold_deg[z],labels=d$caption_key_label[z],cex=.65)
dev.off()
