# Heiss_etal_1984_TABLE4.R ---------------------------------------------------
#
# Heiss, Pawlik, Herholz, Wagner, Goldner & Wienhard (1984), Journal of
# Cerebral Blood Flow and Metabolism 4: 212-223. TABLE 4 "Regional cerebral
# metabolic rates for glucose (CMRglu) in normal human subjects. Comparison
# of autoradiographic CMRglu values from present study with those in the
# literature", p. 221.
#
# Reads the frozen snapshot (Heiss_etal_1984_TABLE4_snapshot.csv, written by
# Heiss_etal_1984_TABLE4_snapshot.R):
#   - one analysis row per non-blank printed cell (22 regions x the studies
#     that report them); each cell "mean/CV" is split into the CMRglu mean
#     (umol/100 g/min, the project unit, no conversion) and the coefficient
#     of variation (%);
#   - a blank cell (the study did not report the region) makes no row;
#   - a CV printed as "-" (Reivich et al. 1979, two cells) or "?" (Alavi
#     et al. 1981, every cell) is kept in cv_printed with cv_numeric NA.
#
# Data role: SECONDARY. Nine of the ten columns re-report other studies'
# values; the first column (Present study) is the authors' own
# autoradiographic CMRglu, identical to TABLE 3's autoradiographic columns
# - that identity is checked in internal_checks/, not here. This table
# carries no relation inside itself that a table check could recompute
# (HOWTO section 7a: most tables have none; none is invented).
# No table value is typed in this script.

.sp <- local({
  me <- "Heiss_etal_1984_TABLE4.R"
  ## 1) Sourced with source references kept (source() / RStudio Source):
  ##    the innermost calling expression that carries a srcfile wins.
  for (k in rev(seq_len(sys.nframe()))) {
    sr <- get0("srcref", envir = sys.frame(k), inherits = FALSE)
    if (!is.null(sr)) {
      sf <- attr(sr, "srcfile")
      if (!is.null(sf) && !is.null(sf$filename) &&
          identical(basename(sf$filename), me))
        return(normalizePath(sf$filename))
    }
  }
  ## 2) Rscript direct run: --file= names this script.
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) {
    f0 <- sub("^--file=", "", a[1])
    if (identical(basename(f0), me)) return(normalizePath(f0))
  }
  ## 3) sys.source() by the dataset builder: its call names the file
  ##    (a literal path or a variable holding one).
  calls <- sys.calls()
  for (k in rev(seq_along(calls))) {
    cl <- calls[[k]]
    if (!is.call(cl) || !identical(deparse(cl[[1L]]), "sys.source")) next
    f <- tryCatch(eval(cl[[2L]], envir = sys.frame(k)), error = function(e) NULL)
    if (is.null(f) || !is.character(f)) f <- cl[[2L]]
    if (is.character(f) && length(f) == 1L && nzchar(f) &&
        identical(basename(f), me))
      return(normalizePath(f))
  }
  ## 4) RStudio: the editor's active document.
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p) && identical(basename(p), me)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp); setwd(folder)
item_name <- sub("\\.R$", "", basename(.sp))
base  <- item_name
paper <- basename(folder)
locus <- sub(paste0("^", paper, "_"), "", item_name)

read_snapshot <- function(file, header = FALSE) {
  x <- utils::read.csv(file, header = header, colClasses = "character", na.strings = character(0),
                check.names = FALSE, encoding = "UTF-8")
  if (header) return(x)
  x <- as.matrix(x); dimnames(x) <- NULL; x
}
num_of <- function(x) suppressWarnings(as.numeric(gsub("\\s+", "", x)))

snap <- read_snapshot(paste0(base, "_snapshot.csv"))
stopifnot(identical(dim(snap), c(26L, 11L)), snap[1, 1] == "TABLE 4",
          snap[3, 2] == "Present study")

studies <- data.frame(
  col = 2:11,
  study_as_published = gsub("\n", " ", snap[3, 2:11], fixed = TRUE),
  study_id = c("present_study", "reivich_1979", "kuhl_1980", "alavi_1981",
               "mazziotta_1981", "kuhl_1982", "hawkins_1983", "rapoport_1983",
               "rougemont_1983", "schwartz_1983"),
  stringsAsFactors = FALSE)

data_rows <- 4:25
out <- do.call(rbind, lapply(seq_along(data_rows), function(i) {
  r <- data_rows[i]
  do.call(rbind, lapply(seq_len(nrow(studies)), function(j) {
    cell <- snap[r, studies$col[j]]
    if (!nzchar(cell)) return(NULL)
    parts <- strsplit(cell, "/", fixed = TRUE)[[1]]
    stopifnot(length(parts) == 2L)
    data.frame(printed_row = r, structure_order = i,
               structure_as_published = snap[r, 1],
               study_as_published = studies$study_as_published[j],
               study_id = studies$study_id[j],
               cell_as_printed = cell,
               mean_printed = parts[1], cv_printed = parts[2],
               value_numeric = num_of(parts[1]),
               cv_numeric = num_of(parts[2]),
               unit_as_printed = "µmol/100 g/min / %",
               stringsAsFactors = FALSE)
  }))
}))
out$CMRglc.umol_100g_min <- out$value_numeric
out$species_as_published <- "normal human subjects"
out$note <- NA_character_
out$note[out$cv_printed == "—"] <- "CV printed as an em dash (not reported). Kept as printed."
out$note[out$cv_printed == "?"] <- "CV printed as '?' (not reported). Kept as printed."
stopifnot(!anyNA(out$value_numeric), all(out$value_numeric > 0))
final.dataframe <- out
rownames(final.dataframe) <- NULL

## ---- outputs ----------------------------------------------------------------
utils::write.csv(final.dataframe, paste0(base, ".csv"), row.names = FALSE, na = "NA",
          fileEncoding = "UTF-8")
message(item_name, ": ", nrow(final.dataframe), " rows x ", ncol(final.dataframe),
        " cols written to ", base, ".csv")

## ---- public TSV ---------------------------------------------------------------
doi <- "10.1038/jcbfm.1984.30"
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
  utils::write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, quote = TRUE, na = "", fileEncoding = "UTF-8")
  message(item_name, ": public TSV ", item_encoded, ".tsv")
} else warning(item_name, ": __Public/comparative-data not found; public TSV not written.")
