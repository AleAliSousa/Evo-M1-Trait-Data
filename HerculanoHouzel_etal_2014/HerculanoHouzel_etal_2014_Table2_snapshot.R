## Capture only printed Table 2 from the right column of the local PDF page.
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
me <- "HerculanoHouzel_etal_2014_Table2_snapshot.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
script_path <- normalizePath(sub("^--file=", "", a[1]))
folder <- dirname(script_path)
base <- sub("_snapshot\\.R$", "", me)
pdf <- evom1_source_file("HerculanoHouzel_etal_2014", "Herculano-Houze-2014-The elephant brain in num.pdf")
lines <- strsplit(pdftools::pdf_text(pdf)[[2]], "\n", fixed = TRUE)[[1]]
start <- grep("Table 2 \\| Cortical areas and volumes in the African elephant", lines)
stopifnot(length(start) == 1L)
section <- trimws(substr(lines[(start + 1L):(start + 7L)], 84L, 200L))
cells <- lapply(section, function(x) trimws(strsplit(x, "\\s{2,}")[[1]]))
stopifnot(length(cells) == 7L, all(lengths(cells) == 2L),
          cells[[1]][1] == "Total cortical surface area, pial",
          cells[[7]][1] == "Cortical volume, white matter")
foot <- trimws(substr(lines[start + 9L], 84L, 200L))
stopifnot(foot == "Values for one hemisphere only.")
snap <- as.data.frame(do.call(rbind, c(cells, list(c(foot, "")))),
                      stringsAsFactors = FALSE)
names(snap) <- c("Measure", "Value")
path <- file.path(folder, paste0(base, "_snapshot.csv"))
if (file.exists(path)) stop("Frozen snapshot exists: ", path)
utils::write.csv(snap, path, row.names = FALSE, na = "", fileEncoding = "UTF-8")
