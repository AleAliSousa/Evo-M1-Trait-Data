## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
options(scipen = 999)
.sp <- local({
  for (fr in rev(sys.frames())) {
    p <- fr$ofile; if (is.null(p)) p <- fr$file
    if (is.character(p) && length(p) == 1L && grepl("\\.R$", p) && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run the saved item script with Rscript, source(), or RStudio Source.")
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- folder
while (dirname(base) != base && !file.exists(file.path(base, "__ReadMe.xlsx"))) base <- dirname(base)
num <- function(x) as.numeric(gsub("\\*", "", gsub(",", ".", x, fixed = TRUE)))
raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L, check.names = FALSE, colClasses = "character", na.strings = "", stringsAsFactors = FALSE)
names(raw) <- c("specimen_no", "species_as_published", "hemisphere", "Prosencephalon_Mass.g_printed", "brain_length_height_cm", "section_direction", "n_sections", "section_thickness_cm", "n_evaluations_per_section")
g <- raw[raw$hemisphere == "g" & !is.na(raw[["Prosencephalon_Mass.g_printed"]]), , drop = FALSE]
sci <- c("1" = "Rattus norvegicus", "2" = "Oryctolagus cuniculus", "3" = "Callithrix sp.", "4" = "Dolichotis sp.", "5" = "Saimiri sciureus", "6" = "Felis catus", "7" = "Vulpes vulpes", "8" = "Chlorocebus aethiops", "9" = "Ovis aries", "10" = "Macaca mulatta", "11" = "Sus scrofa domesticus", "12" = "Bos taurus", "13" = "Equus caballus")
final.dataframe <- data.frame(
  species_as_published = g$species_as_published,
  specimen_no = as.integer(g$specimen_no),
  species_sci_proposed = unname(sci[g$specimen_no]),
  Prosencephalon_Mass.g = num(g[["Prosencephalon_Mass.g_printed"]]),
  weight_basis = ifelse(g$specimen_no %in% c("1", "2"), "paraffin-embedded material; value recomputed from the known fresh weight after Bauchot (1967) and Leibnitz (1967), as flagged by the printed asterisk", "formalin-fixed prosencephalon weighed before measurement"),
  data_role = "primary",
  source = item_name, stringsAsFactors = FALSE, check.names = FALSE)
## In-memory table checks (never written to a file).
stopifnot(nrow(final.dataframe) == 13L,
          all(final.dataframe$Prosencephalon_Mass.g > 0),
          isTRUE(all.equal(final.dataframe$Prosencephalon_Mass.g[final.dataframe$specimen_no == 3], 9.50)),
          isTRUE(all.equal(final.dataframe$Prosencephalon_Mass.g[final.dataframe$specimen_no == 13], 504.80)))
message(item_name, ": table checks pass (13 whole-brain rows; Hapale 9.50 g; Pferd 504.80 g)")
utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")), row.names = FALSE, na = "NA")
item_encoded <- NA_character_
if (file.exists(file.path(base, "__ReadMe.xlsx"))) {
  ## NOTE: readxl is loaded unconditionally here. The earlier requireNamespace()
  ## guard silently skipped the lookup on this VM (readxl::read_excel itself
  ## works); an unregistered item still withholds the TSV because the lookup
  ## then finds no row.
  filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  ## The registry J formula uppercases the item locus as typed in column D, so
  ## the registered Item name is "Schlenska__1974_Table1" (double underscore)
  ## while this file/item stem uses a single underscore. Match on the stem with
  ## underscores removed so both spellings resolve to the same row.
  key <- function(x) gsub("_", "", x, fixed = TRUE)
  i <- which(!is.na(filecodes[["Item name"]]) & key(filecodes[["Item name"]]) == key(item_name))
  if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
}
if (is.na(item_encoded) && file.exists(file.path(base, "__ReadMeAddON.xlsx"))) {
  filecodes <- readxl::read_excel(file.path(base, "__ReadMeAddON.xlsx"), sheet = "Sheet1")
  key <- function(x) gsub("_", "", x, fixed = TRUE)
  i <- which(!is.na(filecodes[["Item name"]]) & key(filecodes[["Item name"]]) == key(item_name))
  if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
}
if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) && !grepl("_$", item_encoded)) {
  out <- file.path(base, "__Public", "comparative-data")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  utils::write.table(final.dataframe, file.path(out, paste0(item_encoded, ".tsv")), sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
} else warning("Analysis CSV built; public TSV withheld until owner registration and Item encoded recalculation. No proposed identifier is treated as registry authority.")
message(item_name, ": ", nrow(final.dataframe), " analysis rows")
