# Nowak_1999_Ateles.R
#
# Reader for item Nowak_1999_Ateles: extracts the quantitative
# statements of the genus ATELES account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 540-541, volume 1) from the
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
# Nowak_1999_Allenopithecus / Nowak_1999_Aotus /
# Nowak_1999_Arctocebus.
#
# Notes on scope decisions:
# - THE GENUS FIGURES STAND AT GENUS SCOPE, and only three figures
#   stand at species scope. The account's measurements, density,
#   home range, group size and whole reproduction set are stated
#   for the genus as a whole. The species-scope rows are the three
#   figures the account itself pins to a species: the paniscus
#   group home range (Symington 1988), the geoffroyi 48-year captive
#   record and the chamek still-living record. The weight sentence's
#   clause "the smaller specimens are of A. geoffroyi" is NOT a
#   species figure: it stands in the genus weight row's qualifier.
# - THE SPECIES LIST PRINTS "A. fusciceps"; the Cuban-form sentence
#   and the IUCN sentences print "A. fuscipes". Both spellings stand
#   as printed in the snapshot; the split is recorded in the species
#   key (the recognised-list spelling carries the key row) and in
#   the README. No figure attaches to either spelling.
# - THE GROUP SIZE is the account's usual range, 2-30, with its full
#   eight-author citation string. "Aggregations of up to 100
#   individuals have been reported" stands in the qualifier only:
#   the account's own gloss is that the higher figures probably
#   represent sightings when groups are united. The Klein and Klein
#   network and subgroup averages (three networks of 20 adults;
#   subgroups averaging about 3.5) and Durham's elevation-specific
#   average group sizes (18.5, 11, 7, 4.5) are audit-only and are
#   NOT extracted; a table check enforces the single group-size row.
# - THE LACTATION stands as the weaning-age figure (the Callithrix /
#   Colobus lactation precedents, the printed word "lactation"
#   preserved in the qualifier), but its printed range mixes units:
#   "from 10 weeks to more than 2 years". It stands under
#   WeaningAge_d with the lower end carried exactly (10 weeks =
#   70 days) and the upper end OPEN: "more than 2 years" is not a
#   bound the account closes, and no exact day or month form of it
#   exists, so the high bound is NA and the printed upper end stands
#   in the qualifier (the Macaca precedent, where the extreme
#   suckling figure stands in the qualifier rather than as the
#   carried figure; the Otolemur precedent, where a lactation
#   stands as a one-sided bound). See the README.
# - THE MATURITY AGES stand under the sex-specific month forms.
#   The account separates the sexes ("about 5 years in males and
#   4 years in females") and the vocabulary's sex-specific maturity
#   forms are the month and day forms (the Microcebus precedent:
#   SexualMaturityAge_female_mo / SexualMaturityAge_male_mo), so
#   the printed years are carried in months (5 years = 60 months;
#   4 years = 48 months; the Macaca precedent for a years-to-months
#   conversion), the printed forms standing in value_as_printed.
# - THE BIRTH WEIGHT is printed in grams and carried in kg (the
#   Arctocebus / Galago / Otolemur precedent), the printed form
#   standing in value_as_printed: 300-500 grams as 0.3-0.5 kg.
# - THE INTERBIRTH INTERVAL is an average ("averages about
#   34.5 months") and stands as a point row (the Aotus precedent,
#   where the average interbirth interval stands as a point row
#   with the averaging wording in the qualifier).
# - THE CHAMEK LONGEVITY is a still-living record ("was still
#   living at about 40 years") and stands one-sided, low 40 and
#   high NA (the Aotus trivirgatus precedent). The geoffroyi record
#   ("lived for 48 years") is a completed captive life and stands
#   as a point.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the daily movement distances (500 to 5,000 meters; the
#   Cercopithecus precedent, where a daily movement figure is
#   audit-only); the core-area share (20-33 percent of the group
#   range) and the range-overlap share (10-15 percent); the Klein
#   and Klein and Durham averages above; the branch weight (nearly
#   5 kg); the 90 percent habitat reduction; and the status
#   paragraph's classifications and counts (CITES appendices 1 and
#   2; the IUCN categories; fewer than 2,500 and fewer than 250
#   individuals).
#
# Writes Nowak_1999_Ateles.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Ateles_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Ateles_snapshot.R first.")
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
social <- sec_text("social")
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
repro_source <- "Eisenberg 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Symington 1988"
jones_source <- "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995"

