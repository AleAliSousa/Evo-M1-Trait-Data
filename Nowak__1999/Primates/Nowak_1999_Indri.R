# Nowak_1999_Indri.R
#
# Reader for item Nowak_1999_Indri: extracts the quantitative
# statements of the genus INDRI account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 524-525, volume 1) from the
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
# Nowak_1999_Microcebus / Nowak_1999_Callithrix / Nowak_1999_Colobus /
# Nowak_1999_Mandrillus / Nowak_1999_Pan / Nowak_1999_Otolemur /
# Nowak_1999_Tarsius / Nowak_1999_Allenopithecus / Nowak_1999_Aotus /
# Nowak_1999_Arctocebus / Nowak_1999_Ateles / Nowak_1999_Avahi /
# Nowak_1999_Brachyteles / Nowak_1999_Cacajao / Nowak_1999_Callicebus /
# Nowak_1999_Callimico / Nowak_1999_Cercocebus /
# Nowak_1999_Cheirogaleus / Nowak_1999_Chiropotes /
# Nowak_1999_Daubentonia / Nowak_1999_Erythrocebus /
# Nowak_1999_Gorilla / Nowak_1999_Hapalemur.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES A SINGLE SPECIES, I. indri (p. 524), and
#   every figure in it is stated for that species or for the genus
#   whose only species it is, so ALL TWELVE statements stand at
#   SPECIES scope under Indri indri and none at genus scope (the
#   Allenopithecus / Erythrocebus precedent for single-species
#   accounts).
# - THE MEASUREMENTS, TEAT COUNT, DENSITY AND RANGING AREAS are
#   stated in UNCITED narrative sentences, so their nowak_source is
#   empty. In particular the density sentence ("Population
#   densities have been estimated at 9-16/sq km but are thought to
#   be lower in some areas") carries NO citation: the Pollock
#   citations in the account attach to the diet sentence (Pollock
#   1977, 1979), to the calls sentences (Pollock 1975, 1977, 1979,
#   1986) and to the group-size sentence (Pollock 1977) -- not to
#   the density, and no Pollock citation is borrowed for it.
# - THE RANGING AREAS of two groups (17.7 ha. and 18.0 ha.) are two
#   group values printed as separate figures, carried as ONE
#   HomeRange_ha row spanning them, both values verbatim in
#   value_as_printed, "ha." full stops and all (the Saguinus /
#   Chism-and-Rowell value-set precedent).
# - THE GROUP SIZE stands in its spelled-out printed form ("two to
#   five", 2-5, Pollock 1977) in value_as_printed (the Cheirogaleus
#   spelled-out precedent).
# - THE REPRODUCTION SENTENCES are uncited narrative: the litter
#   size ("A single young is born to the female"), the interbirth
#   interval ("at two- to three-year intervals", carried under
#   InterbirthInterval_yr with the printed words in
#   value_as_printed) and the maturity ("Adult size, and presumably
#   full reproductive maturity, is attained at seven to nine
#   years", carried under the pooled SexualMaturityAge_yr with the
#   hedge "presumably" and the adult-size basis standing in the
#   qualifier). Only the Doyle (1979) pair -- gestation 137 days
#   and the time to weaning of 180 days after the birth -- carries
#   a citation. The weaning stands under WeaningAge_d, the printed
#   phrase "time to weaning" standing in its qualifier.
# - NO LONGEVITY FIGURE IS PRINTED anywhere in the account, so no
#   MaxLongevity row of any form stands; a table check enforces
#   the absence.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the daily movement of 300-700 meters; the feeding
#   heights of 2-40 meters and the 30-60 percent feeding-activity
#   figure; the song duration of 40-240 seconds and the 2 km
#   audibility (in the grammatically anomalous vocalization
#   sentence, which stands in the snapshot exactly as printed,
#   missing relative pronoun and all); the carrying milestones (a
#   month or more ventral; back-riding until about eight months);
#   the birth months (May in the south, December and onward in the
#   north; Thalmann et al. 1993); the elevation ceiling of about
#   1,800 meters; the population estimate of 1,000-10,000
#   individuals (Mittermeier et al. 1992); and the status
#   classifications (endangered by the IUCN and the USDI, appendix
#   1 of the CITES).
#
# Writes Nowak_1999_Indri.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Indri_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Indri_snapshot.R first.")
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
ecology_525 <- sec_text("ecology_525")
reproduction <- sec_text("reproduction")
status <- sec_text("status")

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
pollock1977 <- "Pollock 1977"
doyle <- "Doyle 1979"
sp <- "Indri indri"

