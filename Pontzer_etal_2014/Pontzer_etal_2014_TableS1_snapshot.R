# Capture the printed Table S1 from page 7 of the supplied supporting PDF.
# This script writes only the frozen, source-order snapshot. It does not
# normalize labels, convert units, or create analysis/public data.
## step 42: publisher sources are read through ONE helper (_helpers/source_files.R); see _REPO_BOUNDARY.md
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  h <- file.path(d, "_helpers", "source_files.R")
  if (file.exists(h)) source(h, local = FALSE) else {   # a lone folder without the repository: the file must sit beside the script
    nm <- function(paper, name) stop("PRIVATE SOURCE NOT MOUNTED: ", paper, "/", name, call. = FALSE)
    assign("evom1_source_file", function(paper, name, ..., must_exist = TRUE) {
      p <- file.path(getwd(), name, ...); if (file.exists(p) || !must_exist) p else nm(paper, name) }, envir = globalenv())
    assign("evom1_source_dir", function(paper, ..., must_exist = TRUE) nm(paper, file.path(...)), envir = globalenv())
    assign("evom1_source_list", function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE)
      list.files(getwd(), pattern = pattern, full.names = full.names, ignore.case = ignore.case), envir = globalenv())
  }
})
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (length(a) != 1L) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", a)))
item_name <- sub("_snapshot\\.R$", "", basename(sub("^--file=", "", a)))
pdf <- evom1_source_file("Pontzer_etal_2014", "pnas.201316940si.pdf")
if (!file.exists(pdf)) stop("Supporting PDF is missing")
txt <- tempfile(fileext = ".txt")
on.exit(unlink(txt), add = TRUE)
status <- system2("pdftotext", c("-f", "7", "-l", "7", "-layout",
                                  shQuote(pdf), shQuote(txt)))
if (!identical(status, 0L)) stop("pdftotext failed")
lines <- readLines(txt, warn = FALSE, encoding = "UTF-8")
start <- grep("^Table S1\\. Additional information for primate TEE samples", lines)
first <- grep("^M\\. murinus[[:space:]]+Wild", lines)
last <- grep("^G\\. gorilla[[:space:]]+Zoo", lines)
if (length(start) != 1L || length(first) != 1L || length(last) != 1L ||
    !(start < first && first < last)) stop("Table S1 boundaries changed")
body <- lines[first:last]
body <- body[nzchar(trimws(body))]

cols <- c("Species", "Population", "N", "Mean age, y",
          "Body mass Mean, kg", "Body mass SD", "Body mass Range",
          "TEE Mean, kcal/d", "TEE SD", "TEE Range", "Notes")
rows <- list()
for (line in body) {
  fields <- strsplit(trimws(line), "[[:space:]]{2,}", perl = TRUE)[[1]]
  if (length(fields) >= 10L) {
    if (length(fields) == 10L) fields <- c(fields, "")
    if (length(fields) != 11L) stop("Unexpected number of fields: ", line)
    rows[[length(rows) + 1L]] <- fields
  } else {
    if (!length(rows)) stop("Continuation before first row")
    # The PDF wraps long species, population, and note cells. Preserve the
    # printed words while joining a wrapped cell to its row.
    extra <- function(a, b) trimws(substr(line, a, b))
    for (j in c(1L, 2L, 11L)) {
      part <- switch(as.character(j), `1` = extra(1, 20),
                     `2` = extra(21, 36), `11` = extra(127, nchar(line)))
      if (nzchar(part)) rows[[length(rows)]][j] <-
        paste(rows[[length(rows)]][j], part)
    }
  }
}
snapshot <- as.data.frame(do.call(rbind, rows), stringsAsFactors = FALSE,
                          check.names = FALSE)
names(snapshot) <- cols
stopifnot(nrow(snapshot) == 19L,
          identical(snapshot$Species[c(1, 19)], c("M. murinus", "G. gorilla")),
          identical(snapshot$N[17], "195"),
          identical(snapshot$Species[2], "Lepilemur ruficaudatus"),
          identical(snapshot$Population[10], "Research station"))
grid <- rbind(
  c("Table S1. Additional information for primate TEE samples (Table 1)", rep("", 10)),
  c("Species", "Population", "N", "Mean age, y", "Body mass", "", "", "TEE", "", "", "Notes"),
  c("Species", "Population", "N", "Mean age, y", "Mean, kg", "SD", "Range", "Mean, kcal/d", "SD", "Range", "Notes"),
  as.matrix(snapshot)
)
write.table(grid, file.path(folder, paste0(item_name, "_snapshot.csv")),
            sep = ",", row.names = FALSE, col.names = FALSE, quote = TRUE,
            na = "", fileEncoding = "UTF-8")
cat(item_name, ": captured ", nrow(snapshot), " printed rows\n", sep = "")
