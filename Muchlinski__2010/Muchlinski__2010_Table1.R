## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Muchlinski, M. N. (2010). A comparative analysis of vibrissa count and
## infraorbital foramen area in primates and other mammals. Journal of
## Human Evolution, 58(6), 447-473.
## https://doi.org/10.1016/j.jhevol.2010.01.012
##
## TABLE 1 (printed pp. 450-459): "Infraorbital foramen area (IOF) and
## geometric mean (GM) of cranial length and width for 527 mammal
## species" -- one printed row per species with n (number of specimens)
## and, for IOF area and for GM separately, the species Mean, Min, Max
## and SD. SOURCE: the Elsevier publisher PDF in this folder
## ('Muchlinski-2010-A comparative analysis of vibr.pdf', 27 pp. =
## printed pp. 447-473, complete). The snapshot was transcribed by hand
## from rendered page images (220 dpi); no OCR/text layer was used as
## numerical authority.
##
## COUNTS AS PRINTED. The caption says 527 species and the Materials and
## methods (printed p. 449) say the IOF/GM sample is 3488 osteological
## specimens of 527 species, but the table as printed contains 523
## species rows and the printed n values sum to 3476. No family or genus
## heading in the table lacks species rows, and no species named in the
## text is missing from the table, so the shortfall is in the paper's own
## counts, not in the transcription; the build follows the table as
## printed and the reader asserts the as-printed totals (523 rows,
## sum n = 3476). Cricetomys emini is printed TWICE, under Muridae
## (n = 4) and again under Nesomyidae (n = 1), with different values;
## both printings are built (they are different printed samples, not a
## duplicated row), distinguished by individual_id and provenance.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the
## snapshot transcribes the whole of Table 1 (all 523 printed species
## rows, all nine printed numeric columns, all printed group headings,
## including the repeated Artiodactyla heading before Camelidae and the
## repeated Macropodidae / Diprotodontia headings before Wallabia
## bicolor) and the analysis CSV builds every printed value: one row per
## species x statistic (IOF area mean / minimum / maximum / SD and GM
## mean / minimum / maximum / SD) = 4103 rows. Cells blank in print are
## not built (81 cells: the SD of single-value rows, the IOF cells of
## Emballonura atrata and Peropteryx kappleri, and all eight cells of
## Saguinus oedipus, which is listed with n = 3 but no values at all).
##
## DEFINITIONS (Materials and methods, printed p. 449). IOF area: the
## infraorbital foramen was moulded, the mould sectioned, photographed
## and measured in mm2, following the protocols of the companion methods
## paper (cited in the text as Muchlinski 2010). GM: the geometric mean
## of cranial length and width, GM = sqrt(cranial length x cranial
## width); cranial length is the distance between prosthion and
## opisthocranion in the median sagittal plane and width is maximum
## bizygomatic width, in mm. GM is the paper's body-size proxy (it
## correlates with body mass at r = 0.97 in the paper's check sample).
## All osteological measurements were made on adult skeletal material;
## sexes are pooled and not stated per species. CAUTION from the paper
## itself: IOF area reflects all mechanoreceptors in the maxillary
## region, not just the vibrissae (Abstract), and in hystricomorphous
## and myomorphous rodents part of the masseter muscle passes through
## the IOF, which is why those rodents' IOF areas are not directly
## comparable (Statistical analysis, printed p. 449).
##
## PROVENANCE. All 4103 rows are PRIMARY: the IOF areas and cranial
## measurements were made for this study on museum specimens and are
## first published here. No value in this table is attributed to an
## earlier publication. (The body-mass data used in the paper's GM
## validation were compiled from Silva & Downing 1995 and Smith &
## Jungers 1997, but they are not printed in this table and are not
## built.)
##
## PRINTED INCONSISTENCIES (all values kept exactly as printed; the
## in-reader checks below warn on them). (1) Three printed means fall
## outside their own printed [min, max]: Cebus albifrons IOF area
## (mean 3.12, max 3.10), Cercocebus albigena GM (mean 89.07, min
## 93.64) and Solenodon paradoxus IOF area (mean 7.22, max 5.17).
## (2) Many printed SDs exceed the largest SD mathematically possible
## for the printed n and [min, max] -- grossly for Otonycteris
## hemprichii IOF (SD 1.13 over a range of 0.53-0.82), Cynocephalus
## volans IOF (SD 1.13 over 0.90-1.62) and Tapirus indicus IOF (SD
## 20.31 over 162.56-182.32); the reader counts and reports all cases.
## The pattern (worst at n = 3) suggests the SDs were computed on a
## different basis from the printed min/max, but the paper does not say
## so; nothing is corrected. (3) A few rows print mean = min = max with
## n > 1 and no SD (Monophyllus redmani, Atelerix algirus, Lepus
## americanus IOF, Hylobates agilis, Mirza coquereli, Arctocebus
## calabarensis), as if only one specimen contributed to that measure;
## the printed n is carried as printed. (4) A few GM minima are extreme
## outliers against their own means (Ateles geoffroyi min 27.48, mean
## 72.97; Callosciurus caniceps min 14.45, mean 36.82; Phacochoerus
## aethiopicus min 83.07, mean 258.10) -- kept as printed.
##
## NOT BUILT. Table 3 (printed p. 466) is a Wilcoxon rank-sum results
## table (order-level significance and Z-scores for relative IOF area)
## -- derived statistics only, no species data; it is not built and not
## snapshotted (documented in the folder README). The regression
## equations and correlation coefficients in the text and figures are
## statistics computed from Tables 1 and 2, not data rows.
##
## OVERLAP. No Muchlinski__2010 item is registered and no values from
## this paper are held in the compiled dataset (checked 2026-12-09: the
## only Muchlinski hits in the repo are to Muchlinski & Rybak 1978 and
## Muchlinski 1988, different works). The sensory compilations in the
## dataset do not carry IOF area or vibrissa counts from this source, so
## nothing here double-counts.
options(scipen = 999)
.sp <- local({
  for (fr in rev(sys.frames())) {
    p <- fr$ofile; if (is.null(p)) p <- fr$file
    if (is.character(p) && length(p) == 1L && grepl("\\.R$", p) && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run the saved item script with Rscript, source(), or RStudio Source.")
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- folder
while (dirname(base) != base && !file.exists(file.path(base, "__ReadMe.xlsx"))) base <- dirname(base)

num <- function(x) {
  x <- trimws(x)
  x[x == "–" | x == "-"] <- NA_character_
  x <- gsub("[, ]", "", x)
  suppressWarnings(as.numeric(x))
}

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
names(raw) <- c("SpeciesName", "n", "IOFmean", "IOFmin", "IOFmax", "IOFsd",
                "GMmean", "GMmin", "GMmax", "GMsd")
is_group <- is.na(raw$n) & is.na(raw$IOFmean) & is.na(raw$GMmean)
## Family = the most recent heading ending in -idae. (Before Wallabia
## bicolor the paper prints the Macropodidae heading and then repeats
## the Diprotodontia order heading, so the family is not always the
## immediately preceding heading.)
grp <- character(nrow(raw)); cur <- NA_character_
for (i in seq_len(nrow(raw))) {
  if (is_group[i] && grepl("idae$", raw$SpeciesName[i])) cur <- raw$SpeciesName[i]
  grp[i] <- cur
}
printed <- raw[!is_group, ]
printed$Family <- grp[!is_group]
stopifnot(nrow(printed) == 523L, !any(is.na(printed$Family)),
          all(grepl("idae$", printed$Family)))

dat <- data.frame(
  species_as_published = trimws(printed$SpeciesName),
  family = printed$Family,
  n = as.integer(num(printed$n)),
  IOFmean = num(printed$IOFmean), IOFmin = num(printed$IOFmin),
  IOFmax = num(printed$IOFmax), IOFsd = num(printed$IOFsd),
  GMmean = num(printed$GMmean), GMmin = num(printed$GMmin),
  GMmax = num(printed$GMmax), GMsd = num(printed$GMsd),
  stringsAsFactors = FALSE)
stopifnot(!any(is.na(dat$n)), sum(dat$n) == 3476L)

## Harmonised species names (see the proposed species key in
## reference_tables/): only two printed names differ from the accepted
## spelling.
dat$species <- dat$species_as_published
dat$species[dat$species_as_published == "Connochaete taurinus"] <- "Connochaetes taurinus"
dat$species[dat$species_as_published == "Ailuropoda Melanoleuca"] <- "Ailuropoda melanoleuca"

## As-printed structure assertions.
stopifnot(sum(dat$species_as_published == "Cricetomys emini") == 2L,
          all(is.na(dat[dat$species_as_published == "Emballonura atrata",
                        c("IOFmean", "IOFmin", "IOFmax", "IOFsd")])),
          all(is.na(dat[dat$species_as_published == "Peropteryx kappleri",
                        c("IOFmean", "IOFmin", "IOFmax", "IOFsd")])),
          all(is.na(dat[dat$species_as_published == "Saguinus oedipus",
                        c("IOFmean", "IOFmin", "IOFmax", "IOFsd",
                          "GMmean", "GMmin", "GMmax", "GMsd")])))
## Single-specimen rows print mean = min = max and no SD.
one <- dat$n == 1L
for (cc in list(c("IOFmean", "IOFmin", "IOFmax", "IOFsd"),
                c("GMmean", "GMmin", "GMmax", "GMsd"))) {
  s <- dat[one & !is.na(dat[[cc[1]]]), ]
  stopifnot(all(s[[cc[2]]] == s[[cc[1]]]), all(s[[cc[3]]] == s[[cc[1]]]),
            all(is.na(s[[cc[4]]])))
}
dat$individual_id <- seq_len(nrow(dat))

## In-memory consistency checks (never written to a file). The paper's
## printed statistics are internally inconsistent in the ways listed in
## the header; mismatches warn, values stay as printed.
check_block <- function(d, pre, mean_c, min_c, max_c, sd_c) {
  ok <- !is.na(d[[mean_c]])
  s <- d[ok, ]
  out_range <- s[[mean_c]] < s[[min_c]] - 1e-9 | s[[mean_c]] > s[[max_c]] + 1e-9
  if (any(out_range))
    warning(item_name, ": ", pre, " mean outside printed [min, max] for ",
            paste(s$species_as_published[out_range], collapse = "; "),
            " (kept as printed)")
  has_sd <- !is.na(s[[sd_c]])
  if (any(has_sd)) {
    ss <- s[has_sd, ]
    bound <- (ss[[max_c]] - ss[[min_c]]) / 2 * sqrt(ss$n / (ss$n - 1))
    over <- ss[[sd_c]] > bound + 0.006
    if (any(over))
      warning(item_name, ": ", pre, " printed SD exceeds the maximum possible for the printed n and range in ",
              sum(over), " species (kept as printed); worst: ",
              ss$species_as_published[which.max(ss[[sd_c]] / pmax(bound, 1e-9))])
  }
  big <- s$n >= 3L
  if (any(big)) {
    ss <- s[big, ]
    implied <- (ss$n * ss[[mean_c]] - ss[[min_c]] - ss[[max_c]]) / (ss$n - 2)
    tol <- (ss$n * 0.005 + 0.01) / (ss$n - 2) + 0.01
    bad <- implied < ss[[min_c]] - tol | implied > ss[[max_c]] + tol
    if (any(bad))
      warning(item_name, ": ", pre, " mean/min/max imply an impossible middle value for ",
              paste(ss$species_as_published[bad], collapse = "; "),
              " (kept as printed)")
  }
  invisible(NULL)
}
check_block(dat, "IOF area", "IOFmean", "IOFmin", "IOFmax", "IOFsd")
check_block(dat, "GM", "GMmean", "GMmin", "GMmax", "GMsd")

## One row per species x printed statistic. All rows primary.
measures <- list(
  list(col = "IOFmean", structure = "Infraorbital foramen", stat = "mean",
       measure = "infraorbital foramen area (IOF area), mean", unit = "mm2"),
  list(col = "IOFmin", structure = "Infraorbital foramen", stat = "minimum",
       measure = "infraorbital foramen area (IOF area), minimum", unit = "mm2"),
  list(col = "IOFmax", structure = "Infraorbital foramen", stat = "maximum",
       measure = "infraorbital foramen area (IOF area), maximum", unit = "mm2"),
  list(col = "IOFsd", structure = "Infraorbital foramen", stat = "SD",
       measure = "infraorbital foramen area (IOF area), SD", unit = "mm2"),
  list(col = "GMmean", structure = "Cranium (skull)", stat = "mean",
       measure = "cranial length-width geometric mean (GM), mean", unit = "mm"),
  list(col = "GMmin", structure = "Cranium (skull)", stat = "minimum",
       measure = "cranial length-width geometric mean (GM), minimum", unit = "mm"),
  list(col = "GMmax", structure = "Cranium (skull)", stat = "maximum",
       measure = "cranial length-width geometric mean (GM), maximum", unit = "mm"),
  list(col = "GMsd", structure = "Cranium (skull)", stat = "SD",
       measure = "cranial length-width geometric mean (GM), SD", unit = "mm"))
prov_of <- function(m, fam) {
  if (grepl("^IOF", m$col))
    paste0("infraorbital foramen area ", m$stat, " as printed in Table 1; foramen moulded, sectioned, photographed and measured (in mm2) for this study in adult osteological museum specimens; first published here; printed under ", fam)
  else
    paste0("cranial geometric mean (GM = sqrt(cranial length x maximum bizygomatic width)) ", m$stat,
           " as printed in Table 1; measured for this study on the same adult osteological museum specimens; first published here; printed under ", fam)
}
rows <- list()
for (i in seq_len(nrow(dat))) {
  for (m in measures) {
    v <- dat[[m$col]][i]
    if (is.na(v)) next
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = dat$species_as_published[i], species = dat$species[i],
      common_name = "", strain = "", sex = "not stated", age_class = "adult",
      n_specimens = dat$n[i], individual_id = dat$individual_id[i],
      structure = m$structure, measure = m$measure, value = v, unit = m$unit,
      data_role = "primary", provenance = prov_of(m, dat$family[i]),
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)
stopifnot(nrow(final.dataframe) == 4103L, all(final.dataframe$value >= 0),
          all(final.dataframe$data_role == "primary"))
message(item_name, ": table checks done (4103 analysis rows from 523 printed species rows; ",
        "sum of printed n = 3476)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, as in the Lange 1975
## reader): this VM has no readxl installed, so the registry lookup is
## attempted only when the package is present. The built CSV and the checks
## above do not depend on it; when the item is unregistered the outcome is
## the same either way (TSV withheld).
if (requireNamespace("readxl", quietly = TRUE)) {
  for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
    f <- file.path(base, wb)
    if (is.na(item_encoded) && file.exists(f)) {
      filecodes <- readxl::read_excel(f, sheet = "Sheet1")
      i <- which(!is.na(filecodes[["Item name"]]) & key(filecodes[["Item name"]]) == key(item_name))
      if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
    }
  }
}
if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) && !grepl("_$", item_encoded)) {
  out <- file.path(base, "__Public", "comparative-data")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  utils::write.table(final.dataframe, file.path(out, paste0(item_encoded, ".tsv")),
                     sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
} else warning("Analysis CSV built; public TSV withheld until owner registration and Item encoded recalculation. No proposed identifier is treated as registry authority.")
message(item_name, ": ", nrow(final.dataframe), " analysis rows")
