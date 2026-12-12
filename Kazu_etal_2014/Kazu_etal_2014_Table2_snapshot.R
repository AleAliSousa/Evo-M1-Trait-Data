## Capture only the printed Table 2, including its printed species spellings.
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
me <- "Kazu_etal_2014_Table2_snapshot.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_path <- normalizePath(sub("^--file=", "", a[1]))
folder <- dirname(script_path)
base <- sub("_snapshot\\.R$", "", me)
pdf <- evom1_source_file("Kazu_etal_2014", "Kazu-2014-Cellular scaling rules for the brain.pdf")
lines <- strsplit(pdftools::pdf_text(pdf)[[10]], "\n", fixed = TRUE)[[1]]
start <- grep("Table 2 \\| Cortical areas, volumes and folding index", lines)
stopifnot(length(start) == 1L)
header <- trimws(strsplit(trimws(lines[start + 2L]), "\\s{2,}")[[1]])
body <- lines[(start + 4L):(start + 13L)]
records <- lapply(seq(1L, 9L, 2L), function(j) {
  p <- trimws(strsplit(trimws(body[j]), "\\s{2,}")[[1]])
  stopifnot(length(p) == 5L)
  c(paste(p[1], trimws(body[j + 1L])), p[2:5])
})
stopifnot(length(header) == 5L, length(records) == 5L,
          records[[1]][1] == "Sus scrofa domesticus")
foot <- paste(trimws(lines[(start + 15L):(start + 17L)]), collapse = " ")
stopifnot(grepl("one single hemisphere", foot, fixed = TRUE))
snap <- as.data.frame(do.call(rbind, c(records, list(c(foot, rep("", 4L))))),
                      stringsAsFactors = FALSE)
names(snap) <- header
path <- file.path(folder, paste0(base, "_snapshot.csv"))
if (file.exists(path)) stop("Frozen snapshot exists: ", path)
utils::write.csv(snap, path, row.names = FALSE, na = "", fileEncoding = "UTF-8")
