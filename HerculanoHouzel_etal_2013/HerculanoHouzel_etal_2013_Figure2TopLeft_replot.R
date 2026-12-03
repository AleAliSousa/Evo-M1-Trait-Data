# Figure 2, top-left panel. The item CSV contains one mean per cortical area.
script <- grep("^--file=", commandArgs(FALSE), value = TRUE)
folder <- dirname(normalizePath(sub("^--file=", "", script)))
item <- "HerculanoHouzel_etal_2013_Figure2TopLeft"
points <- read.csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE)
key <- read.csv(file.path(folder, "reference_tables", "Figure2TopLeft_area_key.csv"))
marker <- c(circle = 16, diamond = 18)[key$marker[match(points$region, key$region)]]
stopifnot(!anyNA(marker))

png(file.path(folder, paste0(item, "_replot.png")), width = 930, height = 715, res = 115)
par(mar = c(4.5, 4.5, 1, 3))
volume <- points[["vol mm^3"]]
plot(points$neurones, volume, pch = marker, xlab = "Neurons",
     ylab = expression(Volume~(mm^3)), xlim = c(0, 700000), ylim = c(0, 8),
     xaxs = "i", yaxs = "i", axes = FALSE)
axis(1, at = seq(0, 700000, 100000), labels = c("0", "100000", "", "300000", "", "500000", "", "700000"))
axis(2, at = 0:8, las = 1)
box()
# Approximate published line read from the page; see pixel anchors beside the item.
source(file.path(folder, "..", "_helpers", "figure_reference_lines.R"))
draw_figure_reference_lines(file.path(folder, "reference_tables",
                                      "HerculanoHouzel_etal_2013_Figure2TopLeft_reference_lines.csv"))
points(points$neurones, volume, pch = marker)
# Place labels either side of crowded points as in the published panel.
side <- rep(4, nrow(points))
side[points$region %in% c("orb", "pir", "m", "S1f")] <- 2
side[points$region %in% c("ect", "S2", "ins")] <- 3
side[points$region %in% c("fr", "V2L", "S1l", "rs")] <- 1
text(points$neurones, volume, labels = points$region, pos = side, offset = 0.4, cex = 0.8)
invisible(dev.off())
