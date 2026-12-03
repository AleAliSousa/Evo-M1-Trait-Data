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
# Visual check of the extracted CSV; base R only. No extraction or data writes.
# Run from the repository root: Rscript Itoh_etal_2001/Itoh_etal_2001_Figure2_replot.R
# Also supports source(".../Itoh_etal_2001_Figure2_replot.R").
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
  d <- figure_read_csv(file.path(folder, paste0(item_name, ".csv")))

  # Match physical bar order in the source (different from its legend order).
  groups <- c("WT", "TRalphaPV/+", "TRbetaPV/PV")
  regions <- unique(d$region_as_published[order(d$source_structure_order)])
  rows <- lapply(groups, function(g)
    match(regions, d$region_as_published[d$genotype == g]))
  means <- t(sapply(seq_along(groups), function(j)
    d$mean_umol_g_min[d$genotype == groups[j]][rows[[j]]]))
  upper <- t(sapply(seq_along(groups), function(j)
    d$upper_error_endpoint_umol_g_min[d$genotype == groups[j]][rows[[j]]]))

  png(file.path(folder, paste0(item_name, "_replot.png")),
      width = 2000, height = 1100, res = 140)
  on.exit(dev.off())
  par(mar = c(14, 5, 4, 1))
  colours <- c("grey65", "black", "black")
  hatch <- c(NA, NA, 24)
  wt <- d[d$genotype == "WT", ][match(regions, d$region_as_published[d$genotype == "WT"]), ]
  starts <- c(TRUE, tail(wt$anatomical_group_as_published, -1) != head(wt$anatomical_group_as_published, -1))
  gaps <- matrix(0, nrow = 3, ncol = length(regions))
  gaps[1, ] <- ifelse(starts, 2.5, 0.55)
  x <- barplot(means, beside = TRUE, col = colours, density = hatch, space = as.vector(gaps), border = "black",
               ylim = c(0, 1.2), names.arg = rep("", length(regions)),
               ylab = "Local cerebral glucose utilization (µmol/g/min)",
               main = "")
  arrows(x, means, x, upper, angle = 90, code = 2, length = 0.025)
  text(colMeans(x), -0.025, regions, srt = 55, adj = 1, xpd = NA, cex = 0.85)
  text(colMeans(x), apply(upper, 2, max) + .025,
       labels = paste(wt$alpha_pct_as_printed, wt$significance_as_printed), srt = 90,
       adj = 0, xpd = NA, cex = .65)
  key <- c(1, 3, 2)
  legend("topleft", legend = groups[key], fill = colours[key], density = hatch[key],
         horiz = TRUE, bty = "n")
  mtext("Approximate digitized means; upper error endpoints retained, error type unspecified.",
        side = 3, line = 0.35, cex = 0.8)
})
