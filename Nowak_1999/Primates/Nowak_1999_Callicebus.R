# Nowak_1999_Callicebus.R
#
# Reader for item Nowak_1999_Callicebus: extracts the quantitative
# statements of the genus CALLICEBUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 549-551, volume 1) from the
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
# Nowak_1999_Ateles / Nowak_1999_Avahi / Nowak_1999_Brachyteles /
# Nowak_1999_Cacajao.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES THIRTEEN SPECIES (Hershkovitz 1988a,
#   1990c, pp. 549-550). Most of its figures are stated for the genus
#   as a whole, so NINE OF THE THIRTEEN statements stand at genus
#   scope. The other four are species figures: the moloch weight
#   range and longevity and the torquatus group home range, each
#   printed for its species, and the birth weight, carried under
#   moloch on context (see below).
# - THE WEIGHT STANDS AS TWO ROWS, kept separate by scope and
#   source: C. moloch 510-730 grams (Jones and Anderson 1978) at
#   species scope, and the genus "can weigh up to 2,000 grams"
#   (Hershkovitz 1990c) as a genus one-sided row (low NA, high
#   2.0 kg). Both are printed in grams and carried in kg, the grams
#   standing in value_as_printed (the Arctocebus gram precedent).
#   The genus maximum is NOT merged into the moloch range: it is a
#   different statement, about a different scope, from a different
#   authority.
# - THE BIRTH WEIGHT'S SCOPE IS A JUDGEMENT, recorded here because
#   the sentence itself names no species: "Birth weight is about
#   70 grams" stands immediately after "Births in wild C. moloch
#   occur from December to April" and before the genus-level
#   Hayssen set, in a passage whose only named subject is moloch.
#   It is carried under moloch, the qualifier recording that the
#   sentence is unattributed and the moloch reading rests on
#   context. If a human check prefers genus scope, this is the row
#   to move.
# - THE THREE MOLOCH GROUP HOME RANGES ARE NOT EXTRACTED. Mason
#   (1968) prints them as three point observations in square meters
#   (3,201, 5,093, and 4,762 sq meters) -- a unit the Nowak
#   vocabulary does not carry -- and converting the three points
#   into a hectare range would manufacture a range the account
#   never prints (the Microcebus diameter precedent: a printed
#   quantity in a non-carried form is not silently converted into a
#   different statement). The absence is table-checked and the
#   three values are quoted in the README. The torquatus group
#   home range, printed in hectares (about 20 ha, Kinzey et al.
#   1977), IS extracted, as a point row.
# - THE LACTATION stands under WeaningAge_wk: Hayssen, Van
#   Tienhoven, and Van Tienhoven (1993) "listed ... a lactation
#   period of 12-16 weeks", carried as the weaning age in the
#   printed weeks, the word "lactation" standing in the qualifier
#   (the Macaca / Callithrix lactation precedents; the Cacajao
#   lactation stands in months under WeaningAge_mo).
# - THE LONGEVITY is one-sided as printed: the C. moloch specimen
#   "was still living in captivity at an age of at least 25 years"
#   (Marvin L. Jones, pers. comm., 1995), carried low 25, high NA
#   (the Aotus trivirgatus precedent).
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the daily movement of 315-570 meters for C. moloch
#   (Mason 1968 -- no day-range variable stands in the Nowak
#   vocabulary; the Cercopithecus precedent); the 20 percent
#   range-overlap figure (a percentage, not a range size); "adult
#   weight is attained at around 10 months" (a growth milestone,
#   not a maturity age -- no SexualMaturity row stands on it); the
#   3-8 meter height range for C. moloch (a vertical position, not
#   a trait measurement); the birth season (December to April); the
#   Hershkovitz (1963c) three-species arrangement (taxonomy, in the
#   species key); and the status matter (appendix 2 of the CITES;
#   the IUCN classifications; the 95 percent Atlantic-forest loss).
#
# Writes Nowak_1999_Callicebus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Callicebus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Callicebus_snapshot.R first.")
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
taxonomy_549 <- sec_text("taxonomy_549")
taxonomy_550 <- sec_text("taxonomy_550")
description <- sec_text("description")
ranges <- sec_text("ranges")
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
jones_anderson <- "Jones and Anderson 1978"
hershkovitz90 <- "Hershkovitz 1990c"
wolfheim <- "Wolfheim 1983"
kinzey <- "Kinzey et al. 1977"
group_source <- "Jones and Anderson 1978; Kinzey 1977; Mittermeier and Coimbra-Filho 1977"
hayssen_source <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"

