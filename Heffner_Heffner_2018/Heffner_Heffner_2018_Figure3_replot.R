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
# Secondary source scatter, using the piecewise calibrated extracted values.
args <- commandArgs(trailingOnly = FALSE)
script <- sub('^--file=', '', args[grep('^--file=', args)][1])
folder <- dirname(normalizePath(script))
item <- 'Heffner_Heffner_2018_Figure3'
d <- figure_read_csv(file.path(folder, paste0(item, '.csv')), check.names = FALSE)
png(file.path(folder, paste0(item, '_replot.png')), width = 1050, height = 750, res = 150)
par(bty = "l", las = 1, mar = c(5, 5, 2, 3))
plot(d$width_field_best_vision_deg, d$sound_localization_threshold_deg,
     log = 'xy', xlim = c(0.6, 220), ylim = c(0.8, 40), pch = 1, axes = FALSE, xaxs="i", yaxs="i",
     xlab = 'Width of field of best vision (degrees)',
     ylab = 'Sound-localization threshold (degrees)')
axis(1, at = c(1, 3, 10, 30, 100, 180, 200), labels = c("1", "3", "10", "30", "100", "", "200"))
axis(2, at = c(1, 3, 6, 10, 20, 30, 40), labels = c(1, 3, 6, 10, 20, 30, 40), las = 1)
# Approximate published line read from the page; see pixel anchors beside the item.
source(file.path(folder, "..", "_helpers", "figure_reference_lines.R"))
draw_figure_reference_lines(file.path(folder, "reference_tables",
                                      "Heffner_Heffner_2018_Figure3_reference_lines.csv"), lwd=2)
points(d$width_field_best_vision_deg, d$sound_localization_threshold_deg, pch = 21, bg = "white")
# Printed label layout, in relative panel coordinates; leaders terminate on the CSV values.
layout <- data.frame(
  name = c("human","Japanese macaque","cat","dog","pig","Virginia opossum",
           "ferret","least weasel","Egyptian fruit bat","Jamaican fruit bat",
           "straw-colored fruit bat","greater spear-nosed bat","Norway rat",
           "grasshopper mouse","marmot","hamster","short-tailed fruit bat",
           "domestic mouse","cattle","big brown bat","chinchilla","gerbil"),
  x = c(.06,.22,.32,.38,.47,.60,.46,.44,.53,.63,.69,.73,.79,.70,.77,.88,.91,.77,.94,.98,.97,.99),
  y = c(.13,.49,.41,.55,.34,.29,.61,.68,.75,.54,.64,.49,.70,.85,.91,.84,.59,.97,.94,.66,.77,.88))
layout <- layout[match(d$label_as_printed, layout$name), ]
stopifnot(!anyNA(layout))
xx <- grconvertX(layout$x, "npc", "user")
yy <- grconvertY(layout$y, "npc", "user")
segments(d$width_field_best_vision_deg, d$sound_localization_threshold_deg,
         xx, yy, col="grey60", lwd=.7)
text(xx, yy, layout$name, cex=.58, xpd=NA)
dev.off()
