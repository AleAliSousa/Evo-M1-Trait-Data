## Freeze Table 6 from the locally held Europe PMC full-text XML.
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
me <- "Naumann_etal_2016_Table6_snapshot.R"
a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
if (!length(a)) stop("Run with Rscript")
folder <- dirname(normalizePath(sub("^--file=", "", a[1])))
item_name <- sub("_snapshot\\.R$", "", me)
doc <- xml2::read_xml(evom1_source_file("Naumann_etal_2016", "Naumann_etal_2016_fullText.xml"))
wrap <- xml2::xml_find_all(doc, ".//table-wrap")
labels <- vapply(wrap, function(x) xml2::xml_text(xml2::xml_find_first(x, "./label")), character(1))
hit <- which(labels == "Table 6")
stopifnot(length(hit) == 1L)
tab <- xml2::xml_find_first(wrap[[hit]], ".//table")
for (sup in rvest::html_elements(tab, "sup"))
  xml2::xml_set_text(sup, paste0("^", xml2::xml_text(sup)))
snapshot <- as.data.frame(rvest::html_table(tab, fill = TRUE), stringsAsFactors = FALSE)
stopifnot(nrow(snapshot) == 5L)
out <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (file.exists(out)) {
 old <- utils::read.csv(out, check.names = FALSE, colClasses = "character", na.strings = NULL)
 if (!identical(unname(as.matrix(old)), unname(as.matrix(snapshot))))
   stop("Frozen snapshot differs from full-text XML")
} else {
 utils::write.csv(snapshot, out, row.names = FALSE, fileEncoding = "UTF-8")
}
cat(item_name, ": ", nrow(snapshot), " source-order rows\n", sep = "")
