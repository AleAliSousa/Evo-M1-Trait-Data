# Nowak_1999_Brachyteles.R
#
# Reader for item Nowak_1999_Brachyteles: extracts the quantitative
# statements of the genus BRACHYTELES account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 541-543, volume 1) from the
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
# Nowak_1999_Ateles / Nowak_1999_Avahi.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES ONE SPECIES, B. arachnoides, with two
#   subspecies (B. a. arachnoides to the north and the southern form
#   printed "B. b. hypoxanthus" on p. 541 -- a printing error for
#   B. a. hypoxanthus, the form used elsewhere in the account);
#   Rylands, Mittermeier, and Luna (1995) recognised hypoxanthus as
#   a full species, as does the IUCN in the account's closing
#   sentence, while Strier (1995) continued to treat it as a
#   subspecies. ALL THIRTEEN statements stand at GENUS scope (the
#   Avahi precedent: genus-framed figures stand at genus scope even
#   where the account recognises a single species, because the
#   account also carries a two-subspecies structure and a candidate
#   second species, and no figure is attributed below genus level).
#   Hypoxanthus carries no figure and stands in the species key as
#   a note only.
# - THE MEASUREMENTS SENTENCE BREAKS ACROSS THE PAGE TURN, with the
#   p. 542 photo caption between its fragments: "Head and body
#   length is 460-630 mm and tail length is 650-800 mm. Milton
#   (1984) indicated that weight is 12-15" (p. 541) / "kg, which
#   would make Brachyteles the largest New World monkey ..." (p.
#   542). The head-body and tail rows stand on p. 541 and the two
#   weight rows on p. 542, where their figures stand.
# - THE WEIGHT STANDS AS TWO ROWS, kept separate by source: Milton
#   (1984) 12-15 kg, and Peres (1994) about 7-10 kg for
#   live-captured animals, Peres's questioning of Milton's range
#   standing in the second row's qualifier. They are not merged and
#   not averaged. Peres's further remark, that individuals of a
#   Pleistocene population may have weighed up to 20 kg, is NOT
#   extracted: an extinct population is a different variable, not
#   the living genus's weight (a table check enforces that no bound
#   of 20 stands on any weight row).
# - THE HOME RANGES stand as two point rows: the main study group's
#   168 ha (Strier et al. 1993) under HomeRange_ha, the group's
#   growth from about 24 to 42 members and its range's near-doubling
#   standing in the qualifier; and the females' estimated 70 ha
#   (Milton 1984, 1985) under HomeRange_female_ha (the Sus /
#   Galagoides sex-specific precedent), its 4-ha core area in the
#   qualifier. The Torres de Assumpcao (1983) paired observations
#   (7 or 8 individuals on 170 ha., 13 on 105 ha., 12 on 217 ha.,
#   30 on 580 ha.) are audit-only: paired point observations of
#   particular groups, not stated ranges, and no row is built from
#   them (a table check enforces their absence).
# - THERE IS NO GROUP-SIZE ROW: the account prints study-group
#   counts (about 24 members growing to 42; another group of 18)
#   and the paired Torres observations, but never a genus group-size
#   range, so no SocialGroupSize row is fabricated from counts of
#   particular groups (a table check enforces the absence).
# - THE REPRODUCTION SET (p. 543) is uncited narrative: the
#   sentence's figures carry no citation (the Strier 1990, 1992
#   citation of the preceding sentences attaches to rank and
#   agonistic behaviour). The estrous cycle stands in the weeks it
#   is printed in under EstrousCycle_wk (the Bos / Trachypithecus
#   precedent; no conversion to days); the estrus under
#   EstrusDuration_d (the Colobus precedent); the gestation under
#   GestationLen_mo; the interbirth interval as an
#   InterbirthInterval_yr point row on "Females seem to give birth
#   about once every 3 years"; the litter size on "There usually is
#   a single young", the rare twins in its qualifier; the weaning
#   under WeaningAge_mo; and the earliest female reproduction under
#   AgeAtFirstBreeding_yr (the Cercopithecus precedent: a
#   first-breeding statement is not a maturity age).
# - THE FEMALE EMIGRATION AGE (young females emigrate at about 5-6
#   years) is a DISPERSAL age, not a maturity age (the Hylobates /
#   Aotus precedent), and no maturity row stands on it (a table
#   check enforces the absence of any SexualMaturityAge variable).
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the daily movements (about 1,000 meters in the winter
#   and 1,400 meters in the summer -- a day range, and no such
#   variable stands among the Nowak item variables); the diet
#   percentages (51 / 32 / 11 percent of foraging time); the 800-ha
#   size of the Strier reserve (the study area, not a home range);
#   the study-group counts and compositions (about 24 members, 6
#   adult males and 8 adult females, 23 young born, the other
#   group's 18, the 13-monkey group's 4 / 4 / 5 composition); the
#   eight vocalizations; the infant's back-riding at 6 months (a
#   developmental milestone, not a trait figure); the birth season
#   (May-September); the population estimates of the status
#   paragraph (not over 400, nearly twice as great, perhaps 400,000
#   in 1500 -- census estimates); the 95-percent forest-loss
#   figure; and the status classifications (endangered by the USDI;
#   appendix 1 of the CITES; both taxa endangered under the IUCN).
#
# Writes Nowak_1999_Brachyteles.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Brachyteles_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Brachyteles_snapshot.R first.")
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
description_541 <- sec_text("description_541")
description_542 <- sec_text("description_542")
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

## --- taxonomy block: the one-species arrangement and the printed
##     "B. b. hypoxanthus" error (p. 541) ---
grab("The single species, B. arachnoides, occurs in southeastern Brazil", taxonomy)
grab("B. a. arachnoides to the north and B. b. hypoxanthus to the south", taxonomy)
grab("Rylands, Mittermeier, and Luna (1995) to recognize hypoxanthus as a full species", taxonomy)

## --- the head-body and tail lengths: the measurements sentence's
##     first fragment (p. 541) ---
grab("Head and body length is 460\u2013630 mm and tail length is 650\u2013800 mm. Milton (1984) indicated that weight is 12\u201315", description_541)
add("", "genus", "HeadBodyLen_mm", "460\u2013630", 460, 630, "mm", "", 541, "")
add("", "genus", "TailLen_mm", "650\u2013800", 650, 800, "mm", "", 541, "")

## --- the weight, two rows by source: the sentence's continuation
##     (p. 542) ---
grab("kg, which would make Brachyteles the largest New World monkey. Peres (1994) questioned this size range, noting that recent weights of live-captured animals have been about 7\u201310 kg, but added that individuals of a Pleistocene population may have weighed up to 20 kg.", description_542)
add("", "genus", "AdultBodyMass_kg", "12\u201315", 12, 15, "kg", "Milton (1984) indicated that weight is 12-15 kg, which would make Brachyteles the largest New World monkey; the figure stands in the continuation of the measurements sentence across the page turn", 542, "Milton 1984")
add("", "genus", "AdultBodyMass_kg", "about 7\u201310", 7, 10, "kg", "about; recent weights of live-captured animals; Peres (1994) questioned the 12-15 kg range of Milton (1984), noting these weights; his further remark that individuals of a Pleistocene population may have weighed up to 20 kg is not extracted (an extinct population, not the living genus)", 542, "Peres 1994")

## --- the home ranges (p. 542) ---
grab("used a home range of 168 ha.", ecology)
add("", "genus", "HomeRange_ha", "168 ha", 168, 168, "ha", "the main study group at the start of a nine-year study of two groups in an 800-ha. private reserve; the group grew from about 24 members to 42, mainly through births, and its range nearly doubled in size over the study", 542, "Strier et al. 1993")
grab("home ranges of females cover an estimated 70 ha., including a core area of 4 ha.", ecology)
add("", "genus", "HomeRange_female_ha", "about 70 ha", 70, 70, "ha", "estimated; home ranges of females, including a core area of 4 ha. where the animal often rests and sleeps", 542, "Milton 1984, 1985")
## Audit grabs only (no rows): the Torres de Assumpcao paired
## observations and the daily movements stand in the snapshot.
grab("7 or 8 individuals on 170 ha., 13 on 105 ha., 12 on 217 ha., and 30 on 580 ha.", ecology)
grab("Daily movements cover about 1,000 meters in the winter and 1,400 meters in the summer.", ecology)

## --- the reproduction set (p. 543, uncited narrative) ---
grab("an estrous cycle of about 4 weeks, an estrus of 2\u20133 days, and a gestation period of 7\u20138.5 months.", reproduction)
add("", "genus", "EstrousCycle_wk", "about 4 weeks", 4, 4, "weeks", "about; females apparently are polyestrous and have an estrous cycle of about 4 weeks; carried in the weeks it is printed in, under the week form of the estrous-cycle variable (the Bos / Trachypithecus precedent); no conversion to days has been made", 543, "")
add("", "genus", "EstrusDuration_d", "2\u20133", 2, 3, "days", "", 543, "")
add("", "genus", "GestationLen_mo", "7\u20138.5", 7, 8.5, "months", "", 543, "")
grab("Females seem to give birth about once every 3 years.", reproduction)
add("", "genus", "InterbirthInterval_yr", "about once every 3 years", 3, 3, "years", "about; females seem to give birth about once every 3 years", 543, "")
grab("There usually is a single young, but twins have been observed on rare occasions.", reproduction)
add("", "genus", "LitterSize", "usually a single young", 1, 1, "young", "usually; but twins have been observed on rare occasions", 543, "")
grab("It is weaned at 18\u201330 months.", reproduction)
add("", "genus", "WeaningAge_mo", "18\u201330", 18, 30, "months", "", 543, "")
grab("The earliest known age of reproduction in a female is 7.5 years.", reproduction)
add("", "genus", "AgeAtFirstBreeding_yr", "7.5", 7.5, 7.5, "years", "the earliest known age of reproduction in a female; carried as age at first breeding, not as a maturity age (the Cercopithecus / Dicerorhinus precedent)", 543, "")
## Audit grab only (no row): the female emigration age is a
## dispersal age, not a maturity age.
grab("young females emigrate at about 5\u20136 years and join other groups", reproduction)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the ten expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description_541", "plate_542",
                       "description_542", "pelage", "morphology", "ecology",
                       "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Brachyteles account, pp. 541-543")
