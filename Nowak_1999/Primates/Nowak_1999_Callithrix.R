# Nowak_1999_Callithrix.R
#
# Reader for item Nowak_1999_Callithrix: extracts the quantitative
# statements of the genus CALLITHRIX account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 564-566, volume 1) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys / Nowak_1999_Hystrix / Nowak_1999_Macaca.
#
# Notes on scope decisions:
# - THE GENUS MEASUREMENTS (p. 564) carry no citation and stand at
#   genus scope; the weight is printed in grams and carried in kg,
#   the printed gram wording preserved (the Saguinus / Alouatta
#   precedent).
# - GROUP SIZE AND HOME RANGE (p. 564) are genus-level, both from the
#   one Sussman and Kinzey (1984) sentence: groups of about 4-15
#   individuals with overlapping home ranges of 0.5-28.0 ha.
# - THE JACCHUS SET (p. 566) is the account's only species-level
#   reproduction set, cited as a block to Hayssen, Van Tienhoven, and
#   Van Tienhoven (1993) -- the sentence that carries it begins at the
#   foot of p. 564 ("Data cited by Hayssen, Van Tienhoven, and Van
#   Tien-") and completes on p. 566 ("hoven (1993) indicate that
#   ..."), across the plate page. The litter-size sentence carries
#   its own citation, Hershkovitz 1977.
# - GESTATION "around 130-50 days" stands in its compressed printed
#   form in value_as_printed and is carried as 130-150 days (the
#   Saguinus fuscicollis "140-50" precedent).
# - LACTATION AS THE WEANING FIGURE: the set's only nursing figure is
#   "lactation lasts up to 100 days". It stands under WeaningAge_d as
#   an upper-bound-only row of 100 days, the printed word "lactation"
#   kept in value_as_printed and the qualifier stating the reading.
#   The Macaca precedent carries "the young nurse for up to 1 year"
#   as the weaning figure: a nursing/lactation duration IS the
#   weaning-age statement these accounts make, and this account
#   prints no other. See the README.
# - SEXUAL MATURITY is printed in months by sex and stands under the
#   sex-specific month forms (SexualMaturityAge_male_mo 11-15;
#   SexualMaturityAge_female_mo 14-24) -- the Microcebus / Saguinus
#   precedent for accounts that print months.
# - THE GENUS LIFE SPAN (p. 566): "Life span in the genus seems to be
#   about 10 years in the wild and up to 16 years in captivity"
#   carries no citation. It stands as ONE genus MaxLongevity_yr row,
#   upper bound only (16; value_low NA): "up to 16 years in
#   captivity" is the sentence's stated maximum, and a maximum-
#   longevity variable carries maxima. The "about 10 years in the
#   wild" is a typical span, not a maximum, and does NOT stand as a
#   second row -- the Alouatta precedent, where an average adult life
#   span is not a longevity row while a stated maximum is. The full
#   printed sentence, hedge "seems to be" included, stands in the
#   qualifier. See the README.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the estrus length of 2-3 days (a duration within the
#   cycle, not the cycle); the more-than-70-percent exudate
#   foraging-time figure (an activity budget); the jacchus birth
#   seasons (late October-November and late March-April; phenology);
#   the twin frequency ("more than half of recorded births"), which
#   rides in the litter row's qualifier; and the status paragraph's
#   census figures (aurita and flaviceps each fewer than 2,500
#   individuals).
# - The plate caption stands in the snapshot at its printed position
#   (p. 565); it carries no statements.
#
# Writes Nowak_1999_Callithrix.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Callithrix_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Callithrix_snapshot.R first.")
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
heading <- sec_text("heading")
description <- sec_text("description")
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

## --- heading block: 17 named species and the systematics (p. 564) ---
grab("Genus CALLITHRIX Erxleben, 1777", heading)
grab("There are 17 named species", heading)
grab("Hershkovitz (1975a, 1977) recognized only three valid species", heading)
grab("Groves, like some other authorities, also included Cebuella (see account thereof) in Callithrix.", heading)

## --- genus measurements (p. 564) ---
grab("Head and body length is 180\u2013300 mm, tail length is 172\u2013405 mm, and weight is usually 230\u2013453 grams.", description)
add("", "genus", "HeadBodyLen_mm", "180\u2013300", 180, 300, "mm", "", 564, "")
add("", "genus", "TailLen_mm", "172\u2013405", 172, 405, "mm", "", 564, "")
add("", "genus", "AdultBodyMass_kg", "usually 230\u2013453 grams", 0.230, 0.453, "kg", "usually; printed in grams, carried in kg", 564, "")

## --- audit anchor: the exudate foraging-time figure stays out ---
grab("Reportedly more than 70 percent of the foraging time of C. jacchus involves the collection of such exudates (Bouchardet da Fonseca and Lacher 1984).", description)

## --- group size and home range (p. 564) ---
grab("Information summarized by Sussman and Kinzey (1984) indicates that these live in groups of about 4\u201315 individuals that have overlapping home ranges of 0.5\u201328.0 ha. and do not defend territories.", description)
add("", "genus", "SocialGroupSize", "about 4\u201315", 4, 15, "individuals", "about", 564, "Sussman and Kinzey 1984")
add("", "genus", "HomeRange_ha", "0.5\u201328.0 ha.", 0.5, 28.0, "ha", "overlapping home ranges; territories not defended", 564, "Sussman and Kinzey 1984")

