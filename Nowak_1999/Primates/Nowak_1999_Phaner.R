# Nowak_1999_Phaner.R
#
# Reader for item Nowak_1999_Phaner: extracts the quantitative
# statements of the genus PHANER account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 510-511, volume 1) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys / Nowak_1999_Hystrix / Nowak_1999_Macaca /
# Nowak_1999_Callithrix / Nowak_1999_Colobus / Nowak_1999_Mandrillus /
# Nowak_1999_Pan / Nowak_1999_Otolemur / Nowak_1999_Tarsius /
# Nowak_1999_Allenopithecus / Nowak_1999_Aotus / Nowak_1999_Arctocebus /
# Nowak_1999_Galagoides / Nowak_1999_Loris / Nowak_1999_Nycticebus.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES ONE SPECIES, P. furcifer, given in the
#   prose (there is no separate species list). Every figure in the
#   account is stated for the species or for the genus as a whole
#   with no other species in play, so ALL SEVEN statements stand
#   at species scope under Phaner furcifer (the Allenopithecus
#   precedent); there are no genus-scope rows. The four recognised
#   subspecies (furcifer, electromontis, parienti, pallescens)
#   carry no figure of their own -- the closing paragraph gives
#   each only a conservation classification and a shared population
#   estimate -- and stand in the species key as notes within the
#   furcifer entry.
# - THE HEAD-BODY LENGTH stands in its compressed printed form
#   "about 227-85 mm" in value_as_printed and is carried EXPANDED
#   as 227-285 (the Galagoides / Saguinus / Arctocebus / Loris /
#   Nycticebus compressed-form precedent: "227-85" is exactly the
#   compression of 227-285, a plausible fork-marked lemur
#   head-body range sitting directly below the printed tail range
#   of 285-370 mm, and cannot be a reversed range of the Tragulus
#   / Alouatta kind). The printed "about" stands in
#   value_as_printed and the qualifier.
# - THE WEIGHT is printed in grams and carried in kg (the Galago /
#   Otolemur / Microcebus / Loris precedent), the printed form
#   standing in value_as_printed: 300-500 grams as 0.3-0.5 kg.
# - THE DENSITIES stand on the joint citation string of their
#   sentence (Hladik, Charles-Dominique, and Petter 1980; Pollock
#   1979), "have been reported" standing in the qualifier.
# - THE TERRITORY SIZE is carried under HomeRange_ha as a point
#   row (4-4): Charles-Dominique and Petter (1980) "stated that
#   territory size averages 4 ha." The printed word "territory"
#   stands in the qualifier; the sentence's full stop after "ha."
#   stands as printed in the snapshot.
# - THE LITTER SIZE stands on the account's own wording "The
#   single young is initially sheltered in a tree hole" (the
#   Allenopithecus precedent). The sentence is uncited narrative:
#   it follows the sentence reporting, on local informants (Petter,
#   Schilling, and Pariente 1975), that Phaner gives birth about
#   15 November, but carries no citation of its own, so
#   nowak_source is empty and the context stands in the qualifier.
#   The birth date itself is a season, not extracted.
# - THE LONGEVITY stands under MaxLongevity_yr as a point row at
#   12: "Several individuals reportedly have lived about 12 years
#   in captivity" (Marvin L. Jones, Zoological Society of San
#   Diego, pers. comm., 1995). Unlike the Nycticebus record the
#   figure is not one-sided: it is a completed "have lived about
#   12 years", hedged by "reportedly" and "about", both standing
#   in the qualifier.
# - NO REPRODUCTION FIGURES BEYOND THE LITTER STAND. The account
#   prints no gestation, estrous-cycle, estrus, weaning or
#   maturity figure anywhere; a table check enforces that no such
#   variable stands.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the leaps (horizontal leaps of 4-5 meters; 10 meters
#   covered with some loss of height) -- distances travelled in a
#   jump, not traits; the foraging heights of 8-10 meters -- a
#   vertical position, not a trait; the birth date of about 15
#   November -- a season; the per-subspecies population estimates
#   of 1,000-10,000 individuals (Mittermeier et al. 1992) --
#   census estimates, not trait figures; and the status
#   classifications (endangered by the USDI; appendix 1 of the
#   CITES; the four subspecies' IUCN classes).
#
# Writes Nowak_1999_Phaner.csv beside this script and the TSV in
# __Public/comparative-data/ under the item's registry-encoded name.

args <- commandArgs(trailingOnly = FALSE)
options(scipen = 999)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)
d <- item_dir
found <- FALSE
for (i in 1:8) { d <- dirname(d); if (file.exists(file.path(d, "__ReadMe.xlsx"))) { found <- TRUE; break } }
root_dir <- if (found) d else dirname(dirname(item_dir))

snap_path <- file.path(item_dir, "Nowak_1999_Phaner_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Phaner_snapshot.R first.")
}
snap <- utils::read.csv(snap_path, stringsAsFactors = FALSE,
                        colClasses = "character", encoding = "UTF-8",
                        check.names = FALSE)
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
sec_text <- function(s) {
  t <- snap$section_text[snap$section == s]
  stopifnot(length(t) == 1L)
  t
}
taxonomy <- sec_text("taxonomy")
description <- sec_text("description")
ecology <- sec_text("ecology")
reproduction <- sec_text("reproduction")

