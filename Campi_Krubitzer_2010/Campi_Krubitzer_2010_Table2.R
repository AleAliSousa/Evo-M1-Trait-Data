## Campi_Krubitzer_2010_Table2.R -- frozen printed table -> analysis CSV + public TSV
##
## Campi, K. L., & Krubitzer, L. (2010). Comparative studies of diurnal and nocturnal rodents:
## Differences in lifestyle result in alterations in cortical field size and number. Journal of
## Comparative Neurology, 518(22), 4491-4512. https://doi.org/10.1002/cne.22466
##
## TABLE 2 (printed p. 4495, PDF p. 5): "Brain and Body Weight Information". Average and range of
## brain weight (g) and body weight (g) per group: 6 laboratory Norway rats (Long Evans; Rattus
## norvegicus), 6 wild-caught Norway rats (Rattus norvegicus), 5 California ground squirrels
## (Spermophilus beecheyi) and 4 Eastern gray squirrels (Sciurus carolinensis) (Methods, p. 4493).
## Brains were weighed after transcardial perfusion (saline, then 4% paraformaldehyde), extracted
## and blocked immediately caudal to the cerebellum at the foramen magnum (Methods).
##
## SOURCE: the Wiley journal PDF 'Campi-2010-Comparative studies.pdf' (owner's copy, dropped at the
## repo root on 4 Dec 2026; to be moved into this folder).
## SNAPSHOT (4 Dec 2026): transcribed from the text layer of PDF p. 5, each cell placed by its
## printed column, and compared with the rendered page. Printed layout kept: two header rows
## ("Brain weight (g)" and "Body weight (g)" spanning "Average" and "Range"), ranges with en
## dashes, the row label "Easter gray squirrel" (sic) as printed. Read as text; never edited here.
## Handled below: the "Easter" typo is flagged (Eastern gray squirrel everywhere else).
## Cross-checks (the Methods n per group, the Table 4 df of the brain/body ANOVAs, and the brain-to-body
## ratios and EQs quoted in the Results, p. 4496) are in internal_checks/ (not in this reader).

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
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Campi_Krubitzer_2010_Table2"
base <- local({
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
tsv_dir      <- if (!is.na(base)) file.path(base, "__Public", "comparative-data") else NA
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
if (!file.exists(snapshot_csv)) stop("Frozen snapshot missing: re-transcribe Table 2 from the ",
  "journal PDF 'Campi-2010-Comparative studies.pdf' (printed p. 4495, PDF p. 5).", call. = FALSE)
dash <- "\u2013"                          # en dash between the printed range limits

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, header = FALSE, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
labels <- c("Laboratory Norway rat (Long Evans; Rattus norvegicus)",
            "Wild-caught Norway rat (Rattus norvegicus)",
            "California ground squirrel (Spermophilus beecheyi)",
            "Easter gray squirrel (Sciurus carolinensis)")
stopifnot(ncol(snap) == 5L, nrow(snap) == 6L,
          identical(unname(unlist(snap[1, ])), c("", "Brain weight (g)", "", "Body weight (g)", "")),
          identical(unname(unlist(snap[2, ])), c("", "Average", "Range", "Average", "Range")),
          identical(snap[3:6, 1], labels))
d <- snap[3:6, ]
rownames(d) <- NULL

## group facts from the Methods (p. 4493); binomials as the paper gives them
grp <- data.frame(
  group_as_printed = labels,
  group = c("laboratory Norway rat (Long Evans)", "wild-caught Norway rat",
            "California ground squirrel", "Eastern gray squirrel"),
  species_as_published = c("Rattus norvegicus", "Rattus norvegicus", "Spermophilus beecheyi",
                           "Sciurus carolinensis"),
  common_name = c("Norway rat", "Norway rat", "California ground squirrel", "Eastern gray squirrel"),
  population = c("laboratory (Long Evans strain)", "wild-caught", "wild-caught", "wild-caught"),
  n_animals = c(6L, 6L, 5L, 4L),
  males_in_group = c("3 of 6", "3 of 6", "2 of 5", "1 of 4"),
  age = c("3-4 months", rep("adult (age unknown; judged from weight and size)", 3)),
  stringsAsFactors = FALSE)
measures <- data.frame(
  measure = c("brain weight", "body weight"), avg_col = c(2L, 4L), range_col = c(3L, 5L),
  method = c(paste("brain weighed after transcardial perfusion (0.9% saline, then 4% paraformaldehyde)",
                   "and extraction, blocked immediately caudal to the cerebellum at the foramen magnum"),
             "body weight of each animal (Methods: brain and body weights measured in each animal)"),
  stringsAsFactors = FALSE)

num <- function(x) {                       # "1.65" -> 1.65; anything unreadable stops
  out <- suppressWarnings(as.numeric(x))
  if (anyNA(out)) stop("Unreadable number(s) in the snapshot: ", paste(x[is.na(out)], collapse = ", "),
                       call. = FALSE)
  out
}

## 3. CLEAN (long: one row per group x measure) ----------------------
long <- do.call(rbind, lapply(seq_len(nrow(measures)), function(m) data.frame(
  gi = seq_len(nrow(d)), measure = measures$measure[m],
  average_as_printed = d[[measures$avg_col[m]]], range_as_printed = d[[measures$range_col[m]]],
  method = measures$method[m], stringsAsFactors = FALSE)))
long <- long[order(long$gi), ]
rownames(long) <- NULL
rng <- strsplit(long$range_as_printed, dash, fixed = TRUE)
stopifnot(all(lengths(rng) == 2L))
long$range_min_as_printed <- vapply(rng, function(z) z[1], "")
long$range_max_as_printed <- vapply(rng, function(z) z[2], "")
long$average   <- num(long$average_as_printed)
long$range_min <- num(long$range_min_as_printed)
long$range_max <- num(long$range_max_as_printed)
long$flag <- ifelse(startsWith(grp$group_as_printed[long$gi], "Easter "),
  "row label printed 'Easter gray squirrel' (sic): Eastern gray squirrel in Tables 1 and 3 and the text", "")

g <- grp[long$gi, ]
final.dataframe <- data.frame(
  record_id = sprintf("r%04d", seq_len(nrow(long))), row_type = "data",
  species_as_published = g$species_as_published, Species = g$species_as_published,
  common_name = g$common_name, group_as_printed = g$group_as_printed, group = g$group,
  population = g$population, n_animals = g$n_animals, males_in_group = g$males_in_group,
  age = g$age, measure = long$measure, unit = "g",
  summary = "average and range over the animals of the group",
  average = long$average, range_min = long$range_min, range_max = long$range_max,
  average_as_printed = long$average_as_printed, range_as_printed = long$range_as_printed,
  flag = long$flag, method = long$method, data_role = "primary",
  source_location = "Table 2, printed p. 4495 (PDF p. 5)",
  stringsAsFactors = FALSE)
rownames(final.dataframe) <- NULL

## 5. WRITE CSV + PUBLIC TSV ----------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(tsv_dir) && dir.exists(tsv_dir)) {
  filecodes    <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1")
  item_encoded <- filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded) ||
      grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in __ReadMe.xlsx for ", item_name,
         " -- register it first (Campi_Krubitzer_2010_registry_rows.csv).", call. = FALSE)
  write.table(final.dataframe, file.path(tsv_dir, paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols\n")