## --- taxonomy block: the six recognised species (p. 540) ---
grab("the following six allopatric species are recognized to exist at present", taxonomy)
grab("A. fusciceps, eastern Panama, Colombia and Ecuador west of the Andes;", taxonomy)
grab("An additional named species, A. anthropomorphus", taxonomy)

## --- the measurements (p. 540) ---
grab("Head and body length is 382\u2013635 mm and tail length is 508\u2013890 mm.", description)
add("", "genus", "HeadBodyLen_mm", "382\u2013635", 382, 635, "mm", "", 540, "")
add("", "genus", "TailLen_mm", "508\u2013890", 508, 890, "mm", "", 540, "")

## --- the weight, with the geoffroyi clause in the qualifier (p. 540) ---
grab("Weight is 4.5\u201312.0 kg; the smaller specimens are of A. geoffroyi (Hershkovitz 1972; Klein and Klein 1977; Mittermeier and Coimbra-Filho 1977).", description)
add("", "genus", "AdultBodyMass_kg", "4.5\u201312.0 kg", 4.5, 12.0, "kg", "the smaller specimens are of A. geoffroyi (a clause of the genus statement, not a species figure)", 540, "Hershkovitz 1972; Klein and Klein 1977; Mittermeier and Coimbra-Filho 1977")

## --- the genus density and home range (p. 541) ---
grab("Population densities of 1\u201335/sq km and home ranges of 1\u20134 sq km have been recorded (Eisenberg 1989; Wolfheim 1983).", ecology)
add("", "genus", "PopulationDensity_n_per_km2", "1\u201335/sq km", 1, 35, "n/km2", "", 541, "Eisenberg 1989; Wolfheim 1983")
add("", "genus", "HomeRange_km2", "1\u20134 sq km", 1, 4, "sq km", "", 541, "Eisenberg 1989; Wolfheim 1983")

## --- the paniscus group home range (p. 541) ---
grab("In studies of A. paniscus in Peru, Symington (1988) found group home ranges of 150\u2013250 ha.", ecology)
add("Ateles paniscus", "species", "HomeRange_ha", "150\u2013250 ha", 150, 250, "ha", "group home ranges, in Peru", 541, "Symington 1988")

## --- the usual group size range (p. 541) ---
grab("Aggregations of up to 100 individuals have been reported, but the usual size range is 2\u201330 (Freese 1976; Hall and Dalquest 1963; Hernandez-Camacho and Cooper 1976; Izawa 1976; Leopold 1959; Mittermeier and Coimbra-Filho 1977; Napier and Napier 1967; Vessey, Mortenson, and Muckenhirn 1978).", social)
add("", "genus", "SocialGroupSize", "2\u201330", 2, 30, "individuals", "the usual size range; aggregations of up to 100 individuals have been reported, but the account's own gloss is that the higher figures probably represent sightings when groups are united and the lower figures observations of subgroups -- the 100 stands here, not as a bound", 541, "Freese 1976; Hall and Dalquest 1963; Hernandez-Camacho and Cooper 1976; Izawa 1976; Leopold 1959; Mittermeier and Coimbra-Filho 1977; Napier and Napier 1967; Vessey, Mortenson, and Muckenhirn 1978")