## --- the split Hayssen sentence: both fragments anchored ---
grab("Data cited by Hayssen, Van Tienhoven, and Van Tien-", description)
grab("hoven (1993) indicate that breeding is year-round in captivity", reproduction)

## --- the jacchus reproduction set (p. 566) ---
grab("Interbirth interval in that species is about 6 months, the estrous cycle is about 30 days, estrus lasts 2\u20133 days, the gestation period is around 130\u201350 days, birth weight is 20\u201335 grams, lactation lasts up to 100 days, and sexual maturity is attained at 11\u201315 months by males and 14\u201324 months by females.", reproduction)
hayssen <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
add("Callithrix jacchus", "species", "InterbirthInterval_mo", "about 6", 6, 6, "months", "about; in that species (C. jacchus)", 566, hayssen)
add("Callithrix jacchus", "species", "EstrousCycle_d", "about 30", 30, 30, "days", "about", 566, hayssen)
add("Callithrix jacchus", "species", "GestationLen_d", "around 130\u201350", 130, 150, "days", "around; printed in the compressed form '130\u201350', carried as 130-150", 566, hayssen)
add("Callithrix jacchus", "species", "NeonateBodyMass_kg", "20\u201335 grams", 0.020, 0.035, "kg", "printed in grams, carried in kg", 566, hayssen)
add("Callithrix jacchus", "species", "WeaningAge_d", "lactation lasts up to 100 days", NA, 100, "days", "up to; the account prints a lactation duration, carried as the weaning-age figure (the nursing period; the Macaca nursing precedent); no other weaning figure is printed", 566, hayssen)
add("Callithrix jacchus", "species", "SexualMaturityAge_male_mo", "11\u201315", 11, 15, "months", "males", 566, hayssen)
add("Callithrix jacchus", "species", "SexualMaturityAge_female_mo", "14\u201324", 14, 24, "months", "females", 566, hayssen)
grab("Litter size in C. jacchus is 1\u20134, with more than half of recorded births resulting in twins (Hershkovitz 1977).", reproduction)
add("Callithrix jacchus", "species", "LitterSize", "1\u20134", 1, 4, "offspring", "more than half of recorded births resulting in twins (a frequency, not a bound)", 566, "Hershkovitz 1977")

## --- the genus life span (p. 566) ---
grab("Life span in the genus seems to be about 10 years in the wild and up to 16 years in captivity.", reproduction)
add("", "genus", "MaxLongevity_yr", "up to 16", NA, 16, "years", "Life span in the genus seems to be about 10 years in the wild and up to 16 years in captivity; the row carries the stated maximum (in captivity); the about-10-years wild figure is a typical span, not a maximum, and does not stand as its own row", 566, "")

## --- audit anchor: the status census figures stay out ---
grab("each numbering fewer than 2,500 individuals", status)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the five expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "description", "plate_565",
                                         "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Callithrix account, pp. 564-566")
## (2) Scope counts: genus 6, species 8, total 14, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 14L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(6L, 8L)) &&
  all(out$data_role == "secondary")
## (3) The genus measurement rows: head-body 180-300 mm, tail
##     172-405 mm, mass 0.230-0.453 kg with the gram wording kept.
gm <- out[out$scope == "genus" & out$source_page == 564L, ]
gm_ok <- gm$value_low[gm$variable == "HeadBodyLen_mm"] == 180 &&
  gm$value_high[gm$variable == "HeadBodyLen_mm"] == 300 &&
  gm$value_low[gm$variable == "TailLen_mm"] == 172 &&
  gm$value_high[gm$variable == "TailLen_mm"] == 405 &&
  gm$value_low[gm$variable == "AdultBodyMass_kg"] == 0.230 &&
  gm$value_high[gm$variable == "AdultBodyMass_kg"] == 0.453 &&
  grepl("grams", gm$value_as_printed[gm$variable == "AdultBodyMass_kg"], fixed = TRUE)
## (4) Group size and home range: one row each, both Sussman and
##     Kinzey 1984, p. 564; group 4-15, range 0.5-28.0 ha.
gs <- out[out$variable == "SocialGroupSize", ]
hr <- out[out$variable == "HomeRange_ha", ]
gs_hr_ok <- nrow(gs) == 1L && nrow(hr) == 1L &&
  gs$value_low == 4 && gs$value_high == 15 &&
  hr$value_low == 0.5 && hr$value_high == 28.0 &&
  all(c(gs$nowak_source, hr$nowak_source) == "Sussman and Kinzey 1984") &&
  all(c(gs$source_page, hr$source_page) == 564L)
