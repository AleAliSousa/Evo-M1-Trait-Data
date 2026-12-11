## Assaf Y, Bouznach A, Zomet O, Marom A, Yovel Y (2020) Conservation of brain
## connectivity and wiring across the mammalian class. Nature Neuroscience 23:805-808.
## Supplementary Table 1 — per-specimen brain volume, fibre and network measures
## from the MAMI (MAmmalian BrAIn) diffusion-MRI data deposit held in this folder
## under data/ (commit "Assaf data added", 2026-12-10).
## Build: frozen snapshots -> analysis CSV (+ public TSV).  See __HOWTO_build_a_dataset_file.md
##
## The frozen snapshot is the deposit's own extra_info.csv, copied byte-identical to
## Assaf_etal_2020_SupplementaryTable1_snapshot.csv; taxonomy comes from the deposit's
## info.csv, frozen as reference_tables/Assaf_etal_2020_Taxonomy_snapshot.csv.
## One row per SPECIMEN (225 rows); replicates of a species carry suffixed specimen
## names in the deposit (Baboon1..Baboon5, Dog1..Dog7, ...). Species binomials in
## info.csv print the epithet capitalised (e.g. "Addax Nasomaculatus"); the analysis
## Species lowercases the epithet, Species_as_printed preserves the deposit's form.
## GM/WM/BR are in cm3 as printed; the deposit's log10 columns were computed on mm3
## (log10(GM) for Addax = 5.136 = log10(136.87 cm3 in mm3)); both are carried as printed.
## 37 of the deposit's Common-Name values contain a literal line break (wrapped
## spreadsheet cells, e.g. "Jamaican fruit\nbat"); the reader collapses whitespace
## in that field to single spaces. No other field is affected.
## Completeness: the paper reports 123 species; the deposit's list1.csv counts 227
## specimens over 125 species, and extra_info.csv carries 225 specimen rows. This item
## builds exactly the 225 deposited rows and claims no more.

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
folder       <- dirname(.sp)
item_name    <- "Assaf_etal_2020_SupplementaryTable1"     # registry Item name (double underscore)
dataset_root <- local({ d<-folder
  while (dirname(d)!=d && !file.exists(file.path(d,"__ReadMe.xlsx"))) d<-dirname(d)
  if (file.exists(file.path(d,"__ReadMe.xlsx"))) d else NA_character_ })
setwd(folder)
snapshot_csv   <- file.path(folder, paste0(item_name, "_snapshot.csv"))
taxonomy_csv   <- file.path(folder, "reference_tables", "Assaf_etal_2020_Taxonomy_snapshot.csv")
final_csv      <- file.path(folder, paste0(item_name, ".csv"))
readme_xlsx    <- file.path(dataset_root, "__ReadMe.xlsx")
addon_xlsx     <- file.path(dataset_root, "__ReadMeAddON.xlsx")
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

extra <- utils::read.csv(snapshot_csv, check.names=FALSE, fileEncoding="UTF-8")
tax   <- utils::read.csv(taxonomy_csv, check.names=FALSE, fileEncoding="UTF-8")
stopifnot(!anyDuplicated(extra$Filename), all(extra$Filename %in% tax$Filename))
tax <- tax[match(extra$Filename, tax$Filename), ]
stopifnot(nrow(extra) == 225L)

clean_species <- function(genus, species) {
  epithet <- sub("^\\S+\\s+", "", species)
  paste(genus, tolower(epithet))
}

out <- data.frame(
  Species = clean_species(tax$Genus, tax$Species),
  Species_as_printed = tax$Species,
  Specimen_as_printed = extra$Filename,
  CommonName = gsub("\\s+", " ", trimws(tax$`Common-Name`)),
  Order_printed = tax$Order,
  Family_printed = tax$Family,
  Genus_printed = tax$Genus,
  `DTI_resolution` = extra$`DTI resolution`,
  SNR = extra$SNR,
  BrainOrientation = extra$`Brain Orientation`,
  `GM.cm3` = extra$GM,
  `WM.cm3` = extra$WM,
  `log10GM` = extra$`log10(GM)`,
  `log10WM` = extra$`log10(WM)`,
  `log10BrV` = extra$`log10(BrV)`,
  `BrainVolume.cm3` = extra$BR,
  TotalFibres = extra$TotFib,
  CC = extra$CC,
  AC = extra$AC,
  HC = extra$HC,
  TotalCommissures = extra$`Total Commisures`,
  CommissureRatio = extra$`Com Ratio`,
  TotalMSP = extra$`Total MSP`,
  `HMSP_RA` = extra$`HMSP (RA)`,
  `HMSP_LB` = extra$`HMSP (LB)`,
  AvHMSP = extra$AvHMSP,
  TotalNetworkDensity = extra$TNetDens,
  HemiNetworkDensity = extra$HNetDens,
  `StrongNetworkDensity_gt20` = extra$`Strong NetDens (>20)`,
  Hcost = extra$Hcost,
  Tcost = extra$Tcost,
  stringsAsFactors=FALSE, check.names=FALSE)
stopifnot(!anyNA(out$Species), nrow(out) == 225L)

options(scipen=999); write.csv(out, final_csv, row.names=FALSE, na="")
## Registry lookup: Sheet1 first, then the AddON register (new lines live there).
ie <- NA_character_
for (book in c(readme_xlsx, addon_xlsx)) {
  if (is.na(ie) && file.exists(book)) {
    fc <- readxl::read_excel(book, sheet="Sheet1")
    hit <- fc$`Item encoded`[match(item_name, fc$`Item name`)]
    if (length(hit) && !is.na(hit)) ie <- hit
  }
}
if (is.na(ie)) stop("No Item encoded for ", item_name, " (register Assaf et al. 2020 Supplementary Table 1)")
dir.create(public_tsv_dir, recursive=TRUE, showWarnings=FALSE)
write.table(out, file.path(public_tsv_dir, paste0(ie, ".tsv")), sep="\t", row.names=FALSE, na="")
message("Wrote ", nrow(out), " specimens -> ", ie, ".tsv")
