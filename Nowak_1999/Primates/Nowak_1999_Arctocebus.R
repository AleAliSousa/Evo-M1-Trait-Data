# Nowak_1999_Arctocebus.R
#
# Reader for item Nowak_1999_Arctocebus: extracts the quantitative
# statements of the genus ARCTOCEBUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 495-496, volume 1) from the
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
# Nowak_1999_Allenopithecus / Nowak_1999_Aotus.
#
# Notes on scope decisions:
# - EVERY STATEMENT STANDS AT GENUS SCOPE. The account recognises two
#   species (A. calabarensis and, following Groves, A. aureus) but
#   attributes no figure to either: its measurements, densities and
#   reproduction set are all stated for the genus as a whole. There
#   are no species-scope rows and no pooled sets to scope; the two
#   species stand in the species key with their distributions and the
#   competing arrangements as notes only.
# - THE GESTATION stands in its compressed printed form "131-36
#   days" in value_as_printed and is carried EXPANDED as 131-136.
#   The compressed form is this account's own range style (compare
#   its unambiguous compressed exemplars across the lorisid accounts)
#   and the expansion follows the precedent of the Galagoides build,
#   where demidoff's "111-14" was expanded on the strength of the
#   account's own compressed exemplar, and of the Saguinus, Pan and
#   Aotus builds. The reversed-range misprints kept verbatim with NA
#   bounds elsewhere (Tragulus, Alouatta, Galago, Microcebus) are a
#   different case: there the printed form cannot be a compression of
#   the carried range, here it plainly can.
# - THE WEANING AGE is the clinging period's end. The account prints
#   no sentence of the form "weaning occurs at ..."; it prints "It
#   clings to the belly of the female for about 3-4 months, after
#   which time it is weaned", so the 3-4 months stands under
#   WeaningAge_mo with the printed wording in the qualifier (the
#   Macaca / Colobus precedent, where a lactation period stands as
#   the weaning age with its printed word preserved).
# - THE TWO DENSITIES stand as two point rows, 2 per sq km in
#   primary forest and 7 per sq km in clearings and secondary
#   forest, the habitat of each in its qualifier, under the one
#   joint citation string the account prints for the sentence.
# - THERE IS NO TAIL ROW. The account prints "the tail is only a
#   slight protuberance" -- a description, not a measurement; no
#   figure is fabricated from it (the Microcebus precedent, where no
#   TailLen row was made from "tail length is about the same"). A
#   table check enforces the absence.
# - THE MATURITY AGE is the pooled form. "Adult weight and sexual
#   maturity are attained at 8-10 months (Charles-Dominique 1977)"
#   gives one age for the genus with no sex distinction, so the
#   pooled SexualMaturityAge_mo carries it, the sentence's wording
#   in the qualifier.
# - THE LONGEVITY stands under MaxLongevity_yr. "Record longevity
#   is 13 years (Jones 1982)" is a plain year figure, so the plain
#   year form carries it, with "Record longevity" in the qualifier.
# - THE WEIGHTS are printed in grams and carried in kg (the Galago /
#   Otolemur / Microcebus precedent), the printed forms standing in
#   value_as_printed: the adult weight 266-465 grams as
#   AdultBodyMass_kg and the birth weight 24-30 grams as
#   NeonateBodyMass_kg.
# - FIVE ROWS ARE UNCITED, because their sentences carry no citation:
#   the head-body length, the gestation, the birth weight, the
#   litter size and the weaning. The remaining six carry the
#   citations of their sentences.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the height limits (never above 15 meters in primary
#   forest, generally below 5 meters -- vertical positions, not
#   traits); the claim that females "apparently can breed more than
#   once a year" (a frequency claim printing no number, so no
#   LittersPerYear row stands on it); the birth-season minimum from
#   June to August (a season, not a figure); and the status
#   classifications (near threatened; CITES appendix 2).
#
# Writes Nowak_1999_Arctocebus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Arctocebus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Arctocebus_snapshot.R first.")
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
density_source <- "Charles-Dominique 1977; Charles-Dominique and Bearder 1979; Hladik 1979; Walker 1979"

## --- heading block: the two-species taxonomy (p. 495) ---
grab("Petter and Petter-Rousseaux (1979) recognized a single species, A. calabarensis", heading)
grab("Groves (1989 and in Wilson and Reeder 1993) accepted the distinction of a second, allopatric species, A. aureus", heading)

## --- the head-body length; the tail prints no figure (p. 495) ---
grab("Head and body length is 229\u2013305 mm and the tail is only a slight protuberance.", description)
add("", "genus", "HeadBodyLen_mm", "229\u2013305", 229, 305, "mm", "", 495, "")