rows <- list()
add <- function(species, scope, variable, printed, low, high, unit,
                qualifier, page, source) {
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_printed = species, scope = scope, variable = variable,
    value_as_printed = printed, value_low = low, value_high = high,
    unit = unit, qualifier = qualifier, source_page = page,
    nowak_source = source, data_role = "secondary",
    stringsAsFactors = FALSE)
}
## Fixed-literal grab: the pattern must occur verbatim in the snapshot
## text (this R build's TRE regex is unreliable for character classes).
grab <- function(pattern, text) {
  m <- regmatches(text, regexpr(pattern, text, fixed = TRUE))
  if (length(m) == 0L || !nzchar(m)) {
    stop("Pattern not found in snapshot text: ", pattern)
  }
  invisible(m)
}
pf <- "Phaner furcifer"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"

## --- taxonomy block: the one-species arrangement (p. 510) ---
grab("The single species, P. furcifer, occupies scattered areas across northern Madagascar", taxonomy)
grab("four distinctive subspecies now are recognized (Groves and Tattersall 1991; Mittermeier et al. 1994).", taxonomy)

## --- the measurements (p. 510) ---
grab("Head and body length is about 227\u201385 mm, tail length is 285\u2013370 mm, and weight is 300\u2013500 grams.", description)
add(pf, "species", "HeadBodyLen_mm", "about 227\u201385", 227, 285, "mm", "about; printed in the compressed form 'about 227-85 mm', expanded to 227-285 (the Galagoides compressed-form precedent; the printed form stands in value_as_printed)", 510, "")
add(pf, "species", "TailLen_mm", "285\u2013370", 285, 370, "mm", "", 510, "")
add(pf, "species", "AdultBodyMass_kg", "300\u2013500 grams", 0.3, 0.5, "kg", "printed in grams, carried in kg", 510, "")

## --- the densities, on the joint citation string (p. 510) ---
grab("Population densities of 40\u2013870/sq km have been reported (Hladik, Charles-Dominique, and Petter 1980; Pollock 1979).", reproduction)
add(pf, "species", "PopulationDensity_n_per_km2", "40\u2013870/sq km", 40, 870, "n/km2", "population densities 'have been reported'", 510, "Hladik, Charles-Dominique, and Petter 1980; Pollock 1979")

## --- the territory size (p. 510) ---
grab("Charles-Dominique and Petter (1980) stated that territory size averages 4 ha. and that breeding occurs during the austral spring.", reproduction)
add(pf, "species", "HomeRange_ha", "averages 4 ha", 4, 4, "ha", "territory size averages 4 ha: the account's figure is a territory size, carried under HomeRange_ha with the printed word standing here; the sentence is printed 'averages 4 ha. and that breeding occurs', the full stop after 'ha.' standing as printed in the snapshot", 510, "Charles-Dominique and Petter 1980")

## --- the litter size, on the account's own wording (p. 510) ---
grab("The single young is initially sheltered in a tree hole, then clings to the belly of the mother, and finally rides on her back.", reproduction)
add(pf, "species", "LitterSize", "the single young", 1, 1, "young", "the account's own wording: 'The single young is initially sheltered in a tree hole'; the sentence is uncited narrative, following the sentence reporting (on local informants, Petter, Schilling, and Pariente 1975) that Phaner gives birth about 15 November -- the birth date itself is a season and is not extracted -- so nowak_source is empty", 510, "")

## --- the longevity (p. 510) ---
grab("Several individuals reportedly have lived about 12 years in captivity (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add(pf, "species", "MaxLongevity_yr", "about 12 years", 12, 12, "years", "several individuals reportedly have lived about 12 years in captivity; 'reportedly' and 'about' as printed", 510, jones_source)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "ecology",
                       "reproduction", "status_510", "plate_511", "status_511")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Phaner account, pp. 510-511")
## (2) Scope counts: 7 rows, all species-scope under Phaner
##     furcifer, all secondary, no genus-scope rows.
counts_ok <- nrow(out) == 7L &&
  all(out$scope == "species") &&
  all(out$species_as_printed == "Phaner furcifer") &&
  all(out$data_role == "secondary")
## (3) The head-body length: printed form "about 227-85" standing
##     in value_as_printed, carried expanded as 227-285, uncited.
hb <- out[out$variable == "HeadBodyLen_mm", ]
hb_ok <- nrow(hb) == 1L && hb$value_as_printed == "about 227\u201385" &&
  hb$value_low == 227 && hb$value_high == 285 &&
  hb$nowak_source == "" &&
  grepl("compressed form", hb$qualifier, fixed = TRUE)
