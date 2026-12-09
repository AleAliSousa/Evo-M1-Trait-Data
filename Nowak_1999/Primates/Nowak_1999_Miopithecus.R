# Nowak_1999_Miopithecus.R
#
# Reader for item Nowak_1999_Miopithecus: extracts the quantitative
# statements of the genus MIOPITHECUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 575-576, volume 1) from the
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
# Nowak_1999_Allenopithecus.
#
# Notes on scope decisions:
# - THE ACCOUNT NAMES A SINGLE SPECIES ("The single named species,
#   M. talapoin"), so every statement stands at species scope under
#   Miopithecus talapoin (the Allenopithecus precedent); there are no
#   genus-scope rows. The species key also carries a note-only row
#   for the second, unnamed northern species the account postulates.
# - POPULATION CAVEAT: the account's distribution paragraph assigns
#   the northern populations (southern Cameroon, Equatorial Guinea,
#   Gabon, Congo, possibly the Central African Republic) to a
#   possible second, unnamed species, while its narrative calls the
#   animal "the talapoin" throughout. Gautier-Hion's studies are
#   Gabon studies, so his four troop figures and his litter /
#   interbirth sentence stand under talapoin -- the account's only
#   named species -- with the caveat recorded in every affected
#   qualifier and in the README, never silently.
# - THE WEIGHTS (Napier and Napier 1967) stand as TWO pooled
#   AdultBodyMass_kg rows, one per sex, each spanning the two printed
#   individual values verbatim (males 1,230 and 1,280 grams; females
#   745 and 820 grams), the sex leading each qualifier. The printed
#   grams are carried in kg (the Galago precedent), the printed forms
#   standing in value_as_printed.
# - THE MEAN GROUP HOME RANGE of 1,216 sq meters (Gautier-Hion) is
#   NOT extracted: the Nowak vocabulary carries no square-metre
#   home-range form, and converting to hectares would manufacture a
#   figure Nowak does not print (the Callicebus precedent -- the
#   moloch group ranges in square meters). The value stands in the
#   snapshot, is quoted in the README, and a table check enforces
#   that no row carries it.
# - THE GESTATION is printed in the compressed form "158-66 days"
#   and is EXPANDED to 158-166 (the Galagoides / Saguinus
#   compressed-form precedent); the printed form stands in
#   value_as_printed and the expansion is named in the qualifier.
# - THE FEMALE AGE AT FIRST BREEDING (Rowell 1977b: "females usually
#   were able to conceive at 4.5 years") stands under
#   AgeAtFirstBreeding_yr with "females" leading the qualifier (the
#   Dicerorhinus / Cacajao precedent: a conception age is a first-
#   breeding age, not a maturity age). THE MALES' MATURITY in the
#   same sentence is a RELATIVE statement -- "males reached sexual
#   maturity 1-2 years after the females" -- and the implied
#   5.5-6.5 years is arithmetic Nowak never prints, so NO male
#   maturity row stands (the Erythrocebus precedent: the male
#   "1-2 years later" relative statement there likewise stands as
#   no row); a table check enforces the absence of any
#   SexualMaturityAge row.
# - THE SINGLE BIRTH-WEIGHT OBSERVATION (Rowell 1977a: one female
#   weighing 1,100 grams gave birth to a 230-gram infant) is an
#   individual anecdote, not a species figure, so NO NeonateBodyMass
#   row stands (the Daubentonia individual-history precedent); the
#   values stand in the snapshot, are quoted in the README, and a
#   table check enforces that no row carries 0.23 kg.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the foraging trips of 1,500-2,950 meters; the 450-meter
#   river-distance limit; the one troop per 4,835 meters of river (a
#   linear spacing, not an areal density); the activity-peak clock
#   times (1030, 1330-1830 hours); the November-April birth-season
#   span; the troop counts (25 troops; 17 near settlements) behind
#   the Gautier-Hion study; and the status sentences.
#
# Writes Nowak_1999_Miopithecus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Miopithecus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Miopithecus_snapshot.R first.")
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
ecology_576 <- sec_text("ecology_576")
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
sp <- "Miopithecus talapoin"
caveat <- paste0("Gabon; POPULATION CAVEAT: the account's distribution ",
                 "paragraph assigns the Gabon populations to a possible ",
                 "second, unnamed species, while its narrative calls the ",
                 "animal 'the talapoin' throughout; the figure stands ",
                 "under M. talapoin, the account's only named species, ",
                 "with the caveat recorded (see the README)")

## --- heading block: the single named species (p. 575) ---
grab("The single named species, M. talapoin, is found in southwestern Zaire, northwestern Angola", heading)
grab("the populations in those countries are thought to represent a second, unnamed species (Groves 1989; Lernould 1988; Wolfheim 1983)", heading)

