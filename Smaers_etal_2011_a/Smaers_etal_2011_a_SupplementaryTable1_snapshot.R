# Smaers_etal_2011_a_SupplementaryTable1_snapshot.R
#
# EXTRACTION step (source -> snapshot), now traceable. The supplementary table
# was originally typed in by hand; this script regenerates the snapshot from the
# Adobe-Acrobat "Export PDF -> Excel" of the supplementary-tables PDF, so the
# source->snapshot step is reproducible.
#
# Source : 000323671_sm_suppltables.xlsx  (Adobe export of 000323671_sm_suppltables.pdf)
#          sheet "Table 1" = Suppl. Table 1 data (frontal white/grey L/R + total brain)
#          sheet "Table 2" = Suppl. Table 1 CAPTION (the table topic, split onto its own sheet)
# Output : Smaers_etal_2011_a_SupplementaryTable1_snapshot.csv
#
# The Adobe export has data only (no header row) and drops the captions onto separate
# sheets; this script supplies the printed column headers. Values are taken verbatim
# (no cleaning here — that is the .R reformat step).

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
## step 42: publisher sources are read through ONE helper (_helpers/source_files.R); see _REPO_BOUNDARY.md
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  h <- file.path(d, "_helpers", "source_files.R")
  if (file.exists(h)) source(h, local = FALSE) else {   # a lone folder without the repository: the file must sit beside the script
    nm <- function(paper, name) stop("PRIVATE SOURCE NOT MOUNTED: ", paper, "/", name, call. = FALSE)
    assign("evom1_source_file", function(paper, name, ..., must_exist = TRUE) {
      p <- file.path(getwd(), name, ...); if (file.exists(p) || !must_exist) p else nm(paper, name) }, envir = globalenv())
    assign("evom1_source_dir", function(paper, ..., must_exist = TRUE) nm(paper, file.path(...)), envir = globalenv())
    assign("evom1_source_list", function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE)
      list.files(getwd(), pattern = pattern, full.names = full.names, ignore.case = ignore.case), envir = globalenv())
  }
})
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)                                   # this paper's folder
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = item name (matches __ReadMe.xlsx)
base <- dataset_root <- local({                                      # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)

suppressPackageStartupMessages({ library(readxl); library(readr) })
## Set working directory to this script folder
setwd(folder)
xlsx <- evom1_source_file("Smaers_etal_2011_a", "000323671_sm_suppltables.xlsx")

st1 <- read_excel(xlsx, sheet = "Table 1", col_names = FALSE)
grid <- rbind(
  c("Individual", "Frontal left", "", "Frontal right", "", "Total brain size"),
  c("", "white", "grey", "white", "grey", ""),
  trimws(as.matrix(st1))
)
write_csv(as.data.frame(grid, stringsAsFactors = FALSE), paste0(item_name, "_snapshot.csv"), col_names = FALSE)

message("Extracted snapshot from Adobe export: ST1 ", nrow(st1), " indiv.")
