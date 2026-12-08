## Manger_etal_2010_TABLE1.R -- item reader for Table 1 of Manger et al.
## 2010 (elephant corpus callosum cross-sectional area, with a comparative
## compilation for other eutherian mammals). Reads ONLY the frozen snapshot
## (written by Manger_etal_2010_TABLE1_snapshot.R); holds no table values.
## Writes the analysis CSV in this folder and the public TSV named by the
## registry's Item encoded. Long format: one row per printed table row x
## measure (brain mass, corpus callosum area, CCA:Bm ratio).
##
## data_role is per row (provenance at the data-point level): rows whose
## printed Source is "1" are this study's own measurements (primary --
## MRI for the three male African elephants, Diceros bicornis, Giraffa
## camelopardalis and Oryx dammah; mid-sagittal histological sections for
## Elephantulus myurus, Rousettus aegyptiacus, Miniopterus schreibersii,
## Tatera brantsii, Thryonomys swinderianus, Hystrix africaeaustralis and
## Mustela putorius). Every other row re-reports a cited published source
## and is secondary, with the source named in the row's note (compilation
## rule: these rows must not be pooled where the cited primary source is
## itself built -- in particular the Tarpley and Ridgway 1994 cetacean
## rows, source 9, and the Keogh and Ridgway 2008 rows, source 10).
##
## Table checks (build HOWTO 7a): the printed CCA:Bm ratio is recomputed
## from the table's own printed brain mass and corpus callosum area as
## sqrt(CCA in cm2) / (brain mass in g)^(1/3) -- the header unit, which is
## what reproduces the paper's values (the caption's "(mm2)" would scale
## every ratio by 10; the running text's three-decimal elephant ratios,
## 0.169-0.225, confirm the cm2 reading). Each check's tolerance allows
## for the printed rounding of all three numbers (brain mass to 2 dp,
## CCA to 3 dp, ratio to 2 dp). Checks are left in the in-memory
## `table_checks` frame (reported by the builder; never written to a
## file). Values are never changed to make a check pass. Result on the
## printed table: 106 pass, 7 mismatch, all kept as printed and explained
## in the item README (the largest is Hyaena striata: printed ratio 0.20
## against 0.155 recomputed from the table's own cells).

