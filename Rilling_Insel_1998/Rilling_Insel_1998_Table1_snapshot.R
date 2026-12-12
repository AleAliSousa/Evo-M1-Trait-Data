## Capture printed Table 1, p. 309 (PDF page 2), before analysis parsing.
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
script <- sub("^--file=", "", grep("^--file=", commandArgs(FALSE), value = TRUE))
folder <- dirname(normalizePath(script))
snapshot <- file.path(folder, sub("\\.R$", ".csv", basename(script)))
page <- pdftools::pdf_text(evom1_source_file("Rilling_Insel_1998", "rilling_insel_1998.pdf"))[2]
# The PDF font encodes some spaces as the currency sign in its text layer.
lines <- trimws(strsplit(gsub("¤", " ", page, fixed = TRUE), "\n", fixed = TRUE)[[1]])
caption <- grep("^Table 1\\.", lines)
header <- grep("^Species  +Common name", lines)
note <- grep("^M *= *Males", lines)
stopifnot(length(caption) == 1L, length(header) == 1L, length(note) == 1L,
          caption < header, header < note)

headings <- strsplit(lines[header], " {2,}")[[1]]
body <- lines[seq.int(header + 1L, note - 1L)]
cells <- strsplit(body[nzchar(body)], " {2,}")
stopifnot(length(headings) == 6L, headings[3] == "Number",
          length(cells) == 11L, all(lengths(cells) == 7L))

# The printed Number heading spans the M and F entries.
grid <- rbind(c(lines[caption], rep("", 6)), append(headings, "", after = 3),
              do.call(rbind, cells), c(lines[note], rep("", 6)))
draft <- tempfile()
write.table(grid, draft, sep = ",", row.names = FALSE, col.names = FALSE,
            qmethod = "double", fileEncoding = "UTF-8")
if (file.exists(snapshot) && tools::md5sum(snapshot)[[1]] != tools::md5sum(draft)[[1]])
  stop("Existing frozen Table 1 differs from the PDF capture. Review both before replacing it.")
if (!file.exists(snapshot)) stopifnot(file.copy(draft, snapshot))