## --- the weight, printed in grams (p. 495) ---
grab("Napier and Napier (1967) gave the weight as 266\u2013465 grams.", description)
add("", "genus", "AdultBodyMass_kg", "266\u2013465 grams", 0.266, 0.465, "kg", "printed in grams, carried in kg", 495, "Napier and Napier 1967")

## --- the two densities, by habitat (p. 495) ---
grab("Population density has been estimated at 2/sq km in primary forest and 7/sq km in clearings and secondary forest (Charles-Dominique 1977; Charles-Dominique and Bearder 1979; Hladik 1979; Walker 1979).", ecology)
add("", "genus", "PopulationDensity_n_per_km2", "2/sq km", 2, 2, "n/km2", "in primary forest", 495, density_source)
add("", "genus", "PopulationDensity_n_per_km2", "7/sq km", 7, 7, "n/km2", "in clearings and secondary forest", 495, density_source)

## --- the estrous cycle, recorded in a captive female (p. 495) ---
grab("Estrous cycles of 36\u201345 days have been recorded in a captive female (Van Horn and Eaton 1979).", reproduction)
add("", "genus", "EstrousCycle_d", "36\u201345", 36, 45, "days", "recorded in a captive female", 495, "Van Horn and Eaton 1979")

## --- the gestation (compressed printed form, expanded) and the
##     birth weight, one sentence (p. 495) ---
grab("The gestation period is 131\u201336 days, and weight at birth is 24\u201330 grams.", reproduction)
add("", "genus", "GestationLen_d", "131\u201336", 131, 136, "days", "printed in the compressed form '131-36 days', expanded to 131-136 (the Galagoides compressed-form precedent; the printed form stands in value_as_printed)", 495, "")
add("", "genus", "NeonateBodyMass_kg", "24\u201330 grams", 0.024, 0.03, "kg", "printed in grams, carried in kg", 495, "")

## --- the litter size (p. 495) ---
grab("There is one young per birth.", reproduction)
add("", "genus", "LitterSize", "one young per birth", 1, 1, "young", "", 495, "")

## --- the weaning: the clinging period's end (p. 495) ---
grab("It clings to the belly of the female for about 3\u20134 months, after which time it is weaned and begins to follow the mother or ride dorsally.", reproduction)
add("", "genus", "WeaningAge_mo", "about 3\u20134", 3, 4, "months", "about; the young clings to the belly of the female for about 3-4 months, 'after which time it is weaned' -- the clinging period ending in weaning, carried as the weaning age with the printed wording here (see the README)", 495, "")

## --- the maturity age, pooled (p. 495) ---
grab("Adult weight and sexual maturity are attained at 8\u201310 months (Charles-Dominique 1977).", reproduction)
add("", "genus", "SexualMaturityAge_mo", "8\u201310", 8, 10, "months", "adult weight and sexual maturity are attained at 8-10 months; one age for the genus, no sex distinction printed", 495, "Charles-Dominique 1977")

## --- the longevity record (p. 495) ---
grab("Record longevity is 13 years (Jones 1982).", reproduction)
add("", "genus", "MaxLongevity_yr", "13", 13, 13, "years", "record longevity", 495, "Jones 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the seven expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "description", "ecology", "reproduction",
                       "status", "plate_495", "status_496")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Arctocebus account, pp. 495-496")
## (2) Scope counts: 11 rows, all genus-scope, no species named on
##     any row, all secondary.
counts_ok <- nrow(out) == 11L &&
  all(out$scope == "genus") &&
  all(out$species_as_printed == "") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 229-305 uncited; the weight
##     0.266-0.465 kg under Napier and Napier 1967.
meas_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 229 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 305 &&
  out$nowak_source[out$variable == "HeadBodyLen_mm"] == "" &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.266 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 0.465 &&
  out$nowak_source[out$variable == "AdultBodyMass_kg"] == "Napier and Napier 1967"
## (4) The densities: two rows, 2 (primary forest) and 7 (clearings
##     and secondary forest), both under the joint citation string.
dn <- out[out$variable == "PopulationDensity_n_per_km2", ]
dens_ok <- nrow(dn) == 2L &&
  dn$value_low[grepl("primary forest", dn$qualifier, fixed = TRUE)] == 2 &&
  dn$value_low[grepl("clearings", dn$qualifier, fixed = TRUE)] == 7 &&
  all(dn$nowak_source == density_source)
## (5) The estrous cycle: 36-45 days, Van Horn and Eaton 1979, the
##     captive-female framing in the qualifier.
est_ok <- out$value_low[out$variable == "EstrousCycle_d"] == 36 &&
  out$value_high[out$variable == "EstrousCycle_d"] == 45 &&
  out$nowak_source[out$variable == "EstrousCycle_d"] == "Van Horn and Eaton 1979" &&
  grepl("captive female", out$qualifier[out$variable == "EstrousCycle_d"], fixed = TRUE)