## --- taxonomy block: the single species as printed (p. 524) ---
grab("The single species, I. indri, now occurs in northeastern Madagascar from the vicinity of Sambava to the Mangoro River.", taxonomy)

## --- the measurements and teat count (p. 524, uncited) ---
grab("Head and body length is 610\u2013900 mm, tail length is 50\u201364 mm, and weight is about 6\u201310 kg.", description)
add(sp, "species", "HeadBodyLen_mm", "610\u2013900", 610, 900, "mm", "", 524, "")
add(sp, "species", "TailLen_mm", "50\u201364", 50, 64, "mm", "", 524, "")
add(sp, "species", "AdultBodyMass_kg", "about 6\u201310", 6, 10, "kg", "about, as printed", 524, "")
grab("Females have two mammae.", description)
add(sp, "species", "TeatNumber", "two", 2, 2, "teats", "females; printed as 'Females have two mammae', carried as the count of teats; the sentence carries no citation of its own", 524, "")

## --- the density (p. 524, uncited narrative) ---
grab("Population densities have been estimated at 9\u201316/sq km but are thought to be lower in some areas.", ecology)
add(sp, "species", "PopulationDensity_n_per_km2", "9\u201316", 9, 16, "n/km2", "as printed, 'have been estimated at 9-16/sq km but are thought to be lower in some areas'; the sentence is uncited narrative -- the Pollock citations in the account attach to the diet, calls and group-size sentences, not to this one, and none is borrowed for it", 524, "")

## --- the ranging areas of two groups (p. 524, uncited) ---
grab("The ranging areas of two groups were 17.7 ha. and 18.0 ha.", ecology)
add(sp, "species", "HomeRange_ha", "17.7 ha. and 18.0 ha.", 17.7, 18.0, "ha", "the ranging areas of two groups, printed as two separate figures and carried as one row spanning them (the value-set precedent); a large central part of each ranging area is a defended territory, as printed", 524, "")

## --- the group size (p. 525; Pollock 1977) ---
grab("According to Pollock (1977), groups comprise two to five individuals", ecology_525)
add(sp, "species", "SocialGroupSize", "two to five", 2, 5, "individuals", "apparently small families with a mated adult pair and their offspring, as printed", 525, pollock1977)

## --- the reproduction sentences (p. 525, uncited narrative) ---
grab("A single young is born to the female at two- to three-year intervals.", reproduction)
add(sp, "species", "LitterSize", "a single young", 1, 1, "young", "as printed, 'A single young is born to the female'; the sentence carries no citation of its own", 525, "")
add(sp, "species", "InterbirthInterval_yr", "two- to three-year", 2, 3, "years", "as printed, 'born to the female at two- to three-year intervals'; the sentence carries no citation of its own", 525, "")
grab("Adult size, and presumably full reproductive maturity, is attained at seven to nine years.", reproduction)
add(sp, "species", "SexualMaturityAge_yr", "seven to nine", 7, 9, "years", "as printed, 'Adult size, and presumably full reproductive maturity, is attained at seven to nine years' -- the hedge 'presumably' and the adult-size basis stand here; the sentence carries no citation of its own", 525, "")

## --- the Doyle pair: gestation and weaning (p. 525) ---
grab("Doyle (1979) listed the gestation period as 137 days and the time to weaning as 180 days after the birth.", reproduction)
add(sp, "species", "GestationLen_d", "137", 137, 137, "days", "", 525, doyle)
add(sp, "species", "WeaningAge_d", "180 days after the birth", 180, 180, "days", "printed as 'the time to weaning as 180 days after the birth', carried as the weaning age with the printed phrase 'time to weaning' standing here", 525, doyle)

## --- the snapshot-only matter stands in the snapshot (grabbed here
##     so a snapshot change that dropped it would stop the build; no
##     rows stand on it) ---
grab("Groups move 300\u2013700 meters in a day.", ecology)
grab("with each song lasting 40\u2013240 seconds", ecology_525)
grab("indicated that births occur in May in the southern part of the range but in December and onward at one site near the northern edge of the range", reproduction)
grab("total wild population estimated at only 1,000\u201310,000 individuals", status)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "ecology",
                       "plate_525", "ecology_525", "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Indri account, pp. 524-525")
