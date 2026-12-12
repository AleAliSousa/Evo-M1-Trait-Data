## DeMayPouliot_etal_2026_SupplementaryTable2_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares Supplementary Table 2 (one row per specimen; the item's frozen workbook) with two sibling supplement
## files kept untouched in the paper folder:
##   - "Supplementary material-SI_Table_1.docx": Supplementary Table 1, "List of species used in present study"
##     (primate group, species, No. specimens (N)); Word table read from word/document.xml.
##   - "Supplementary material-SI_Figure_01.pdf": Supplementary Figure 1 prints, for each lobule panel (HVI,
##     Crus I, Crus II), the number of species and of individuals in each grade of the best-fit hypothesis
##     ("n = ..." above each grade). These printed n are typed below with their locus (constants, not data).
##   - the article's Abstract, "51 primate species (103 specimens)": compared with the specimen rows and the printed
##     species labels of Table 2 (typed below as constants; moved here from the reader on 2026-12-05).
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/DeMayPouliot_etal_2026_SupplementaryTable2_internal_check.csv (one row per check).
##
## Outputs of 2026-12-04 were first written by a Python mirror of this script. R run 2026-12-04 on the owner's Mac:
##   check CSV byte-identical to the mirror's; 77 pass, 1 mismatch.
## Edited 2026-12-05: the two Abstract checks (text_specimens, text_species) appended after the Figure 1 rows, so the
##   first 78 rows are unchanged. Outputs of 2026-12-05 (80 rows: 79 pass, 1 mismatch) were written by a Python mirror
##   of this script (R run 2026-12-05: outputs byte-identical).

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
options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))
library(readxl)

## ---- 1. Supplementary Table 2 (the item's frozen workbook): printed species label of each specimen row ----
frozen <- file.path(folder, "Supplementary material-SI_Table_2.xlsx")
raw <- suppressMessages(readxl::read_excel(frozen, sheet = "Sheet1", col_names = FALSE, col_types = "list"))
cell_txt <- function(v) if (length(v) == 0L || is.na(v)) NA_character_ else
  trimws(gsub("[[:space:]]+", " ", if (is.numeric(v)) format(v, digits = 15) else as.character(v)))
if (!identical(vapply(1:9, function(j) cell_txt(raw[[j]][[2]]), ""),
               c("Species", "Specimen", "whole cerebellum", "Anterior", "Vermal VI-IX", "HVI", "CI", "CII-HVIIb", "HVIII-IX")))
  stop("unexpected header in Supplementary Table 2 row 2", call. = FALSE)
t2_species <- vapply(3:105, function(r) cell_txt(raw[[1]][[r]]), "")
if (any(is.na(t2_species)) || nrow(raw) > 105L && any(!is.na(unlist(lapply(raw[[1]][106:nrow(raw)], cell_txt)))))
  stop("Supplementary Table 2 rows 3-105 expected", call. = FALSE)
t2_n <- table(t2_species)

## ---- 2. Supplementary Table 1 (Word table, base R): group, species, N ----
docx <- evom1_source_file("DeMayPouliot_etal_2026", "Supplementary material-SI_Table_1.docx")
tmp  <- tempfile("demay_t1_"); dir.create(tmp)
utils::unzip(docx, files = "word/document.xml", exdir = tmp)
xml  <- paste(readLines(file.path(tmp, "word", "document.xml"), encoding = "UTF-8", warn = FALSE), collapse = "")
unlink(tmp, recursive = TRUE)
grab <- function(x, pattern) regmatches(x, gregexpr(pattern, x, perl = TRUE))[[1]]
unxml <- function(x) { for (p in list(c("&lt;", "<"), c("&gt;", ">"), c("&quot;", "\""), c("&apos;", "'"), c("&amp;", "&")))
  x <- gsub(p[1], p[2], x, fixed = TRUE); x }
