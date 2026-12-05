## Gatome_etal_2010_a_Table1_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the MEA layer II cell-type proportions of Table 1 (printed p. 387; the item's frozen snapshot) with the
## approximate shares stated in the Abstract (printed p. 375): "Of the neurons in MEA layer II, ovoid stellate cells
## account for ~38%, polygonal stellate cells for ~8%, pyramidal cells for ~18%, oblique pyramidal cells for ~6% and
## other neurons of variable morphology for ~29%." These printed shares are typed below with their locus (constants,
## not data). The Abstract does not say how its shares were computed, so two readings are compared, both
## informational: the mean of the two species' printed proportions, and the proportion of the pooled N.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Gatome_etal_2010_a_Table1_internal_check.csv (one row per check).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical).

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))

## ---- 1. Table 1 (the item's own snapshot): N and printed proportion per cell type and species ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
types <- c("Ovoid stellate", "Polygonal stellate", "Pyramidal", "Oblique pyramidal", "Other", "All cells measured")
stopifnot(identical(names(snap), c("Cell type", "Species", "N", "Mean area (\u03bcm2)", "SD (\u03bcm2)", "Proportion (%)")),
          nrow(snap) == 12L, identical(snap$Species, rep(c("E. helvum", "E. wahlbergi"), 6)),
          identical(snap$`Cell type`[seq(1, 11, 2)], types), all(snap$`Cell type`[seq(2, 12, 2)] == ""))
cell_type <- rep(types, each = 2)                    # fill the printed once-per-pair label
ty <- data.frame(cell_type_as_published = cell_type, n_cells_measured = as.integer(snap$N),
                 proportion_pct = as.numeric(snap$`Proportion (%)`), stringsAsFactors = FALSE)
ty <- ty[ty$cell_type_as_published != "All cells measured", ]

## ---- 2. Abstract (printed p. 375): approximate shares (%) of ovoid stellate, polygonal stellate, pyramidal,
## oblique pyramidal and other neurons in MEA layer II ("~38%", "~8%", "~18%", "~6%", "~29%") ----
abstract_pct <- c(38, 8, 18, 6, 29)

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
}
mean_prop <- tapply(ty$proportion_pct, factor(ty$cell_type_as_published, levels = types[1:5]), mean)
pooled    <- tapply(ty$n_cells_measured, factor(ty$cell_type_as_published, levels = types[1:5]), sum) / sum(ty$n_cells_measured) * 100
for (k in 1:5) {
  add_check(paste("abstract_mean_of_species", types[k]), "mean of the two species' proportions vs abstract ~% (informational)",
            round(mean_prop[[k]], 2), abstract_pct[k], 0.5)
  add_check(paste("abstract_pooled", types[k]), "pooled N proportion vs abstract ~% (informational)",
            round(pooled[[k]], 2), abstract_pct[k], 0.5)
}

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