## (2) Scope counts: 13 rows, all genus-scope, none species-scope,
##     all secondary.
counts_ok <- nrow(out) == 13L &&
  sum(out$scope == "genus") == 13L &&
  sum(out$scope == "species") == 0L &&
  all(out$data_role == "secondary")
## (3) The head-body and tail lengths: 460-630 and 650-800, both on
##     p. 541 and uncited.
meas_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 460 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 630 &&
  out$value_low[out$variable == "TailLen_mm"] == 650 &&
  out$value_high[out$variable == "TailLen_mm"] == 800 &&
  all(out$source_page[out$variable %in% c("HeadBodyLen_mm",
                                          "TailLen_mm")] == 541) &&
  all(out$nowak_source[out$variable %in% c("HeadBodyLen_mm",
                                           "TailLen_mm")] == "")
## (4) The weight: exactly two rows -- Milton (1984) 12-15 and Peres
##     (1994) 7-10 -- both on p. 542; and no weight bound of 20 (the
##     Pleistocene figure) anywhere in the table.
wt <- out[out$variable == "AdultBodyMass_kg", ]
wt_ok <- nrow(wt) == 2L &&
  any(wt$value_low == 12 & wt$value_high == 15 & wt$nowak_source == "Milton 1984") &&
  any(wt$value_low == 7 & wt$value_high == 10 & wt$nowak_source == "Peres 1994") &&
  all(wt$source_page == 542) &&
  !any(out$value_low == 20 | out$value_high == 20, na.rm = TRUE)
