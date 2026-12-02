## ---- paths: self-contained ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  
  if (length(a))
    return(normalizePath(sub("^--file=", "", a[1])))
  
  if (requireNamespace("rstudioapi", quietly = TRUE) &&
      rstudioapi::isAvailable()) {
    
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p))
      p <- rstudioapi::getActiveDocumentContext()$path
    
    if (nzchar(p))
      return(normalizePath(p))
  }
  
  stop(
    "Run with Rscript file.R or Source from RStudio.",
    call. = FALSE
  )
})

folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))

snapshot_file <- file.path(
  folder,
  paste0(item_name, "_snapshot.xlsx")
)

if (!file.exists(snapshot_file))
  stop("Snapshot not found: ", snapshot_file)

library(readxl)
library(readr)
library(dplyr)

snapshot <- read_excel(
  snapshot_file,
  sheet = "Table1_snapshot",
  skip = 1
)

# The dog range carries footnote a. Its printed wording follows the species rows.
footnote_row <- is.na(snapshot$n) & startsWith(snapshot$Species, "ᵃ ")
stopifnot(sum(footnote_row) == 1L)
range_footnote <- sub("^ᵃ ", "", snapshot$Species[footnote_row])
snapshot <- snapshot[!footnote_row, ]

parse_num <- function(x) {
  as.numeric(sub("°.*$", "", trimws(as.character(x))))
}

parse_sd <- function(x) {
  has_sd <- grepl("\\(", x)
  sd <- rep(NA_real_, length(x))
  sd[has_sd] <- as.numeric(sub(
    ".*\\(([-0-9.]+)°\\).*",
    "\\1",
    x[has_sd]
  ))
  sd
}

parse_range <- function(x) {
  
  x <- gsub("°|ᵃ", "", as.character(x))
  
  p <- strsplit(x, "[-–]")
  
  data.frame(
    binocular_visual_field_min_deg =
      vapply(p, function(z)
        as.numeric(z[1]), numeric(1)),
    binocular_visual_field_max_deg =
      vapply(p, function(z)
        as.numeric(z[length(z)]), numeric(1))
  )
}

rng <- parse_range(snapshot$`Binocular visual field`)

final.dataframe <- snapshot %>%
  transmute(
    species_as_published = Species,
    common_name = `Common name`,
    n_specimens = as.integer(n),
    orbit_convergence_mean_deg =
      parse_num(`Orbit convergence`),
    orbit_convergence_sd_deg =
      parse_sd(`Orbit convergence`),
    binocular_visual_field_min_deg =
      rng$binocular_visual_field_min_deg,
    binocular_visual_field_max_deg =
      rng$binocular_visual_field_max_deg,
    binocular_visual_field_midpoint_deg =
      (
        rng$binocular_visual_field_min_deg +
          rng$binocular_visual_field_max_deg
      ) / 2,
    binocular_visual_field_reference = Reference,
    data_role =
      "primary_orbit_convergence_secondary_visual_field",
    note = ifelse(
      binocular_visual_field_min_deg !=
        binocular_visual_field_max_deg,
      paste0(
        "Range printed as ",
        binocular_visual_field_min_deg,
        "-",
        binocular_visual_field_max_deg,
        " degrees."
      ),
      ""
    ),
    note = ifelse(endsWith(`Binocular visual field`, "ᵃ"),
                  paste0(note, " Table 1, footnote a: ", range_footnote), note),
    source = "Heesy__2004 Table1"
  )

write_csv(
  final.dataframe,
  file.path(folder, paste0(item_name, ".csv")),
  na = ""
)

registry_path <- file.path(dirname(folder), "__ReadMe.xlsx")
if (file.exists(registry_path)) {
  registry <- read_excel(registry_path, sheet = "Sheet1")
  public_name <- registry[["Item encoded"]][match(item_name, registry[["Item name"]])]
  if (!is.na(public_name) && nzchar(public_name)) {
    write_tsv(final.dataframe,
              file.path(dirname(folder), "__Public", "comparative-data", paste0(public_name, ".tsv")),
              na = "")
  } else {
    warning("No registered public TSV name for ", item_name)
  }
}

message(
  "Built ",
  paste0(item_name, ".csv"),
  " with ",
  nrow(final.dataframe),
  " rows"
)
