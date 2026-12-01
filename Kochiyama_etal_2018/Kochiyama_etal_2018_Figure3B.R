# Common figure-matrix fields; retain legacy calculation names internally.
local({
  a <- grep('^--file=',commandArgs(FALSE),value=TRUE)
  p <- if (length(a)) sub('^--file=','',a[1]) else NULL
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) { p <- fr$ofile; break }
  if (is.null(p)) stop('Run this saved figure script with Rscript or source().')
  d <- dirname(normalizePath(p))
  while (!file.exists(file.path(d,'_helpers','figure_matrix_format.R')) && dirname(d)!=d) d <- dirname(d)
  source(file.path(d,'_helpers','figure_matrix_format.R'),local=.GlobalEnv)
})
## Kochiyama_etal_2018 — Figure 3B
## Absolute left/right cerebellar volumes (cc) read from Figure 3(b).
##
## This script intentionally handles Figure 3B only. Figure 3A is a separate item.

options(scipen = 999)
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
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
setwd(folder)

structure_map <- c("Ce A"="Cerebellum", "Ce P"="Cerebellum")
subregion_map <- c("Ce A"="anterior", "Ce P"="posterior")
group_map <- c("NT"="Neanderthal", "EH"="early Homo sapiens", "MH"="modern Homo sapiens")

raw <- figure_read_csv("Kochiyama_etal_2018_Figure3B_snapshot.csv", skip = 1,
                colClasses = "character", check.names = FALSE, na.strings = c("", "NA"))
as_num <- function(x) suppressWarnings(as.numeric(x))
clean <- data.frame(
  Region_code = rep(raw$Region, each = 2),
  Structure = unname(structure_map[rep(raw$Region, each = 2)]),
  Subregion = unname(subregion_map[rep(raw$Region, each = 2)]),
  Group_printed = rep(raw$Group, each = 2),
  Group = unname(group_map[rep(raw$Group, each = 2)]),
  Hemisphere = rep(c("Left", "Right"), times = nrow(raw)),
  Volume_cc = as_num(c(rbind(raw$Left_cc, raw$Right_cc))),
  Upper_1SD_cc = as_num(c(rbind(raw$Left_upper_1SD_cc, raw$Right_upper_1SD_cc))),
  source = "Kochiyama_etal_2018",
  note = "Figure 3B; figure-digitized cerebellar volume estimate",
  stringsAsFactors = FALSE)
stopifnot(nrow(clean) == 12L, !anyNA(clean$Structure), !anyNA(clean$Subregion), !anyNA(clean$Group),
          all(clean$Upper_1SD_cc >= clean$Volume_cc))

## Taxon assignment for the printed group codes (NT/EH/MH are group hypotheses):
## binomial, basis and taxon type from reference_tables/<item>_taxa.csv.
taxa <- figure_read_csv(file.path("reference_tables", paste0(item_name, "_taxa.csv")),
                 stringsAsFactors = FALSE, na.strings = c("", "NA"))
ti <- match(clean$Group_printed, taxa$printed_name)
stopifnot(!anyNA(ti))
clean$Taxon_binomial <- taxa$Taxon_binomial[ti]
clean$species_basis  <- taxa$species_basis[ti]
clean$taxon_type     <- taxa$taxon_type[ti]

write.csv(clean, paste0(item_name, ".csv"), row.names = FALSE)

## public TSV: Item encoded looked up by Item name in __ReadMe.xlsx, written to __Public/comparative-data/
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
if (is.na(base)) {
  warning("Repository root containing __ReadMe.xlsx was not found; public TSV skipped.")
} else {
  filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (is.na(item_encoded) || !nzchar(item_encoded)) {
    warning("No 'Item encoded' for '", item_name, "' in __ReadMe.xlsx; TSV skipped.")
  } else {
    write.table(clean, file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
                sep = "\t", row.names = FALSE, quote = FALSE)
  }
}
message(item_name, ": ", nrow(clean), " rows")

# Save the common layout after the source-specific calculations.
format_figure_outputs("Kochiyama_etal_2018_Figure3B")
