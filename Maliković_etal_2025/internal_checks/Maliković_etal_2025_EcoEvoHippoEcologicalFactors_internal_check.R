## Maliković_etal_2025_EcoEvoHippoEcologicalFactors_internal_check.R -- cross-item check (build HOWTO sec. 7b)
##
## Do the two Dryad workbooks of Malikovic et al. (2025) describe the same 65 species?
##   EcoEvoHippo_Ecological_Factors.xlsx, sheet 'data'          (frozen input of ..._EcoEvoHippoEcologicalFactors)
##   EcoEvoHippo_Neuron_Numbers_Hippocampus.xlsx, sheet 'data'  (frozen input of ..._EcoEvoHippoNeuronNumbers),
##   rows with used_for_this_study = Yes (read_me row 2: the rows the analysis used).
## Checks: same species labels; for each species the same order and family. Reads only; writes
## <item>_internal_check.csv here; never changes a value. Same columns as table_checks (sec. 7a).
## Outputs of 2026-12-04 were written by a Python mirror of this script: R NOT RUN (Python parity).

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
checks <- do.call(rbind, tc)
write.csv(checks, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(checks$status == "mismatch")) warning(sum(checks$status == "mismatch"), " internal check(s) did not pass", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(checks$status)), table(checks$status), sep = " = ", collapse = ", "))
