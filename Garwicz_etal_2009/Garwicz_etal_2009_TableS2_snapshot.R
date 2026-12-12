## Garwicz_etal_2009_TableS2_snapshot.R -- writes ONLY Garwicz_etal_2009_TableS2_snapshot.csv (Table S2, database, PDF p. 6); Garwicz_etal_2009_TableS2.R reads it.
## 0. PATHS (NO setwd) -------------------------------------------------------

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
item_name <- table_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))  # = item name (this script is <Item>_snapshot.R)
base <- dataset_root <- local({                                      # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)

paper_dir <- here::here("Garwicz_etal_2009")
dataset_root  <- dirname(paper_dir)
table_name    <- "Garwicz_etal_2009_TableS2"
snapshot_s1   <- file.path(paper_dir, "Garwicz_etal_2009_TableS1_snapshot.csv")
snapshot_s2   <- file.path(paper_dir, "Garwicz_etal_2009_TableS2_snapshot.csv")
final_csv     <- file.path(paper_dir, paste0(table_name, ".csv"))
readme_xlsx   <- file.path(dataset_root, "__ReadMe.xlsx")
public_tsv_dir<- file.path(dataset_root, "__Public", "comparative-data")
pdf_file <- evom1_source_file("Garwicz_etal_2009", "0905777106si.pdf")
## 1. PACKAGES ---------------------------------------------------------------
# Uses 'tabulapdf' (maintained successor to 'tabulizer'). The old, orphaned
# 'tabulizerjars' dependency has been removed -- tabulapdf does not need it.
library(rJava)
library(tabulapdf)
## 2. EXTRACT TABLE S2 + SAVE SNAPSHOT --------------------------------------
# Table S2 (database) is on page 6. Target the
# table's data rows with fixed column separators and assign headers directly
# (so the old "first row as header" / PC-PN rename patches are no longer
# needed). Coordinates are PDF points (1/72") from the top-left.
# --- Table S2: page 6, 9 columns ("WO, days" splits into PN and PC) ---
s2 <- extract_tables(
  pdf_file, pages = 6, guess = FALSE,
  area = list(c(84, 30, 335, 575)),
  columns = list(c(125, 188, 255, 322, 380, 431, 468, 515)),
  output = "matrix"
)
df1 <- as.data.frame(s2[[1]], stringsAsFactors = FALSE)
colnames(df1) <- c(
  "Species (lay term)", "AbsBrM, g", "NeoBrM (1), g", "BoM, g", "Gest., days",
  "WO, days_PN", "WO, days_PC", "Pre/Alt", "HSP"
)
write.csv(df1, snapshot_s2, row.names = FALSE)