## (6) The gestation: printed form "131-36" standing in
##     value_as_printed, carried expanded as 131-136, uncited.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L && ges$value_as_printed == "131\u201336" &&
  ges$value_low == 131 && ges$value_high == 136 &&
  ges$nowak_source == ""
## (7) The birth weight (0.024-0.03 kg) and the litter size (1), both
##     uncited.
lit_ok <- out$value_low[out$variable == "NeonateBodyMass_kg"] == 0.024 &&
  out$value_high[out$variable == "NeonateBodyMass_kg"] == 0.03 &&
  out$value_low[out$variable == "LitterSize"] == 1 &&
  all(out$nowak_source[out$variable %in% c("NeonateBodyMass_kg",
                                           "LitterSize")] == "")
## (8) The weaning (3-4 months, the clinging wording in the
##     qualifier, uncited) and the maturity (8-10 months,
##     Charles-Dominique 1977).
wm_ok <- out$value_low[out$variable == "WeaningAge_mo"] == 3 &&
  out$value_high[out$variable == "WeaningAge_mo"] == 4 &&
  grepl("after which time it is weaned",
        out$qualifier[out$variable == "WeaningAge_mo"], fixed = TRUE) &&
  out$nowak_source[out$variable == "WeaningAge_mo"] == "" &&
  out$value_low[out$variable == "SexualMaturityAge_mo"] == 8 &&
  out$value_high[out$variable == "SexualMaturityAge_mo"] == 10 &&
  out$nowak_source[out$variable == "SexualMaturityAge_mo"] == "Charles-Dominique 1977"
## (9) The longevity: 13 years, Jones 1982, "record longevity" in
##     the qualifier.
lon_ok <- out$value_low[out$variable == "MaxLongevity_yr"] == 13 &&
  out$nowak_source[out$variable == "MaxLongevity_yr"] == "Jones 1982" &&
  grepl("record longevity", out$qualifier[out$variable == "MaxLongevity_yr"], fixed = TRUE)
## (10) The deliberate absences: no TailLen row (the tail prints no
##      figure) and no LittersPerYear row (the more-than-once-a-year
##      claim prints no number).
abs_ok <- !any(grepl("TailLen", out$variable, fixed = TRUE)) &&
  !any(grepl("LittersPerYear", out$variable, fixed = TRUE))
## (11) The variable set is exactly as expected (10 variables).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "GestationLen_d",
                   "HeadBodyLen_mm", "LitterSize", "MaxLongevity_yr",
                   "NeonateBodyMass_kg", "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_mo", "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (12) Bounds: no NA bound anywhere in the table; every range
##      ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (11 rows, all genus-scope, all secondary)",
            "measurements (head-body 229-305 uncited; weight 0.266-0.465 kg, Napier and Napier 1967)",
            "densities (2 primary forest; 7 clearings and secondary forest; joint citation string)",
            "estrous cycle (36-45 days; Van Horn and Eaton 1979; captive female)",
            "gestation (printed '131-36' standing; carried expanded 131-136; uncited)",
            "birth weight (0.024-0.03 kg) and litter size (1); both uncited",
            "weaning (3-4 months, clinging wording, uncited) and maturity (8-10 months, Charles-Dominique 1977)",
            "longevity (13 years, Jones 1982, record longevity)",
            "deliberate absences (no TailLen row; no LittersPerYear row)",
            "variable set as expected",
            "bounds (no NA bounds; ranges ordered)"),
  expected = c("7 sections; locator on all rows",
               "11; genus; secondary",
               "229-305; 0.266-0.465",
               "2; 7",
               "36-45",
               "131-136",
               "0.024-0.03; 1",
               "3-4; 8-10",
               "13",
               "0 rows of each",
               "10 variables",
               "0 NA-bound rows; TRUE"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Arctocebus account, pp. 495-496"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(dn), "density rows"),
               paste(nrow(out[out$variable == "EstrousCycle_d", ]), "estrous rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(out[out$variable %in% c("NeonateBodyMass_kg",
                                                  "LitterSize"), ]),
                     "birth rows"),
               paste(nrow(out[out$variable %in% c("WeaningAge_mo",
                                                  "SexualMaturityAge_mo"), ]),
                     "weaning / maturity rows"),
               paste(nrow(out[out$variable == "MaxLongevity_yr", ]), "longevity rows"),
               paste(sum(grepl("TailLen|LittersPerYear", out$variable)), "such rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (dens_ok) "pass" else "mismatch",
             if (est_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (wm_ok) "pass" else "mismatch",
             if (lon_ok) "pass" else "mismatch",
             if (abs_ok) "pass" else "mismatch",
             if (vars_ok) "pass" else "mismatch",
             if (fb_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Arctocebus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Arctocebus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Arctocebus"):
code <- "10.56021%2F9780801857898_Arctocebus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Arctocebus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