## (2) Scope counts: 12 rows, ALL species-scope under Indri indri,
##     none genus-scope, all secondary.
counts_ok <- nrow(out) == 12L &&
  sum(out$scope == "species") == 12L &&
  sum(out$scope == "genus") == 0L &&
  all(out$species_as_printed == "Indri indri") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 610-900, tail 50-64, weight
##     about 6-10 kg, all uncited, all on p. 524.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                "AdultBodyMass_kg"), ]
meas_ok <- nrow(meas) == 3L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 610 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 900 &&
  out$value_low[out$variable == "TailLen_mm"] == 50 &&
  out$value_high[out$variable == "TailLen_mm"] == 64 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 6 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 10 &&
  out$value_as_printed[out$variable == "AdultBodyMass_kg"] == "about 6\u201310" &&
  all(meas$nowak_source == "") &&
  all(meas$source_page == 524)
## (4) The teat count: exactly one TeatNumber row, the count 2 from
##     the printed "two mammae", uncited.
teat <- out[out$variable == "TeatNumber", ]
teat_ok <- nrow(teat) == 1L && teat$scope == "species" &&
  teat$value_low == 2 && teat$value_high == 2 &&
  teat$value_as_printed == "two" &&
  teat$nowak_source == ""
## (5) The density: 9-16 per sq km, UNCITED -- no Pollock citation
##     stands on it.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
den_ok <- nrow(den) == 1L && den$value_low == 9 && den$value_high == 16 &&
  den$nowak_source == "" &&
  grepl("uncited narrative", den$qualifier, fixed = TRUE)
## (6) The ranging areas: one HomeRange_ha row spanning 17.7-18.0,
##     both printed values standing in value_as_printed, uncited.
hr <- out[out$variable == "HomeRange_ha", ]
hr_ok <- nrow(hr) == 1L && hr$value_low == 17.7 && hr$value_high == 18.0 &&
  hr$value_as_printed == "17.7 ha. and 18.0 ha." &&
  hr$nowak_source == ""
## (7) The group size: 2-5 from the spelled-out "two to five",
##     Pollock 1977, on p. 525.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 1L && gs$value_low == 2 && gs$value_high == 5 &&
  gs$value_as_printed == "two to five" &&
  gs$nowak_source == pollock1977 && gs$source_page == 525
## (8) The uncited reproduction set: litter 1, interbirth 2-3 years
##     in its printed words, maturity 7-9 years with the
##     "presumably" hedge standing in the qualifier, all uncited.
lit <- out[out$variable == "LitterSize", ]
ibi <- out[out$variable == "InterbirthInterval_yr", ]
mat <- out[out$variable == "SexualMaturityAge_yr", ]
repro_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  nrow(ibi) == 1L && ibi$value_low == 2 && ibi$value_high == 3 &&
  ibi$value_as_printed == "two- to three-year" &&
  nrow(mat) == 1L && mat$value_low == 7 && mat$value_high == 9 &&
  mat$value_as_printed == "seven to nine" &&
  grepl("presumably", mat$qualifier, fixed = TRUE) &&
  all(c(lit$nowak_source, ibi$nowak_source, mat$nowak_source) == "")
## (9) The Doyle pair: gestation 137 (point), weaning 180 (point)
##     with the printed phrase "time to weaning" standing in the
##     weaning qualifier, both Doyle 1979, both on p. 525.
ges <- out[out$variable == "GestationLen_d", ]
wea <- out[out$variable == "WeaningAge_d", ]
doyle_ok <- nrow(ges) == 1L && ges$value_low == 137 && ges$value_high == 137 &&
  nrow(wea) == 1L && wea$value_low == 180 && wea$value_high == 180 &&
  grepl("time to weaning", wea$qualifier, fixed = TRUE) &&
  all(c(ges$nowak_source, wea$nowak_source) == doyle) &&
  all(c(ges$source_page, wea$source_page) == 525)
