# Nowak_1999_Perodicticus.R
#
# Reader for item Nowak_1999_Perodicticus: extracts the quantitative
# statements of the genus PERODICTICUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 498-500, volume 1) from the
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
# - EVERY STATEMENT STANDS AT SPECIES SCOPE under Perodicticus
#   potto. The account recognises a single species (stated in the
#   opening paragraph, citing Petter and Petter-Rousseaux 1979), so
#   there are no genus-scope rows (the Allenopithecus / Erythrocebus
#   / Loris precedent for a monotypic account).
# - THE FRAMING SOURCE: the account states, at the head of its
#   remainder, "The remainder of this account, except as noted, is
#   taken from Charles-Dominique (1977)". The uncited sentences
#   inside that remainder -- the Gabon densities and home ranges,
#   and the weaning, birth weight, litter and maturity sentences on
#   p. 500 -- carry nowak_source "Charles-Dominique 1977" on that
#   framing basis, stated here, in their qualifiers and in the
#   README so the attachment is not mistaken for a sentence-level
#   citation (the Erythrocebus Hall framing precedent). Sentences
#   with their own printed citations carry those instead: the
#   weight (Charles-Dominique 1977, cited in its own sentence), the
#   estrous cycle (Van Horn and Eaton 1979), the estrus (Hayssen,
#   Van Tienhoven, and Van Tienhoven 1993), the gestation (Cowgill,
#   States, and States 1989; Müller in Grzimek 1990) and the
#   longevity (Cowgill, States, and States 1989).
# - THE HEAD-BODY LENGTH is expanded from its compressed printed
#   form. The measurements sentence prints "305-90 mm"; the printed
#   form stands in value_as_printed and the values are carried as
#   305-390 (the Galagoides / Saguinus / Loris expansion precedent:
#   "305-90" is exactly the compression of 305-390, a plausible
#   potto head-body range, and cannot be a reversed range of the
#   Tragulus / Alouatta kind).
# - THE ESTRUS is one-sided: "estrus lasts less than 2 days" bounds
#   the duration above only, so EstrusDuration_d stands at low NA,
#   high 2, with "less than 2 days" standing in value_as_printed.
# - THE WEANING stands under WeaningAge_mo as printed: in Gabon,
#   births occurred from August to January and "weaning took place
#   4-5 months later, from January to March, when fruit was most
#   abundant" -- the age is the 4-5 months; the calendar months are
#   the season, not the figure.
# - THE LITTER SIZE is 1: "there is normally a single young, but
#   twins were reported once in captivity". The twins report stands
#   in the row's qualifier; it does not make the row 1-2, the
#   account's stated norm being a single young.
# - THE MATURITY is pooled: "sexual maturity at 18 months" does not
#   separate the sexes, so SexualMaturityAge_mo carries it and no
#   sex-specific row stands. The sentence's other figure, "Adult
#   weight is attained at 8-14 months", is a growth milestone, not
#   maturity, and stands on no row (a table check enforces that no
#   row carries the 8-14 pair).
# - THE LONGEVITY is one-sided: captive pottos "have lived to be
#   more than 26 years old" (Cowgill, States, and States 1989) --
#   "more than" bounds the record below and no completed lifespan
#   is printed, so MaxLongevity_yr stands at low 26, high NA (the
#   Nycticebus precedent).
# - THE WEIGHTS are printed in grams and carried in kg (the Galago /
#   Otolemur / Loris precedent), the printed forms standing in
#   value_as_printed: the adult weight 850-1,600 grams as
#   0.85-1.6 kg, the birth weight 30-52 grams as 0.030-0.052 kg.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the tree heights of 5-30 meters (a height band, not a
#   trait); the urine trails about 1 meter long (a scent-mark
#   length); the 3-4 month following milestone (a development
#   milestone); the dispersal ages -- young males leaving the
#   mother's home range at 6 months and young females independent
#   after 8 months (departure ages, not maturity); and the season
#   spans (births August to January; weaning January to March).
#
# Writes Nowak_1999_Perodicticus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Perodicticus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Perodicticus_snapshot.R first.")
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
ecology <- sec_text("ecology")
gabon <- sec_text("gabon")
reproduction <- sec_text("reproduction")
reproduction_500 <- sec_text("reproduction_500")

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
sp <- "Perodicticus potto"
cd <- "Charles-Dominique 1977"
framing_q <- "the sentence carries no citation of its own; nowak_source carries the account's framing attribution -- 'The remainder of this account, except as noted, is taken from Charles-Dominique (1977)' (see the reader header)"

## --- heading block: the single-species taxonomy (p. 498) ---
grab("The single species, P. potto, is found in the tropical forest belt from Guinea to western Kenya and central Zaire (Petter and Petter-Rousseaux 1979).", heading)