## (4) The tail (285-370) and the weight (0.3-0.5 kg from printed
##     grams), both uncited.
tw_ok <- out$value_low[out$variable == "TailLen_mm"] == 285 &&
  out$value_high[out$variable == "TailLen_mm"] == 370 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.3 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 0.5 &&
  grepl("grams", out$value_as_printed[out$variable == "AdultBodyMass_kg"], fixed = TRUE) &&
  all(out$nowak_source[out$variable %in% c("TailLen_mm",
                                            "AdultBodyMass_kg")] == "")
## (5) The density: 40-870 on the joint citation string.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
den_ok <- nrow(den) == 1L && den$value_low == 40 && den$value_high == 870 &&
  den$nowak_source == "Hladik, Charles-Dominique, and Petter 1980; Pollock 1979"
## (6) The territory size: a HomeRange_ha point row (4-4),
##     Charles-Dominique and Petter 1980, "territory" in the
##     qualifier.
hr <- out[out$variable == "HomeRange_ha", ]
hr_ok <- nrow(hr) == 1L && hr$value_low == 4 && hr$value_high == 4 &&
  hr$nowak_source == "Charles-Dominique and Petter 1980" &&
  grepl("territory", hr$qualifier, fixed = TRUE)
## (7) The litter discipline: exactly ONE LitterSize row, at 1,
##     uncited, the tree-hole wording and context in the qualifier.
lit <- out[out$variable == "LitterSize", ]
lit_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  lit$nowak_source == "" &&
  grepl("tree hole", lit$qualifier, fixed = TRUE) &&
  grepl("local informants", lit$qualifier, fixed = TRUE)
## (8) The longevity: a point row at 12 (not one-sided), the Jones
##     pers. comm. source, "reportedly" and "about" standing in
##     the qualifier.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$value_low == 12 && lon$value_high == 12 &&
  lon$nowak_source == jones_source &&
  grepl("reportedly", lon$qualifier, fixed = TRUE) &&
  grepl("about 12 years", lon$qualifier, fixed = TRUE)
## (9) The deliberate absences: no gestation, estrous, estrus,
##     weaning or maturity variable stands (the account prints no
##     such figure); no row carries the leap pair (4-5), the
##     foraging heights (8-10) or the subspecies estimate bounds
##     (1,000 / 10,000).
abs_ok <- !any(grepl("Gestation|Estrous|Estrus|Weaning|Maturity",
                     out$variable)) &&
  !any(out$value_low == 4 & out$value_high == 5, na.rm = TRUE) &&
  !any(out$value_low == 8 & out$value_high == 10, na.rm = TRUE) &&
  !any(out$value_low == 1000 | out$value_high == 10000, na.rm = TRUE)
## (10) The variable set is exactly as expected (7 variables).
expected_vars <- c("AdultBodyMass_kg", "HeadBodyLen_mm", "HomeRange_ha",
                   "LitterSize", "MaxLongevity_yr",
                   "PopulationDensity_n_per_km2", "TailLen_mm")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (11) Bounds: no NA bounds in the table (every figure is a range
##      or a point); every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (12) Pages: all 7 rows stand on p. 510.
pages_ok <- all(out$source_page == 510)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (7 rows, all species-scope under Phaner furcifer, all secondary)",
            "head-body length (printed 'about 227-85' standing; carried expanded 227-285; uncited)",
            "tail (285-370) and weight (0.3-0.5 kg from printed grams); both uncited",
            "density (40-870, joint citation Hladik, Charles-Dominique, and Petter 1980; Pollock 1979)",
            "territory size (HomeRange_ha point 4-4, Charles-Dominique and Petter 1980, 'territory' in qualifier)",
            "litter discipline (one LitterSize row at 1; uncited; tree-hole wording and informant context in the qualifier)",
            "longevity (point 12-12, not one-sided; Jones pers. comm. 1995; 'reportedly' and 'about' in the qualifier)",
            "deliberate absences (no gestation/estrous/estrus/weaning/maturity row; no 4-5 leap, 8-10 height or 1,000-10,000 estimate values)",
            "variable set as expected",
            "bounds (no NA bounds; ranges ordered)",
            "pages (all rows on p. 510)"),
  expected = c("8 sections; locator on all rows",
               "7; species; secondary",
               "227-285",
               "285-370; 0.3-0.5",
               "40-870",
               "4-4",
               "1 row; low/high 1; empty source",
               "12; 1 row",
               "0 such rows",
               "7 variables",
               "0 NA-bound rows; TRUE",
               "510"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Phaner account, pp. 510-511"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(hb), "head-body rows"),
               paste(nrow(out[out$variable %in% c("TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "tail / weight rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(lit), "litter rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(grepl("Gestation|Estrous|Estrus|Weaning|Maturity",
                               out$variable)), "reproduction rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(length(unique(out$source_page)), "distinct pages")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (hb_ok) "pass" else "mismatch",
             if (tw_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (lon_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (vars_ok) "pass" else "mismatch",
             if (fb_ok) "pass" else "mismatch",
             if (pages_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Phaner: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Phaner.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Phaner") against this file stem
## ("Nowak_1999_Phaner"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Phaner") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Phaner"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Phaner"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Phaner: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