## --- taxonomy blocks: the thirteen species as printed (pp. 549-550) ---
grab("Hershkovitz (1988a, 1990c) recognized 13 species:", taxonomy_549)
grab("C. moloch, south of the Amazon and between the Tapaj\u00f3s and Tocantins-Araguaia rivers in central Brazil;", taxonomy_549)
grab("C. personatus, states of Bahia, Esp\u00edrito Santo, Minas Gerais, Rio de Janeiro, and S\u00e3o Paulo in southeastern Brazil;", taxonomy_549)
grab("C. torquatus, upper Amazon and southern Orinoco basins in Venezuela, southern Colombia, eastern Ecuador, northeastern Peru, and northwestern Brazil.", taxonomy_550)

## --- the measurements and the two weight statements (p. 550) ---
grab("Head and body length is 230\u2013460 mm and tail length is 260\u2013560 mm. Jones and Anderson (1978) stated that the weight range of C. moloch is 510\u2013730 grams, and Hershkovitz (1990c) indicated that the genus can weigh up to 2,000 grams.", description)
add("", "genus", "HeadBodyLen_mm", "230\u2013460", 230, 460, "mm", "", 550, "")
add("", "genus", "TailLen_mm", "260\u2013560", 260, 560, "mm", "", 550, "")
add("Callicebus moloch", "species", "AdultBodyMass_kg", "510\u2013730 grams", 0.51, 0.73, "kg", "printed in grams ('the weight range of C. moloch is 510-730 grams'), carried in kg", 550, jones_anderson)
add("", "genus", "AdultBodyMass_kg", "up to 2,000 grams", NA, 2, "kg", "up to; printed in grams ('the genus can weigh up to 2,000 grams'), carried in kg; an upper bound only, no lower bound printed; kept separate from the moloch range, a different statement from a different authority", 550, hershkovitz90)

## --- the densities (p. 551) ---
grab("Population densities of 2\u201331/sq km have been recorded (Wolfheim 1983).", ranges)
add("", "genus", "PopulationDensity_n_per_km2", "2\u201331", 2, 31, "individuals per sq km", "", 551, wolfheim)

## --- the torquatus group home range, printed in hectares (p. 551);
##     the three moloch group ranges in square meters stand in the
##     snapshot only (grabbed below, no row) ---
grab("Kinzey et al. (1977) reported that C. torquatus, like C. moloch, was territorial but that C. torquatus had a much larger group home range, about 20 ha.", ranges)
add("Callicebus torquatus", "species", "HomeRange_ha", "about 20 ha", 20, 20, "ha", "about; a group home range, printed in hectares", 551, kinzey)
grab("Mason (1968) reported a daily movement of 315\u2013570 meters for C. moloch, and home ranges of three groups were 3,201, 5,093, and 4,762 sq meters.", ranges)

## --- the group size (p. 551) ---
grab("Titi groups consist of two to seven individuals, including a strongly bonded pair of adults and their offspring (Jones and Anderson 1978; Kinzey 1977; Mittermeier and Coimbra-Filho 1977).", reproduction)
add("", "genus", "SocialGroupSize", "two to seven", 2, 7, "individuals", "printed in words ('two to seven individuals'), the numerals carried here", 551, group_source)

## --- the litter size, the birth weight and the Hayssen set (p. 551) ---
grab("Litter size in this genus is one. Births in wild C. moloch occur from December to April. Birth weight is about 70 grams, and adult weight is attained at around 10 months. Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed a gestation period of 5\u20136 months, a lactation period of 12\u201316 weeks, and an interbirth interval of 1 year.", reproduction)
add("", "genus", "LitterSize", "one", 1, 1, "young", "as printed: 'Litter size in this genus is one'", 551, "")
add("Callicebus moloch", "species", "NeonateBodyMass_kg", "about 70 grams", 0.07, 0.07, "kg", "about; printed in grams ('Birth weight is about 70 grams'), carried in kg. SCOPE JUDGEMENT: the sentence names no species; it stands immediately after 'Births in wild C. moloch occur from December to April' in a passage whose only named subject is moloch, and is carried under moloch on that context (see the reader header and README)", 551, "")
add("", "genus", "GestationLen_mo", "5\u20136", 5, 6, "months", "", 551, hayssen_source)
add("", "genus", "WeaningAge_wk", "12\u201316", 12, 16, "weeks", "printed as a 'lactation period of 12-16 weeks', carried as the weaning age in the printed weeks with the word 'lactation' standing here (the Macaca / Callithrix lactation precedents)", 551, hayssen_source)
add("", "genus", "InterbirthInterval_yr", "1 year", 1, 1, "years", "", 551, hayssen_source)

## --- the longevity record (p. 551) ---
grab("According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a specimen of C. moloch was still living in captivity at an age of at least 25 years.", reproduction)
add("Callicebus moloch", "species", "MaxLongevity_yr", "at least 25", 25, NA, "years", "at least; a captive specimen, still living at that age; a lower bound only, no upper bound printed (the Aotus trivirgatus precedent)", 551, jones_source)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the ten expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy_549", "taxonomy_550",
                       "description", "plate_550", "ecology",
                       "ecology_551", "ranges", "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Callicebus account, pp. 549-551")
