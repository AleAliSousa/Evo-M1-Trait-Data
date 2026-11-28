# Build Jung et al. (2022), Supplementary Table S2
# Run through the repository dataset builder, not by editing the snapshot.

if (!requireNamespace("readxl", quietly = TRUE)) stop("Package 'readxl' required.")

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  
  if (requireNamespace("rstudioapi", quietly = TRUE) &&
      rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p))
      p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p))
      return(normalizePath(p))
  }
  
  stop("Cannot determine script path.")
})

folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))

setwd(folder)
item_dir  <- dirname(.sp)          # folder containing this .R script
paper_dir <- dirname(item_dir)     # parent paper folder
item_name <- tools::file_path_sans_ext(basename(.sp))

setwd(paper_dir)

snapshot_file <- file.path(folder, paste0(item_name, "_snapshot.xlsx"))
output_file   <- file.path(folder, paste0(item_name, ".csv"))

stopifnot(file.exists(snapshot_file))
grid <- readxl::read_excel(snapshot_file, sheet = "TableS2", skip = 1,
                           col_types = "text")
stopifnot(ncol(grid) == 4L, nrow(grid) == 9L,
          identical(names(grid), c("Species", "Bodyweight (g)",
                                   "Average pinwheel Density (ρ)",
                                   "Column Spacing (Λ)")))
map <- read.csv(file.path(folder, "reference_tables",
                          "Jung_etal_2022_TableS2_species_map.csv"),
                stringsAsFactors = FALSE)
ix <- match(grid[[1]], map$species_as_published)
stopifnot(!anyNA(ix), !anyDuplicated(map$species_as_published))
split_cell <- function(values) {
  parts <- regmatches(values, regexec(
    "^([0-9]+(?:\\.[0-9]+)?)(?:g)?(?: \\(([^)]*)\\))?$", values))
  stopifnot(all(lengths(parts) >= 2L))
  number <- as.numeric(vapply(parts, `[[`, "", 2L))
  ref <- vapply(parts, function(z) if (length(z) >= 3L) z[3] else "", "")
  ref[!nzchar(ref)] <- NA_character_
  list(number = number, ref = ref)
}
mass <- split_cell(grid[[2]])
density <- split_cell(grid[[3]])
spacing <- split_cell(grid[[4]])
x <- data.frame(
  species_as_published = grid[[1]], species = map$species[ix],
  body_mass_g = mass$number, body_mass_ref = mass$ref,
  orientation_pinwheel_density = density$number,
  orientation_pinwheel_density_ref = density$ref,
  orientation_column_spacing = spacing$number,
  orientation_column_spacing_ref = spacing$ref,
  stringsAsFactors = FALSE)
write.csv(x, output_file, row.names = FALSE, na = "", fileEncoding = "UTF-8")
message("Wrote: ", output_file)

base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
if (!is.na(base)) {
  fc <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- fc$`Item encoded`[match(item_name, fc$`Item name`)]
  if (is.na(item_encoded) || !nzchar(item_encoded)) {
    warning("Registry row pending for ", item_name, "; public TSV skipped.")
  } else {
    utils::write.table(x, file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
                       sep = "\t", row.names = FALSE, na = "")
    message("Wrote: ", file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")))
  }
} else warning("Repository root not found; public TSV skipped.")