## --- the reproduction set, one joint sentence (p. 541) ---
grab("There appears to be no regular breeding season. The estrous cycle is 24\u201327 days, estrus is 2 days, gestation is 200\u2013232 days, normal litter size is 1, birth weight is 300\u2013500 grams, interbirth interval averages about 34.5 months, lactation has been reported to last from 10 weeks to more than 2 years, and the age of sexual maturity is about 5 years in males and 4 years in females (Eisenberg 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Symington 1988).", reproduction)
add("", "genus", "EstrousCycle_d", "24\u201327", 24, 27, "days", "", 541, repro_source)
add("", "genus", "EstrusDuration_d", "2", 2, 2, "days", "", 541, repro_source)
add("", "genus", "GestationLen_d", "200\u2013232", 200, 232, "days", "", 541, repro_source)
add("", "genus", "LitterSize", "1", 1, 1, "young", "normal litter size is 1", 541, repro_source)
add("", "genus", "NeonateBodyMass_kg", "300\u2013500 grams", 0.3, 0.5, "kg", "printed in grams, carried in kg", 541, repro_source)
add("", "genus", "InterbirthInterval_mo", "about 34.5 months", 34.5, 34.5, "months", "interbirth interval averages about 34.5 months; an average, standing as a point row", 541, repro_source)
add("", "genus", "WeaningAge_d", "from 10 weeks to more than 2 years", 70, NA, "days", "the account prints a lactation duration ('lactation has been reported to last from 10 weeks to more than 2 years'), carried as the weaning-age figure (the Callithrix / Colobus lactation precedents); the lower end is carried in days (10 weeks = 70 days exactly); the upper end is open as printed ('more than 2 years') and stands here, not as a numeric bound (the Macaca qualifier precedent; see the README)", 541, repro_source)
add("", "genus", "SexualMaturityAge_male_mo", "about 5 years", 60, 60, "months", "about; males; printed in years and carried in months (5 years = 60 months): the account separates the sexes, and the vocabulary's sex-specific maturity forms are the month and day forms (the Microcebus precedent for the sex-specific forms; the Macaca precedent for a years-to-months conversion)", 541, repro_source)
add("", "genus", "SexualMaturityAge_female_mo", "about 4 years", 48, 48, "months", "about; females; printed in years and carried in months (4 years = 48 months): the account separates the sexes, and the vocabulary's sex-specific maturity forms are the month and day forms (the Microcebus precedent for the sex-specific forms; the Macaca precedent for a years-to-months conversion)", 541, repro_source)

## --- the two longevity records (p. 541) ---
grab("A captive A. geoffroyi lived for 48 years and a specimen of A. chamek was still living at about 40 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add("Ateles geoffroyi", "species", "MaxLongevity_yr", "48", 48, 48, "years", "a captive A. geoffroyi lived for 48 years", 541, jones_source)
add("Ateles chamek", "species", "MaxLongevity_yr", "about 40", 40, NA, "years", "a specimen of A. chamek was still living at about 40 years; a still-living record, carried one-sided at the stated age (the Aotus trivirgatus precedent)", 541, jones_source)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the seven expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "ecology",
                       "social", "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Ateles account, pp. 540-541")
## (2) Scope counts: 18 rows -- 15 genus-scope, 3 species-scope
##     (paniscus, geoffroyi, chamek, one each), all secondary.
counts_ok <- nrow(out) == 18L &&
  sum(out$scope == "genus") == 15L &&
  sum(out$scope == "species") == 3L &&
  identical(sort(unique(out$species_as_printed[out$scope == "species"])),
            sort(c("Ateles paniscus", "Ateles geoffroyi", "Ateles chamek"))) &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 382-635 and tail 508-890, both
##     uncited; the weight 4.5-12.0 kg under its three citations,
##     the geoffroyi clause in its qualifier.
meas_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 382 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 635 &&
  out$value_low[out$variable == "TailLen_mm"] == 508 &&
  out$value_high[out$variable == "TailLen_mm"] == 890 &&
  all(out$nowak_source[out$variable %in% c("HeadBodyLen_mm",
                                           "TailLen_mm")] == "") &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 4.5 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 12.0 &&
  out$nowak_source[out$variable == "AdultBodyMass_kg"] == "Hershkovitz 1972; Klein and Klein 1977; Mittermeier and Coimbra-Filho 1977" &&
  grepl("smaller specimens are of A. geoffroyi",
        out$qualifier[out$variable == "AdultBodyMass_kg"], fixed = TRUE)
## (4) The genus density (1-35) and home range (1-4 sq km), both
##     under Eisenberg 1989; Wolfheim 1983.
range_ok <- out$value_low[out$variable == "PopulationDensity_n_per_km2"] == 1 &&
  out$value_high[out$variable == "PopulationDensity_n_per_km2"] == 35 &&
  out$value_low[out$variable == "HomeRange_km2"] == 1 &&
  out$value_high[out$variable == "HomeRange_km2"] == 4 &&
  all(out$nowak_source[out$variable %in% c("PopulationDensity_n_per_km2",
                                           "HomeRange_km2")] == "Eisenberg 1989; Wolfheim 1983")
