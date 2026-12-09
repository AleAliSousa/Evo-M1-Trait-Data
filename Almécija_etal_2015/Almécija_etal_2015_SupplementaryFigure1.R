## Almécija_etal_2015_SupplementaryFigure1.R
## Dataset item reader for:
##   Almécija, S., Smaers, J. B., & Jungers, W. L. (2015). The evolution of human and ape hand
##   proportions. Nature Communications, 6, 7717. https://doi.org/10.1038/ncomms8717
##
## Item: Supplementary Figure 1 -- species-mean extrinsic hand proportions (relative lengths of
## the six thumb and fourth-ray elements) of the six FOSSIL bars plotted in the figure,
## digitised from the figure's native bitmap. The extant species' bars are NOT built (owner
## scope, 2026-12-09: fossil hand proportions only). Constructed snapshot:
## Almécija_etal_2015_SupplementaryFigure1_snapshot.csv (generator:
## Almécija_etal_2015_SupplementaryFigure1_snapshot.R; evidence in reference_tables/, including
## an independent re-read of the three fossil taxa also plotted in main-text Figure 2b).
## Every value carries "digitised from figure" in its qualifier (extraction column) with the
## bar, its segment boundaries and the reading precision.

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
item_name <- tools::file_path_sans_ext(basename(.sp))          # "Almécija_etal_2015_SupplementaryFigure1"
snapshot  <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
num <- function(x) as.numeric(x)

dat <- snapshot[snapshot$row_type == "data", ]

species_map <- c(
  "Ho. neanderthalensis" = "Homo neanderthalensis",
  "Au. sediba"           = "Australopithecus sediba",
  "Ar. ramidus L"        = "Ardipithecus ramidus",
  "Ar. ramidus S"        = "Ardipithecus ramidus",
  "Pr. heseloni"         = "Proconsul heseloni",
  "Hi. laietanus"        = "Hispanopithecus laietanus")
stopifnot(all(dat$taxon_as_printed %in% names(species_map)))

specimen_map <- c(
  "Ho. neanderthalensis" = "Kebara 2",
  "Au. sediba"           = "MH2",
  "Ar. ramidus L"        = "ARA-VP-6/500; body mass estimate 50.8 kg (large iteration)",
  "Ar. ramidus S"        = "ARA-VP-6/500; body mass estimate 35.7 kg (small iteration)",
  "Pr. heseloni"         = "KNM-KPS 1, KNM-KPS 3 and KNM-RU 2036 (species mean)",
  "Hi. laietanus"        = "IPS 18800")

taxon_note <- c(
  "Ho. neanderthalensis" = "hand of Kebara 2 measured from the original for this study",
  "Au. sediba"           = "measurements of MH2 compiled from Kivell et al. (2011)",
  "Ar. ramidus L"        = "measurements of ARA-VP-6/500 compiled from Lovejoy et al. (2009); large body-mass iteration (50.8 kg, quadrupedal reference sample); the L and S bars are alternative standardisations of the same specimen, not independent observations",
  "Ar. ramidus S"        = "measurements of ARA-VP-6/500 compiled from Lovejoy et al. (2009); small body-mass iteration (35.7 kg, bipedal reference sample); the L and S bars are alternative standardisations of the same specimen, not independent observations",
  "Pr. heseloni"         = "species mean of KNM-KPS 1, KNM-KPS 3 and KNM-RU 2036 (each element body-mass standardised before averaging); measured from the originals for this study, except the KNM-RU 2036 pollical metacarpal length, which was taken from the literature (Napier & Davis 1959; Walker & Pickford 1983)",
  "Hi. laietanus"        = "manual lengths taken from the original fossil (IPS 18800) for this study; fourth ray only -- no thumb elements are preserved, so the taxon has no thumb bar")

