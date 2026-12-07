# Isler_vanSchaik_2006_AppendixAReferences.R ---------------------------------
#
# Item reader for Isler & van Schaik (2006), Biology Letters 2:557-560,
# https://doi.org/10.1098/rsbl.2006.0538 -- Electronic Appendix A references:
# the 14 published sources of the paper's 313-species brain/body compilation,
# as frozen by Isler_vanSchaik_2006_AppendixAReferences_snapshot.R from
# rsbl20060538supp1.pdf p.1. No numeric data; every row is provenance for the
# compilation (data_role "info"), secondary relative to this paper.
#
# The output columns deliberately match the folder's earlier one-off
# extraction, Isler_vanSchaik_2006_AppendixA_references.csv (built 2026-10-30
# by a one-off PyMuPDF pass, see the folder NOTE), restricted to its 14
# bibliography rows: that file's two unpublished-database rows and its
# authors'-own-measurements row have no bibliography entry and are not part
# of this item. As a check, this reader compares its output against those 14
# rows (ref_key set, and citation text after whitespace normalisation) and
# warns on any difference; the frozen snapshot governs.
#
# Registry: the paper's __ReadMe.xlsx row (Isler & van Schaik 2006) carries
# no Item number yet. Until it is given the locus "AppendixAReferences",
# this reader falls back to the derived item code
# 10.1098%2Frsbl.2006.0538_AppendixAReferences and says so.
#
# Writes Isler_vanSchaik_2006_AppendixAReferences.csv in this folder and the
# registry-coded TSV in __Public/comparative-data. Requires readxl.

.sp <- local({
  me <- "Isler_vanSchaik_2006_AppendixAReferences.R"
  for (k in rev(seq_len(sys.nframe()))) {
    sr <- get0("srcref", envir = sys.frame(k), inherits = FALSE)
    if (!is.null(sr)) {
      sf <- attr(sr, "srcfile")
      if (!is.null(sf) && !is.null(sf$filename) &&
          identical(basename(sf$filename), me))
        return(normalizePath(sf$filename))
    }
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) {
    f0 <- sub("^--file=", "", a[1])
    if (identical(basename(f0), me)) return(normalizePath(f0))
  }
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
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p) && identical(basename(p), me)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp); setwd(folder)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- dirname(folder)

## --- locate the TSV name from the registry ----------------------------------
item_encoded <- NULL
if (requireNamespace("readxl", quietly = TRUE)) {
  filecodes <- readxl::read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1",
                                  col_types = "text", .name_repair = "minimal")
  i <- which(!is.na(filecodes[["Item name"]]) & filecodes[["Item name"]] == item_name)
  if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
}
if (is.null(item_encoded) || is.na(item_encoded) || !nzchar(item_encoded)) {
  locus <- sub("^Isler_vanSchaik_2006_", "", item_name)
  item_encoded <- paste0("10.1098%2Frsbl.2006.0538_", locus)
  message("Registry has no Item encoded for ", item_name,
          " yet (the paper's row has no Item number); using the derived code ",
          item_encoded, " for the TSV name.")
}
stopifnot(!grepl("_$", item_encoded))
tsv_dir <- file.path(base, "__Public", "comparative-data")

snap_path <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!file.exists(snap_path))
  stop("Snapshot not found: ", snap_path, " -- run ",
       paste0(item_name, "_snapshot.R"), " first.", call. = FALSE)
snap <- utils::read.csv(snap_path, check.names = FALSE, stringsAsFactors = FALSE,
                        fileEncoding = "UTF-8-BOM", na.strings = NULL)
stopifnot(nrow(snap) == 14L, all(c("ref_key", "citation_as_printed") %in% names(snap)))

notes <- c(
  "Mace et al. (1981)" = "Appendix A states a 0.59 g shift in the rodent data of this source was corrected (G. Mace, pers. com.) before use; compiler correction, not applied to any repo table",
  "Bauchot (1985)" = "title printed 'artiodacytles' (sic), kept verbatim",
  "Gittleman (1986)" = "no year letter; title printed 'Carnivore size, behavioral ecology, and phylogeny' (Isler & van Schaik 2009 SOM prints 'Carnivore brain size, ...' as 1986a); kept verbatim",
  "Iwaniuk (2001)" = "single-author ground-squirrel dimorphism paper; distinct from Iwaniuk et al. 2001 (play) cited by Isler & van Schaik 2009"
)

final.dataframe <- data.frame(
  ref_key = snap$ref_key,
  cited_in_column = "brain_and_body_mass_sources",
  ## collapse printed line breaks: a break after a hyphen is line-break
  ## hyphenation and joins directly ("23-\n36" -> "23-36"); any other break
  ## becomes a space. Per line, not by character class (see the snapshot
  ## script's note on this VM's bracket-class "rn" bug).
  citation = vapply(strsplit(snap$citation_as_printed, "\n", fixed = TRUE), function(ls) {
    out <- ls[1]
    for (ln in ls[-1]) out <- if (grepl("-$", out)) paste0(out, ln) else paste(out, ln)
    out
  }, character(1)),
  note = unname(notes[snap$ref_key]),
  source_location = "rsbl20060538supp1.pdf p.1, Appendix A: Brain mass data",
  data_role = "info",
  stringsAsFactors = FALSE
)
final.dataframe$note[is.na(final.dataframe$note)] <- ""

## --- check against the folder's earlier one-off extraction ------------------
old_path <- file.path(folder, "Isler_vanSchaik_2006_AppendixA_references.csv")
if (file.exists(old_path)) {
  old <- utils::read.csv(old_path, check.names = FALSE, stringsAsFactors = FALSE,
                         fileEncoding = "UTF-8-BOM", na.strings = NULL)
  old <- old[old$ref_key %in% final.dataframe$ref_key, ]
  norm <- function(x) gsub("\\s+", " ", trimws(x))
  same_keys <- setequal(old$ref_key, final.dataframe$ref_key)
  m <- match(final.dataframe$ref_key, old$ref_key)
  same_text <- same_keys && all(norm(old$citation[m]) == norm(final.dataframe$citation))
  message("Check vs the 2026-10-30 one-off extraction: ", nrow(old),
          " bibliography rows; ref_keys ", if (same_keys) "match" else "DIFFER",
          "; citations ", if (same_text) "match" else "DIFFER")
  if (!same_keys || !same_text)
    warning("Output differs from Isler_vanSchaik_2006_AppendixA_references.csv; ",
            "the frozen snapshot governs -- see the item README.")
}

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "", fileEncoding = "UTF-8")
dir.create(tsv_dir, recursive = TRUE, showWarnings = FALSE)
utils::write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
                   sep = "\t", row.names = FALSE, na = "", quote = TRUE,
                   fileEncoding = "UTF-8")
message(item_name, ": ", nrow(final.dataframe),
        " rows; provenance only, not added to primary merges")
