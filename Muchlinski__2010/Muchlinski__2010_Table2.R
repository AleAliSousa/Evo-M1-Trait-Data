## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Muchlinski, M. N. (2010). A comparative analysis of vibrissa count and
## infraorbital foramen area in primates and other mammals. Journal of
## Human Evolution, 58(6), 447-473.
## https://doi.org/10.1016/j.jhevol.2010.01.012
##
## TABLE 2 (printed pp. 460-464): "Macro- and micro-vibrissa counts for
## 238 mammal species" -- one printed row per species with n (number of
## specimens) and, for macro-vibrissae and micro-vibrissae separately,
## the Mean, Min, Max and SD of the count. SOURCE: the Elsevier
## publisher PDF in this folder ('Muchlinski-2010-A comparative analysis
## of vibr.pdf', 27 pp. = printed pp. 447-473, complete). The snapshot
## was transcribed by hand from rendered page images (220 dpi); no
## OCR/text layer was used as numerical authority.
##
## COUNTS AS PRINTED. The caption says 238 species and the Materials and
## methods (printed p. 449) say the vibrissa sample is 634 fluid
## specimens of 238 species, but the table as printed contains 237
## species rows and the printed n values sum to 637. No group heading in
## the table lacks species rows and no species named in the text is
## missing from the table (Homo sapiens and Myrmecophaga tridactyla,
## which the text says were excluded because they had no macro- or
## micro-vibrissae, are indeed absent), so the discrepancy is in the
## paper's own counts, not in the transcription; the build follows the
## table as printed and the reader asserts the as-printed totals (237
## rows, sum n = 637).
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the
## snapshot transcribes the whole of Table 2 (all 237 printed species
## rows, all nine printed numeric columns, all printed group headings,
## including the family heading printed "Dasypodidae" for the
## dasyuromorphians, kept as printed) and the analysis CSV builds every
## printed value: one row per species x statistic (macro-vibrissa count
## mean / minimum / maximum / SD and micro-vibrissa count mean / minimum
## / maximum / SD) = 1819 rows. Cells blank or dashed in print are not
## built (77 cells): the table's own footnote (printed p. 464) says a
## value of zero (0) indicates no vibrissae were present and a dash
## indicates no data could be collected; the dashed cells are the whole
## macro-vibrissa block of Ursus arctos and Isoodon obesulus. True zeros
## ARE built: the hominids Gorilla gorilla, Pan troglodytes and Pongo
## pygmaeus print macro-vibrissa 0 / 0 / 0 with SD 0.00, matching the
## text (printed p. 464: hominids "did not possess macro-vibrissae but
## they had micro-vibrissae").
##
## DEFINITIONS (Materials and methods, printed p. 449; Results, printed
## p. 464). Macro-vibrissae are the long, laterally oriented mystacial
## vibrissae; micro-vibrissae are the short hairs just above the upper
## lip. Counts were made under a dissection microscope on fluid-preserved
## cadavers, on ONE side of the face only (left or right), and a rete
## ridge collar was counted as a surrogate when the vibrissa itself had
## fallen out. Specimens were adults and sub-adults pooled. Sexes are
## pooled and not stated per species. The Methods also say species
## MEDIAN macro- and micro-vibrissa counts were calculated and a total
## vibrissa count defined as median macro + median micro, but the table
## prints Mean / Min / Max / SD and no total column; the build follows
## the table as printed (see the item README).
##
## PROVENANCE. All 1819 rows are PRIMARY: the counts were made for this
## study and are first published here. No value in this table is
## attributed to an earlier publication.
##
## PRINTED INCONSISTENCIES (all values kept exactly as printed; the
## in-reader checks below warn on them). (1) Cebus apella's micro-
## vibrissa mean (32) falls outside its own printed range (19-26).
## (2) Lagothrix lagotricha's macro (mean 33, range 11-34, n = 3) and
## micro (mean 31, range 8-31, n = 3) statistics are arithmetically
## impossible: with n = 3 the third value implied by the printed mean,
## min and max is 54 (macro) and 54 (micro), outside the printed range.
## The same implied-middle test fails for 24 macro and 27 micro species
## rows in total (among them Alouatta palliata, mean = max = 29 with
## min 23 at n = 3, and Ochotona princeps, 21 over 20-27 at n = 3): the
## printed integer means frequently cannot be reproduced from the
## printed min, max and n. All values are kept as printed.
## (3) A number of printed SDs exceed the largest SD possible for the
## printed n and range, grossly for Jaculus jaculus micro-vibrissae
## (SD 4.93 over a range of 53-54), Vombatus ursinus micro (SD 9.39 over
## 48-53) and Macaca fascicularis micro (SD 3.62 over 52-55); the reader
## counts and reports all cases. (4) A few fractional means are printed
## (Sus barbatus macro 13.5 and micro 51.5; Lemur catta micro 9.5) --
## kept as printed.
##
## NOT BUILT. Table 3 (printed p. 466) is a Wilcoxon rank-sum results
## table -- derived statistics only, no species data; it is not built
## and not snapshotted (documented in the folder README).
##
## OVERLAP. No Muchlinski__2010 item is registered and no values from
## this paper are held in the compiled dataset (checked 2026-12-09: the
## only Muchlinski hits in the repo are to Muchlinski & Rybak 1978 and
## Muchlinski 1988, different works). Nothing here double-counts.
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
names(raw) <- c("SpeciesName", "n", "MACmean", "MACmin", "MACmax", "MACsd",
                "MICmean", "MICmin", "MICmax", "MICsd")
