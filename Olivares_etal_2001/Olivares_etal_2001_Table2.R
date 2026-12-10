## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Olivares, R., Montiel, J., & Aboitiz, F. (2001). Species differences and
## similarities in the fine structure of the mammalian corpus callosum.
## Brain, Behavior and Evolution, 57(2), 98-105.
## https://doi.org/10.1159/000047229
##
## TABLE 2 (printed p. 103): "Summary of data from previous studies regarding
## callosal fiber composition in different species" -- 15 earlier studies
## summarised by the authors: for each, the callosal region and species, the
## range, median and average of (internal) axon diameters (um), and the
## percentage of unmyelinated (UM) fibers, with myelinated (Myel) values split
## out on their own lines where the summary separates them, and postnatal-day
## tags (P60, P150, P527) printed inside three cells. SOURCE: the Karger
## publisher PDF in this folder ('Olivares-2001-Species Differences and
## Similari.pdf', 8 pp. = the complete article, printed pp. 98-105). The
## snapshot was transcribed by hand from the rendered page image (300 dpi);
## no OCR/text layer was used as numerical authority.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the snapshot
## transcribes the whole of Table 2, every column, and the analysis CSV
## builds every printed value: 79 rows, ALL SECONDARY -- nothing in this
## table was measured for the present study, so each row's provenance names
## the summarised study it comes from, and counting belongs at those original
## sources (none of which is an item in this dataset yet; checked 2026-12-09
## against the compiled dataset and the registry). Printed-form quirks kept
## and documented in the item README: the table spells 'Pressl' for Preissl;
## the La Mantia and Rakic body row prints its % UM range descending
## ('10.9-5.5'); two entries (La Mantia and Rakic; Miller et al.) name their
## species on one line only, and one entry (Innocenti et al.) prints its
## region on a line of its own -- the reader's line map below states how each
## printed line is read.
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

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE, fileEncoding = "UTF-8")
names(raw) <- c("Source", "RegionSpecies", "Range", "Median", "Average", "PctUM")
## Data lines are the 26 printed lines of the table body: a line counts when
## its region/species cell is filled or any data cell is (two continuation
## lines -- the Waxman and Swadlow myelinated line and the Berbel and
## Innocenti myelinated line -- have an empty region/species cell but carry
## values). The closing
## footnote line has neither and drops out here.
has_cell <- function(x) !is.na(x) & nzchar(trimws(x))
keep <- has_cell(raw$RegionSpecies) | has_cell(raw$Range) | has_cell(raw$Median) |
        has_cell(raw$Average) | has_cell(raw$PctUM)
raw <- raw[keep, , drop = FALSE]
stopifnot(nrow(raw) == 26L)
raw$RegionSpecies[!has_cell(raw$RegionSpecies)] <- ""
## Fill the Source down over each entry's continuation lines, as printed.
last <- ""
for (i in seq_len(nrow(raw))) {
  if (!is.na(raw$Source[i]) && nzchar(trimws(raw$Source[i]))) last <- trimws(raw$Source[i])
  raw$Source[i] <- last
}
stopifnot(length(unique(raw$Source)) == 15L)

## How each printed line is read: region and species for every line. The
## table names a species (in bold in print) and, for some entries, a region;
## where an entry names its species on one line only (La Mantia and Rakic:
## macaque, on the genu line; Aboitiz et al.: human, on the genu line;
## Miller et al.: macaque, on the genu line) the entry's other lines carry
## that species, as the summarised studies make unambiguous (see the item
## README and species key). 'areas 17-18' (line 21) is a region header for
## the Innocenti et al. entry and carries no values of its own.
line_map <- data.frame(
  line = 1:26,
  region = c("not stated", "SM cortex", "not stated",
             "splenium", "splenium", "splenium",
             "not stated", "not stated", "not stated", "not stated", "not stated",
             "not stated",
             "splenium", "body", "genu",
             "not stated", "not stated",
             "splenium", "body", "genu",
             "areas 17-18", "areas 17-18", "areas 17-18",
             "splenium", "body", "genu"),
  species_label = c("cat", "cat", "rat",
                    "rabbit", "rabbit", "macaque",
                    "cat", "cat", "cat", "cat", "cat",
                    "rat",
                    "macaque", "macaque", "macaque",
                    "mouse", "monkey",
                    "human", "human", "human",
                    "", "cat", "mouse",
                    "macaque", "macaque", "macaque"),
  species = c("Felis catus", "Felis catus", "Rattus norvegicus",
              "Oryctolagus cuniculus", "Oryctolagus cuniculus", "Macaca mulatta",
              "Felis catus", "Felis catus", "Felis catus", "Felis catus", "Felis catus",
              "Rattus norvegicus",
              "Macaca mulatta", "Macaca mulatta", "Macaca mulatta",
              "Mus musculus", "Macaca mulatta",
              "Homo sapiens", "Homo sapiens", "Homo sapiens",
              "", "Felis catus", "Mus musculus",
              "Macaca nemestrina", "Macaca nemestrina", "Macaca nemestrina"),
  stringsAsFactors = FALSE)
## The region/species cells must stand exactly as transcribed, line by line
## (empty on the two myelinated continuation lines), so the line map above
## can never drift onto the wrong printed line unnoticed.
stopifnot(identical(trimws(raw$RegionSpecies), c(
  "cat", "SM cortex, cat", "rat", "splenium, rabbit", "", "splenium, macaque",
  "cat", "cat", "cat", "cat", "", "rat", "splenium", "body", "genu, macaque",
  "mouse", "monkey", "splenium", "body", "genu, human", "areas 17–18",
  "cat", "mouse", "splenium", "body", "genu, macaque")))

