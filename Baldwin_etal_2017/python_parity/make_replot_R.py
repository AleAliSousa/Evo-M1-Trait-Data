import os
OUT='/mnt/workspace/working/bald/build'
LAYOUT={6:('C','D','E'),7:('B','C','D','E'),11:('A','B','C','D'),12:('A','B','C','D')}
DIMS={6:(3,1,2400,900),7:(2,2,1900,1700),11:(2,2,1900,1700),12:(2,2,1900,1800)}
R=r'''## Baldwin_etal_2017_Figure{fig}_replot.R -- visual check of the extracted sites (no extraction, no fitting)
## Reads Baldwin_etal_2017_Figure{fig}.csv only. Each panel is redrawn in mm (2-mm scale bar calibration; y down as printed).
## Movement panels: one point per site; striped (multi-movement) sites as pie glyphs, one wedge per recorded category in
## stripe order; grey X = no movement; letters B/R beside bilateral/repeated sites. Ratio panels: points filled with the
## legend colour of the ratio class (two-colour split for intermediate tiles). Threshold panels: black circles drawn at the
## digitised diameter (mm); open circle = did not measure. Tiles, area borders and labels are not redrawn.
.sp <- local({{
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
}})
folder <- dirname(.sp)
item <- sub("_replot[.]R$", "", basename(.sp))
d <- read.csv(file.path(folder, paste0(item, ".csv")), check.names = FALSE, stringsAsFactors = FALSE, na.strings = "",
              colClasses = c(ratio_class = "character", ratio_interval_low = "character", ratio_interval_high = "character"))
leg <- read.csv(file.path(folder, "reference_tables", "Baldwin_etal_2017_legend_colours.csv"), check.names = FALSE, stringsAsFactors = FALSE)
ratio_leg <- leg[grepl("threshold-ratio legend", leg$legend) & grepl("Fig {rfig}", leg$legend, fixed = TRUE), ]
stopifnot(nrow(d) == {nrow}L)
panels <- c({panels})
xr <- range(d$x_mm, na.rm = TRUE) + c(-0.3, 0.3); yr <- rev(range(d$y_mm, na.rm = TRUE) + c(-0.3, 0.3))
pie_glyph <- function(x, y, cols, r) {{
  n <- length(cols); if (n == 1) {{ symbols(x, y, circles = r, inches = FALSE, add = TRUE, bg = cols, fg = "black"); return(invisible()) }}
  for (k in seq_len(n)) {{
    th <- seq(2 * pi * (k - 1) / n, 2 * pi * k / n, length.out = 20) + pi / 2
    polygon(c(x, x + r * cos(th)), c(y, y - r * sin(th)), col = cols[k], border = NA)
  }}
  symbols(x, y, circles = r, inches = FALSE, add = TRUE, fg = "black")
}}
png(file.path(folder, paste0(item, "_replot.png")), width = {w}, height = {h}, res = 150)
par(mfrow = c({nr}, {nc}), mar = c(4, 4, 3, 1), las = 1)
for (p in panels) {{
  s <- d[d$panel == p, ]
  sites <- s[!duplicated(s$panel_site_id), ]
  plot(NA, xlim = xr, ylim = yr, asp = 1, xlab = "x (mm, from panel origin)", ylab = "y (mm, down)",
       main = paste0("Fig. {fig}", p, " -- ", sites$case_as_published[1], ", ", sites$train[1], " (", sites$panel_role[1], ")"), cex.main = 0.9)
  role <- sites$panel_role[1]
  for (i in seq_len(nrow(sites))) {{
    st <- sites[i, ]; x <- st$x_mm; y <- st$y_mm
    if (st$marker == "no_movement_x") {{ points(x, y, pch = 4, col = "grey45", cex = 0.9, lwd = 1.5); next }}
    if (role == "movement map") {{
      cats <- s[s$panel_site_id == st$panel_site_id, ]
      cols <- cats$category_legend_hex[order(cats$category_order)]
      cols <- cols[!is.na(cols) & nzchar(cols)]
      if (!length(cols)) {{ points(x, y, pch = 4, col = "grey45", cex = 0.9); next }}
      pie_glyph(x, y, cols, 0.13)
      if (st$marker == "unclear") symbols(x, y, circles = 0.19, inches = FALSE, add = TRUE, fg = "red", lwd = 1.2)
      lab <- paste0(ifelse(isTRUE(st$bilateral), "B", ""), ifelse(isTRUE(st$repeated), "R", ""))
      if (nzchar(lab)) text(x + 0.17, y - 0.12, lab, cex = 0.6, font = 2)
    }} else if (role == "threshold ratio map") {{
      cl <- st$ratio_class
      hx <- function(c) if (c %in% ratio_leg$category) ratio_leg$hex[match(c, ratio_leg$category)] else if (c == "not measured (white)") "#FFFFFF" else if (c == "grey tile (no movement)") "#E7E7E7" else "#000000"
      if (grepl("^between", cl)) pie_glyph(x, y, c(hx(st$ratio_interval_low), hx(st$ratio_interval_high)), 0.13)
      else pie_glyph(x, y, hx(cl), 0.13)
      if (st$marker == "unclear") symbols(x, y, circles = 0.19, inches = FALSE, add = TRUE, fg = "red", lwd = 1.2)
    }} else {{
      if (st$marker == "threshold_circle") symbols(x, y, circles = st$threshold_diameter_mm / 2, inches = FALSE, add = TRUE, bg = "black", fg = "black")
      else if (st$marker == "open_circle_did_not_measure") symbols(x, y, circles = 0.09, inches = FALSE, add = TRUE, fg = "black", lwd = 1.5)
      else points(x, y, pch = 63, col = "red")
    }}
  }}
  segments(xr[1] + 0.2, yr[1] - 0.25, xr[1] + 2.2, yr[1] - 0.25, lwd = 3); text(xr[1] + 1.2, yr[1] - 0.45, "2 mm", cex = 0.7)
}}
dev.off()
'''
NROW={6:164,7:381,11:218,12:248}
for fig,pl in LAYOUT.items():
    nr,nc,w,h=DIMS[fig]
    txt=R.format(fig=fig,rfig={6:'6E',7:'7D/E'}.get(fig,'NA'),nrow=NROW[fig],panels=', '.join(f'"{p}"' for p in pl),w=w,h=h,nr=nr,nc=nc)
    open(os.path.join(OUT,f'Baldwin_etal_2017_Figure{fig}_replot.R'),'w',encoding='utf-8').write(txt)
print('ok')