is_group <- is.na(raw$n) & is.na(raw$MACmean) & is.na(raw$MICmean)
grp <- character(nrow(raw)); cur <- NA_character_
for (i in seq_len(nrow(raw))) {
  if (is_group[i]) cur <- raw$SpeciesName[i]
  grp[i] <- cur
}
printed <- raw[!is_group, ]
printed$Family <- grp[!is_group]
stopifnot(nrow(printed) == 237L, !any(is.na(printed$Family)))

dat <- data.frame(
  species_as_published = trimws(printed$SpeciesName),
  family = printed$Family,
  n = as.integer(num(printed$n)),
  MACmean = num(printed$MACmean), MACmin = num(printed$MACmin),
  MACmax = num(printed$MACmax), MACsd = num(printed$MACsd),
  MICmean = num(printed$MICmean), MICmin = num(printed$MICmin),
  MICmax = num(printed$MICmax), MICsd = num(printed$MICsd),
  stringsAsFactors = FALSE)
stopifnot(!any(is.na(dat$n)), sum(dat$n) == 637L)

## Harmonised species names (see the proposed species key in
## reference_tables/): two printed names differ from the Table 1 /
## accepted spelling.
dat$species <- dat$species_as_published
dat$species[dat$species_as_published == "Cynocephalus volan"] <- "Cynocephalus volans"
dat$species[dat$species_as_published == "Galeopterus variegates"] <- "Galeopterus variegatus"

## As-printed structure assertions: the dashed macro blocks, the
## hominid macro zeros, and the two text-named exclusions.
stopifnot(all(is.na(dat[dat$species_as_published == "Ursus arctos",
                        c("MACmean", "MACmin", "MACmax", "MACsd")])),
          all(is.na(dat[dat$species_as_published == "Isoodon obesulus",
                        c("MACmean", "MACmin", "MACmax", "MACsd")])),
          !any(dat$species_as_published %in% c("Homo sapiens", "Myrmecophaga tridactyla")))
hom <- dat[dat$species_as_published %in%
             c("Gorilla gorilla", "Pan troglodytes", "Pongo pygmaeus"), ]
stopifnot(nrow(hom) == 3L, all(hom$MACmean == 0), all(hom$MACmin == 0),
          all(hom$MACmax == 0), all(hom$MACsd == 0), all(hom$MICmean > 0))
