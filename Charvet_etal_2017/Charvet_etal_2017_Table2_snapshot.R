## Freeze printed Table 2 from PDF page 4, with three verified text-layer corrections.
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
me <- "Charvet_etal_2017_Table2_snapshot.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (!length(a)) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", a[1])))
item_name <- sub("_snapshot\\.R$", "", me)
pdf <- evom1_source_file("Charvet_etal_2017", "Charvet-2017-Combining diffusion magnetic reso.pdf")
lines <- strsplit(pdftools::pdf_text(pdf)[4], "\n", fixed = TRUE)[[1]]
start <- grep("^Red panda[[:space:]]{2,}Ailurus fulgens", trimws(lines))
end <- grep("^Rat[[:space:]]{2,}Rattus norvegicus", trimws(lines))
stopifnot(length(start) == 1L, length(end) == 1L)
cells <- lapply(lines[start:end], function(line)
  strsplit(trimws(line), "[[:space:]]{2,}", perl = TRUE)[[1]])
cells <- cells[lengths(cells) == 9L]
stopifnot(length(cells) == 23L)
snapshot <- as.data.frame(do.call(rbind, cells), stringsAsFactors = FALSE)
names(snapshot) <- c("Common name", "Species", "Upper-layer/lower-layer neurons counted",
  "Brain weight (g)", "Age", "Sex", "Sections sampled",
  "Section thickness (µm)", "Optical disector (µm)")
## The selectable PDF text has 'Callithirx', a control character for the
## hippo's approximate age, and 'mm' for the micrometre headers. The rendered
## table (PDF p. 4) shows the forms frozen here; no measurement is changed.
snapshot$Species[snapshot$`Common name` == "Pygmy marmoset"] <- "Callithrix pygmaea"
snapshot$Age[snapshot$`Common name` == "River hippopotamus"] <- "~60 y"
out <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (file.exists(out)) {
  old <- utils::read.csv(out, check.names = FALSE, colClasses = "character")
  if (!identical(old, snapshot)) stop("Frozen snapshot differs from PDF extraction")
} else {
  utils::write.csv(snapshot, out, row.names = FALSE, fileEncoding = "UTF-8")
}
cat(item_name, ": ", nrow(snapshot), " source-order specimen rows\n", sep = "")
