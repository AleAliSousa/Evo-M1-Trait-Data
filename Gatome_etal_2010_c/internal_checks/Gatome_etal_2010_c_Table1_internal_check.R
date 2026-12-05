## Gatome_etal_2010_c_Table1_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the animals per printed group of Table 1 (printed p. 118; the item's frozen snapshot) with
##   - the Methods (printed p. 117): "Wahlberg's epauletted fruit bats (n = 17) were captured"; typed below with its
##     locus (a constant, not data);
##   - the sibling snapshot Gatome_etal_2010_c_Table2_snapshot.csv (Table 2, printed p. 119): n per marker and age
##     group. PCNA was counted in all animals (8 young, 9 adults); DCX, pyknotic cells and granule cells (GC) in the
##     footnote-1 brains (7 + 7).
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Gatome_etal_2010_c_Table1_internal_check.csv (one row per check).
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

## ---- 1. Table 1 (the item's own snapshot): animals per printed group ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
stopifnot(identical(names(snap), c("Age group", "Gender n", "Mean body weight, g (SD)",
            "Mean brain weight, g (SD)", "Cryosections mean (range)", "Plastic sections mean (range)")),
          nrow(snap) == 6L, identical(snap$`Age group`[1:4], c("Young\u00b9", "Young\u00b2", "Adult\u00b9", "Adult\u00b2")))
d <- snap[1:4, ]
count_sex <- function(x, s) { m <- regmatches(x, regexpr(paste0("[0-9]+ ", s), x)); if (length(m)) as.integer(sub(" .*", "", m)) else 0L }
n_animals <- vapply(d$`Gender n`, count_sex, integer(1), s = "M", USE.NAMES = FALSE) +
             vapply(d$`Gender n`, count_sex, integer(1), s = "F", USE.NAMES = FALSE)
age_group <- ifelse(startsWith(d$`Age group`, "Young"), "young", "adult")

## ---- 2. Table 2 (sibling snapshot, printed p. 119): n per marker, young and adult ----
t2 <- read.csv(file.path(folder, paste0(sub("Table1$", "Table2", item_name), "_snapshot.csv")), header = FALSE,
               check.names = FALSE, stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8")
markers <- c("PCNA", "BrdU", "DCX", "PSA-NCAM", "Pyknotic cells", "GC")
stopifnot(dim(t2) == c(11L, 10L), t2[1, 2] == "Young", t2[1, 6] == "Adult", t2[2, 3] == "cell numbers means \u00b1 SD",
          identical(t2[3:8, 1], markers))
n_young_t2 <- setNames(as.integer(t2[3:8, 2]), markers)
n_adult_t2 <- setNames(as.integer(t2[3:8, 6]), markers)

## ---- 3. Methods (printed p. 117): "Wahlberg's epauletted fruit bats (n = 17) were captured" ----
methods_n <- 17

## ---- 4. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, note = "") {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis, observed = observed, printed = printed,
    difference = round(observed - printed, 6), tolerance = tolerance,
    status = ifelse(abs(observed - printed) <= tolerance + 1e-9, "pass", "mismatch"), note = note,
    stringsAsFactors = FALSE)
}
add_check("n_total", "sum of group n vs 17 animals (Methods)", sum(n_animals), methods_n, 0)
add_check("n_young", "young n vs PCNA young n in Table 2", sum(n_animals[age_group == "young"]), n_young_t2[["PCNA"]], 0)
add_check("n_adult", "adult n vs PCNA adult n in Table 2", sum(n_animals[age_group == "adult"]), n_adult_t2[["PCNA"]], 0)
add_check("n_set1_young", "Young1 n vs Table 2 DCX/GC n (7)", n_animals[1], n_young_t2[["DCX"]], 0)
add_check("n_set1_adult", "Adult1 n vs Table 2 DCX/GC n (7)", n_animals[3], n_adult_t2[["DCX"]], 0)

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