rows <- data.frame(
  `Citation Key` = "Almécija_etal_2015",
  Species = unname(species_map[dat$taxon_as_printed]),
  source_order = num(dat$source_order),
  measure = "relative_length",
  element = dat$element_as_printed,
  ray = ifelse(dat$ray == "thumb", "pollical (thumb)", "fourth ray"),
  specimen_or_sample = unname(specimen_map[dat$taxon_as_printed]),
  value = round(num(dat$relative_length_read), 1),
  value_status = "read",
  unit = "relative length units (element length in mm / cube root of body mass in kg)",
  data_role = dat$data_role,
  extraction = sprintf(
    paste0("digitised from figure: Supplementary Figure 1 of Almécija et al. (2015), native bitmap of the supplement PDF; ",
           "stacked bar segment, bar x = %s px; segment boundaries at row-centre Y = %s (bottom) to %s (top); reading precision +/- %s units; %s"),
    dat$bar_x_range_px, dat$segment_bottom_boundary_Y_px, dat$segment_top_boundary_Y_px,
    dat$reading_precision_units, unname(taxon_note[dat$taxon_as_printed])),
  note = ifelse(dat$data_role == "secondary",
    "Secondary: plotted from published measurements (see qualifier); count once, at the original source.",
    "Primary: measured for this study and first published here."),
  check.names = FALSE, stringsAsFactors = FALSE)

## --- in-reader checks (never written to a file) --------------------------------
stopifnot(nrow(rows) == 33L,
          all(rows$value >= round(num(dat$reading_low), 1) - 0.0500001),
          all(rows$value <= round(num(dat$reading_high), 1) + 0.0500001))
## Ar. ramidus S/L scaling: the two iterations differ only by the body-mass divisor, so every
## S segment must exceed its L counterpart by about (50.8/35.7)^(1/3) = 1.1245.
key <- paste(dat$taxon_as_printed, dat$ray, dat$element_as_printed)
v <- num(dat$relative_length_read); names(v) <- key
ratio <- v[paste("Ar. ramidus S", dat$ray, dat$element_as_printed)] /
         v[paste("Ar. ramidus L", dat$ray, dat$element_as_printed)]
ratio <- ratio[!is.na(ratio)]
message(item_name, ": Ar. ramidus S/L segment ratios ", round(min(ratio), 3), "-", round(max(ratio), 3),
        " (expected about 1.1245 from the body-mass estimates)")
if (any(ratio < 1.05 | ratio > 1.20)) warning(item_name, ": an Ar. ramidus S/L segment ratio is outside 1.05-1.20")
## Cross-check against the Figure 1 item in the same folder (IHP from bar totals).
sib <- file.path(folder, "Almécija_etal_2015_Figure1_snapshot.csv")
if (file.exists(sib)) {
  s1 <- utils::read.csv(sib, colClasses = "character", na.strings = character(),
                        check.names = FALSE, fileEncoding = "UTF-8")
  s1 <- s1[s1$row_type == "data", ]
  tot <- tapply(num(dat$relative_length_read), list(dat$taxon_as_printed, dat$ray), sum)
  ihp <- c("Ar. ramidus" = unname((tot["Ar. ramidus L", "thumb"] + tot["Ar. ramidus S", "thumb"]) /
                                 (tot["Ar. ramidus L", "fourth"] + tot["Ar. ramidus S", "fourth"])),
           "Pr. heseloni" = unname(tot["Pr. heseloni", "thumb"] / tot["Pr. heseloni", "fourth"]),
           "Ho. neanderthalensis" = unname(tot["Ho. neanderthalensis", "thumb"] / tot["Ho. neanderthalensis", "fourth"]),
           "Au. sediba" = unname(tot["Au. sediba", "thumb"] / tot["Au. sediba", "fourth"]))
  fig1 <- num(s1$relative_thumb_length_read); names(fig1) <- s1$taxon_as_printed
  d <- abs(ihp - fig1[names(ihp)])
  message(item_name, ": cross-check vs Figure 1 -- max |difference| ", format(round(max(d), 4), nsmall = 4),
          " (tolerance 0.01)")
  if (any(d > 0.01)) warning(item_name, ": implied IHP differs from Figure 1 by more than 0.01 for: ",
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
          "Public TSV withheld until the item is registered. Expected Item encoded: 10.1038%2Fncomms8717_SupplementaryFigure1")
} else {
  pub_dir <- file.path(root, "__Public", "comparative-data")
  dir.create(pub_dir, showWarnings = FALSE, recursive = TRUE)
  pub_path <- file.path(pub_dir, paste0(reg$encoded, ".tsv"))
  utils::write.table(rows, pub_path, sep = "\t", row.names = FALSE, quote = FALSE, na = "", fileEncoding = "UTF-8")
  message(item_name, ": registered in ", reg$workbook, " as ", reg$encoded, "; public TSV written.")
}
