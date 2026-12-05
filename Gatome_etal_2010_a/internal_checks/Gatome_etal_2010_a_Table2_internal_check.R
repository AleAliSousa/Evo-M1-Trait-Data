## Gatome_etal_2010_a_Table2_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the per-animal MEA layer II neuron totals and CEs of Table 2 (printed p. 387; the item's frozen snapshot)
## with the species means stated in the Results text (printed p. 387): "Layer II in the straw-coloured fruit bat has
## an estimated mean total cell count (Table 2) of 62,022 (SD 8,469, CE = 0.08), and in Wahlberg's epauletted fruit
## bat 30,675 (SD 2,470, CE = 0.09)." These printed values are typed below with their locus (constants, not data).
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Gatome_etal_2010_a_Table2_internal_check.csv (one row per check).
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

## ---- 1. Table 2 (the item's own snapshot): estimated total neuron number and CE per animal ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(identical(names(snap), c("Species", "Animal", "Estimated total cell number", "CE")),
          nrow(snap) == 8L, identical(snap$Species[c(1, 5)], c("E. helvum", "E. wahlbergi")),
          all(snap$Species[-c(1, 5)] == ""), identical(snap$Animal, as.character(rep(1:4, 2))))
species       <- rep(c("E. helvum", "E. wahlbergi"), each = 4)   # fill the printed once-per-group label
total_neurons <- as.numeric(gsub(",", "", snap$`Estimated total cell number`, fixed = TRUE))
ce            <- as.numeric(snap$CE)

## ---- 2. Results text (printed p. 387): mean, SD and CE per species (E. helvum = straw-coloured fruit bat,
## E. wahlbergi = Wahlberg's epauletted fruit bat) ----
results_text <- list("E. helvum" = c(62022, 8469, 0.08), "E. wahlbergi" = c(30675, 2470, 0.09))

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
}
for (s in names(results_text)) {
  x <- total_neurons[species == s]; cx <- ce[species == s]
  add_check(paste("mean", s), "mean of 4 animals vs Results text", round(mean(x)), results_text[[s]][1], 1)
  add_check(paste("sd", s), "SD (n-1) of 4 animals vs Results text", round(sd(x)), results_text[[s]][2], 1)
  add_check(paste("ce_mean", s), "mean CE vs Results text (2 decimals)", round(mean(cx), 2), results_text[[s]][3], 0.005)
}

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