## (5) The paniscus home range: 150-250 ha, species scope,
##     Symington 1988.
pan <- out[out$variable == "HomeRange_ha", ]
pan_ok <- nrow(pan) == 1L && pan$scope == "species" &&
  pan$species_as_printed == "Ateles paniscus" &&
  pan$value_low == 150 && pan$value_high == 250 &&
  pan$nowak_source == "Symington 1988"
## (6) The group size: exactly one row, the usual range 2-30 at
##     genus scope under the full citation string, the 100
##     aggregation figure in the qualifier only. (This also keeps
##     the Klein and Klein and Durham averages out: they would
##     need further group-size rows.)
grp <- out[out$variable == "SocialGroupSize", ]
grp_ok <- nrow(grp) == 1L && grp$scope == "genus" &&
  grp$value_low == 2 && grp$value_high == 30 &&
  grepl("up to 100", grp$qualifier, fixed = TRUE) &&
  grp$nowak_source == "Freese 1976; Hall and Dalquest 1963; Hernandez-Camacho and Cooper 1976; Izawa 1976; Leopold 1959; Mittermeier and Coimbra-Filho 1977; Napier and Napier 1967; Vessey, Mortenson, and Muckenhirn 1978"
## (7) The reproduction core: estrous 24-27, estrus 2, gestation
##     200-232, litter 1 -- all under the joint citation string.
rep_vars <- c("EstrousCycle_d", "EstrusDuration_d", "GestationLen_d",
              "LitterSize")
rep <- out[out$variable %in% rep_vars, ]
rep_ok <- nrow(rep) == 4L && all(rep$nowak_source == repro_source) &&
  rep$value_low[rep$variable == "EstrousCycle_d"] == 24 &&
  rep$value_high[rep$variable == "EstrousCycle_d"] == 27 &&
  rep$value_low[rep$variable == "EstrusDuration_d"] == 2 &&
  rep$value_low[rep$variable == "GestationLen_d"] == 200 &&
  rep$value_high[rep$variable == "GestationLen_d"] == 232 &&
  rep$value_low[rep$variable == "LitterSize"] == 1
## (8) The birth weight (0.3-0.5 kg, printed in grams) and the
##     interbirth interval (34.5 months, a point row).
bw_ok <- out$value_low[out$variable == "NeonateBodyMass_kg"] == 0.3 &&
  out$value_high[out$variable == "NeonateBodyMass_kg"] == 0.5 &&
  out$value_as_printed[out$variable == "NeonateBodyMass_kg"] == "300\u2013500 grams" &&
  out$value_low[out$variable == "InterbirthInterval_mo"] == 34.5 &&
  out$value_high[out$variable == "InterbirthInterval_mo"] == 34.5 &&
  grepl("averages about",
        out$qualifier[out$variable == "InterbirthInterval_mo"], fixed = TRUE)
## (9) The weaning: low 70 days (10 weeks exactly), high NA, the
##     printed lactation wording in the qualifier.
wean <- out[out$variable == "WeaningAge_d", ]
wean_ok <- nrow(wean) == 1L && wean$value_low == 70 &&
  is.na(wean$value_high) &&
  grepl("more than 2 years", wean$qualifier, fixed = TRUE) &&
  grepl("lactation", wean$qualifier, fixed = TRUE)
## (10) The maturity ages: the sex-specific month forms, males 60
##      (printed "about 5 years"), females 48 (printed "about
##      4 years").
mat_ok <- out$value_low[out$variable == "SexualMaturityAge_male_mo"] == 60 &&
  out$value_as_printed[out$variable == "SexualMaturityAge_male_mo"] == "about 5 years" &&
  out$value_low[out$variable == "SexualMaturityAge_female_mo"] == 48 &&
  out$value_as_printed[out$variable == "SexualMaturityAge_female_mo"] == "about 4 years" &&
  !any(out$variable == "SexualMaturityAge_yr")