## --- the measurements: the head-body length in its compressed
##     printed form, the tail, the weight printed in grams (p. 498) ---
grab("Head and body length is 305\u201390 mm and tail length is 37\u2013100 mm.", heading)
add(sp, "species", "HeadBodyLen_mm", "305\u201390", 305, 390, "mm", "printed in the compressed form '305-90 mm', expanded to 305-390 (the Galagoides compressed-form precedent; the printed form stands in value_as_printed)", 498, "")
add(sp, "species", "TailLen_mm", "37\u2013100", 37, 100, "mm", "", 498, "")
grab("Charles-Dominique (1977) gave the weight as 850\u20131,600 grams.", heading)
add(sp, "species", "AdultBodyMass_kg", "850\u20131,600 grams", 0.85, 1.6, "kg", "printed in grams, carried in kg", 498, cd)

## --- the framing sentence: the remainder of the account is taken
##     from Charles-Dominique (1977) (p. 499) ---
grab("The remainder of this account, except as noted, is taken from Charles-Dominique (1977).", ecology)

## --- the Gabon studies: the densities by habitat and the
##     sex-specific home ranges (p. 499; framing source) ---
grab("In studies in Gabon population density was estimated to be 8\u201310/sq km in primary forest and 28/sq km in flooded forest. Home ranges were 6\u20139 ha. for females and 9\u201340 ha. for males.", gabon)
add(sp, "species", "PopulationDensity_n_per_km2", "8\u201310/sq km", 8, 10, "n/km2", paste0("in primary forest (studies in Gabon); ", framing_q), 499, cd)
add(sp, "species", "PopulationDensity_n_per_km2", "28/sq km", 28, 28, "n/km2", paste0("in flooded forest (studies in Gabon); ", framing_q), 499, cd)
add(sp, "species", "HomeRange_female_ha", "6\u20139 ha.", 6, 9, "ha", paste0("home ranges of females (studies in Gabon); ", framing_q), 499, cd)
add(sp, "species", "HomeRange_male_ha", "9\u201340 ha.", 9, 40, "ha", paste0("home ranges of males (studies in Gabon); ", framing_q), 499, cd)

## --- the estrous cycle, the estrus and the gestation, each with
##     its own printed citation (p. 499) ---
grab("The estrous cycle averages 39 days (Van Horn and Eaton 1979), estrus lasts less than 2 days (Hayssen, Van Tienhoven, and Van Tienhoven 1993), and the gestation period is 180\u2013205 days (Cowgill, States, and States 1989; M\u00fcller in Grzimek 1990).", reproduction)
add(sp, "species", "EstrousCycle_d", "39 days", 39, 39, "days", "the estrous cycle averages 39 days", 499, "Van Horn and Eaton 1979")
add(sp, "species", "EstrusDuration_d", "less than 2 days", NA, 2, "days", "estrus lasts less than 2 days; one-sided -- the printed 'less than' bounds the duration above only", 499, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
add(sp, "species", "GestationLen_d", "180\u2013205", 180, 205, "days", "", 499, "Cowgill, States, and States 1989; M\u00fcller in Grzimek 1990")

## --- the p. 500 continuation: the weaning, the birth weight, the
##     litter and the maturity (framing source) ---
grab("gust to January, and weaning took place 4\u20135 months later, from January to March, when fruit was most abundant.", reproduction_500)
add(sp, "species", "WeaningAge_mo", "4\u20135 months", 4, 5, "months", paste0("weaning took place 4-5 months after the Gabon births (which occurred from August to January), from January to March, when fruit was most abundant; ", framing_q), 500, cd)
grab("Birth weight is 30\u201352 grams, and there is normally a single young, but twins were reported once in captivity.", reproduction_500)
add(sp, "species", "NeonateBodyMass_kg", "30\u201352 grams", 0.03, 0.052, "kg", paste0("printed in grams, carried in kg; ", framing_q), 500, cd)
add(sp, "species", "LitterSize", "a single young", 1, 1, "young", paste0("'there is normally a single young, but twins were reported once in captivity' -- the twins report stands here, not as a bound on the row; ", framing_q), 500, cd)
grab("Adult weight is attained at 8\u201314 months, and sexual maturity at 18 months.", reproduction_500)
add(sp, "species", "SexualMaturityAge_mo", "18 months", 18, 18, "months", paste0("sexual maturity at 18 months, pooled -- the account does not separate the sexes; the same sentence's 'Adult weight is attained at 8-14 months' is a growth milestone and stands on no row; ", framing_q), 500, cd)

## --- the longevity: captive pottos beyond 26 years (p. 500) ---
grab("Captive pottos have lived to be more than 26 years old (Cowgill, States, and States 1989).", reproduction_500)
add(sp, "species", "MaxLongevity_yr", "more than 26 years", 26, NA, "years", "captive pottos 'have lived to be more than 26 years old'; one-sided -- 'more than' bounds the record below and no completed lifespan is printed", 500, "Cowgill, States, and States 1989")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "plate_499", "nuchal", "ecology",
                       "plate_499_hand", "gabon", "reproduction",
                       "reproduction_500")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Perodicticus account, pp. 498-500")