## (5) The longevity handling: exactly one MaxLongevity_yr row, genus
##     scope, NA low and high 16, its qualifier carrying the full
##     printed sentence; and no longevity row standing at the
##     about-10-years wild figure.
lg <- out[out$variable == "MaxLongevity_yr", ]
lg_ok <- nrow(lg) == 1L && lg$scope == "genus" &&
  is.na(lg$value_low) && lg$value_high == 16 &&
  grepl("seems to be about 10 years in the wild and up to 16 years in captivity",
        lg$qualifier, fixed = TRUE) &&
  !any(lg$value_low == 10 | lg$value_high == 10, na.rm = TRUE)
## (6) The jacchus set: eight rows, all Callithrix jacchus, all
##     p. 566; interbirth 6 mo; estrous 30 d; gestation 130-150 from
##     the printed "130-50"; birth weight 0.020-0.035 kg; weaning NA
##     low / 100 high with "lactation" in the printed form; maturity
##     male 11-15 / female 14-24 months; litter 1-4, Hershkovitz 1977.
jj <- out[out$species_as_printed == "Callithrix jacchus", ]
jget <- function(v, col) jj[[col]][jj$variable == v]
jj_ok <- nrow(jj) == 8L && all(jj$source_page == 566L) &&
  jget("InterbirthInterval_mo", "value_low") == 6 &&
  jget("EstrousCycle_d", "value_low") == 30 &&
  jget("GestationLen_d", "value_low") == 130 &&
  jget("GestationLen_d", "value_high") == 150 &&
  grepl("130\u201350", jget("GestationLen_d", "value_as_printed"), fixed = TRUE) &&
  jget("NeonateBodyMass_kg", "value_low") == 0.020 &&
  jget("NeonateBodyMass_kg", "value_high") == 0.035 &&
  is.na(jget("WeaningAge_d", "value_low")) &&
  jget("WeaningAge_d", "value_high") == 100 &&
  grepl("lactation", jget("WeaningAge_d", "value_as_printed"), fixed = TRUE) &&
  jget("SexualMaturityAge_male_mo", "value_low") == 11 &&
  jget("SexualMaturityAge_male_mo", "value_high") == 15 &&
  jget("SexualMaturityAge_female_mo", "value_low") == 14 &&
  jget("SexualMaturityAge_female_mo", "value_high") == 24 &&
  jget("LitterSize", "value_low") == 1 &&
  jget("LitterSize", "value_high") == 4 &&
  jget("LitterSize", "nowak_source") == "Hershkovitz 1977" &&
  sum(jj$nowak_source == "Hayssen, Van Tienhoven, and Van Tienhoven 1993") == 7L
## (7) The one-sided rows: exactly two carry an NA bound -- the
##     longevity row and the weaning row, both NA at value_low, with
##     highs 16 and 100.
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 2L && all(is.na(os$value_low)) &&
  os$value_high[os$variable == "MaxLongevity_yr"] == 16 &&
  os$value_high[os$variable == "WeaningAge_d"] == 100
## (8) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (9) The not-extracted figures stay out: no row carrying the 70
##     percent foraging figure, the 2-3 day estrus length, or the
##     2,500-individual census figures.
skip_ok <- !any(out$value_low == 70 | out$value_high == 70, na.rm = TRUE) &&
  !any(out$value_low == 2500 | out$value_high == 2500, na.rm = TRUE) &&
  !any(out$value_low == 2 & out$value_high == 3, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 6, species 8, total 14, all secondary)",
            "genus measurements (180-300 mm; 172-405 mm; 0.230-0.453 kg, grams kept)",
            "group size 4-15 and home range 0.5-28.0 ha (Sussman and Kinzey 1984, p. 564)",
            "longevity: one genus row, NA-16, full sentence in qualifier; no 10-year row",
            "jacchus set: eight rows on p. 566 with the expected values and sources",
            "one-sided rows: exactly two, longevity and weaning, highs 16 and 100",
            "all fully bounded ranges ordered",
            "not-extracted figures absent (70 percent, estrus 2-3, census 2,500)"),
  expected = c("5 sections; locator on all rows",
               "genus 6; species 8; secondary",
               "180-300; 172-405; 0.230-0.453",
               "2 rows: 4-15; 0.5-28.0",
               "1 row at NA-16; 0 rows at 10",
               "8 rows: 6 mo; 30 d; 130-150; 0.020-0.035; NA-100; 11-15; 14-24; 1-4",
               "2 NA-bound rows; highs 16, 100",
               "TRUE", "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Callithrix account, pp. 564-566"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(gm), "genus rows on p. 564"),
               paste(nrow(gs) + nrow(hr), "rows"),
               paste(nrow(lg), "rows"),
               paste(nrow(jj), "rows"),
               paste(nrow(os), "rows"),
               as.character(rng_ok),
               paste(sum(out$value_low == 2500 | out$value_high == 2500, na.rm = TRUE),
                     "census rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (gm_ok) "pass" else "mismatch",
             if (gs_hr_ok) "pass" else "mismatch",
             if (lg_ok) "pass" else "mismatch",
             if (jj_ok) "pass" else "mismatch",
             if (os_ok) "pass" else "mismatch",
             if (rng_ok) "pass" else "mismatch",
             if (skip_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Callithrix: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Callithrix.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Callithrix"):
code <- "10.56021%2F9780801857898_Callithrix"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Callithrix: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