para_text <- function(p) unxml(paste(sub("^<w:t(?:\\s[^>]*)?>", "", sub("</w:t>$", "", grab(p, "<w:t(?:\\s[^>]*)?>.*?</w:t>"))), collapse = ""))
cell_text <- function(tc) trimws(gsub("[[:space:]]+", " ", paste(vapply(grab(tc, "<w:p(?:\\s[^>]*)?>.*?</w:p>"), para_text, ""), collapse = " ")))
body  <- sub("<w:tbl>.*$", "", xml)                                      # text before the table: the caption
caption_t1 <- trimws(gsub("[[:space:]]+", " ", paste(vapply(grab(body, "<w:p(?:\\s[^>]*)?>.*?</w:p>"), para_text, ""), collapse = " ")))
tbl  <- grab(xml, "<w:tbl>.*?</w:tbl>")
if (length(tbl) != 1L) stop("expected one table in Supplementary Table 1", call. = FALSE)
trs  <- grab(tbl, "<w:tr(?:\\s[^>]*)?>.*?</w:tr>")
hdr  <- vapply(grab(trs[1], "<w:tc(?:\\s[^>]*)?>.*?</w:tc>"), cell_text, "", USE.NAMES = FALSE)
if (!identical(hdr, c("Primate Group", "Species", "No. specimens (N)"))) stop("unexpected header in Supplementary Table 1", call. = FALSE)
t1 <- do.call(rbind, lapply(trs[-1], function(tr) {
  tcs <- grab(tr, "<w:tc(?:\\s[^>]*)?>.*?</w:tc>")
  if (length(tcs) != 4L) stop("Supplementary Table 1: a body row without 4 cells", call. = FALSE)
  restart <- grepl("<w:vMerge w:val=\"restart\"/>", tcs[2], fixed = TRUE)
  cont    <- !restart && grepl("<w:vMerge/>", tcs[2], fixed = TRUE)
  data.frame(group = if (cont) NA_character_ else cell_text(tcs[2]), species = cell_text(tcs[3]),
             N = as.integer(cell_text(tcs[4])), stringsAsFactors = FALSE)
}))
for (i in seq_len(nrow(t1))) if (is.na(t1$group[i])) t1$group[i] <- t1$group[i - 1L]   # vertically merged group cells

