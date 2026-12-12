## HerculanoHouzel__2015_Table2_snapshot.R -- scrapes/extracts the frozen snapshot HerculanoHouzel__2015_Table2_snapshot.csv from the PDF (tabulapdf).
## Split from HerculanoHouzel__2015_Table2.R (one script per output): this script writes ONLY the snapshot; HerculanoHouzel__2015_Table2.R reads it.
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
item_name <- tools::file_path_sans_ext(basename(.sp))  # = file name (matches __ReadMe.xlsx)
base <- dataset_root <- local({                                      # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)
item_name <- sub("_snapshot$", "", item_name)   # = HerculanoHouzel__2015_Table2

paper_dir <- dirname(.sp)
dataset_root  <- dirname(paper_dir)
# output
snapshot_csv  <- file.path(paper_dir, paste0(item_name, "_snapshot.csv"))
# --- YOU SET THIS MANUALLY ---
pdf_file <- evom1_source_file("HerculanoHouzel__2015", "Herculano-Houze-2015-Decreasing sleep requirem.pdf")
## 1. SOURCE -----------------------------------------------------------------
library(rJava)
library(tabulapdf)
library(tidyverse)
library(dplyr)
library(tidyr)
library(readxl)
library(pdftools)
# Extract Table 1 (YOU control pages)
# Tables 1 and 2 are rotated landscape, so they are on the "long" side of the PDF.
# Tried to look at ways of rotating the PDF but couldn't find any that worked.
tables1 <- extract_tables(pdf_file, pages = c(6))
## 2.0 FIX FORMATTING AND SAVE SNAPSHOT ---------------------------------------
df1 <- as.data.frame(tables1[[1]])
df2 <- df1
## 2.1 Deleting empty columns-------------------------------------------------
df2 <- df2[, colSums(!(is.na(df2))) > 0]
## 2.2 Splitting the first column into two separate columns-------------------
df2 <- df2 %>%
  separate(`22age %`,
           into = c("age", "% asleep"),
           sep = "\\s+",
           convert = TRUE)
## 2.3 Naming the columns------------------------------------------------------------
names(df2) <- c("Age", "Asleep %", "MBR (g)", "NCX (g)", "NCX", "O/N", "DCX (N mg⁻¹)", "ACX (mm²)", "D/A,(N mg⁻¹mm⁻²)")
## 2.4 Replacing char "n.a" into null values-------------------------------------------------
df2[df2 == "n.a."] <- NA
## 2.5 Removing spaces-------------------------------------------------
df2 <- df2 %>%
  mutate_all(~ gsub("\\s+", "", .))
## Save snapshot------------------------------------------------------------------------------
write.csv(df2, snapshot_csv, row.names = FALSE)
