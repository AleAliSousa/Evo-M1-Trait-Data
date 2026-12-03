# Elston_etal_2001_ResultsText.R ---------------------------------------------
#
# Elston, Benavides-Piccione & DeFelipe (2001), J Neurosci 21:RC163.
# Estimated number of spines in the basal dendritic arbor of the "average"
# layer III pyramidal cell, printed only in the text (RESULTS, last paragraph,
# p. "3 of 5"; 6 of the 9 values repeated in the Figure 3 legend). Table 1 of
# the paper does not print them (see Elston_etal_2001_Table1).
#
# Reads the constructed, frozen snapshot Elston_etal_2001_ResultsText_snapshot.csv
# (written by Elston_etal_2001_ResultsText_snapshot.R from the PDF text layer)
# and writes one row per species x region from the RESULTS values. The Figure 3
# legend values are checked against them, not served twice.
#
# Species and Region are written in the words of Table 1 (Marmoset / Macaque /
# Human; Occipital / Temporal / Prefrontal), so the paper's species-key rows
# (_keys/General/species_key.csv, source_publication Elston_etal_2001) and the
# region crosswalk read both items alike. The text says "PFC" (humans, macaques)
# and "frontal lobe" (marmosets); the Methods sample "the anterior frontal lobe
# (Brodmann's area 10)" in all three, so both are Prefrontal here.
# The printed words stay in species_as_printed / region_as_printed.
# No value is typed in this script.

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
folder <- dirname(.sp); setwd(folder)
item_name <- sub("\\.R$", "", basename(.sp))
base  <- item_name
paper <- basename(folder)
locus <- sub(paste0("^", paper, "_"), "", item_name)

tx <- read.csv(paste0(base, "_snapshot.csv"), colClasses = "character", na.strings = character(0),
               check.names = FALSE, encoding = "UTF-8")
stopifnot(nrow(tx) == 15L, identical(tx$text_row, as.character(1:15)))

SPECIES <- c(humans = "Human", human = "Human", macaques = "Macaque", macaque = "Macaque",
             marmosets = "Marmoset", marmoset = "Marmoset")
REGION  <- c("PFC" = "Prefrontal", "frontal lobe" = "Prefrontal", "prefrontal cortex" = "Prefrontal",
             "temporal lobe" = "Temporal", "occipital lobe" = "Occipital")
stopifnot(all(tx$species_as_printed %in% names(SPECIES)), all(tx$region_as_printed %in% names(REGION)))
tx$Species <- unname(SPECIES[tx$species_as_printed])
tx$Region  <- unname(REGION[tx$region_as_printed])
tx$value   <- as.numeric(gsub(",", "", tx$value_printed, fixed = TRUE))
stopifnot(!anyNA(tx$value))

res <- tx[startsWith(tx$location, "RESULTS"), ]
leg <- tx[tx$location == "Figure 3 legend", ]
stopifnot(nrow(res) == 9L, nrow(leg) == 6L, !anyDuplicated(paste(res$Species, res$Region)))

final.dataframe <- data.frame(
  Species             = res$Species,
  Region              = res$Region,
  Total_spines_basal_arbor_avg_cell = res$value,
  species_as_printed  = res$species_as_printed,
  region_as_printed   = res$region_as_printed,
  value_printed       = res$value_printed,
  also_in_figure3_legend = paste(res$Species, res$Region) %in% paste(leg$Species, leg$Region),
  text_row            = as.integer(res$text_row),
  page                = res$page,
  location            = res$location,
  passage_as_printed  = res$passage_as_printed,
  stringsAsFactors = FALSE)