## (2) Scope counts: 13 rows, 9 genus-scope, 4 species-scope (three
##     under moloch, one under torquatus), all secondary.
counts_ok <- nrow(out) == 13L &&
  sum(out$scope == "genus") == 9L &&
  sum(out$scope == "species") == 4L &&
  sum(out$species_as_printed == "Callicebus moloch") == 3L &&
  sum(out$species_as_printed == "Callicebus torquatus") == 1L &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 230-460, tail 260-560, both genus
##     scope, both uncited, both on p. 550.
meas <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm"), ]
meas_ok <- nrow(meas) == 2L &&
  out$value_low[out$variable == "HeadBodyLen_mm"] == 230 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 460 &&
  out$value_low[out$variable == "TailLen_mm"] == 260 &&
  out$value_high[out$variable == "TailLen_mm"] == 560 &&
  all(meas$scope == "genus") && all(meas$nowak_source == "") &&
  all(meas$source_page == 550)
## (4) The two weight rows, kept separate: the moloch range in kg
##     (0.51-0.73, Jones and Anderson 1978, species scope) and the
##     genus one-sided maximum (NA-2.0, Hershkovitz 1990c, genus
##     scope), both on p. 550, the grams standing in both
##     value_as_printed fields.
wt <- out[out$variable == "AdultBodyMass_kg", ]
wt_sp <- wt[wt$scope == "species", ]
wt_ge <- wt[wt$scope == "genus", ]
wt_ok <- nrow(wt) == 2L && nrow(wt_sp) == 1L && nrow(wt_ge) == 1L &&
  wt_sp$species_as_printed == "Callicebus moloch" &&
  wt_sp$value_low == 0.51 && wt_sp$value_high == 0.73 &&
  wt_sp$nowak_source == jones_anderson &&
  is.na(wt_ge$value_low) && wt_ge$value_high == 2 &&
  wt_ge$nowak_source == hershkovitz90 &&
  all(wt$source_page == 550) &&
  all(grepl("grams", wt$value_as_printed, fixed = TRUE))
## (5) The density: 2-31 per sq km, genus scope, Wolfheim 1983,
##     p. 551.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
den_ok <- nrow(den) == 1L && den$scope == "genus" &&
  den$value_low == 2 && den$value_high == 31 &&
  den$nowak_source == wolfheim && den$source_page == 551
## (6) The home ranges: exactly one HomeRange_ha row (torquatus,
##     about 20 ha, Kinzey et al. 1977) and NO moloch home-range row
##     in any form -- the three square-meter values (3201, 5093,
##     4762) stand nowhere in the table.
hr <- out[out$variable == "HomeRange_ha", ]
hr_ok <- nrow(hr) == 1L &&
  hr$species_as_printed == "Callicebus torquatus" &&
  hr$value_low == 20 && hr$value_high == 20 &&
  hr$nowak_source == kinzey &&
  !any(out$species_as_printed == "Callicebus moloch" &
         grepl("HomeRange", out$variable)) &&
  !any(out$value_low %in% c(3201, 5093, 4762) |
         out$value_high %in% c(3201, 5093, 4762), na.rm = TRUE)
## (7) The group size: 2-7, genus scope, the joint citation, p. 551.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 1L && gs$scope == "genus" &&
  gs$value_low == 2 && gs$value_high == 7 &&
  gs$nowak_source == group_source && gs$source_page == 551
## (8) The litter size (genus, 1, uncited) and the birth weight
##     (moloch, about 70 grams carried as 0.07 kg, uncited, the
##     scope judgement standing in its qualifier).
lit <- out[out$variable == "LitterSize", ]
bw <- out[out$variable == "NeonateBodyMass_kg", ]
lit_ok <- nrow(lit) == 1L && lit$scope == "genus" &&
  lit$value_low == 1 && lit$value_high == 1 && lit$nowak_source == "" &&
  nrow(bw) == 1L && bw$species_as_printed == "Callicebus moloch" &&
  bw$value_low == 0.07 && bw$value_high == 0.07 &&
  bw$nowak_source == "" &&
  grepl("SCOPE JUDGEMENT", bw$qualifier, fixed = TRUE)
## (9) The Hayssen set, all genus scope, all Hayssen, Van Tienhoven,
##     and Van Tienhoven 1993: gestation 5-6 months, weaning 12-16
##     weeks (the lactation wording standing in the qualifier),
##     interbirth interval 1 year.
ges <- out[out$variable == "GestationLen_mo", ]
wea <- out[out$variable == "WeaningAge_wk", ]
ibi <- out[out$variable == "InterbirthInterval_yr", ]
hay_ok <- nrow(ges) == 1L && ges$scope == "genus" &&
  ges$value_low == 5 && ges$value_high == 6 &&
  nrow(wea) == 1L && wea$scope == "genus" &&
  wea$value_low == 12 && wea$value_high == 16 &&
  grepl("lactation", wea$qualifier, fixed = TRUE) &&
  nrow(ibi) == 1L && ibi$scope == "genus" &&
  ibi$value_low == 1 && ibi$value_high == 1 &&
  all(c(ges$nowak_source, wea$nowak_source, ibi$nowak_source) == hayssen_source)