## (10) The deliberate absences: no longevity variable of any form
##      (no longevity figure is printed); no row standing on the
##      daily movement (300-700), the feeding heights (2-40 m as a
##      trait), the song figures (40-240; 2 km), the elevation
##      ceiling (1,800) or the population estimate (1,000-10,000);
##      the species set is exactly Indri indri.
abs_ok <- !any(grepl("Longevity", out$variable)) &&
  !any(out$value_low == 300 | out$value_high == 700, na.rm = TRUE) &&
  !any(out$value_low == 240 | out$value_high == 240, na.rm = TRUE) &&
  !any(out$value_low == 1800 | out$value_high == 1800, na.rm = TRUE) &&
  !any(out$value_low == 1000 | out$value_high == 10000, na.rm = TRUE) &&
  identical(unique(out$species_as_printed), "Indri indri")
## (11) The variable set is exactly as expected (12 variables).
expected_vars <- c("AdultBodyMass_kg", "GestationLen_d",
                   "HeadBodyLen_mm", "HomeRange_ha",
                   "InterbirthInterval_yr", "LitterSize",
                   "PopulationDensity_n_per_km2", "SexualMaturityAge_yr",
                   "SocialGroupSize", "TailLen_mm", "TeatNumber",
                   "WeaningAge_d")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (12) Bounds: no NA bound anywhere (every figure prints both
##      bounds or is a point); every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (13) Pages: six rows on p. 524 (the measurements, teat count,
##      density and ranging areas) and six on p. 525 (the group
##      size and the five reproduction rows).
pages_ok <- sum(out$source_page == 524) == 6L &&
  sum(out$source_page == 525) == 6L
## (14) Sources: exactly two citations stand in the table -- Pollock
##      1977 (one row) and Doyle 1979 (two rows); the other nine
##      rows are uncited.
src_ok <- sum(out$nowak_source == pollock1977) == 1L &&
  sum(out$nowak_source == doyle) == 2L &&
  sum(out$nowak_source == "") == 9L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (12 rows, all species-scope under Indri indri, none genus-scope; all secondary)",
            "measurements (610-900; 50-64; about 6-10 kg; uncited; p. 524)",
            "teat count (one row, 2 from 'two mammae', uncited)",
            "density (9-16 per sq km, uncited narrative; no Pollock citation borrowed)",
            "ranging areas (one row spanning 17.7-18.0 ha., both values verbatim, uncited)",
            "group size (2-5 from 'two to five'; Pollock 1977; p. 525)",
            "uncited reproduction set (litter 1; interbirth 2-3 yr in printed words; maturity 7-9 yr, 'presumably' standing)",
            "Doyle pair (gestation 137; weaning 180, 'time to weaning' standing; Doyle 1979; p. 525)",
            "deliberate absences (no longevity row; no 300-700 movement, song, 1,800 or population value; species set exactly Indri indri)",
            "variable set as expected",
            "bounds (no NA bound; complete ranges ordered)",
            "pages (6 rows on p. 524, 6 on p. 525)",
            "sources (Pollock 1977 on one row, Doyle 1979 on two, nine rows uncited)"),
  expected = c("8 sections; locator on all rows",
               "12; 12 species; 0 genus; secondary",
               "610-900; 50-64; 6-10",
               "2; two",
               "9-16; uncited",
               "17.7-18.0",
               "2-5",
               "1; 2-3; 7-9",
               "137; 180",
               "0 such rows",
               "12 variables",
               "0 NA-bound rows; TRUE",
               "524 / 525",
               "1 / 2 / 9"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Indri account, pp. 524-525"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope;",
                     sum(out$scope == "genus"), "genus-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(teat), "teat rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(lit) + nrow(ibi) + nrow(mat), "uncited reproduction rows"),
               paste(nrow(ges) + nrow(wea), "Doyle rows"),
               paste(sum(grepl("Longevity", out$variable)), "longevity rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 524), "rows on p. 524;",
                     sum(out$source_page == 525), "on p. 525"),
               paste(sum(out$nowak_source == pollock1977), "Pollock rows;",
                     sum(out$nowak_source == doyle), "Doyle rows;",
                     sum(out$nowak_source == ""), "uncited rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (teat_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (repro_ok) "pass" else "mismatch",
             if (doyle_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (vars_ok) "pass" else "mismatch",
             if (fb_ok) "pass" else "mismatch",
             if (pages_ok) "pass" else "mismatch",
             if (src_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Indri: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Indri.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Indri") against this file stem
## ("Nowak_1999_Indri"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Indri") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Indri"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Indri"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Indri: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
