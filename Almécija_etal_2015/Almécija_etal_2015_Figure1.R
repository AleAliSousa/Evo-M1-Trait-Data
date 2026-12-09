## Almécija_etal_2015_Figure1.R
## Dataset item reader for:
##   Almécija, S., Smaers, J. B., & Jungers, W. L. (2015). The evolution of human and ape hand
##   proportions. Nature Communications, 6, 7717. https://doi.org/10.1038/ncomms8717
##
## Item: Figure 1b -- relative thumb length (intrinsic hand proportions) of the five FOSSIL
## values plotted in the panel, digitised from the 600-dpi render of article p. 2.
## The extant boxplots of the same panel are NOT built (owner scope, 2026-12-09: fossil hand
## proportions only). Constructed snapshot: Almécija_etal_2015_Figure1_snapshot.csv
## (generator: Almécija_etal_2015_Figure1_snapshot.R; evidence in reference_tables/).
## Every value carries "digitised from figure" in its qualifier (extraction column) with the
## marker, its pixel centre and its reading interval.

options(scipen = 999)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))          # "Almécija_etal_2015_Figure1"
snapshot  <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
num <- function(x) as.numeric(x)

dat <- snapshot[snapshot$row_type == "data", ]

species_map <- c(
  "Ar. ramidus"          = "Ardipithecus ramidus",
  "Pr. heseloni"         = "Proconsul heseloni",
  "Ho. neanderthalensis" = "Homo neanderthalensis",
  "Au. sediba"           = "Australopithecus sediba",
  "early Ho. sapiens"    = "Homo sapiens")
stopifnot(all(dat$taxon_as_printed %in% names(species_map)))

specimen_note <- c(
  "Ar. ramidus"          = "specimen ARA-VP-6/500; value projected onto the extant boxplots (full-height grey line); measurements compiled from Lovejoy et al. (2009)",
  "Pr. heseloni"         = "mean of KNM-KPS 1, KNM-KPS 3 and KNM-RU 2036 (each element body-mass standardised before averaging); value projected onto the extant boxplots (full-height grey line); measured from the originals for this study, except the KNM-RU 2036 pollical metacarpal length, which was taken from the literature (Napier & Davis 1959; Walker & Pickford 1983)",
  "Ho. neanderthalensis" = "specimen Kebara 2; measured from the original for this study",
  "Au. sediba"           = "specimen MH2; measurements compiled from Kivell et al. (2011)",
  "early Ho. sapiens"    = "fossil specimen Qafzeh 9; measured from the original for this study; not the extant species mean")

rows <- data.frame(
  `Citation Key` = "Almécija_etal_2015",
  Species = unname(species_map[dat$taxon_as_printed]),
  source_order = num(dat$source_order),
  measure = "relative_thumb_length_intrinsic",
  element = "hand",
  specimen_or_sample = dat$specimen_as_printed,
  value = round(num(dat$relative_thumb_length_read), 3),
  value_status = "read",
  unit = "ratio (pollical ray length / fourth ray length excluding distal fourth phalanx)",
  data_role = dat$data_role,
  extraction = sprintf(
    paste0("digitised from figure: Figure 1b of Almécija et al. (2015), 600-dpi render of article p. 2; ",
           "%s; marker centre x = %s px; reading interval %s to %s; %s"),
    dat$plot_symbol, dat$source_x_px, dat$reading_low, dat$reading_high,
    unname(specimen_note[dat$taxon_as_printed])),
  note = ifelse(dat$data_role == "secondary",
    "Secondary: plotted from published measurements (see qualifier); count once, at the original source.",
    "Primary: measured for this study and first published here."),
  check.names = FALSE, stringsAsFactors = FALSE)

## --- in-reader checks (never written to a file) --------------------------------
stopifnot(nrow(rows) == 5L,
          all(rows$value >= num(dat$reading_low) - 1e-9),
          all(rows$value <= num(dat$reading_high) + 1e-9),
          all(diff(rows$value) > 0))   # plotted order is strictly increasing