## Parse one printed data cell into zero or more (statistic, value) pairs,
## extracting the fiber class (UM / Myel suffix) and the postnatal-day tag.
parse_cell <- function(x, column) {
  if (is.na(x) || !nzchar(trimws(x))) return(list())
  x <- trimws(x)
  age <- ""
  m <- regmatches(x, regexec(";\\s*(P[0-9]+)\\s*$", x))[[1L]]
  if (length(m) == 2L) { age <- m[2L]; x <- trimws(sub(";\\s*P[0-9]+\\s*$", "", x)) }
  fiber <- "all fibers"
  if (grepl("\\sUM$", x)) { fiber <- "unmyelinated"; x <- trimws(sub("\\sUM$", "", x)) }
  if (grepl("\\sMyel$", x)) { fiber <- "myelinated"; x <- trimws(sub("\\sMyel$", "", x)) }
  stat_base <- switch(column, Range = "range", Median = "median", Average = "mean",
                      PctUM = "value")
  out <- list()
  add <- function(statistic, value) out[[length(out) + 1L]] <<- list(
    statistic = statistic, value = value, fiber = fiber, age = age)
  if (grepl("^>", x)) {
    add("lower bound", as.numeric(sub("^>", "", x)))
  } else if (grepl("–", x, fixed = TRUE)) {
    v <- as.numeric(strsplit(x, "–", fixed = TRUE)[[1L]])
    stopifnot(length(v) == 2L)
    add(paste0(stat_base, ", range minimum"), min(v))
    add(paste0(stat_base, ", range maximum"), max(v))
  } else {
    add(stat_base, as.numeric(x))
  }
  out
}

rows <- list()
for (i in seq_len(nrow(raw))) {
  lm <- line_map[line_map$line == i, ]
  if (!nzchar(lm$species_label)) next  # the value-less 'areas 17-18' header line
  for (column in c("Range", "Median", "Average", "PctUM")) {
    for (pc in parse_cell(raw[[column]][i], column)) {
      is_pct <- column == "PctUM"
      rows[[length(rows) + 1L]] <- data.frame(
        cited_source = raw$Source[i],
        species_as_published = lm$species_label, species = lm$species,
        structure = if (lm$region == "not stated") "Corpus callosum (region not stated)"
                    else paste0("Corpus callosum (", lm$region, ")"),
        fiber_class = if (is_pct) "all fibers (myelinated and unmyelinated)" else pc$fiber,
        measure = if (is_pct) "unmyelinated fibers" else "axon diameter",
        statistic = pc$statistic,
        value = pc$value, unit = if (is_pct) "%" else "µm",
        age_class = if (nzchar(pc$age)) paste0("postnatal day ", sub("^P", "", pc$age)) else "not stated",
        data_role = "secondary",
        provenance = paste0("as summarised in Olivares et al. (2001), Table 2, from ",
                            raw$Source[i], "; not measured for the present study -- ",
                            "count at the original source"),
        source = item_name, stringsAsFactors = FALSE)
    }
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values
## stay as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 79L,
          all(final.dataframe$data_role == "secondary"),
          all(final.dataframe$value >= 0),
          all(final.dataframe$value[final.dataframe$unit == "µm"] < 9),
          all(final.dataframe$value[final.dataframe$unit == "%"] <= 100))
## Text cross-checks (Discussion, printed p. 103): among previous studies the
## rat % UM extremes are 19 (Gravel et al.) and 46.4 (Seggie and Berry), and
## the cat extremes are 0 (Naito et al.) and 85 (Remahl and Hildebrand);
## Koppel and Innocenti's cat range is 43-58 and Berbel and Innocenti's cat
## value is 73.7 ('about 74%' in the text).
pct <- final.dataframe[final.dataframe$measure == "unmyelinated fibers", ]
rat_pct <- pct$value[pct$species == "Rattus norvegicus"]
cat_pct <- pct$value[pct$species == "Felis catus"]
stopifnot(min(rat_pct) == 19, max(rat_pct) == 46.4,
          min(cat_pct) == 0, max(cat_pct) == 85,
          all(c(43, 58) %in% cat_pct), 73.7 %in% cat_pct)
message(item_name, ": table checks done (79 analysis rows, all secondary; 15 summarised studies, 25 valued printed lines)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, shared with the Wong 2013,
## Latimer 1938 and Phillips 2015 readers): the registry lookup is attempted
## only when readxl is present. The built CSV and the checks above do not
## depend on it; when the item is unregistered the outcome is the same either
## way (TSV withheld).
if (requireNamespace("readxl", quietly = TRUE)) {
  for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
    f <- file.path(base, wb)
    if (is.na(item_encoded) && file.exists(f)) {
      filecodes <- readxl::read_excel(f, sheet = "Sheet1")
      i <- which(!is.na(filecodes[["Item name"]]) & key(filecodes[["Item name"]]) == key(item_name))
      if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
    }
  }
}
if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) && !grepl("_$", item_encoded)) {
  out <- file.path(base, "__Public", "comparative-data")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  utils::write.table(final.dataframe, file.path(out, paste0(item_encoded, ".tsv")),
                     sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
} else warning("Analysis CSV built; public TSV withheld until owner registration and Item encoded recalculation. No proposed identifier is treated as registry authority.")
message(item_name, ": ", nrow(final.dataframe), " analysis rows")