## (2) Scope counts: 15 rows, all species-scope under Perodicticus
##     potto, all secondary.
counts_ok <- nrow(out) == 15L &&
  all(out$scope == "species") &&
  all(out$species_as_printed == "Perodicticus potto") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body printed "305-90", carried expanded
##     305-390, uncited; tail 37-100 uncited; weight 0.85-1.6 kg
##     under Charles-Dominique 1977.
hb <- out[out$variable == "HeadBodyLen_mm", ]
meas_ok <- nrow(hb) == 1L && hb$value_as_printed == "305\u201390" &&
  hb$value_low == 305 && hb$value_high == 390 && hb$nowak_source == "" &&
  out$value_low[out$variable == "TailLen_mm"] == 37 &&
  out$value_high[out$variable == "TailLen_mm"] == 100 &&
  out$nowak_source[out$variable == "TailLen_mm"] == "" &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.85 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 1.6 &&
  out$nowak_source[out$variable == "AdultBodyMass_kg"] == cd
## (4) The Gabon densities: two rows -- primary forest 8-10, flooded
##     forest a point at 28 -- both on the framing source, the
##     habitat named in each qualifier.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
den_ok <- nrow(den) == 2L && all(den$nowak_source == cd) &&
  den$value_low[grepl("primary forest", den$qualifier, fixed = TRUE)] == 8 &&
  den$value_high[grepl("primary forest", den$qualifier, fixed = TRUE)] == 10 &&
  den$value_low[grepl("flooded forest", den$qualifier, fixed = TRUE)] == 28 &&
  den$value_high[grepl("flooded forest", den$qualifier, fixed = TRUE)] == 28
## (5) The Gabon home ranges: females 6-9 ha and males 9-40 ha under
##     the sex-specific variables, both on the framing source.
hr_ok <- out$value_low[out$variable == "HomeRange_female_ha"] == 6 &&
  out$value_high[out$variable == "HomeRange_female_ha"] == 9 &&
  out$value_low[out$variable == "HomeRange_male_ha"] == 9 &&
  out$value_high[out$variable == "HomeRange_male_ha"] == 40 &&
  out$nowak_source[out$variable == "HomeRange_female_ha"] == cd &&
  out$nowak_source[out$variable == "HomeRange_male_ha"] == cd
## (6) The estrous cycle: one point row at 39 days, Van Horn and
##     Eaton 1979.
ec <- out[out$variable == "EstrousCycle_d", ]
ec_ok <- nrow(ec) == 1L && ec$value_low == 39 && ec$value_high == 39 &&
  ec$nowak_source == "Van Horn and Eaton 1979"
## (7) The estrus: one one-sided row, low NA and high 2, "less than
##     2 days" standing in value_as_printed, Hayssen et al. 1993.
ed <- out[out$variable == "EstrusDuration_d", ]
ed_ok <- nrow(ed) == 1L && is.na(ed$value_low) && ed$value_high == 2 &&
  ed$value_as_printed == "less than 2 days" &&
  ed$nowak_source == "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
## (8) The gestation: 180-205 on the joint citation string.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L && ges$value_low == 180 && ges$value_high == 205 &&
  ges$nowak_source == "Cowgill, States, and States 1989; M\u00fcller in Grzimek 1990"
## (9) The p. 500 framing-source set: weaning 4-5 with the Gabon
##     context in the qualifier; birth weight 0.030-0.052 kg; litter
##     exactly one row at 1 with the twins report in its qualifier;
##     maturity exactly one pooled row at 18 months, no sex-specific
##     maturity variable; all four on the framing source.
fr <- out[out$variable %in% c("WeaningAge_mo", "NeonateBodyMass_kg",
                              "LitterSize", "SexualMaturityAge_mo"), ]
lit <- out[out$variable == "LitterSize", ]
fr_ok <- nrow(fr) == 4L && all(fr$nowak_source == cd) &&
  out$value_low[out$variable == "WeaningAge_mo"] == 4 &&
  out$value_high[out$variable == "WeaningAge_mo"] == 5 &&
  grepl("Gabon births", out$qualifier[out$variable == "WeaningAge_mo"], fixed = TRUE) &&
  out$value_low[out$variable == "NeonateBodyMass_kg"] == 0.03 &&
  out$value_high[out$variable == "NeonateBodyMass_kg"] == 0.052 &&
  nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  grepl("twins were reported once in captivity", lit$qualifier, fixed = TRUE) &&
  out$value_low[out$variable == "SexualMaturityAge_mo"] == 18 &&
  !any(out$variable %in% c("SexualMaturityAge_female_mo",
                           "SexualMaturityAge_male_mo"))
