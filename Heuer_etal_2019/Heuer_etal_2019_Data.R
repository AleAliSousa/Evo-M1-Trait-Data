# Heuer et al. (2019), 65 measured cerebra. Run from any directory with Rscript.
script_arg <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (length(script_arg) != 1L) stop("Run this reader with Rscript.")
paper_dir <- dirname(normalizePath(sub("^--file=", "", script_arg)))

# Both inputs are untouched, tab-delimited files from the same author commit.
# Read as text so case IDs, reported decimal places and signed estimates survive.
read_author_tsv <- function(filename) {
  readr::read_tsv(file.path(paper_dir, filename),
                  col_types = readr::cols(.default = readr::col_character()),
                  trim_ws = FALSE)
}
stats <- read_author_tsv("stats.csv")
labels <- read_author_tsv("10kTrees_34PrimateSpecies.tsv")

field_names <- c(
  "Surface Area" = "Cerebral_surface_area_mm2",
  "Volume" = "Cerebral_volume_mm3",
  "AbsGI" = "Absolute_gyrification_index",
  "Folding Length" = "Folding_length_mm",
  "Folding number" = "Folding_number",
  "Lambda" = "Fold_wavelength_mm",
  "Delta" = "Fold_depth_mm"
)
stopifnot(identical(names(stats), c("SpecimenID", names(field_names))),
          all(c("SpecimenID", "WilsonReeder Name", "English Name") %in% names(labels)),
          nrow(stats) == 65L, !anyNA(stats$SpecimenID),
          !anyDuplicated(stats$SpecimenID), !anyDuplicated(labels$SpecimenID),
          setequal(stats$SpecimenID, labels$SpecimenID))

# The authors join on SpecimenID. Match rows in stats order, which differs from
# the lookup's order. Wilson–Reeder spelling and vernacular aliases are retained.
labels <- labels[match(stats$SpecimenID, labels$SpecimenID), ]
stopifnot(!anyNA(labels[["WilsonReeder Name"]]), !anyNA(labels[["English Name"]]))
out <- data.frame(
  SpecimenID = stats$SpecimenID,
  species_sci = gsub("_", " ", labels[["WilsonReeder Name"]], fixed = TRUE),
  common_name = labels[["English Name"]]
)
out[unname(field_names)] <- stats[names(field_names)]
out$source <- "Heuer_etal_2019"
readr::write_csv(out, file.path(paper_dir, "Heuer_etal_2019_Data.csv"), eol = "\r\n")