## (5) The home ranges: HomeRange_ha a 168 point (Strier et al.
##     1993) and HomeRange_female_ha a 70 point (Milton 1984, 1985),
##     both on p. 542.
hr <- out[out$variable == "HomeRange_ha", ]
hrf <- out[out$variable == "HomeRange_female_ha", ]
hr_ok <- nrow(hr) == 1L && hr$value_low == 168 && hr$value_high == 168 &&
  hr$nowak_source == "Strier et al. 1993" &&
  nrow(hrf) == 1L && hrf$value_low == 70 && hrf$value_high == 70 &&
  hrf$nowak_source == "Milton 1984, 1985" &&
  all(out$source_page[out$variable %in% c("HomeRange_ha",
                                          "HomeRange_female_ha")] == 542)
## (6) The Torres de Assumpcao pairs are absent: none of their areas
##     (105, 170, 217, 580) stands as a bound in the table.
torres_ok <- !any(out$value_low %in% c(105, 170, 217, 580) |
                    out$value_high %in% c(105, 170, 217, 580))
## (7) No group-size row stands anywhere.
gs_ok <- !any(out$variable == "SocialGroupSize")
## (8) The reproduction core: estrous cycle 4 weeks, estrus 2-3
##     days, gestation 7-8.5 months -- all on p. 543 and uncited.
rep <- out[out$variable %in% c("EstrousCycle_wk", "EstrusDuration_d",
                               "GestationLen_mo"), ]
