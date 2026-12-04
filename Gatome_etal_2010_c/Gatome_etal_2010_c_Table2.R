## Gatome_etal_2010_c_Table2.R -- frozen printed table -> analysis CSV + public TSV
##
## Gatome, C. W., Mwangi, D. K., Lipp, H.-P., & Amrein, I. (2010). Hippocampal neurogenesis and
## cortical cellular plasticity in Wahlberg's epauletted fruit bat: A qualitative and quantitative
## study. Brain, Behavior and Evolution, 76(2), 116-127. https://doi.org/10.1159/000320210
## (sequence letter _c: folder created by the owner 3 Dec 2026)
##
## TABLE 2 (printed p. 119, PDF p. 4): "Unilateral quantification of hippocampal cell numbers" --
## young vs adult Epomophorus wahlbergi: n, cell number mean +/- SD, % of granule cells (GC), CE2/CV2,
## and age-difference p (general linear model, Methods p. 119). PCNA/BrdU counted in the subgranular
## layer; DCX/PSA-NCAM in SGL + granule cell layer; GC by optical fractionator (GMA sections).
## Snapshot transcribed 2026-12-03 from the 400-ppi rendered page: the PDF text layer drops the
## plus-minus sign (it reads as an "8") and the spaces, e.g. "322 +/- 74" -> "322874". Section 4
## re-checks every mean/SD cell against that text layer when pdftools and the PDF are available.
## Superscripts on % of GC are kept: 1 = calculated for 7 young and 7 adults, 2 = for 3 young
## and 2 adults. Read as text and never edited here.