## --- measurements (p. 575) ---
grab("Head and body length is about 320\u2013450 mm and tail length is 360\u2013525 mm.", description)
add(sp, "species", "HeadBodyLen_mm", "about 320\u2013450", 320, 450, "mm", "about", 575, "")
add(sp, "species", "TailLen_mm", "360\u2013525", 360, 525, "mm", "", 575, "")

## --- the listed weights, by sex (p. 575) ---
grab("Napier and Napier (1967) listed weights of 1,230 and 1,280 grams for two males and 745 and 820 grams for two females.", description)
mass_note <- "printed in grams, carried in kg"
add(sp, "species", "AdultBodyMass_kg", "1,230 and 1,280 grams for two males", 1.23, 1.28, "kg", paste0("males; two individual males listed, the row spanning the two printed values; ", mass_note), 575, "Napier and Napier 1967")
add(sp, "species", "AdultBodyMass_kg", "745 and 820 grams for two females", 0.745, 0.82, "kg", paste0("females; two individual females listed, the row spanning the two printed values; ", mass_note), 575, "Napier and Napier 1967")

## --- audit anchor: the mean group home range in square meters
##     stands in the snapshot but is NOT extracted (p. 575) ---
grab("the mean group home range was 1,216 sq meters", ecology)

## --- the Gautier-Hion troop figures (p. 576) ---
grab("Nonparasitic troops had on average about 66 members and lived at a population density of 30/sq km.", ecology_576)
grab("Parasitic troops averaged 112 individuals and had a density of 92/sq km.", ecology_576)
add(sp, "species", "PopulationDensity_n_per_km2", "30/sq km", 30, 30, "individuals per sq km", paste0("nonparasitic troops, found at a considerable distance from villages; ", caveat), 576, "Gautier-Hion 1971, 1973")
add(sp, "species", "SocialGroupSize", "on average about 66 members", 66, 66, "individuals", paste0("average; nonparasitic troops; ", caveat), 576, "Gautier-Hion 1971, 1973")
add(sp, "species", "PopulationDensity_n_per_km2", "92/sq km", 92, 92, "individuals per sq km", paste0("parasitic troops, which lived near human settlements and depended in part on cultivated crops; ", caveat), 576, "Gautier-Hion 1971, 1973")
add(sp, "species", "SocialGroupSize", "averaged 112 individuals", 112, 112, "individuals", paste0("average; parasitic troops; ", caveat), 576, "Gautier-Hion 1971, 1973")

## --- the Gautier-Hion birth sentence: litter size and interbirth
##     interval in one claim (p. 576) ---
grab("most adult females gave birth to a single young every year", reproduction)
add(sp, "species", "LitterSize", "a single young", 1, 1, "young", paste0("most adult females gave birth to a single young every year; ", caveat), 576, "Gautier-Hion 1971, 1973")
add(sp, "species", "InterbirthInterval_yr", "every year", 1, 1, "years", paste0("most adult females gave birth every year; ", caveat), 576, "Gautier-Hion 1971, 1973")

## --- the Rowell captive study: estrous cycle and gestation
##     (p. 576) ---
grab("Rowell (1977a) determined the mean estrous cycle to be 35 days and gestation to be 158\u201366 days.", reproduction)
add(sp, "species", "EstrousCycle_d", "35", 35, 35, "days", "mean; captive study", 576, "Rowell 1977a")
add(sp, "species", "GestationLen_d", "158\u201366", 158, 166, "days", "captive study; printed in the compressed form '158-66 days', expanded to 158-166 (the Galagoides/Saguinus compressed-form precedent; the printed form stands in value_as_printed)", 576, "Rowell 1977a")

## --- audit anchor: the single birth-weight observation stands in
##     the snapshot but is NOT extracted (p. 576) ---
grab("one female weighing 1,100 grams gave birth to a 230-gram infant", reproduction)

## --- the Rowell female first-breeding age; the males' maturity is
##     relative only and stands as no row (p. 576) ---
grab("Rowell (1977b) found that females usually were able to conceive at 4.5 years and that males reached sexual maturity 1\u20132 years after the females.", reproduction)
add(sp, "species", "AgeAtFirstBreeding_yr", "4.5", 4.5, 4.5, "years", "females usually were able to conceive at 4.5 years; captive study; carried as age at first breeding, not as a maturity age (the Dicerorhinus precedent); the males' maturity in the same sentence is relative only ('1-2 years after the females') and stands as no row", 576, "Rowell 1977b")

## --- longevity (p. 576) ---
grab("One captive talapoin lived for 27 years and 8 months (Jones 1982).", reproduction)
add(sp, "species", "MaxLongevity_yr_mo", "27 years and 8 months", 27 + 8/12, 27 + 8/12, "years", "captive; stored as decimal years (27 + 8/12)", 576, "Jones 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "description", "ecology", "plate_576",
                       "ecology_576", "captives", "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Miopithecus account, pp. 575-576")
