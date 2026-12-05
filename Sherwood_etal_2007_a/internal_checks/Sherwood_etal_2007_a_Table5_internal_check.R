## Sherwood_etal_2007_a_Table5_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Table 5 (mean soma volumes of CR- and PV-ir interneurons, printed p. 189; the item's frozen snapshot)
## with values printed elsewhere in the paper, typed below with their locus (constants, not data):
##   - Methods (printed p. 179): "The cellular volumes of CR- and PV-ir interneurons were calculated in 12 individuals
##     representing the phylogenetic diversity of our sample, including New World monkeys (n = 4), Old World monkeys
##     (n = 4), and hominoids (n = 4)." -> rows and the reader's group assignment;
##   - Results (printed p. 188): "The mean cell volume of PV-ir interneurons was significantly greater in V2 than in V1
##     (t11 = -3.80; p < 0.01), whereas CR-ir cell volumes did not differ between areas (t11 = -0.61; p = 0.56)" ->
##     paired t-tests recomputed from the 12 individuals.
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Sherwood_etal_2007_a_Table5_internal_check.csv (one row per check).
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

## ---- 1. Table 5 (the item's own snapshot): CR V1, CR V2, PV V1, PV V2 per individual ----
species_order <- c("Homo sapiens", "Gorilla gorilla", "Pongo pygmaeus", "Hylobates muelleri",
  "Mandrillus sphinx", "Macaca maura", "Erythrocebus patas", "Colobus angolensis",
  "Alouatta caraya", "Saimiri boliviensis", "Aotus trivirgatus", "Leontopithecus rosalia")
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), header = FALSE, check.names = FALSE,
                 stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8")
stopifnot(dim(snap) == c(14L, 5L),
          identical(unname(unlist(snap[1, ])), c("Species", "CR", "", "PV", "")),
          identical(unname(unlist(snap[2, 2:5])), c("V1", "V2", "V1", "V2")),
          identical(snap[3:14, 1], species_order))
d     <- snap[3:14, ]
num   <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))
group <- c(rep("hominoid", 4), rep("Old World monkey", 4), rep("New World monkey", 4))   # as in the item reader

## ---- 2. Printed elsewhere in the paper ----
methods_individuals <- 12          # Methods p. 179: "12 individuals"
methods_groups      <- 3           # Methods p. 179: New World monkeys (n = 4), Old World monkeys (n = 4), hominoids (n = 4)
results_t_pv <- -3.80              # Results p. 188: PV, t11 = -3.80
results_t_cr <- -0.61              # Results p. 188: CR, t11 = -0.61
results_p_cr <- 0.56               # Results p. 188: CR, p = 0.56

## ---- 3. Checks (differences rounded to 6 decimals and a 1e-9 allowance, so that floating point cannot turn a
## difference equal to the tolerance into a mismatch) ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
}
add_check("n_individuals", "rows vs 12 individuals (Methods p. 179)", nrow(d), methods_individuals, 0)
add_check("groups", "4 NWM + 4 OWM + 4 hominoids (Methods p. 179)", sum(table(group) == 4L), methods_groups, 0)
t_pv <- t.test(num(d[, 4]), num(d[, 5]), paired = TRUE); t_cr <- t.test(num(d[, 2]), num(d[, 3]), paired = TRUE)
add_check("PV_paired_t", "paired t, PV V1 vs V2 vs Results p. 188 (t11 = -3.80)", round(unname(t_pv$statistic), 2), results_t_pv, 0.02)
add_check("CR_paired_t", "paired t, CR V1 vs V2 vs Results p. 188 (t11 = -0.61)", round(unname(t_cr$statistic), 2), results_t_cr, 0.02)
add_check("CR_paired_p", "paired t p-value, CR vs Results p. 188 (p = 0.56)", round(t_cr$p.value, 2), results_p_cr, 0.015)

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