## Single-specimen rows print mean = min = max and no SD.
one <- dat$n == 1L
for (cc in list(c("MACmean", "MACmin", "MACmax", "MACsd"),
                c("MICmean", "MICmin", "MICmax", "MICsd"))) {
  s <- dat[one & !is.na(dat[[cc[1]]]), ]
  stopifnot(all(s[[cc[2]]] == s[[cc[1]]]), all(s[[cc[3]]] == s[[cc[1]]]),
            all(is.na(s[[cc[4]]])))
}
dat$individual_id <- seq_len(nrow(dat))

## In-memory consistency checks (never written to a file). Mismatches
## warn; values stay as printed.
check_block <- function(d, pre, mean_c, min_c, max_c, sd_c, mean_dp) {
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
    half <- 0.5 * 10^(-mean_dp)
    tol <- (ss$n * half + 2 * half) / (ss$n - 2) + half
    bad <- implied < ss[[min_c]] - tol | implied > ss[[max_c]] + tol
    if (any(bad))
      warning(item_name, ": ", pre, " mean/min/max imply an impossible middle value for ",
              paste(ss$species_as_published[bad], collapse = "; "),
              " (kept as printed)")
  }
  invisible(NULL)
}
check_block(dat, "macro-vibrissa count", "MACmean", "MACmin", "MACmax", "MACsd", 0)
check_block(dat, "micro-vibrissa count", "MICmean", "MICmin", "MICmax", "MICsd", 0)

## One row per species x printed statistic. All rows primary.
measures <- list(
  list(col = "MACmean", stat = "mean",
       measure = "macro-vibrissa count, mean"),
  list(col = "MACmin", stat = "minimum",
       measure = "macro-vibrissa count, minimum"),
  list(col = "MACmax", stat = "maximum",
       measure = "macro-vibrissa count, maximum"),
  list(col = "MACsd", stat = "SD",
       measure = "macro-vibrissa count, SD"),
  list(col = "MICmean", stat = "mean",
       measure = "micro-vibrissa count, mean"),
  list(col = "MICmin", stat = "minimum",
       measure = "micro-vibrissa count, minimum"),
  list(col = "MICmax", stat = "maximum",
       measure = "micro-vibrissa count, maximum"),
  list(col = "MICsd", stat = "SD",
       measure = "micro-vibrissa count, SD"))
prov_of <- function(m, fam) {
  if (grepl("^MAC", m$col))
    paste0("macro-vibrissa count (long, laterally oriented mystacial vibrissae) ", m$stat,
           " as printed in Table 2; counted under a dissection microscope on one side of the face of fluid-preserved cadavers (adults and sub-adults pooled) for this study; first published here; printed under ", fam)
  else
    paste0("micro-vibrissa count (short hairs just above the upper lip) ", m$stat,
           " as printed in Table 2; counted under a dissection microscope on one side of the face of fluid-preserved cadavers (adults and sub-adults pooled) for this study; first published here; printed under ", fam)
}
rows <- list()
for (i in seq_len(nrow(dat))) {
  for (m in measures) {
    v <- dat[[m$col]][i]
    if (is.na(v)) next
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = dat$species_as_published[i], species = dat$species[i],
      common_name = "", strain = "", sex = "not stated",
      age_class = "adult and sub-adult (pooled)",
      n_specimens = dat$n[i], individual_id = dat$individual_id[i],
      structure = "Mystacial vibrissae (one side of face)", measure = m$measure,
      value = v, unit = "count (one side of face)",
      data_role = "primary", provenance = prov_of(m, dat$family[i]),
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)
stopifnot(nrow(final.dataframe) == 1819L, all(final.dataframe$value >= 0),
          all(final.dataframe$data_role == "primary"))
message(item_name, ": table checks done (1819 analysis rows from 237 printed species rows; ",
        "sum of printed n = 637)")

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