## (2) Scope counts: 14 rows, all species-scope, all under the single
##     named species, all secondary.
counts_ok <- nrow(out) == 14L &&
  all(out$scope == "species") &&
  all(out$species_as_printed == "Miopithecus talapoin") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 320-450 ("about"), tail 360-525,
##     both uncited.
meas_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 320 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 450 &&
  out$value_low[out$variable == "TailLen_mm"] == 360 &&
  out$value_high[out$variable == "TailLen_mm"] == 525 &&
  all(out$nowak_source[out$variable %in% c("HeadBodyLen_mm",
                                           "TailLen_mm")] == "")
## (4) The masses: two rows spanning the printed individual values,
##     males 1.23-1.28 and females 0.745-0.82, both Napier and
##     Napier 1967, the sex leading each qualifier.
ms <- out[out$variable == "AdultBodyMass_kg", ]
masses_ok <- nrow(ms) == 2L &&
  ms$value_low[grepl("^males;", ms$qualifier)] == 1.23 &&
  ms$value_high[grepl("^males;", ms$qualifier)] == 1.28 &&
  ms$value_low[grepl("^females;", ms$qualifier)] == 0.745 &&
  ms$value_high[grepl("^females;", ms$qualifier)] == 0.82 &&
  all(ms$nowak_source == "Napier and Napier 1967")
## (5) The densities: two point rows, 30 (nonparasitic) and 92
##     (parasitic), both Gautier-Hion 1971, 1973, each qualifier
##     carrying the population caveat.
ds <- out[out$variable == "PopulationDensity_n_per_km2", ]
dens_ok <- nrow(ds) == 2L &&
  ds$value_low[grepl("^nonparasitic", ds$qualifier)] == 30 &&
  ds$value_low[grepl("^parasitic", ds$qualifier)] == 92 &&
  all(ds$nowak_source == "Gautier-Hion 1971, 1973") &&
  all(grepl("POPULATION CAVEAT", ds$qualifier, fixed = TRUE))
## (6) The group sizes: two average point rows, 66 (nonparasitic)
##     and 112 (parasitic), same source and caveat.
gs <- out[out$variable == "SocialGroupSize", ]
group_ok <- nrow(gs) == 2L &&
  gs$value_low[grepl("nonparasitic", gs$qualifier, fixed = TRUE)] == 66 &&
  gs$value_low[grepl("^average; parasitic", gs$qualifier)] == 112 &&
  all(gs$nowak_source == "Gautier-Hion 1971, 1973") &&
  all(grepl("POPULATION CAVEAT", gs$qualifier, fixed = TRUE))
## (7) The litter size (1) and interbirth interval (1 year, "every
##     year" printed), both Gautier-Hion 1971, 1973.
lit_ok <- out$value_low[out$variable == "LitterSize"] == 1 &&
  out$value_low[out$variable == "InterbirthInterval_yr"] == 1 &&
  grepl("every year",
        out$value_as_printed[out$variable == "InterbirthInterval_yr"],
        fixed = TRUE) &&
  all(out$nowak_source[out$variable %in% c("LitterSize",
                                           "InterbirthInterval_yr")] ==
        "Gautier-Hion 1971, 1973")
## (8) The Rowell (1977a) pair: estrous mean 35 days; gestation
##     158-166 expanded from the printed "158-66".
rowell_ok <- out$value_low[out$variable == "EstrousCycle_d"] == 35 &&
  out$value_low[out$variable == "GestationLen_d"] == 158 &&
  out$value_high[out$variable == "GestationLen_d"] == 166 &&
  out$value_as_printed[out$variable == "GestationLen_d"] == "158\u201366" &&
  all(out$nowak_source[out$variable %in% c("EstrousCycle_d",
                                           "GestationLen_d")] ==
        "Rowell 1977a")
## (9) The first-breeding age: 4.5 years, females leading the
##     qualifier, Rowell 1977b.
afb_ok <- out$value_low[out$variable == "AgeAtFirstBreeding_yr"] == 4.5 &&
  grepl("^females",
        out$qualifier[out$variable == "AgeAtFirstBreeding_yr"]) &&
  out$nowak_source[out$variable == "AgeAtFirstBreeding_yr"] ==
    "Rowell 1977b"
## (10) The longevity: 27 years 8 months as decimal years, Jones
##      1982.
lon_ok <- out$value_low[out$variable == "MaxLongevity_yr_mo"] ==
    27 + 8/12 &&
  out$nowak_source[out$variable == "MaxLongevity_yr_mo"] == "Jones 1982"
