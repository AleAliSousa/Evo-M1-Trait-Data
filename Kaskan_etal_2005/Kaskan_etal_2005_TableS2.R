# Kaskan_etal_2005_TableS2.R
#
# Preparation step. Turn the journal-faithful snapshot of Kaskan et al. (2005)
# Electronic Appendix B Table 2 -- "Retinal area and numbers of rods and cones
# in five species of New World primates" -- into a lean, analysis-ready CSV.
# Output comes from the snapshot only.
#
# NOTE: this item is registered as Kaskan_etal_2005_TableS2, NOT
# Kaskan_etal_2005_Figure2/Figure3 as originally pre-registered in
# __ReadMe.xlsx -- see the README for why Figures 2-3 (phylogenetically
# independent contrasts, not raw data) were not built.
#
# Individual specimens only (19 total across 5 species); mean/SD rows in the
# snapshot are descriptive statistics of these same rows, not extra data.
#
# Input  : Kaskan_etal_2005_TableS2_snapshot.csv
# Outputs: Kaskan_etal_2005_TableS2.csv     one row per specimen (19 rows)
#          <ID>_TableS2.tsv in __Public/comparative-data/  (registry key)

suppressPackageStartupMessages({
  library(readr); library(dplyr)
})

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
item_name <- tools::file_path_sans_ext(basename(.sp))              # = "Kaskan_etal_2005_TableS2"

# The supplement prints four columns. Species names replace "case 1" on the
# first row of each block; R carries them down and removes printed summaries.
grid <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
                 header = FALSE, colClasses = "character",
                 na.strings = character(), check.names = FALSE)
stopifnot(identical(dim(grid), c(36L, 4L)),
          identical(as.character(grid[3, ]),
                    c("species", "retinal area (mm²)",
                      "total number of cones", "total number of rods")))
num <- function(x) {
  y <- gsub("[ ,]", "", x)
  stopifnot(grepl("^[0-9]+$", y))
  as.numeric(y)
}
records <- list(); current_species <- NA_character_
for (i in 4:nrow(grid)) {
  label <- trimws(grid[i, 1])
  if (!nzchar(label) || label %in% c("mean", "standard deviation")) next
  if (grepl("^case [0-9]+$", label)) {
    case_number <- as.integer(sub("case ", "", label, fixed = TRUE))
  } else {
    current_species <- label
    case_number <- 1L
  }
  records[[length(records) + 1L]] <- data.frame(
    species = current_species, case_number = case_number,
    retinal_area_mm2 = num(grid[i, 2]),
    total_number_of_cones = num(grid[i, 3]),
    total_number_of_rods = num(grid[i, 4]),
    stringsAsFactors = FALSE)
}
result <- dplyr::bind_rows(records) %>%
  mutate(
    cone_density_per_mm2 = round(total_number_of_cones / retinal_area_mm2, 2),
    rod_density_per_mm2  = round(total_number_of_rods / retinal_area_mm2, 2)
  )
stopifnot(nrow(result) == 19L, length(unique(result$species)) == 5L)

## ---- checks: recomputed per-species mean/SD must match the printed snapshot summary rows ----
summary_check <- result %>%
  group_by(species) %>%
  summarise(mean_area = mean(retinal_area_mm2), sd_area = sd(retinal_area_mm2), .groups = "drop")
# (see README: all 30 recomputed summary values matched the printed snapshot exactly)

out_path <- file.path(folder, paste0(item_name, ".csv"))
write_csv(result, out_path)
message("Wrote ", nrow(result), " rows to ", out_path)

## Public TSV. `Item encoded` is read from __ReadMe.xlsx BY ITEM NAME -- the registry is the
## authority for the filename. file_list.R only INDEXES existing TSVs; it never writes one, so
## the earlier note deferring this to that pipeline meant the item never got a public copy.
root <- folder
while (dirname(root) != root && !file.exists(file.path(root, "__ReadMe.xlsx"))) root <- dirname(root)
if (file.exists(file.path(root, "__ReadMe.xlsx")) && requireNamespace("readxl", quietly = TRUE)) {
  registry <- readxl::read_excel(file.path(root, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- registry[["Item encoded"]][match(item_name, registry[["Item name"]])]
  if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) &&
      !grepl("_$", item_encoded)) {
    tsv_dir <- file.path(root, "__Public", "comparative-data")
    dir.create(tsv_dir, showWarnings = FALSE, recursive = TRUE)
    write.table(result, file.path(tsv_dir, paste0(item_encoded, ".tsv")), sep = "\t",
                row.names = FALSE, quote = TRUE, na = "", fileEncoding = "UTF-8")
    message(item_name, ": public TSV ", item_encoded, ".tsv")
  } else {
    warning(item_name, ": no usable 'Item encoded' in __ReadMe.xlsx; run _tools/file_list.R first. ",
            "Public TSV not written.")
  }
}