## ---- checks: the legend repeats the text; the text's own order statements --------------
chk <- function(id, basis, observed, printed, tol, note = NA_character_) {
  ok <- !is.na(observed) & !is.na(printed)
  data.frame(check_id = id, basis = basis, observed = observed, printed = printed,
             difference = observed - printed, tolerance = tol,
             status = ifelse(!ok, "not_evaluable", ifelse(abs(observed - printed) <= tol + 1e-9, "pass", "mismatch")),
             note = note, stringsAsFactors = FALSE)
}
v <- function(sp, rg) final.dataframe$Total_spines_basal_arbor_avg_cell[final.dataframe$Species == sp & final.dataframe$Region == rg]
legend_off <- sum(leg$value != res$value[match(paste(leg$Species, leg$Region), paste(res$Species, res$Region))])
table_checks <- rbind(
  chk("figure3_legend_equals_results", "the 6 Figure 3 legend values equal the RESULTS values; observed = number that differ",
      legend_off, 0, 0),
  chk("pfc_more_than_temporal_human_macaque", "\"cells in the PFC of humans and macaques ... more spinous than those in the temporal lobe\"; observed = violations",
      sum(v("Human", "Prefrontal") <= v("Human", "Temporal"), v("Macaque", "Prefrontal") <= v("Macaque", "Temporal")), 0, 0),
  chk("frontal_less_than_temporal_marmoset", "\"In marmosets, however, cells in the frontal lobe ... less spinous than those in the temporal lobe\"; observed = violations",
      sum(v("Marmoset", "Prefrontal") >= v("Marmoset", "Temporal")), 0, 0),
  chk("temporal_more_than_occipital_all", "\"In all three species, cells in the temporal lobe were more spinous than those in the occipital lobe\"; observed = violations",
      sum(vapply(c("Human", "Macaque", "Marmoset"), function(s) v(s, "Temporal") <= v(s, "Occipital"), logical(1))), 0, 0)
)
tally <- table(factor(table_checks$status, c("pass", "mismatch", "not_evaluable")))
message(item_name, ": table checks  pass=", tally[["pass"]], "  mismatch=", tally[["mismatch"]],
        "  not_evaluable=", tally[["not_evaluable"]])
if (tally[["mismatch"]] > 0L) {
  bad <- table_checks[table_checks$status == "mismatch", ]
  for (i in seq_len(nrow(bad)))
    warning(sprintf("%s: %s observed %.6g vs printed %.6g", bad$check_id[i], bad$basis[i],
                    bad$observed[i], bad$printed[i]), call. = FALSE)
}

## ---- outputs ----------------------------------------------------------------
write.csv(final.dataframe, paste0(base, ".csv"), row.names = FALSE, na = "NA",
          fileEncoding = "UTF-8")
message(item_name, ": ", nrow(final.dataframe), " rows x ", ncol(final.dataframe),
        " cols written to ", base, ".csv")

## ---- public TSV ---------------------------------------------------------------
## Item encoded is looked up in __ReadMe.xlsx by Item name. While the item is not
## yet registered, the code is derived exactly as the registry formula would
## build it (DOI with "/" percent-encoded, "_", item locus) and the README says
## the item awaits registration; the registry stays the authority.
doi <- "10.1523/JNEUROSCI.21-17-j0002.2001"
root <- folder
while (dirname(root) != root && !file.exists(file.path(root, "__ReadMe.xlsx"))) root <- dirname(root)
item_encoded <- NA_character_
if (file.exists(file.path(root, "__ReadMe.xlsx"))) {
  registry <- readxl::read_excel(file.path(root, "__ReadMe.xlsx"), sheet = "Sheet1",
                                 .name_repair = "minimal")
  item_encoded <- registry[["Item encoded"]][match(item_name, registry[["Item name"]])]
}
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
  item_encoded <- paste0(gsub("/", "%2F", doi, fixed = TRUE), "_", locus)
  message(item_name, ": not (yet) in __ReadMe.xlsx; public TSV named by the derived code ",
          item_encoded, " (awaiting registration)")
}
stopifnot(!grepl("_$", item_encoded))
tsv_dir <- file.path(root, "__Public", "comparative-data")
if (dir.exists(tsv_dir)) {
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, quote = TRUE, na = "", fileEncoding = "UTF-8")
  message(item_name, ": public TSV ", item_encoded, ".tsv")
} else warning(item_name, ": __Public/comparative-data not found; public TSV not written.")