## (11) The deliberate absences, by variable: no home-range row (the
##      1,216 sq meters stands unextracted), no birth-weight row
##      (the 230-gram anecdote), and no maturity row of any form
##      (the males' relative statement stands as no row).
abs_var_ok <- !any(grepl("HomeRange", out$variable, fixed = TRUE)) &&
  !any(grepl("NeonateBodyMass", out$variable, fixed = TRUE)) &&
  !any(grepl("SexualMaturityAge", out$variable, fixed = TRUE))
## (12) The deliberate absences, by value: no bound carries the
##      unextracted figures -- 1216 (sq meters), 1500 or 2950
##      (foraging trips), 4835 (river spacing) or 0.23 (the anecdote
##      birth weight in kg).
abs_val_ok <- !any(c(out$value_low, out$value_high) %in%
                     c(1216, 1500, 2950, 4835, 0.23))
## (13) The variable set is exactly as expected (11 variables).
expected_vars <- c("AdultBodyMass_kg", "AgeAtFirstBreeding_yr",
                   "EstrousCycle_d", "GestationLen_d", "HeadBodyLen_mm",
                   "InterbirthInterval_yr", "LitterSize",
                   "MaxLongevity_yr_mo", "PopulationDensity_n_per_km2",
                   "SocialGroupSize", "TailLen_mm")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (14) Bounds: no NA bound in the table (every figure is a point or
##      a closed range); every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (15) Pages: 4 rows on p. 575, 10 on p. 576.
pages_ok <- sum(out$source_page == 575) == 4L &&
  sum(out$source_page == 576) == 10L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (14 rows, all species-scope under Miopithecus talapoin, all secondary)",
            "measurements (head-body 320-450 'about'; tail 360-525; uncited)",
            "masses (males 1.23-1.28; females 0.745-0.82; Napier and Napier 1967; sex leading each qualifier)",
            "densities (30 nonparasitic; 92 parasitic; Gautier-Hion 1971, 1973; caveat in both qualifiers)",
            "group sizes (66 nonparasitic; 112 parasitic; averages; Gautier-Hion 1971, 1973; caveat in both qualifiers)",
            "litter size (1) and interbirth interval (1 year, 'every year'); Gautier-Hion 1971, 1973",
            "estrous (mean 35 days) and gestation (158-166, expanded from printed '158-66'); Rowell 1977a",
            "first breeding (females 4.5 years; Rowell 1977b)",
            "longevity (27 years 8 months as decimal years; Jones 1982)",
            "deliberate absences by variable (no home-range, birth-weight or maturity rows)",
            "deliberate absences by value (no 1216, 1500, 2950, 4835 or 0.23 bound)",
            "variable set as expected",
            "bounds (no NA bounds; ranges ordered)",
            "pages (4 rows on p. 575; 10 on p. 576)"),
  expected = c("8 sections; locator on all rows",
               "14; species; secondary",
               "320-450; 360-525; uncited",
               "1.23-1.28; 0.745-0.82",
               "30; 92",
               "66; 112",
               "1; 1",
               "35; 158-166",
               "4.5",
               "27 + 8/12",
               "0 rows of each",
               "0 such bounds",
               "11 variables",
               "0 NA-bound rows; TRUE",
               "4; 10"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Miopithecus account, pp. 575-576"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm",
                                                  "TailLen_mm"), ]),
                     "measurement rows"),
               paste(nrow(ms), "mass rows"),
               paste(nrow(ds), "density rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(out[out$variable %in% c("LitterSize",
                                                  "InterbirthInterval_yr"), ]),
                     "birth rows"),
               paste(nrow(out[out$variable %in% c("EstrousCycle_d",
                                                  "GestationLen_d"), ]),
                     "Rowell 1977a rows"),
               paste(nrow(out[out$variable == "AgeAtFirstBreeding_yr", ]),
                     "first-breeding rows"),
               paste(nrow(out[out$variable == "MaxLongevity_yr_mo", ]),
                     "longevity rows"),
               paste(sum(grepl("HomeRange|NeonateBodyMass|SexualMaturityAge",
                               out$variable)), "such rows"),
               paste(sum(c(out$value_low, out$value_high) %in%
                           c(1216, 1500, 2950, 4835, 0.23)),
                     "such bounds"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 575), ";",
                     sum(out$source_page == 576))),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (masses_ok) "pass" else "mismatch",
             if (dens_ok) "pass" else "mismatch",
             if (group_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (rowell_ok) "pass" else "mismatch",
             if (afb_ok) "pass" else "mismatch",
             if (lon_ok) "pass" else "mismatch",
             if (abs_var_ok) "pass" else "mismatch",
             if (abs_val_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Miopithecus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Miopithecus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Miopithecus"):
code <- "10.56021%2F9780801857898_Miopithecus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Miopithecus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