## 0. PATHS --------------------------------------------------------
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
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
checks_csv   <- file.path(folder, "reference_tables", paste0(item_name, "_checks.csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen manual snapshot missing: re-transcribe from the PDF in this folder.", call. = FALSE)

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8")
markers <- c("PCNA", "BrdU", "DCX", "PSA-NCAM", "Pyknotic cells", "GC")
stopifnot(dim(snap) == c(11L, 10L), snap[1, 2] == "Young", snap[1, 6] == "Adult", snap[2, 3] == "cell numbers means \u00b1 SD",
          identical(snap[3:8, 1], markers))
d <- snap[3:8, ]
num <- function(x) as.numeric(gsub(",", "", trimws(x), fixed = TRUE))
pm  <- function(x, k) vapply(strsplit(x, "\u00b1", fixed = TRUE), function(p) num(p[k]), numeric(1))
fn  <- function(x) ifelse(endsWith(x, "\u00b9"), "1", ifelse(endsWith(x, "\u00b2"), "2", ""))
pct <- function(x) suppressWarnings(as.numeric(sub("[\u00b9\u00b2]$", "", x)))

## 3. CLEAN (one row per marker x age group) ------------------------------
region <- c("dentate gyrus subgranular layer", "dentate gyrus subgranular layer",
            "dentate gyrus subgranular + granule cell layer", "dentate gyrus subgranular + granule cell layer",
            "dentate gyrus subgranular layer", "dentate gyrus granule cell layer")
out <- list()
for (a in c("young", "adult")) {
  o <- if (a == "young") 1 else 5
  out[[a]] <- data.frame(
    marker_as_published = d[, 1], cell_population = c("proliferating cells (PCNA+)", "BrdU+ cells (12 h after injection)",
      "immature neurons (DCX+)", "immature neurons (PSA-NCAM+)", "pyknotic (dying) cells", "granule cells"),
    region = region, hemisphere = "unilateral (one hemisphere)",
    species_as_published = "Wahlberg's epauletted fruit bat", Species = "Epomophorus wahlbergi",
    age_group = a, n_animals = as.integer(d[, o + 1]),
    cell_number_mean = pm(d[, o + 2], 1), cell_number_sd = pm(d[, o + 2], 2), cell_number_as_printed = d[, o + 2],
    pct_of_granule_cells = pct(d[, o + 3]), pct_footnote = fn(d[, o + 3]), pct_as_printed = d[, o + 3],
    ce2_cv2 = num(d[, o + 4]), age_difference_p_as_printed = d[, 10],
    measure = "cell number (estimated total, one hemisphere)", data_role = "primary",
    source_location = "Table 2, printed p. 119", stringsAsFactors = FALSE)
}
final.dataframe <- rbind(out$young, out$adult)
final.dataframe <- cbind(record_id = sprintf("r%04d", seq_len(nrow(final.dataframe))),
                         row_type = "data", final.dataframe, stringsAsFactors = FALSE)
stopifnot(nrow(final.dataframe) == 12L)

## 4. CHECKS (keep printed values; flag, never balance) --------------------
ck <- list()
add <- function(id, basis, obs, exp, tol) ck[[length(ck) + 1]] <<- data.frame(
  check_id = id, basis = basis, observed = obs, expected = exp, difference = round(obs - exp, 6),
  tolerance = tol, status = ifelse(abs(obs - exp) <= tol + 1e-9, "pass", "mismatch"), stringsAsFactors = FALSE)
y <- out$young; ad <- out$adult
gc_y <- y$cell_number_mean[6]; gc_a <- ad$cell_number_mean[6]
for (k in 1:5) {
  add(paste("pct_GC young", markers[k]), "mean / GC mean x 100 vs printed % of GC (informational: footnotes 1-2 use animal subsets)",
      round(100 * y$cell_number_mean[k] / gc_y, 3), y$pct_of_granule_cells[k], 0.0101)
  add(paste("pct_GC adult", markers[k]), "mean / GC mean x 100 vs printed % of GC (informational: footnotes 1-2 use animal subsets)",
      round(100 * ad$cell_number_mean[k] / gc_a, 3), ad$pct_of_granule_cells[k], 0.0101)
}
for (k in 1:6) {                                     # two-group GLM = pooled two-sample t
  n1 <- y$n_animals[k]; n2 <- ad$n_animals[k]; df <- n1 + n2 - 2
  sp <- sqrt(((n1 - 1) * y$cell_number_sd[k]^2 + (n2 - 1) * ad$cell_number_sd[k]^2) / df)
  tt <- (y$cell_number_mean[k] - ad$cell_number_mean[k]) / (sp * sqrt(1 / n1 + 1 / n2))
  p  <- 2 * pt(-abs(tt), df)
  pr <- d[k, 10]
  if (startsWith(pr, "<")) add(paste("p", markers[k]), "pooled t from printed mean/SD/n: p below printed bound",
                               as.numeric(p < num(sub("<", "", pr))), 1, 0)
  else add(paste("p", markers[k]), "pooled t (= two-group GLM) from printed mean/SD/n vs printed p (rounded inputs)",
           round(p, 3), num(pr), 0.02)
}
if (requireNamespace("pdftools", quietly = TRUE)) {      # text-layer re-check of every mean +/- SD cell
  pdfs <- list.files(folder, pattern = "[.]pdf$", full.names = TRUE)
  if (length(pdfs) == 1L) {
    tl <- gsub(",", "", strsplit(pdftools::pdf_text(pdfs)[4], "\n")[[1]], fixed = TRUE)
    for (k in 1:6) for (cc in c(3, 7)) {
      key <- gsub(",", "", paste0(trimws(sub("\u00b1.*", "", d[k, cc])), "8", trimws(sub(".*\u00b1", "", d[k, cc]))), fixed = TRUE)
      ln  <- tl[grepl(paste0("^\\s*", markers[k], "\\s+[0-9]"), tl)]
      add(paste("textlayer", markers[k], cc), "snapshot mean/SD cell found in the PDF text layer (plus-minus read as 8)",
          as.numeric(length(ln) > 0 && grepl(key, gsub("\\s", "", ln[1]), fixed = TRUE)), 1, 0)
    }
  }
}
checks <- do.call(rbind, ck)
core <- !grepl("^pct_GC", checks$check_id)
if (any(checks$status[core] != "pass")) warning(sum(checks$status[core] != "pass"), " core checks mismatch; printed values kept.")
cat("Core checks:", sum(checks$status[core] == "pass"), "pass /", sum(core), "; % of GC (informational):",
    sum(checks$status[!core] == "pass"), "pass /", sum(!core), "\n")

## 5. WRITE CSV + CHECKS + PUBLIC TSV ----------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
dir.create(dirname(checks_csv), showWarnings = FALSE)
write.csv(checks, checks_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- refusing to write NA.tsv.", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