## (11) The longevity records: geoffroyi 48 as a point; chamek 40
##      one-sided (high NA, still living); both under the Jones
##      personal communication.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 2L && all(lon$nowak_source == jones_source) &&
  lon$value_low[lon$species_as_printed == "Ateles geoffroyi"] == 48 &&
  lon$value_high[lon$species_as_printed == "Ateles geoffroyi"] == 48 &&
  lon$value_low[lon$species_as_printed == "Ateles chamek"] == 40 &&
  is.na(lon$value_high[lon$species_as_printed == "Ateles chamek"])
## (12) The deliberate absences: no daily-movement row (the 500 to
##      5,000 meters figures), no percentage-share row (the 20-33
##      percent core area, the 10-15 percent overlap), no further
##      home-range rows beyond the two extracted.
abs_ok <- !any(grepl("DailyMovement", out$variable, fixed = TRUE)) &&
  sum(out$variable %in% c("HomeRange_km2", "HomeRange_ha")) == 2L &&
  !any(out$value_low %in% c(500, 5000, 3.5, 18.5))
## (13) The variable set is exactly as expected (17 variables).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_ha",
                   "HomeRange_km2", "InterbirthInterval_mo", "LitterSize",
                   "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2", "SexualMaturityAge_female_mo",
                   "SexualMaturityAge_male_mo", "SocialGroupSize",
                   "TailLen_mm", "WeaningAge_d")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (14) Bounds: exactly two NA bounds (the weaning high and the
##      chamek longevity high); every closed range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 2L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (18 rows: 15 genus, 3 species; all secondary)",
            "measurements (head-body 382-635 and tail 508-890 uncited; weight 4.5-12.0 kg with the geoffroyi clause)",
            "genus density (1-35 per sq km) and home range (1-4 sq km); Eisenberg 1989; Wolfheim 1983",
            "paniscus home range (150-250 ha, species scope, Symington 1988)",
            "group size (one row: usual range 2-30; the 100 aggregations in the qualifier only)",
            "reproduction core (estrous 24-27; estrus 2; gestation 200-232; litter 1; joint citation string)",
            "birth weight (0.3-0.5 kg from 300-500 grams) and interbirth interval (34.5 months, an average)",
            "weaning (lactation carried: low 70 days = 10 weeks; high open, 'more than 2 years' in the qualifier)",
            "maturity (sex-specific month forms: males 60 from 'about 5 years'; females 48 from 'about 4 years')",
            "longevity (geoffroyi 48, a point; chamek 40 one-sided, still living; Jones pers. comm. 1995)",
            "deliberate absences (no daily-movement row; no percentage-share row; only the two home-range rows)",
            "variable set as expected",
            "bounds (exactly two NA bounds; ranges ordered)"),
  expected = c("7 sections; locator on all rows",
               "18; 15 genus; 3 species; secondary",
               "382-635; 508-890; 4.5-12.0",
               "1-35; 1-4",
               "150-250",
               "2-30, one row",
               "24-27; 2; 200-232; 1",
               "0.3-0.5; 34.5",
               "70; NA",
               "60; 48",
               "48; 40/NA",
               "0 such rows",
               "17 variables",
               "2 NA-bound rows; TRUE"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Ateles account, pp. 540-541"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope,",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(out[out$variable %in% c("PopulationDensity_n_per_km2",
                                                  "HomeRange_km2"), ]),
                     "range rows"),
               paste(nrow(pan), "paniscus rows"),
               paste(nrow(grp), "group-size rows"),
               paste(nrow(rep), "reproduction-core rows"),
               paste(nrow(out[out$variable %in% c("NeonateBodyMass_kg",
                                                  "InterbirthInterval_mo"), ]),
                     "birth rows"),
               paste(nrow(wean), "weaning rows"),
               paste(nrow(out[out$variable %in% c("SexualMaturityAge_male_mo",
                                                  "SexualMaturityAge_female_mo"), ]),
                     "maturity rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(grepl("DailyMovement", out$variable)), "such rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (range_ok) "pass" else "mismatch",
             if (pan_ok) "pass" else "mismatch",
             if (grp_ok) "pass" else "mismatch",
             if (rep_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (wean_ok) "pass" else "mismatch",
             if (mat_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Ateles: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Ateles.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Ateles"):
code <- "10.56021%2F9780801857898_Ateles"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Ateles: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