## ---- paths: self-contained (Rscript or RStudio; full repo or lone folder) ----
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio: Source
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path  # RStudio: Run
    if (nzchar(p)) return(normalizePath(p))
  }
  ## sourced by the dataset builder (sys.source): locate via the calling frame
  fr <- sys.frames()
  for (k in rev(seq_along(fr))) {
    of <- tryCatch(fr[[k]]$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && file.exists(of)) return(normalizePath(of))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- paper_dir <- dirname(.sp)                                   # this paper's folder
item_name <- table_name <- tools::file_path_sans_ext(basename(.sp))   # = file name (matches __ReadMe.xlsx)
base <- dataset_root <- local({                                       # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})
setwd(folder)

snapshot_csv   <- file.path(paper_dir, paste0(table_name, "_snapshot.csv"))
final_csv      <- file.path(paper_dir, paste0(table_name, ".csv"))
readme_xlsx    <- file.path(dataset_root, "__ReadMe.xlsx")
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

## ---- 1. read the frozen snapshot -------------------------------------------
snap <- utils::read.csv(snapshot_csv, colClasses = "character", check.names = FALSE)
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
stopifnot(identical(names(snap), c("Species", "Brain mass (g)", "Corpus callosum area (cm2)",
                                   "CCA:Bm ratio", "Source")))

num <- function(x) as.numeric(x)

## printed source key (foot of Table 1, journal p. 817)
source_names <- c(
  "1"  = "this study",
  "2"  = "Hakeem et al., 2005",
  "3"  = "Anthony, 1938",
  "4"  = "Shoshani et al., 2006",
  "5"  = "Rilling and Insel, 1999",
  "6"  = "Fears et al., 2009, weighted means",
  "7"  = "Bauchot and Stephan, 1961",
  "8"  = "Saban et al., 1990",
  "9"  = "Tarpley and Ridgway, 1994",
  "10" = "Keogh and Ridgway, 2008",
  "11" = "Stephan et al., 1991"
)

rows <- list()
checks <- list()
group <- ""
for (i in seq_len(nrow(snap))) {
  cell <- snap$Species[i]
  if (!nzchar(snap[["Brain mass (g)"]][i])) { group <- cell; next }   # group heading row
  bm    <- num(snap[["Brain mass (g)"]][i])
  cca   <- num(snap[["Corpus callosum area (cm2)"]][i])
  ratio <- num(snap[["CCA:Bm ratio"]][i])
  src   <- snap$Source[i]
  binomial <- strsplit(cell, ",", fixed = TRUE)[[1]][1]
  specimen <- ""
  if (grepl("LA1", cell, fixed = TRUE)) specimen <- "LA1"
  if (grepl("LA2", cell, fixed = TRUE)) specimen <- "LA2"
  if (grepl("LA3", cell, fixed = TRUE)) specimen <- "LA3"
  sex <- ""
  if (grepl("male", cell, fixed = TRUE)) sex <- "male"
  if (grepl("female", cell, fixed = TRUE)) sex <- "female"
  primary <- identical(src, "1")
  role <- if (primary) "primary" else "secondary"
  src_note <- if (primary) {
    "measured in this study (Table 1 source 1)"
  } else {
    paste0("compiled from ", source_names[[src]], " (Table 1 source ", src, ")")
  }
  if (identical(src, "9"))
    src_note <- paste0(src_note, "; adult average recalculated by Manger et al. ",
                       "from that paper's Table 1, juveniles excluded")
  add <- function(variable, value, unit) {
    rows[[length(rows) + 1L]] <<- data.frame(
      species_as_printed = cell, species_harmonised = binomial,
      specimen = specimen, sex = sex, variable = variable,
      value = value, unit = unit, scope = group,
      data_role = role, note = src_note, stringsAsFactors = FALSE)
  }
  add("WholeBrain_Mass.g", bm, "g")
  add("CorpusCallosum_MidsagittalArea.cm2", cca, "cm2")
  add("CorpusCallosum_CCAtoBM.ratio", ratio, "ratio")

  ## ---- table check: recompute the printed ratio from the printed cells ----
  rec <- sqrt(cca) / bm^(1/3)
  tol <- 0.005 +
    (sqrt(cca + 0.0005) - sqrt(max(cca - 0.0005, 0))) / (2 * bm^(1/3)) +
    rec * 0.005 / (3 * bm)
  checks[[length(checks) + 1L]] <- data.frame(
    check_id = paste0("ratio_", gsub(" ", "_", binomial), "_", i),
    basis = "sqrt(CCA cm2) / brain mass (g)^(1/3), from the table's own cells",
    observed = round(rec, 4), printed = ratio,
    difference = round(rec, 4) - ratio, tolerance = round(tol, 4),
    status = if (abs(rec - ratio) <= tol) "pass" else "mismatch",
    note = "tolerance covers the printed rounding of brain mass (2 dp), CCA (3 dp) and ratio (2 dp)",
    stringsAsFactors = FALSE)
}

final.dataframe <- do.call(rbind, rows)
row.names(final.dataframe) <- NULL

table_checks <- do.call(rbind, checks)
for (i in which(table_checks$status != "pass"))
  warning("Table check ", table_checks$check_id[i], ": recomputed ",
          table_checks$observed[i], " vs printed ", table_checks$printed[i],
          " -- kept as printed.")
message("Table checks: ", sum(table_checks$status == "pass"), " pass, ",
        sum(table_checks$status != "pass"), " mismatch of ", nrow(table_checks), ".")

## ---- 2. write the analysis CSV and the public TSV ----------------------------
utils::write.csv(final.dataframe, final_csv, row.names = FALSE)
message("Wrote ", final_csv, "  (", nrow(final.dataframe), " rows)")

if (!is.na(dataset_root) && requireNamespace("readxl", quietly = TRUE)) {
  filecodes <- readxl::read_excel(readme_xlsx, sheet = "Sheet1")
  item_encoded <- filecodes[["Item encoded"]][match(table_name, filecodes[["Item name"]])]
  if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
    warning("No 'Item encoded' found for '", table_name, "' in __ReadMe.xlsx; TSV copy skipped.")
  } else {
    dir.create(public_tsv_dir, recursive = TRUE, showWarnings = FALSE)
    tsv_path <- file.path(public_tsv_dir, paste0(item_encoded, ".tsv"))
    utils::write.table(final.dataframe, file = tsv_path, sep = "\t", row.names = FALSE)
    message("Wrote ", tsv_path)
  }
} else {
  warning("Repo root / readxl unavailable; public TSV skipped (registry lookup needs __ReadMe.xlsx).")
}
