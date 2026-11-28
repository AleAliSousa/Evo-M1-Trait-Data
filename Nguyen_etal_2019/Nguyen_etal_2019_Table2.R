# Nguyen et al. 2019 Table 2: felid cortical-neuron morphology summary statistics.

suppressPackageStartupMessages(library(readxl))

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open it in RStudio and click Source.", call. = FALSE)
})
paper_dir <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
root_dir <- local({
  d <- paper_dir
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})

grid <- read.csv(file.path(paper_dir, paste0(item_name, "_snapshot.csv")),
                 header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", fill = TRUE, na.strings = NULL)
stopifnot(ncol(grid) == 10L, startsWith(grid[[1]][1], "TABLE 2."))
metric_names <- c("Vol", "TDL", "MSL", "DSC", "DSN", "DSD", "Soma_size", "Soma_depth")
parse_cell <- function(z) {
  z <- trimws(z)
  if (z %in% c("", "–", "-")) return(c(NA_real_, NA_real_))
  parts <- strsplit(z, " ± ", fixed = TRUE)[[1]]
  numbers <- as.numeric(gsub(",", "", parts, fixed = TRUE))
  c(numbers[1], if (length(numbers) == 2L) numbers[2] else NA_real_)
}
species <- region <- NA_character_
records <- list()
for (i in 3:nrow(grid)) {
  label <- grid[[1]][i]
  if (grepl("^    ", label)) {
    values <- unlist(lapply(as.character(unlist(grid[i, 3:10], use.names = FALSE)),
                            parse_cell), use.names = FALSE)
    records[[length(records) + 1L]] <- c(species, region,
      sub("b$", "", trimws(label)), grid[[2]][i], values)
  } else if (grepl("^  ", label)) region <- trimws(label)
  else if (nzchar(trimws(label))) {
    species <- sub("a$", "", trimws(label)); region <- NA_character_
  }
}
snapshot <- as.data.frame(do.call(rbind, records), stringsAsFactors = FALSE)
names(snapshot) <- c("species_printed", "region_printed", "neuron_type_printed", "n",
                     as.vector(rbind(paste0(metric_names, "_mean"), paste0(metric_names, "_SEM"))))
for (field in names(snapshot)[4:ncol(snapshot)]) snapshot[[field]] <- as.numeric(snapshot[[field]])
stopifnot(nrow(snapshot) == 49L, !anyNA(snapshot[, 1:4]))

scientific_printed <- c(
  "African lion" = "Panthera leo leo",
  "African leopard" = "Panthera pardus pardus",
  "Cheetah" = "Acinonyx jubatus jubatus"
)
accepted <- c(
  "African lion" = "Panthera leo",
  "African leopard" = "Panthera pardus",
  "Cheetah" = "Acinonyx jubatus"
)
region_code <- c("Frontal" = "Frontal", "Motor" = "M1", "Visual" = "V1")
region_name <- c("Frontal" = "frontal cortex", "Motor" = "primary motor cortex",
                 "Visual" = "primary visual cortex")

final.dataframe <- data.frame(
  Species_Nguyen2019 = snapshot$species_printed,
  Species_scientific_printed = unname(scientific_printed[snapshot$species_printed]),
  Species = unname(accepted[snapshot$species_printed]),
  region_printed = snapshot$region_printed,
  region_code = unname(region_code[snapshot$region_printed]),
  region = unname(region_name[snapshot$region_printed]),
  neuron_type = snapshot$neuron_type_printed,
  n = as.integer(snapshot$n),
  dendritic_volume_um3_mean = snapshot$Vol_mean,
  dendritic_volume_um3_sem = snapshot$Vol_SEM,
  total_dendritic_length_um_mean = snapshot$TDL_mean,
  total_dendritic_length_um_sem = snapshot$TDL_SEM,
  mean_segment_length_um_mean = snapshot$MSL_mean,
  mean_segment_length_um_sem = snapshot$MSL_SEM,
  dendritic_segment_count_mean = snapshot$DSC_mean,
  dendritic_segment_count_sem = snapshot$DSC_SEM,
  dendritic_spine_count_mean = snapshot$DSN_mean,
  dendritic_spine_count_sem = snapshot$DSN_SEM,
  dendritic_spine_density_per_um_mean = snapshot$DSD_mean,
  dendritic_spine_density_per_um_sem = snapshot$DSD_SEM,
  soma_area_um2_mean = snapshot$Soma_size_mean,
  soma_area_um2_sem = snapshot$Soma_size_SEM,
  soma_depth_um_mean = snapshot$Soma_depth_mean,
  soma_depth_um_sem = snapshot$Soma_depth_SEM,
  source_note = ifelse(snapshot$species_printed == "African lion",
    "Source footnote: quantitative measures are underestimates, especially DSN/DSD, due to relatively incomplete Golgi impregnation.", ""),
  stringsAsFactors = FALSE
)

if (any(is.na(final.dataframe[c("Species_Nguyen2019", "Species", "region_code", "neuron_type", "n")]))) {
  stop("Failed to map a Nguyen Table 2 row identity")
}
local_csv <- file.path(paper_dir, paste0(item_name, ".csv"))
write.csv(final.dataframe, local_csv, row.names = FALSE, na = "")

registry <- read_excel(file.path(root_dir, "__ReadMe.xlsx"), sheet = "Sheet1")
item_encoded <- registry[["Item encoded"]][match(item_name, registry[["Item name"]])]
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
  stop("No cached Item encoded value for ", item_name, " in __ReadMe.xlsx")
}
public_tsv <- file.path(root_dir, "__Public", "comparative-data", paste0(item_encoded, ".tsv"))
write.table(final.dataframe, public_tsv, sep = "\t", row.names = FALSE, quote = FALSE, na = "")
message("Wrote ", local_csv, " and ", public_tsv, " (", nrow(final.dataframe), " rows)")
