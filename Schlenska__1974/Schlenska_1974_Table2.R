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
num <- function(x) as.numeric(gsub(",", ".", x, fixed = TRUE))
raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L, check.names = FALSE, colClasses = "character", na.strings = "", stringsAsFactors = FALSE)
g <- raw[raw$Hemisphaere == "g", , drop = FALSE]
sci <- c("Ratte" = "Rattus norvegicus", "Kaninchen" = "Oryctolagus cuniculus", "Hapale" = "Callithrix sp.", "Pampashasen" = "Dolichotis sp.", "Squirrel monkey" = "Saimiri sciureus", "Katze" = "Felis catus", "Fuchs" = "Vulpes vulpes", "Meerkatze" = "Chlorocebus aethiops", "Schaf" = "Ovis aries", "Rhesusaffe" = "Macaca mulatta", "Schwein" = "Sus scrofa domesticus", "Rind" = "Bos taurus", "Pferd" = "Equus caballus")
no <- c("Ratte" = 1L, "Kaninchen" = 2L, "Hapale" = 3L, "Pampashasen" = 4L, "Squirrel monkey" = 5L, "Katze" = 6L, "Fuchs" = 7L, "Meerkatze" = 8L, "Schaf" = 9L, "Rhesusaffe" = 10L, "Schwein" = 11L, "Rind" = 12L, "Pferd" = 13L)
final.dataframe <- data.frame(
  species_as_published = g$Tier,
  specimen_no = unname(no[g$Tier]),
  species_sci_proposed = unname(sci[g$Tier]),
  CerebralCortex_total_surface_Area.mm2 = num(g$Gesamtoberflaeche) * 100,
  CerebralCortex_total_surface_pm3sigma = num(g$Gesamtoberflaeche_err) * 100,
  CerebralCortex_visible_surface_Area.mm2 = num(g$sichtbare_Oberflaeche) * 100,
  CerebralCortex_visible_surface_pm3sigma = num(g$sichtbare_Oberflaeche_err) * 100,
  CerebralCortex_Vol.mm3 = num(g$Cortex_cm3) * 1000,
  CerebralCortex_Vol_pm3sigma = num(g$Cortex_err) * 1000,
  CerebralCortex_volume_pct = num(g$Cortex_pct),
  CerebralCortexWhite_Vol.mm3 = num(g$Album_cm3) * 1000,
  CerebralCortexWhite_Vol_pm3sigma = num(g$Album_err) * 1000,
  CerebralCortexWhite_volume_pct = num(g$Album_pct),
  Cerebrum_remainder_volume_pct = num(g$Rest_pct),
  Folding_index_Schlenska = num(g$Faltungsindex),
  CerebralCortex_thickness_mm = num(g$Cortexdicke_cm) * 10,
  data_role = "primary",
  source = item_name, stringsAsFactors = FALSE, check.names = FALSE)
final.dataframe <- final.dataframe[order(final.dataframe$specimen_no), , drop = FALSE]
## In-memory table checks (never written to a file).
stopifnot(nrow(final.dataframe) == 13L,
          isTRUE(all.equal(final.dataframe$CerebralCortex_Vol.mm3[final.dataframe$specimen_no == 13], 281660)),
          isTRUE(all.equal(final.dataframe$Folding_index_Schlenska[final.dataframe$specimen_no == 1], 1.28)),
          is.na(final.dataframe$CerebralCortex_Vol.mm3[final.dataframe$specimen_no == 5]),
          is.na(final.dataframe$CerebralCortex_Vol.mm3[final.dataframe$specimen_no == 1]),
          all(final.dataframe$Folding_index_Schlenska >= 1, na.rm = TRUE),
          all(abs(final.dataframe$CerebralCortex_total_surface_Area.mm2[final.dataframe$specimen_no != 10] / final.dataframe$CerebralCortex_visible_surface_Area.mm2[final.dataframe$specimen_no != 10] - final.dataframe$Folding_index_Schlenska[final.dataframe$specimen_no != 10]) < 0.02, na.rm = TRUE))
pct <- final.dataframe$CerebralCortex_volume_pct + final.dataframe$CerebralCortexWhite_volume_pct + final.dataframe$Cerebrum_remainder_volume_pct
stopifnot(all(abs(pct[!is.na(pct)] - 100) < 0.15))
message(item_name, ": table checks pass (13 whole-brain rows; Pferd cortex 281660 mm3; FI = total/visible surface within 0.02 on 12 of 13 rows -- specimen 10 (Macaca mulatta) is internally inconsistent in print, FI 1.63 vs surfaces ratio 1.70, kept as printed; printed percentages sum to 100)")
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