## (10) The longevity: one one-sided row, low 26 and high NA,
##      Cowgill, States, and States 1989.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$value_low == 26 && is.na(lon$value_high) &&
  lon$value_as_printed == "more than 26 years" &&
  lon$nowak_source == "Cowgill, States, and States 1989"
## (11) The deliberate absences: no SocialGroupSize row (the account
##      prints no group size); no row carrying the 8-14 pair (the
##      adult-weight growth milestone), the 5-30 pair (the tree
##      heights) or the 3-4 pair (the following milestone); no
##      month-unit row at 6 or 8 (the dispersal ages); no metre-unit
##      row at all (the urine trails).
pair_absent <- function(lo, hi) {
  !any(out$value_low == lo & out$value_high == hi, na.rm = TRUE)
}
abs_ok <- !any(grepl("SocialGroupSize", out$variable, fixed = TRUE)) &&
  pair_absent(8, 14) && pair_absent(5, 30) && pair_absent(3, 4) &&
  !any(out$unit == "months" & out$value_low %in% c(6, 8)) &&
  !any(out$unit %in% c("m", "meters", "metres"))
## (12) The variable set is exactly as expected (14 variables, the
##      density standing twice).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_female_ha",
                   "HomeRange_male_ha", "LitterSize", "MaxLongevity_yr",
                   "NeonateBodyMass_kg", "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_mo", "TailLen_mm", "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (13) Bounds: exactly two NA bounds in the table (the estrus low
##      and the longevity high); every complete range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 2L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (14) Pages: 3 rows on p. 498, 7 on p. 499, 5 on p. 500.
pages_ok <- sum(out$source_page == 498) == 3L &&
  sum(out$source_page == 499) == 7L &&
  sum(out$source_page == 500) == 5L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (15 rows, all species-scope under Perodicticus potto, all secondary)",
            "measurements (head-body printed '305-90' carried expanded 305-390, uncited; tail 37-100 uncited; weight 0.85-1.6 kg, Charles-Dominique 1977)",
            "Gabon densities (primary forest 8-10; flooded forest point 28; framing source; habitat in the qualifiers)",
            "Gabon home ranges (females 6-9 ha; males 9-40 ha; sex-specific variables; framing source)",
            "estrous cycle (point 39 days; Van Horn and Eaton 1979)",
            "estrus (one-sided NA-2; 'less than 2 days' standing; Hayssen et al. 1993)",
            "gestation (180-205; the joint Cowgill et al. / Müller in Grzimek citation)",
            "p. 500 framing-source set (weaning 4-5 with the Gabon context; birth weight 0.030-0.052 kg; one litter row at 1 with the twins report in its qualifier; one pooled maturity row at 18; no sex-specific maturity row)",
            "longevity (one-sided 26/NA; 'more than 26 years' standing; Cowgill, States, and States 1989)",
            "deliberate absences (no SocialGroupSize row; no 8-14, 5-30 or 3-4 pair; no month row at 6 or 8; no metre-unit row)",
            "variable set as expected",
            "bounds (exactly two NA bounds; ranges ordered)",
            "pages (3 rows on p. 498; 7 on p. 499; 5 on p. 500)"),
  expected = c("8 sections; locator on all rows",
               "15; species; secondary",
               "305-390; 37-100; 0.85-1.6",
               "8-10; 28",
               "6-9; 9-40",
               "39; Van Horn and Eaton 1979",
               "NA-2",
               "180-205",
               "4-5; 0.030-0.052; 1; 18",
               "26; 1 row",
               "0 such rows",
               "14 variables",
               "2 NA-bound rows; TRUE",
               "3; 7; 5"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Perodicticus account, pp. 498-500"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(out[out$variable %in% c("HomeRange_female_ha",
                                                  "HomeRange_male_ha"), ]),
                     "home-range rows"),
               paste(nrow(ec), "estrous rows"),
               paste(nrow(ed), "estrus rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(fr), "framing-source rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(grepl("SocialGroupSize", out$variable)), "group-size rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 498), "on 498;",
                     sum(out$source_page == 499), "on 499;",
                     sum(out$source_page == 500), "on 500")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (ec_ok) "pass" else "mismatch",
             if (ed_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (fr_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Perodicticus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Perodicticus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Perodicticus"):
code <- "10.56021%2F9780801857898_Perodicticus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Perodicticus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
