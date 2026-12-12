## Capture only the printed Table 1 from the local publisher PDF.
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
me <- "HerculanoHouzel_etal_2014_Table1_snapshot.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_path <- normalizePath(sub("^--file=", "", a[1]))
folder <- dirname(script_path)
base <- sub("_snapshot\\.R$", "", me)
pdf <- evom1_source_file("HerculanoHouzel_etal_2014", "Herculano-Houze-2014-The elephant brain in num.pdf")
lines <- strsplit(pdftools::pdf_text(pdf)[[2]], "\n", fixed = TRUE)[[1]]
start <- match("Table 1 | Cellular composition of the African elephant brain.", trimws(lines))
stopifnot(!is.na(start))
header <- trimws(strsplit(trimws(lines[start + 2L]), "\\s{2,}")[[1]])
stopifnot(length(header) == 7L, identical(header[1], "Structure"))
body <- lines[(start + 4L):(start + 17L)]
cells <- lapply(body, function(x) trimws(strsplit(trimws(x), "\\s{2,}")[[1]]))
stopifnot(length(cells) == 14L, all(lengths(cells) == 7L),
          cells[[1]][1] == "Whole brain", cells[[14]][1] == "Olfactory bulb")
foot <- paste(trimws(lines[(start + 19L):(start + 21L)]), collapse = " ")
stopifnot(grepl("All figures refer to 2 times", foot, fixed = TRUE))
snap <- as.data.frame(do.call(rbind, c(cells, list(c(foot, rep("", 6L))))),
                      stringsAsFactors = FALSE)
names(snap) <- header
path <- file.path(folder, paste0(base, "_snapshot.csv"))
if (file.exists(path)) stop("Frozen snapshot exists: ", path)
utils::write.csv(snap, path, row.names = FALSE, na = "", fileEncoding = "UTF-8")
