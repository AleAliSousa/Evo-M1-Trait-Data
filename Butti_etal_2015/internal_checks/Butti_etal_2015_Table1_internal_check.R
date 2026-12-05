## Butti_etal_2015_Table1_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the neurons traced (n, spiny + aspiny rows) of Table 1 (printed pp. 3348-3349; the item's frozen snapshot)
## with the counts stated in the text, typed below with their locus (constants, not data):
##   - Methods (printed p. 3342): "A total of 210 neurons were traced ... In the bottlenose dolphin (n = 53), 35 neurons
##     were traced in visual and 18 in anterior temporal cortex. In the minke whale (n = 60), 39 neurons were traced in
##     visual and 21 in motor cortex. In the humpback whale (n = 97), 28 neurons were traced in the visual cortex, 27 in
##     frontal cortex, 26 in anterior temporal, and 16 in posterior temporal cortex."
##   - Abstract (printed p. 3339): "Golgi-stained neurons (n = 210)".
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Butti_etal_2015_Table1_internal_check.csv (one row per check).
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

## ---- 1. Table 1 (the item's own snapshot): n per printed data row, with its species and region heading ----
hdr  <- c("Type", "na", "Vol.b", "TDLc", "MSLc", "DSCd", "DSNe", "DSDf", "SoSizeg", "SoDepthh")
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8", na.strings = character(0))
stopifnot(ncol(snap) == 10L, startsWith(snap[1, 1], "Table 1 Summary statistics"),
          identical(unname(unlist(snap[2, ])), hdr), sum(snap[, 1] == "Table 1 continued") == 1L)
species_lab <- c("Bottlenose dolphin", "Minke whale", "Humpback whale")
region_lab  <- c("Anterior temporal", "Visual", "Motor", "Frontal", "Posterior temporal")
sp <- rg <- NA_character_; out <- list()
for (i in 3:nrow(snap)) {
  lab <- snap[i, 1]; is_data <- grepl("^[0-9]+$", snap[i, 2])
  if (!is_data) {
    if (lab %in% species_lab) sp <- lab
    else if (lab %in% region_lab) rg <- lab
    next
  }
  out[[length(out) + 1L]] <- data.frame(species_as_published = sp, region_as_published = rg,
                                        n_neurons = as.integer(snap[i, 2]), stringsAsFactors = FALSE)
}
rows <- do.call(rbind, out)
stopifnot(!anyNA(rows$species_as_published), !anyNA(rows$region_as_published))

## ---- 2. Methods (printed p. 3342) and Abstract (printed p. 3339): neurons traced ----
methods_n <- data.frame(sp = c("Bottlenose dolphin", "Bottlenose dolphin", "Minke whale", "Minke whale",
  "Humpback whale", "Humpback whale", "Humpback whale", "Humpback whale"),
  rg = c("Visual", "Anterior temporal", "Visual", "Motor", "Visual", "Frontal", "Anterior temporal", "Posterior temporal"),
  n = c(35, 18, 39, 21, 28, 27, 26, 16), stringsAsFactors = FALSE)
spn <- c("Bottlenose dolphin" = 53, "Minke whale" = 60, "Humpback whale" = 97)
total_n <- 210

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
}
for (k in seq_len(nrow(methods_n))) add_check(paste("n", methods_n$sp[k], methods_n$rg[k]),
  "sum of Table 1 n (spiny + aspiny) vs neurons traced per region (Methods p. 3342)",
  sum(rows$n_neurons[rows$species_as_published == methods_n$sp[k] & rows$region_as_published == methods_n$rg[k]]), methods_n$n[k], 0)
for (s in names(spn)) add_check(paste("n", s), "sum of Table 1 n vs neurons traced per species (Methods)",
                                sum(rows$n_neurons[rows$species_as_published == s]), spn[[s]], 0)
add_check("n_total", "sum of Table 1 n vs 210 neurons (Abstract, Methods)", sum(rows$n_neurons), total_n, 0)

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