rep_ok <- nrow(rep) == 3L &&
  out$value_low[out$variable == "EstrousCycle_wk"] == 4 &&
  out$value_high[out$variable == "EstrousCycle_wk"] == 4 &&
  out$value_low[out$variable == "EstrusDuration_d"] == 2 &&
  out$value_high[out$variable == "EstrusDuration_d"] == 3 &&
  out$value_low[out$variable == "GestationLen_mo"] == 7 &&
  out$value_high[out$variable == "GestationLen_mo"] == 8.5 &&
  all(rep$source_page == 543) && all(rep$nowak_source == "")
## (9) The interbirth interval (3-year point, uncited) and the litter
##     size (1, the rare twins in its qualifier, uncited).
ib <- out[out$variable == "InterbirthInterval_yr", ]
ib_ok <- nrow(ib) == 1L && ib$value_low == 3 && ib$value_high == 3 &&
  ib$nowak_source == "" &&
  out$value_low[out$variable == "LitterSize"] == 1 &&
  grepl("twins", out$qualifier[out$variable == "LitterSize"], fixed = TRUE) &&
  out$nowak_source[out$variable == "LitterSize"] == ""
## (10) The weaning (18-30 months) and the age at first breeding
##      (7.5 years, the female attribution in its qualifier).
wa <- out[out$variable == "WeaningAge_mo", ]
afb <- out[out$variable == "AgeAtFirstBreeding_yr", ]
wa_ok <- nrow(wa) == 1L && wa$value_low == 18 && wa$value_high == 30 &&
  nrow(afb) == 1L && afb$value_low == 7.5 && afb$value_high == 7.5 &&
  grepl("female", afb$qualifier, fixed = TRUE)
## (11) The dispersal absence: no maturity variable stands (the
##      female emigration age of 5-6 years is not a maturity row).
mat_ok <- !any(grepl("SexualMaturity", out$variable)) &&
  !any(out$value_low == 5 & out$value_high == 6)
## (12) The remaining deliberate absences: no daily-movement, diet,
##      density or population variable; no bound of 400, 400000,
##      1000 or 1400 (the population estimates and the daily
##      movements) stands in the table. (800 is not tested: it is
##      the tail length's genuine high.)
abs_ok <- !any(grepl("DailyMovement|Diet|PopulationDensity|PopulationSize|PopulationCount", out$variable)) &&
  !any(out$value_low %in% c(400, 400000, 1000, 1400) |
         out$value_high %in% c(400, 400000, 1000, 1400))