## ---- 3. Checks ----
tc <- list()
add_check <- function(check_id, basis, observed, printed, tolerance, ok, note = "") {
  difference <- if (is.numeric(observed) && is.numeric(printed)) observed - printed else NA_real_
  tc[[length(tc) + 1L]] <<- data.frame(check_id = check_id, basis = basis,
    observed = as.character(observed), printed = as.character(printed), difference = difference,
    tolerance = tolerance, status = ifelse(is.na(ok), "not_evaluable", ifelse(ok, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
add_check("t1_caption", "Supplementary Table 1 caption", caption_t1,
          "SupplementaryTable 1: List of species used in present study.", NA,
          caption_t1 == "SupplementaryTable 1: List of species used in present study.", "printed without a space after 'Supplementary'")
add_check("t1_species", "species rows in Supplementary Table 1 vs '51 primate species' (Abstract)", nrow(t1), 51, 0, nrow(t1) == 51L)
add_check("t1_total_N", "sum of 'No. specimens (N)' in Supplementary Table 1 vs '103 specimens' (Abstract)", sum(t1$N), 103, 0, sum(t1$N) == 103L)

## Supplementary Table 1 names that Table 2 prints differently (same taxon; used for these checks only).
t1_to_t2 <- c("Cebuella pygmaea" = "Callithrix_pygmaea", "Cercocebus albigena" = "Lophocebus_albigena",
              "Procolobus badius" = "Piliocolobus_badius", "Gorilla gorilla" = "Gorilla_gorilla_gorilla",
              "Pan troglodytes" = "Pan_troglodytes_troglodytes", "Varecia variegata" = "Varecia_variegata_variegata")
t1$label_t2 <- ifelse(t1$species %in% names(t1_to_t2), unname(t1_to_t2[t1$species]), gsub(" ", "_", t1$species))
obs <- as.integer(ifelse(t1$label_t2 %in% names(t2_n), t2_n[t1$label_t2], 0L))
add_check(paste0("n_specimens_", t1$label_t2),
          paste0("specimen rows in Supplementary Table 2 vs N in Supplementary Table 1, ", t1$species),
          obs, t1$N, 0, obs == t1$N,
          ifelse(t1$species %in% names(t1_to_t2), paste0("Table 2 prints ", t1$label_t2), ""))
unmatched <- setdiff(names(t2_n), t1$label_t2)
add_check("t2_labels_in_t1", "Supplementary Table 2 labels without a Supplementary Table 1 species (expected none)",
          length(unmatched), 0, 0, length(unmatched) == 0L, paste(unmatched, collapse = "; "))
add_check("t1_t2_names", "species printed with the same name in Supplementary Tables 1 and 2 (spaces vs '_')",
          paste(paste0(names(t1_to_t2), " / ", t1_to_t2), collapse = "; "), "same names", NA, FALSE,
          "6 taxa printed under different names (3 generic synonyms, 3 subspecies in Table 2); the specimen counts agree")

## Supplementary Figure 1: species and individuals per grade (printed "n = ..." above each grade, left panels =
## species, right panels = individuals). Grades rebuilt from the Table 1 groups. HVI and Crus II: grade 0 =
## Lorisoids, Lemurs and Tarsiiformes; grade 1 = Platyrrhines and Cercopithecoids; HVI grade 2 = Hominoids;
## Crus II grade 2 = Hominoids without Homo sapiens, grade 3 = Homo sapiens. Crus I: as Crus II, with Cebus apella,
## Ateles geoffroyi, Ateles paniscus and Lagothrix lagotricha (the figure's highlighted Cebus and Atelinae) moved
## from grade 0 to grade 1. The grade membership is inferred from the figure legend and the Abstract.
prosim <- t1$group %in% c("Lorisoids", "Lemurs", "Tarsiiformes")
monkey <- t1$group %in% c("Platyrrhines", "Cercopithecoids")
ape    <- t1$group == "Hominoids"
homo   <- t1$species == "Homo sapiens"
crus1_up <- t1$species %in% c("Cebus apella", "Ateles geoffroyi", "Ateles paniscus", "Lagothrix lagotricha")
grades <- list(
  HVI     = list(prosim, monkey, ape),
  CrusI   = list(prosim | (monkey & t1$group == "Platyrrhines" & !crus1_up),
                 (t1$group == "Cercopithecoids") | crus1_up, ape & !homo, homo),
  CrusII  = list(prosim, monkey, ape & !homo, homo))
printed_n <- list(                                                        # Supplementary Figure 1, "n = " labels
  HVI    = list(species = c(21, 25, 5),     individuals = c(21, 68, 14)),
  CrusI  = list(species = c(31, 15, 4, 1),  individuals = c(57, 32, 9, 5)),
  CrusII = list(species = c(21, 25, 4, 1),  individuals = c(21, 68, 9, 5)))
for (panel in names(grades)) for (g in seq_along(grades[[panel]])) {
  m <- grades[[panel]][[g]]
  for (what in c("species", "individuals")) {
    o <- if (what == "species") sum(m) else sum(t1$N[m])
    p <- printed_n[[panel]][[what]][g]
    add_check(sprintf("fig1_%s_grade%d_%s", panel, g - 1L, what),
              sprintf("Supplementary Figure 1, lobule %s, grade %d: number of %s (Supplementary Table 1 groups and N)",
                      sub("Crus", "Crus ", panel), g - 1L, what), o, p, 0, o == p,
              "grade membership inferred from the figure legend and the Abstract")
  }
}

## Abstract: "51 primate species (103 specimens)" vs the specimen rows and printed species labels of Supplementary
## Table 2 (t2_species, rows 3-105). Moved from the reader on 2026-12-05; appended last so earlier rows keep their place.
abstract_specimens <- 103                                                 # Abstract, "(103 specimens)"
abstract_species   <- 51                                                  # Abstract, "51 primate species"
add_check("text_specimens", "specimen rows vs '103 specimens' (Abstract)", length(t2_species), abstract_specimens, 0,
          length(t2_species) == abstract_specimens)
add_check("text_species", "printed species labels vs '51 primate species' (Abstract)",
          length(unique(t2_species)), abstract_species, 0, length(unique(t2_species)) == abstract_species,
          "labels counted as printed: 4 are trinomials (Gorilla_gorilla_gorilla, Pan_troglodytes_troglodytes, Eulemur_fulvus_albifrons, Varecia_variegata_variegata)")

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
