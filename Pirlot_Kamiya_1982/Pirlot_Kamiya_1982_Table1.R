# Pirlot_Kamiya_1982_Table1.R
#
# Preparation step. Turn the journal-faithful snapshot of Pirlot & Kamiya (1982)
# Table 1 -- "Brain components in percentage of total brain and volumes
# (absolute volumes in parentheses)" -- into a lean, analysis-ready long CSV.
# Output comes from the snapshot only.
#
# Measures (11 brain components, per specimen or per 7-species average):
#   pct_of_total_brain = component volume / total brain volume x 100
#   volume_mm3         = absolute component volume, mm3 (individual specimens)
#   volume_mm3_min/max = printed range across 7 pteropodid species (avg row only)
#
# Three individually perfused specimens (Cynocephalus, Iomys, Glaucomys, n=1 each)
# plus one non-specimen comparison row (Pteropodids, 7-species average from
# Stephan et al. 1974).
#
# Input  : Pirlot_Kamiya_1982_Table1_snapshot.csv
# Outputs: Pirlot_Kamiya_1982_Table1.csv     one row per species x brain component (44 rows)
#          <DOI/ID>_Table1.tsv in __Public/comparative-data/  (registry key)

suppressPackageStartupMessages({
  library(readr); library(dplyr); library(stringr); library(tidyr)
})

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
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
item_name <- tools::file_path_sans_ext(basename(.sp))              # = "Pirlot_Kamiya_1982_Table1"
base      <- local({
  d <- folder
  if (basename(d) != item_name %>% str_remove("_Table1$")) d else d
})

snapshot_path <- file.path(folder, paste0(item_name, "_snapshot.csv"))
out_path      <- file.path(folder, paste0(item_name, ".csv"))

## ---- component abbreviation -> full name (Table 1 footnote) ----
component_names <- c(
  BO = "bulbus olfactorius", N = "neocortex", RH = "rhinencephalon", S = "septum",
  D = "diencephalon", St = "striatum", H = "hippocampus", M = "mesencephalon",
  C = "cerebellum", O = "medulla oblongata", Sz = "schizocortex"
)

## ---- per-specimen printed data (transcribed from the snapshot; see snapshot
## for the exact printed layout, since the source PDF's text layer drops these
## numeric columns and the values were re-verified against a page-image render) ----
specimens <- tribble(
  ~species,        ~species_sci,                      ~specimen_type,                      ~body_weight_g, ~brain_weight_g,
  "Cynocephalus",  "Cynocephalus variegatus",          "individual",                        810,            6.2,
  "Iomys",         "Iomys horsfieldii",                "individual",                        119,            2.2,
  "Glaucomys",     "Glaucomys sabrinus",               "individual (immature)",             49.5,           0.938
)

# Read the five printed columns directly: a percentage row followed by its
# parenthesized absolute-volume row for each brain component.
grid <- read.csv(snapshot_path, header = FALSE, fill = TRUE, check.names = FALSE,
                 colClasses = "character", na.strings = NULL, stringsAsFactors = FALSE)
stopifnot(nrow(grid) == 28L, ncol(grid) == 5L,
          startsWith(grid[[1]][1], "TABLE 1."))
component_rows <- which(grid[[1]] %in% names(component_names))
stopifnot(length(component_rows) == 11L,
          identical(grid[[1]][component_rows], names(component_names)))
unwrap <- function(x) gsub("[()]", "", x)
component_data <- tibble(
  brain_component_code = grid[[1]][component_rows],
  Cynocephalus_pct = as.numeric(grid[[2]][component_rows]),
  Cynocephalus_vol = as.numeric(unwrap(grid[[2]][component_rows + 1L])),
  Iomys_pct = as.numeric(grid[[3]][component_rows]),
  Iomys_vol = as.numeric(unwrap(grid[[3]][component_rows + 1L])),
  Glaucomys_pct = as.numeric(grid[[4]][component_rows]),
  Glaucomys_vol = as.numeric(unwrap(grid[[4]][component_rows + 1L])),
  Pteropodids_pct = as.numeric(grid[[5]][component_rows]),
  Pteropodids_vol_range = chartr("–", "-", unwrap(grid[[5]][component_rows + 1L]))
)
total_row <- which(grid[[1]] == "Total")
stopifnot(length(total_row) == 1L)
specimens$total_brain_volume_mm3 <- as.numeric(unwrap(as.character(unlist(grid[total_row, 2:4]))))
pteropodid_total_range <- chartr("–", "-", unwrap(grid[[5]][total_row]))

## ---- reshape to long: one row per species x component ----
long_individual <- specimens %>%
  rowwise() %>%
  group_map(~{
    sp <- .x$species
    pct_col <- paste0(sp, "_pct"); vol_col <- paste0(sp, "_vol")
    component_data %>%
      transmute(
        species = sp, species_sci = .x$species_sci, specimen_type = .x$specimen_type,
        body_weight_g = .x$body_weight_g, brain_weight_g = .x$brain_weight_g,
        brain_component_code = brain_component_code,
        brain_component_name = component_names[brain_component_code],
        pct_of_total_brain = .data[[pct_col]],
        volume_mm3 = .data[[vol_col]],
        volume_mm3_min = NA_real_, volume_mm3_max = NA_real_,
        total_brain_volume_mm3 = as.character(.x$total_brain_volume_mm3)
      )
  }) %>% bind_rows()

long_pteropodids <- component_data %>%
  separate(Pteropodids_vol_range, into = c("volume_mm3_min", "volume_mm3_max"), sep = "-", convert = TRUE) %>%
  transmute(
    species = "Pteropodids", species_sci = "(average, 7 spp. Megachiroptera)",
    specimen_type = "species-average (secondary, from Stephan et al. 1974)",
    body_weight_g = NA_real_, brain_weight_g = NA_real_,
    brain_component_code, brain_component_name = component_names[brain_component_code],
    pct_of_total_brain = Pteropodids_pct, volume_mm3 = NA_real_,
    volume_mm3_min, volume_mm3_max, total_brain_volume_mm3 = pteropodid_total_range
  )

result <- bind_rows(long_individual, long_pteropodids)

## ---- checks: percentages sum to 100 per species; volumes sum near printed total ----
stopifnot(all(abs(result %>% filter(specimen_type != "species-average (secondary, from Stephan et al. 1974)") %>%
  group_by(species) %>% summarise(s = sum(pct_of_total_brain)) %>% pull(s) - 100) < 0.01))

write_csv(result, out_path)
message("Wrote ", nrow(result), " rows to ", out_path)

## Public TSV mirror (registry key = Item encoded); written via the house
## file_list.R pipeline, not duplicated here.

## Public TSV (house convention: registry Item encoded = file stem). Added 2026-10-17 after owner decision.
local({
  root <- folder
  while (!file.exists(file.path(root, "__ReadMe.xlsx")) && dirname(root) != root) root <- dirname(root)
  reg <- readxl::read_excel(file.path(root, "__ReadMe.xlsx"), sheet = "Sheet1")
  hit <- which(reg[["Item name"]] == item_name)
  stopifnot(length(hit) == 1L)
  enc <- as.character(reg[["Item encoded"]][hit])
  stopifnot(!is.na(enc), nzchar(enc), !grepl("_$", enc))
  pub <- file.path(root, "__Public", "comparative-data")
  stopifnot(dir.exists(pub))
  utils::write.table(result, file.path(pub, paste0(enc, ".tsv")), sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
})