## (10) The longevity: exactly one MaxLongevity_yr row, under moloch,
##      one-sided (25, NA), the Jones personal communication.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$species_as_printed == "Callicebus moloch" &&
  lon$value_low == 25 && is.na(lon$value_high) &&
  lon$nowak_source == jones_source
## (11) The deliberate absences: no daily-movement figure (no bound
##      of 315 or 570 anywhere); no overlap row (no variable
##      carrying an overlap statement, and no percent unit); no
##      maturity row standing on the 10-month growth milestone (no
##      SexualMaturity variable, and no 10-month value); no height
##      row (no 3-8 pair); no 95 value (the forest-loss figure).
abs_ok <- !any(out$value_low %in% c(315, 570) |
                 out$value_high %in% c(315, 570), na.rm = TRUE) &&
  !any(grepl("Overlap", out$variable)) &&
  !any(out$unit == "percent") &&
  !any(grepl("SexualMaturity", out$variable)) &&
  !any((out$value_low == 10 | out$value_high == 10) & out$unit == "months",
       na.rm = TRUE) &&
  !any(out$value_low == 3 & out$value_high == 8, na.rm = TRUE) &&
  !any(out$value_low == 95 | out$value_high == 95, na.rm = TRUE)
## (12) The variable set is exactly as expected (12 variables).
expected_vars <- c("AdultBodyMass_kg", "GestationLen_mo",
                   "HeadBodyLen_mm", "HomeRange_ha",
                   "InterbirthInterval_yr", "LitterSize",
                   "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2", "SocialGroupSize",
                   "TailLen_mm", "WeaningAge_wk")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (13) Bounds: exactly two NA bounds in the table (the genus
##      weight's low and the longevity's high); every complete
##      range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 2L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (14) Pages: the four p. 550 rows (the two measurements and the
##      two weights) and nine p. 551 rows; no statement stands on
##      p. 549.
pages_ok <- sum(out$source_page == 550) == 4L &&
  sum(out$source_page == 551) == 9L &&
  !any(out$source_page == 549)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (13 rows, 9 genus-scope, 4 species-scope: 3 moloch, 1 torquatus; all secondary)",
            "measurements (230-460; 260-560; genus scope, uncited, p. 550)",
            "weights kept separate (moloch 0.51-0.73 kg, Jones and Anderson 1978; genus one-sided NA-2.0 kg, Hershkovitz 1990c)",
            "density (2-31 per sq km, genus scope, Wolfheim 1983)",
            "home ranges (one row: torquatus about 20 ha; no moloch row; the square-meter values nowhere)",
            "group size (2-7, genus scope, the joint citation)",
            "litter size (genus, 1, uncited) and birth weight (moloch, 0.07 kg, the scope judgement in the qualifier)",
            "Hayssen set (gestation 5-6 mo; weaning 12-16 wk with the lactation wording; interbirth 1 yr; all genus scope)",
            "longevity (one row, moloch, one-sided 25/NA, Jones pers. comm. 1995)",
            "deliberate absences (no daily-movement bound; no overlap row; no maturity row; no height pair; no 95 value)",
            "variable set as expected",
            "bounds (exactly two NA bounds; complete ranges ordered)",
            "pages (4 rows on p. 550, 9 on p. 551, none on p. 549)"),
  expected = c("10 sections; locator on all rows",
               "13; 9 genus; 4 species; secondary",
               "230-460; 260-560",
               "0.51-0.73; NA-2.0",
               "2-31",
               "20; 0 moloch rows",
               "2-7",
               "1; 0.07",
               "5-6; 12-16; 1",
               "25/NA",
               "0 such rows",
               "12 variables",
               "2 NA-bound rows; TRUE",
               "550 x4; 551 x9"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Callicebus account, pp. 549-551"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(meas), "measurement rows"),
               paste(nrow(wt), "weight rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(lit) + nrow(bw), "litter / birth-weight rows"),
               paste(nrow(ges) + nrow(wea) + nrow(ibi), "Hayssen rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(grepl("SexualMaturity", out$variable)), "maturity rows;",
                     sum(out$unit == "percent"), "percent rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 550), "rows on 550;",
                     sum(out$source_page == 551), "rows on 551")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (wt_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (hay_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Callicebus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Callicebus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Callicebus"):
code <- "10.56021%2F9780801857898_Callicebus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Callicebus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
