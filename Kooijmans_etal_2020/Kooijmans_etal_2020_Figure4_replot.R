# Visual check of the extracted CSV; base R only. No extraction or data writes.
# Run from the repository root: Rscript Kooijmans_etal_2020/Kooijmans_etal_2020_Figure4_replot.R
# Also supports source(".../Kooijmans_etal_2020_Figure4_replot.R").
# Four bar panels as in Figure 4 (A mouse, B macaque; subpanel I PV/CB/CR on 0-0.3, subpanel II coexpressing classes
# on 0-0.05) with the read SEM endpoints; bars that were not visible (empty value) are not drawn.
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

  colours <- c("PV" = "#007F40", "CB" = "#FF6766", "CR" = "#00407E", "PV+CB" = "#FDFF67", "CB+CR" = "#6865FE",
    "CR+PV" = "#66CCFD", "CB+CR+PV" = "#B3B3B3")
  layers <- c("I", "II/III", "IV", "V", "VI")
  classes <- list(I = c("PV", "CB", "CR"), II = c("PV+CB", "CB+CR", "CR+PV", "CB+CR+PV"))
  png(file.path(folder, paste0(item_name, "_replot.png")), width = 2000, height = 900, res = 130)
  on.exit(dev.off())
  par(mfcol = c(2, 2), mar = c(3.2, 4.5, 2.2, 1), oma = c(0, 0, 1.5, 0))
  for (sp in c("Mouse", "Macaque")) for (sub in c("I", "II")) {
    cl <- classes[[sub]]
    pick <- function(col) sapply(layers, function(l) sapply(cl, function(k)
      d[[col]][d$species_as_published == sp & d$subpanel == sub & d$class_as_published == k & d$layer == l]))
    m <- pick("value"); up <- pick("sem_upper_endpoint"); lo <- pick("sem_lower_endpoint")
    x <- barplot(m, beside = TRUE, col = colours[cl], ylim = c(0, if (sub == "I") 0.3 else 0.05),
                 names.arg = layers, las = 1, ylab = "Fraction of cells",
                 main = paste0(if (sp == "Mouse") "A  " else "B  ", sp, "   ", sub), cex.main = 1)
    both <- !is.na(up) & !is.na(lo)
    only_up <- !is.na(up) & is.na(lo)
    if (any(both)) arrows(x[both], lo[both], x[both], up[both], angle = 90, code = 3, length = 0.025)
    if (any(only_up)) arrows(x[only_up], m[only_up], x[only_up], up[only_up], angle = 90, code = 2, length = 0.025)
    legend("topright", legend = cl, fill = colours[cl], horiz = TRUE, bty = "n", cex = 0.8)
  }
  mtext(paste("Kooijmans et al. 2020 Fig. 4 replot: read bar means +/- SEM endpoints (SEM across sections, caption);",
              "bars not visible omitted; lower caps hidden in the baseline not drawn."), outer = TRUE, cex = 0.8)
})
