## Heffner_etal_2007_Figure6.R -- snapshot -> analysis CSV + public TSV
##
## Figure6, PDF7, plots number-/letter-keyed species labels on log-log axes.
## The caption explicitly identifies glyph7 as groundhog (Marmota monax).
## The item records field-of-best-vision widths only, not localization y values.
## Own-paper Results print Ph 51 and Cp 110 degrees (primary observations).
## Comparison widths Aj 34, chinchilla 144 and Ra 27 have separately checked
## primary numeric sources, recorded in the frozen Source column; they remain
## secondary observations in this 2007 item.
## Groundhog 90.2 is retained from the earlier compilation, still unverified as
## a primary numerical retinal-width statement. The caption cites Conesa et al.
## (1992), ARO 15:146; the author CV gives locator 51. Surviving online 1992
## entries lack abstract bodies; a different local 1991 hearing abstract does
## not supply retinal width. See reference_tables/*_ARO_source_trail.csv.
## The separate 2026 primary 90.5-degree observation is not substituted here.
## Human visual signoff remains pending.

## 0. PATHS --------------------------------------------------------
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Heffner_etal_2007_Figure6"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA

## 1. PACKAGES ------------------------------------------------------
library(tidyverse)
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, stringsAsFactors = FALSE, check.names = FALSE,
                  colClasses = "character", encoding = "UTF-8")
stopifnot(nrow(snap) == 6)

## 3. CLEAN -----------------------------------------------------------
final.dataframe <- tibble(
  species_row = seq_len(nrow(snap)),
  binomial    = snap$Species,
  common_name = snap$`Common name`,
  field_of_best_vision_width_deg = as.numeric(snap$`Field of best vision width (deg)`),
  stated_in_this_papers_text = grepl("^Yes", snap$`Stated in this paper's text`),
  data_role = ifelse(snap$`Data role` == "this study", "primary", "secondary"),
  source = snap$Source
)

## 4. WRITE CSV + PUBLIC TSV ------------------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- refusing to write NA.tsv.", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "")
} else warning("__Public not mounted; TSV not written -- copy later")
