## Maliković_etal_2025_EcoEvoHippoEcologicalFactors_internal_check.R -- cross-item check (build HOWTO sec. 7b)
##
## Do the two Dryad workbooks of Malikovic et al. (2025) describe the same 65 species?
##   EcoEvoHippo_Ecological_Factors.xlsx, sheet 'data'          (frozen input of ..._EcoEvoHippoEcologicalFactors)
##   EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx, sheet 'data'  (frozen input of ..._EcoEvoHippoNeuronNumbers),
##   rows with used_for_this_study = Yes (read_me row 2: the rows the analysis used).
## Checks: same species labels; for each species the same order and family. Then, appended after those rows (moved
## from the reader on 2026-12-05), the ecological workbook vs the article text: 65 species, 11 orders (Abstract),
## home range printed for 56 species (Results), not found for 8 species besides humans (Methods), diet breadth
## 1-7 (Fig. 5 legend); the printed values are typed below as constants with their locus. Reads only; writes
## <item>_internal_check.csv here; never changes a value. Same columns as table_checks (sec. 7a).
## Outputs of 2026-12-04 were written by a Python mirror of this script: R run 2026-12-05 (outputs byte-identical to the Python mirror).
## Outputs of 2026-12-05 (5 rows appended, earlier rows unchanged) were written by a Python mirror of this script
## (R run 2026-12-05: outputs byte-identical).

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
folder    <- dirname(check_dir)                               # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))
eco_file  <- file.path(folder, "EcoEvoHippo_Ecological_Factors.xlsx")
nn_file   <- file.path(folder, "EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx")
for (f in c(eco_file, nn_file)) if (!file.exists(f)) stop("missing frozen workbook: ", f, call. = FALSE)
library(readxl)

tidy <- function(x) { x <- trimws(gsub("[[:space:]]+", " ", as.character(x))); x[!is.na(x) & x == ""] <- NA; x }
eco <- suppressMessages(read_excel(eco_file, sheet = "data", col_types = "text"))
nn  <- suppressMessages(read_excel(nn_file, sheet = "data", col_types = "text"))
stopifnot(identical(names(eco)[1:3], c("Species", "Order", "Family")),
          identical(names(nn)[c(1, 5, 6, 7)], c("species_latin", "order", "family", "used_for_this_study")))
eco_sp <- tidy(eco$Species); eco_sp <- eco_sp[!is.na(eco_sp)]
nn_u   <- nn[tidy(nn$used_for_this_study) %in% "Yes", ]
nn_sp  <- unique(tidy(nn_u$species_latin))

tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, ok, note = "") {
  difference <- if (is.numeric(observed) && is.numeric(printed)) observed - printed else NA_real_
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis,
    observed = as.character(observed), printed = as.character(printed), difference = difference,
    tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
only_eco <- setdiff(eco_sp, nn_sp); only_nn <- setdiff(nn_sp, eco_sp)
add_check("species_eco_not_in_neuron_numbers", "species of the ecological workbook with no analysed row in the neuron-number workbook (expected none)",
          length(only_eco), 0, 0, length(only_eco) == 0L, paste(only_eco, collapse = "; "))
add_check("species_neuron_numbers_not_in_eco", "analysed species of the neuron-number workbook missing from the ecological workbook (expected none)",
          length(only_nn), 0, 0, length(only_nn) == 0L, paste(only_nn, collapse = "; "))
add_check("species_count", "species in the ecological workbook vs analysed species in the neuron-number workbook",
          length(eco_sp), length(nn_sp), 0, length(eco_sp) == length(nn_sp))
for (s in intersect(eco_sp, nn_sp)) {
  e <- eco[tidy(eco$Species) %in% s, ][1, ]
  m <- nn_u[tidy(nn_u$species_latin) %in% s, ]
  ord <- unique(tidy(m$order)); fam <- unique(tidy(m$family))
  add_check(paste0("order_", s), paste0("order in both workbooks, ", s), paste(ord, collapse = "|"), tidy(e$Order), NA,
            length(ord) == 1L && identical(ord, tidy(e$Order)))
  add_check(paste0("family_", s), paste0("family in both workbooks, ", s), paste(fam, collapse = "|"), tidy(e$Family), NA,
            length(fam) == 1L && identical(fam, tidy(e$Family)))
}

## ---- The item's workbook vs the article text (moved from the reader's section 3c-3d on 2026-12-05) ----
## Values printed in the article, Malikovic et al. (2025) PNAS Nexus 4(9):pgaf261 (constants, not data):
art_species_65 <- 65                     # Results and Methods: the "65 data", 65 species
art_orders     <- 11                     # Abstract: "11 orders"
art_species_56 <- 56                     # Results: home range "available for 56 species" (the "56 data")
art_estimated  <- 8                      # Methods: home range "could not be found for eight species"
art_diet_range <- c(1, 7)                # Fig. 5 legend: "across the range of diet breadth from 1 to 7"
## Sheet 'data' of the item's frozen workbook, parsed as in the reader (positional, every cell as stored).
cell_chr <- function(x) vapply(x, function(v) {
  if (length(v) == 0L || is.na(v)) return(NA_character_)
  if (is.logical(v)) return(if (v) "TRUE" else "FALSE")
  if (is.numeric(v)) return(format(v, digits = 15, scientific = FALSE, trim = TRUE))
  as.character(v)
}, character(1), USE.NAMES = FALSE)
txt <- function(x) {                                          # U+00A0 -> space, collapse, trim, blank -> NA
  x <- trimws(gsub("[[:space:]]+", " ", gsub("\u00a0", " ", cell_chr(x), fixed = TRUE)))
  x[!is.na(x) & x == ""] <- NA_character_
  x
}
num <- function(x, col) vapply(x, function(v) {
  if (length(v) == 0L || is.na(v)) return(NA_real_)
  if (is.numeric(v)) return(as.numeric(v))
  s <- trimws(gsub("\u00a0", " ", as.character(v), fixed = TRUE))
  if (s == "") return(NA_real_)
  stop("non-numeric cell in ", col, ": ", s, call. = FALSE)
}, numeric(1), USE.NAMES = FALSE)
factors <- c("DietBreadth", "HabitatBreadth", "HomeRange", "HomeRange_plus_estimate", "SocialGrpSize", "TrophicLevel")
hdr_data <- c("Species", "Order", "Family", factors)
dat <- suppressMessages(readxl::read_excel(eco_file, sheet = "data", col_names = FALSE, col_types = "list"))
rtx <- function(sh, r) txt(lapply(seq_len(ncol(sh)), function(j) sh[[j]][[r]]))
if (ncol(dat) != 9L || !identical(rtx(dat, 1), hdr_data)) stop("unexpected header of sheet 'data'", call. = FALSE)
rows <- setdiff(which(vapply(seq_len(nrow(dat)), function(r) any(!is.na(rtx(dat, r))), logical(1))), 1L)
if (length(rows) != 65L || min(rows) != 2L || max(rows) != 66L) stop("expected 65 species rows (2-66) in 'data'", call. = FALSE)
D <- function(j) dat[[j]][rows]
fd <- data.frame(species_as_published = txt(D(1)), order = txt(D(2)), DietBreadth = num(D(4), "DietBreadth"),
                 HomeRange = num(D(6), "HomeRange"), stringsAsFactors = FALSE, check.names = FALSE)
fd$in_56_species_set <- !is.na(fd$HomeRange)
add_check("text_species_65", "species rows vs '65 species' ('65 data'; Results, Methods)", nrow(fd), art_species_65, 0,
          nrow(fd) == art_species_65)
add_check("text_orders_11", "orders vs '11 orders' (Abstract)", length(unique(fd$order)), art_orders, 0,
          length(unique(fd$order)) == art_orders)
add_check("text_species_56", "species with HomeRange printed vs 'available for 56 species' ('56 data'; Results)",
          sum(fd$in_56_species_set), art_species_56, 0, sum(fd$in_56_species_set) == art_species_56)
nh <- sum(is.na(fd$HomeRange) & fd$species_as_published != "homo_sapiens")
add_check("text_eight_species_estimated", "species other than humans with an estimated home range vs 'could not be found for eight species' (Methods)",
          nh, art_estimated, 0, nh == art_estimated, "humans are the ninth species of the 65 data (Methods: any human value is an estimate)")
dbr <- fd$DietBreadth
add_check("text_diet_breadth_max_7", "largest DietBreadth vs 'across the range of diet breadth from 1 to 7' (Fig. 5 legend)",
          max(dbr), art_diet_range[2], 0, max(dbr) == art_diet_range[2] && min(dbr) == art_diet_range[1])

checks <- do.call(rbind, tc)
write.csv(checks, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(checks$status == "mismatch")) warning(sum(checks$status == "mismatch"), " internal check(s) did not pass", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(checks$status)), table(checks$status), sep = " = ", collapse = ", "))
