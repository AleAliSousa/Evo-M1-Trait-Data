## Sherwood_etal_2007_a_Table2_snapshot.R -- PDF text layer -> frozen snapshot of TABLE 2
##
## Sherwood, C. C., Raghanti, M. A., Stimpson, C. D., Bonar, C. J., de Sousa, A. A.,
## Preuss, T. M., & Hof, P. R. (2007). Scaling of inhibitory interneurons in areas V1 and V2
## of anthropoid primates as revealed by calcium-binding protein immunohistochemistry.
## Brain, Behavior and Evolution, 69(3), 176-195. https://doi.org/10.1159/000096986
## Locus : TABLE 2, printed pp. 184-185 (PDF pp. 9-10 of
##         "Sherwood-2007-Scaling of inhibitory interneuro.pdf").
##
## The table runs across two pages: species, N, brain weight and the six V1 columns are on
## p. 184; the six V2 columns continue the same 18 rows on p. 185. Every value is read from
## the PDF's text layer at run time with pdftools::pdf_text(); no table value is typed in
## this script. Only structural literals live here (the species order and the printed
## column headings). The snapshot keeps the printed layout side by side (V1 block, then
## V2 block) with the printed thousands separators.
##
## Writes ONLY: Sherwood_etal_2007_a_Table2_snapshot.csv (UTF-8). The item reader
## Sherwood_etal_2007_a_Table2.R reads this frozen file and never regenerates it; if the
## snapshot is missing the reader stops and names this script.
## Frozen-file guard: if the snapshot exists and the new extraction differs, the new
## text goes to Sherwood_etal_2007_a_Table2_snapshot_NEW.csv and the run stops.
##
## Split out of Sherwood_etal_2007_a_Table2.R on 2026-12-05 (decision (e) of the
## 2026-12-05 internal-checks handoff): the parsing below is the reader's former
## section 0b, unchanged; it used to run inside the reader when the snapshot was
## missing or refresh_snapshot was TRUE.

## 0. PATHS (no setwd) ------------------------------------------------------------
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
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Sherwood_etal_2007_a_Table2"
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
if (!requireNamespace("pdftools", quietly = TRUE)) stop("Install pdftools", call. = FALSE)
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))

species_order <- c("Homo sapiens", "Pan troglodytes", "Gorilla gorilla", "Pongo pygmaeus",
  "Hylobates muelleri", "Papio anubis", "Mandrillus sphinx", "Macaca maura",
  "Erythrocebus patas", "Cercopithecus kandti", "Colobus angolensis", "Alouatta caraya",
  "Ateles geoffroyi", "Saimiri sp.", "Aotus trivirgatus", "Saguinus oedipus",
  "Leontopithecus rosalia", "Pithecia pithecia")
cell_cols <- c("total neurons", "CB", "CB ovoid", "CB multipolar", "CR", "PV")

## frozen-file guard + writer (renders exactly as the reader's write.table did)
write_snapshot <- function(snap_new) {
  tmp <- tempfile(fileext = ".csv")
  on.exit(unlink(tmp), add = TRUE)
  write.table(snap_new, tmp, sep = ",", row.names = FALSE, col.names = FALSE,
              qmethod = "double", fileEncoding = "UTF-8")
  new <- readBin(tmp, "raw", file.info(tmp)$size)
  if (file.exists(snapshot_csv)) {
    old <- readBin(snapshot_csv, "raw", file.info(snapshot_csv)$size)
    if (identical(old, new)) { message(basename(snapshot_csv), ": unchanged (frozen)"); return(invisible()) }
    alt <- sub("\\.csv$", "_NEW.csv", snapshot_csv)
    con <- file(alt, open = "wb"); writeBin(new, con); close(con)
    stop(basename(snapshot_csv), " differs from the frozen copy -- review ", basename(alt),
         " against the PDF before replacing it.", call. = FALSE)
  }
  con <- file(snapshot_csv, open = "wb"); writeBin(new, con); close(con)
  message(basename(snapshot_csv), ": written")
}

## 1. TEXT LAYER --------------------------------------------------------------------
pdfs <- evom1_source_list("Sherwood_etal_2007_a", must_exist = TRUE, pattern = "[.]pdf$", full.names = TRUE)
if (length(pdfs) != 1L) stop("Need exactly one source PDF in ", folder,
                             " (copy the Karger PDF from EndNote).", call. = FALSE)
pg  <- pdftools::pdf_text(pdfs)
num <- "[0-9]{1,3}(,[0-9]{3})*([.][0-9])?"
l9  <- trimws(strsplit(pg[9], "\n")[[1]])
v1  <- t(vapply(species_order, function(s) {
  ln <- l9[startsWith(l9, s)][1]
  tk <- regmatches(ln, gregexpr(num, sub(s, "", ln, fixed = TRUE)))[[1]]
  tk[1:8]                                    # N, brain weight, six V1 densities
}, character(8)))
l10 <- trimws(strsplit(pg[10], "\n")[[1]])
l10 <- l10[grepl(paste0("^(", num, ")(\\s+", num, "){5}$"), l10)][1:18]
v2  <- do.call(rbind, strsplit(l10, "\\s+"))
snap_new <- rbind(c("Species", "N", "Brain weight, g", "Area V1", rep("", 5), "Area V2", rep("", 5)),
                  c("", "", "", cell_cols, cell_cols),
                  cbind(species_order, v1, v2))
write_snapshot(snap_new)
