## Sherwood_etal_2007_a_Table2_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Table 2 (genus means, printed pp. 184-185; the item's frozen snapshot) with values printed elsewhere in
## the paper, typed below with their locus (constants, not data):
##   - Methods, Sample Preparation (printed p. 177): "Visual cortex samples from 27 adult individuals representing
##     18 anthropoid primate genera (19 species)" -> the sum of N and the number of genus rows;
##   - Table 3 (printed p. 184), "Slope estimates and correlation coefficients for scaling relationships from genus
##     means (n = 18)", species-data columns r and RMA slope -> recomputed from the log10 genus means of Table 2
##     (RMA slope = sign(r) sd(log y) / sd(log x)); informational.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Sherwood_etal_2007_a_Table2_internal_check.csv (one row per check).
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

## ---- 1. Table 2 (the item's own snapshot): N, brain weight and the V1 / V2 densities per genus ----
species_order <- c("Homo sapiens", "Pan troglodytes", "Gorilla gorilla", "Pongo pygmaeus",
  "Hylobates muelleri", "Papio anubis", "Mandrillus sphinx", "Macaca maura",
  "Erythrocebus patas", "Cercopithecus kandti", "Colobus angolensis", "Alouatta caraya",
  "Ateles geoffroyi", "Saimiri sp.", "Aotus trivirgatus", "Saguinus oedipus",
  "Leontopithecus rosalia", "Pithecia pithecia")
cell_cols <- c("total neurons", "CB", "CB ovoid", "CB multipolar", "CR", "PV")
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8")
stopifnot(ncol(snap) == 15L, nrow(snap) == 20L,
          identical(unname(unlist(snap[1, c(1:4, 10)])), c("Species", "N", "Brain weight, g", "Area V1", "Area V2")),
          identical(unname(unlist(snap[2, 4:15])), c(cell_cols, cell_cols)),
          identical(snap[3:20, 1], species_order))
d   <- snap[3:20, ]
num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))

## ---- 2. Printed elsewhere in the paper ----
methods_individuals <- 27          # Methods p. 177: "27 adult individuals"
methods_genera      <- 18          # Methods p. 177: "18 anthropoid primate genera"
## Table 3 (printed p. 184), species data: r and RMA slope for each relation. x and y are the Table 2 snapshot
## columns used (3 = brain weight; 4-9 = V1 total neurons, CB, CB ovoid, CB multipolar, CR, PV; 10-15 = the same in V2).
t3 <- data.frame(x = c(3, 3, 4, 4, 4, 4, 4, 10, 10, 10, 10, 10), y = c(4, 10, 5, 6, 7, 8, 9, 11, 12, 13, 14, 15),
  lab = c("BW~V1 total", "BW~V2 total", "V1 CB", "V1 CB ovoid", "V1 CB multipolar", "V1 CR", "V1 PV",
          "V2 CB", "V2 CB ovoid", "V2 CB multipolar", "V2 CR", "V2 PV"),
  r = c(-0.586, -0.562, 0.815, 0.788, 0.358, 0.757, 0.561, 0.745, 0.716, 0.600, 0.824, 0.768),
  slope = c(-0.29, -0.31, 1.68, 3.47, 1.55, 1.38, 1.12, 1.74, 2.97, 1.74, 1.10, 1.07), stringsAsFactors = FALSE)

## ---- 3. Checks (differences rounded to 6 decimals and a 1e-9 allowance, so that floating point cannot turn a
## difference equal to the tolerance, e.g. |0.620 - 0.600| = 0.02, into a mismatch) ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
}
add_check("N_total", "sum of N vs 27 individuals (Methods; Table 1 rows)", sum(as.integer(d[, 2])), methods_individuals, 0)
add_check("genera", "rows vs 18 genera (Methods)", nrow(d), methods_genera, 0)
lg <- function(j) log10(num(d[, j]))
for (k in seq_len(nrow(t3))) {
  x <- lg(t3$x[k]); y <- lg(t3$y[k]); r <- cor(x, y)
  add_check(paste("T3_r", t3$lab[k]), "Pearson r of log10 genus means vs printed Table 3 r (cross-table, informational)",
            round(r, 3), t3$r[k], 0.02)
  add_check(paste("T3_slope", t3$lab[k]), "RMA slope of log10 genus means vs printed Table 3 slope (cross-table, informational)",
            round(sign(r) * sd(y) / sd(x), 2), t3$slope[k], 0.05)
}

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
