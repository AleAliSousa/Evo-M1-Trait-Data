# Visual check of the extracted CSV; base R only. No extraction or data writes.
# Run from the repository root: Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure6_replot.R
# Also supports source(".../Kooijmans_etal_2020_Figure6_replot.R").
# Six profile panels as in Figure 6 A-B (Mouse, Mouse 1, Mouse 2; Macaque, Monkey A, Monkey R): PV, CB and CR mean
# lines through the read vertices (gaps where a vertex was hidden); layer-boundary ticks and layer labels from the
# CSV's layer_position. Not drawn: coexpression lines, SEM bands, panel C (not read).
local({
  script <- local({
    for (i in rev(seq_len(sys.nframe()))) {
      p <- sys.frame(i)$ofile
      if (!is.null(p)) return(normalizePath(p))
    }
    a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
    if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
    stop("Run the saved script with Rscript or source().")
  })
  folder <- dirname(script)
  item_name <- sub("_replot[.]R$", "", basename(script))
  d <- utils::read.csv(file.path(folder, paste0(item_name, ".csv")), stringsAsFactors = FALSE,
    check.names = FALSE, fileEncoding = "UTF-8")

  colours <- c("PV" = "#00874F", "CB" = "#FA8078", "CR" = "#005591")
  png(file.path(folder, paste0(item_name, "_replot.png")), width = 2000, height = 1100, res = 130)
  on.exit(dev.off())
  par(mfrow = c(2, 3), mar = c(4, 4.5, 2.2, 1), oma = c(0, 0, 1.5, 0))
  for (p in c("Mouse", "Mouse 1", "Mouse 2", "Macaque", "Monkey A", "Monkey R")) {
    s <- d[d$profile_as_published == p, ]
    n <- s$n_intervals[1]
    plot(NA, xlim = c(0, n), ylim = c(0, if (startsWith(p, "Mouse")) 0.2 else 0.1), xaxt = "n", las = 1,
         xlab = "Layer", ylab = "Fraction CBP-IR", main = p)
    v <- s[s$class_as_published == "PV", ]
    on <- startsWith(v$layer_position, "on the")
    axis(1, at = c(0, v$vertex_k[on], n), labels = FALSE)
    bl <- sub("^on the (.*) boundary tick$", "\\1", v$layer_position[on])     # e.g. "I|II/III"
    edges <- c(0, v$vertex_k[on], n)
    axis(1, at = (head(edges, -1) + tail(edges, -1)) / 2, labels = c(sub("[|].*$", "", bl[1]), sub("^.*[|]", "", bl)),
         tick = FALSE)
    for (cl in c("PV", "CB", "CR")) {
      r <- s[s$class_as_published == cl, ]
      r <- r[order(r$vertex_k), ]
      lines(r$vertex_k, r$value, col = colours[[cl]], lwd = 2)
      points(r$vertex_k, r$value, col = colours[[cl]], pch = 16, cex = 0.6)
    }
    if (p %in% c("Mouse", "Macaque")) legend("topright", legend = names(colours), col = colours, lwd = 2, bty = "n")
  }
  mtext(paste("Kooijmans et al. 2020 Fig. 6 A-B replot: read mean-line vertices (gaps = hidden vertices);",
              "SEM bands, coexpression lines and panel C not read."), outer = TRUE, cex = 0.8)
})