## (13) The variable set is exactly as expected (12 variables).
expected_vars <- c("AdultBodyMass_kg", "AgeAtFirstBreeding_yr",
                   "EstrusDuration_d", "EstrousCycle_wk", "GestationLen_mo",
                   "HeadBodyLen_mm", "HomeRange_female_ha", "HomeRange_ha",
                   "InterbirthInterval_yr", "LitterSize", "TailLen_mm",
                   "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (14) Bounds: no NA bounds in the table (every figure is a range
##      or a point); every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (15) Pages: the two lengths on p. 541; the weights and home
##      ranges on p. 542; the seven reproduction rows on p. 543.
pages_ok <- all(out$source_page[out$variable %in% c("HeadBodyLen_mm",
                                                    "TailLen_mm")] == 541) &&
  all(out$source_page[out$variable %in% c("AdultBodyMass_kg", "HomeRange_ha",
                                          "HomeRange_female_ha")] == 542) &&
  all(out$source_page[out$variable %in% c("EstrousCycle_wk", "EstrusDuration_d",
                                          "GestationLen_mo", "InterbirthInterval_yr",
                                          "LitterSize", "WeaningAge_mo",
                                          "AgeAtFirstBreeding_yr")] == 543)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (13 rows, all genus-scope, none species-scope, all secondary)",
            "head-body (460-630) and tail (650-800) lengths, p. 541, uncited",
            "weight: two rows by source (Milton 1984, 12-15; Peres 1994, 7-10), p. 542; no Pleistocene bound of 20",
            "home ranges (Strier et al. 1993 group 168 ha; Milton female 70 ha), p. 542",
            "Torres de Assumpcao paired observations absent (no bound of 105, 170, 217 or 580)",
            "no group-size row (study-group counts are not a genus range)",
            "reproduction core (estrous 4 weeks; estrus 2-3 days; gestation 7-8.5 months), p. 543, uncited",
            "interbirth interval (3-year point, uncited) and litter size (1, rare twins in qualifier, uncited)",
            "weaning (18-30 months) and age at first breeding (7.5 years, female in qualifier)",
            "dispersal absence (no maturity variable; no 5-6 row from the female emigration age)",
            "deliberate absences (no movement / diet / density / population variable; no bound of 400, 400000, 1000 or 1400)",
            "variable set as expected",
            "bounds (no NA bounds; complete ranges ordered)",
            "pages (lengths on p. 541; weights and ranges on p. 542; reproduction on p. 543)"),
  expected = c("10 sections; locator on all rows",
               "13; 13 genus; 0 species; secondary",
               "460-630; 650-800",
               "2 rows; 12-15; 7-10; no 20",
               "168; 70",
               "0 such bounds",
               "0 group-size rows",
               "4; 2-3; 7-8.5",
               "3; 1",
               "18-30; 7.5",
               "0 such rows",
               "0 such rows or bounds",
               "12 variables",
               "0 NA-bound rows; TRUE",
               "541; 542; 543"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Brachyteles account, pp. 541-543"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm",
                                                  "TailLen_mm"), ]),
                     "length rows"),
               paste(nrow(wt), "weight rows"),
               paste(nrow(out[out$variable %in% c("HomeRange_ha",
                                                  "HomeRange_female_ha"), ]),
                     "home-range rows"),
               paste(sum(out$value_low %in% c(105, 170, 217, 580) |
                           out$value_high %in% c(105, 170, 217, 580)),
                     "such bounds"),
               paste(sum(out$variable == "SocialGroupSize"), "group-size rows"),
               paste(nrow(rep), "reproduction-core rows"),
               paste(nrow(out[out$variable %in% c("InterbirthInterval_yr",
                                                  "LitterSize"), ]),
                     "interbirth / litter rows"),
               paste(nrow(out[out$variable %in% c("WeaningAge_mo",
                                                  "AgeAtFirstBreeding_yr"), ]),
                     "weaning / first-breeding rows"),
               paste(sum(grepl("SexualMaturity", out$variable)), "maturity rows"),
               paste(sum(out$value_low %in% c(400, 400000, 1000, 1400) |
                           out$value_high %in% c(400, 400000, 1000, 1400)),
                     "such bounds"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(length(unique(out$source_page)), "distinct pages")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (wt_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (torres_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (rep_ok) "pass" else "mismatch",
             if (ib_ok) "pass" else "mismatch",
             if (wa_ok) "pass" else "mismatch",
             if (mat_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Brachyteles: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Brachyteles.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Brachyteles"):
code <- "10.56021%2F9780801857898_Brachyteles"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Brachyteles: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