## Cross-check against the Supplementary Figure 1 item in the same folder: thumb-bar total /
## fourth-ray total must reproduce these values within combined reading precision (0.01).
sib <- file.path(folder, "Almécija_etal_2015_SupplementaryFigure1_snapshot.csv")
if (file.exists(sib)) {
  s2 <- utils::read.csv(sib, colClasses = "character", na.strings = character(),
                        check.names = FALSE, fileEncoding = "UTF-8")
  s2 <- s2[s2$row_type == "data", ]
  tot <- tapply(num(s2$relative_length_read), list(s2$taxon_as_printed, s2$ray), sum)
  ihp <- c("Ar. ramidus" = unname((tot["Ar. ramidus L", "thumb"] + tot["Ar. ramidus S", "thumb"]) /
                                 (tot["Ar. ramidus L", "fourth"] + tot["Ar. ramidus S", "fourth"])),
           "Pr. heseloni" = unname(tot["Pr. heseloni", "thumb"] / tot["Pr. heseloni", "fourth"]),
           "Ho. neanderthalensis" = unname(tot["Ho. neanderthalensis", "thumb"] / tot["Ho. neanderthalensis", "fourth"]),
           "Au. sediba" = unname(tot["Au. sediba", "thumb"] / tot["Au. sediba", "fourth"]))
  here <- rows$value[match(names(ihp), dat$taxon_as_printed)]
  d <- abs(ihp - here)
  message(item_name, ": cross-check vs Supplementary Fig. 1 bar totals -- max |difference| ",
          format(round(max(d), 4), nsmall = 4), " (tolerance 0.01)")
  if (any(d > 0.01)) warning(item_name, ": Supplementary Fig. 1 implied IHP differs from Figure 1 by more than 0.01 for: ",
                             paste(names(ihp)[d > 0.01], collapse = ", "))
}

out_csv <- file.path(folder, paste0(item_name, ".csv"))
utils::write.csv(rows, out_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
message(item_name, ": wrote ", nrow(rows), " rows (", sum(rows$data_role == "primary"), " primary, ",
        sum(rows$data_role == "secondary"), " secondary)")

## --- registry lookup + public TSV (only when registered) ------------------------
find_repo_root <- function(start) {
  d <- normalizePath(start, mustWork = TRUE)
  for (i in 1:8) {
    if (file.exists(file.path(d, "__ReadMe.xlsx")) || file.exists(file.path(d, "__ReadMeAddON.xlsx"))) return(d)
    p <- dirname(d); if (p == d) break; d <- p
  }
  NULL
}
read_sheet1 <- function(path) {
  if (!file.exists(path)) return(NULL)
  if (!requireNamespace("openxlsx", quietly = TRUE)) return(NULL)
  tryCatch(openxlsx::read.xlsx(path, sheet = "Sheet1", colNames = FALSE, skipEmptyRows = FALSE),
           error = function(e) NULL)
}
root <- find_repo_root(folder)
reg <- NULL
if (!is.null(root)) for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  s <- read_sheet1(file.path(root, wb))
  if (is.null(s) || ncol(s) < 11L) next
  nm   <- as.character(s[[10L]])
  enc  <- as.character(s[[11L]])
  hit  <- which(!is.na(nm) & gsub("_", "", nm) == gsub("_", "", item_name))
  if (length(hit)) { reg <- list(workbook = wb, encoded = enc[hit[1L]]); break }
}
if (is.null(reg)) {
  warning(item_name, ": not found in __ReadMe.xlsx / __ReadMeAddON.xlsx Sheet1 (Item encoded). ",
          "Public TSV withheld until the item is registered. Expected Item encoded: 10.1038%2Fncomms8717_Figure1")
} else {
  pub_dir <- file.path(root, "__Public", "comparative-data")
  dir.create(pub_dir, showWarnings = FALSE, recursive = TRUE)
  pub_path <- file.path(pub_dir, paste0(reg$encoded, ".tsv"))
  utils::write.table(rows, pub_path, sep = "\t", row.names = FALSE, quote = FALSE, na = "", fileEncoding = "UTF-8")
  message(item_name, ": registered in ", reg$workbook, " as ", reg$encoded, "; public TSV written.")
}
