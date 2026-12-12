## Capture only printed Table 1 from the local publisher PDF.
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
me <- "Sarko_etal_2009_Table1_snapshot.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_path <- normalizePath(sub("^--file=", "", a[1]))
folder <- dirname(script_path)
base <- sub("_snapshot\\.R$", "", me)
pdf <- evom1_source_file("Sarko_etal_2009", "Sarko-2009-Cellular scaling rul.pdf")
lines <- strsplit(pdftools::pdf_text(pdf)[[4]], "\n", fixed = TRUE)[[1]]
start <- grep("^Table 1 \\| Comparative cellular composition", lines)
stopifnot(length(start) == 1L)
header <- trimws(strsplit(trimws(lines[start + 2L]), "\\s{2,}")[[1]])
body <- lines[(start + 4L):(start + 9L)]
cells <- lapply(body, function(x) trimws(strsplit(trimws(x), "\\s{2,}")[[1]]))
stopifnot(length(header) == 5L, all(lengths(cells) == 5L),
          cells[[1]][1] == "Smoky shrew", cells[[6]][1] == "Variation")
snap <- as.data.frame(do.call(rbind, cells), stringsAsFactors = FALSE)
names(snap) <- header
path <- file.path(folder, paste0(base, "_snapshot.csv"))
if (file.exists(path)) stop("Frozen snapshot exists: ", path)
utils::write.csv(snap, path, row.names = FALSE, na = "", fileEncoding = "UTF-8")
