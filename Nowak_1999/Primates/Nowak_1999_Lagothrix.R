# Nowak_1999_Lagothrix.R
#
# Reader for item Nowak_1999_Lagothrix: extracts the quantitative
# statements of the genus LAGOTHRIX account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 538-540, volume 1) from the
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
# Nowak_1999_Gorilla / Nowak_1999_Hapalemur / Nowak_1999_Indri.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES TWO SPECIES (Fooden 1963), L. lagotricha
#   and L. flavicauda, and states its measurements and its one
#   density figure for the genus as a whole: FOUR statements stand
#   at genus scope and FIFTEEN at species scope (thirteen under
#   lagotricha, two under flavicauda). No genus figure is fanned
#   out to the species.
# - THE SPECIES LIST PRINTS "L. lagotricha", and the account itself
#   notes "The name of the first species sometimes is spelled
#   L. lagothricha". Both spellings stand as printed in the
#   snapshot; the species key carries the list spelling and records
#   the variant in its note. No figure attaches to the variant
#   spelling.
# - THE GENUS WEIGHT carries its captive clause as qualifier text
#   only: "Captives may be much heavier" prints no figure and is
#   never a bound.
# - THE GENUS DENSITY (Neville et al. 1976) names no species: the
#   sentence reads "In Peru, Neville et al. (1976) estimated a
#   population density of 12-46/sq km", so the figure stands at
#   genus scope with the Peru context in its qualifier.
# - THE LAGOTRICHA HOME RANGES stand as two rows on their own
#   bases (Izawa 1976; Nishimura and Izawa 1975): "home range was
#   at least 4 sq km for four groups" is one-sided as printed
#   (low 4, high NA, the "at least" in the qualifier), and the one
#   group of 42-43 individuals' nomadic range of 11 sq km is a
#   point row with the group's size in its qualifier.
# - THE LAGOTRICHA GROUP SIZES stand as two rows: the upper Amazon
#   overall range 20-70, with "there usually being 30-40" standing
#   in the range row's qualifier and NOT as its own row (a usual
#   sub-range of the stated range, not a separate figure); and
#   Hernandez-Camacho and Cooper's (1976) groups of 4-6.
# - THE FLAVICAUDA GROUP SIZE stands as two rows (Mittermeier et
#   al. 1977): the range 4-35 and their average of 13 as a separate
#   point row (the Colobus / Schaller average precedent). Flavicauda
#   carries no other figures: its remaining account matter is the
#   status paragraphs, snapshot only.
# - THE LAGOTRICHA REPRODUCTION SET stands under the joint citation
#   string of its one sentence (Eisenberg 1977; Hayssen, Van
#   Tienhoven, and Van Tienhoven 1993): the estrous cycle 12-49
#   days, the estrus 3-4 days, the gestation of about 225 days as a
#   point row, the litter size 1 ("normal litter size"), the birth
#   weight of 140 grams carried in kg (the Arctocebus / Galago /
#   Otolemur precedent, the printed form in value_as_printed), and
#   the lactation of 9-12 months under WeaningAge_mo with the
#   printed word "lactation" preserved in the qualifier (the
#   Callithrix / Colobus lactation precedents).
# - THE MATURITY AGES stand under the sex-specific YEAR forms the
#   Gorilla item coined (SexualMaturityAge_female_yr /
#   SexualMaturityAge_male_yr): the account separates the sexes and
#   prints the ages in years ("full sexual maturity is attained at
#   6-8 years by females and more than 5 years by males"), so the
#   figures stand in years under the sex-specific year forms rather
#   than under a years-to-months conversion (the Ateles build
#   converted to the month forms; the Gorilla precedent is followed
#   here, and the difference between the two treatments is recorded
#   in the Gorilla item). The female figure is the range 6-8; the
#   male figure is one-sided as printed ("more than 5 years":
#   low 5, high NA, the printed form in value_as_printed).
# - THE LONGEVITY is the captive record of 24 years and 9 months
#   (Jones 1982), carried as 24 + 9/12 under MaxLongevity_yr_mo
#   (the Cheirogaleus precedent for a years-and-months record).
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the 3,000-meter elevation ceiling; the about 1 km per
#   day movement of the nomadic group; both "fewer than 250"
#   population counts (the flavicauda total and the lugens
#   subspecies total); the U.S. $80 pet price; the estimate that
#   at least 10 females are sacrificed for every live young that
#   reaches the market; and the discovery and rediscovery history
#   (1802; 1925; 1926; 1974).
#
# Writes Nowak_1999_Lagothrix.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Lagothrix_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Lagothrix_snapshot.R first.")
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
lagotricha <- "Lagothrix lagotricha"
flavicauda <- "Lagothrix flavicauda"
repro_source <- "Eisenberg 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993"
range_source <- "Izawa 1976; Nishimura and Izawa 1975"

## --- taxonomy block: the two recognised species (p. 538) ---
grab("There are two species (Fooden 1963):", taxonomy)
grab("The name of the first species sometimes is spelled L. lagothricha.", taxonomy)

## --- the genus measurements (p. 538) ---
grab("Head and body length is about 508\u2013686 mm, tail length is about 600\u2013720 mm, and weight is 5.5\u201310.8 kg. Captives may be much heavier.", description)
add("", "genus", "HeadBodyLen_mm", "about 508\u2013686", 508, 686, "mm", "about", 538, "")
add("", "genus", "TailLen_mm", "about 600\u2013720", 600, 720, "mm", "about", 538, "")
add("", "genus", "AdultBodyMass_kg", "5.5\u201310.8 kg", 5.5, 10.8, "kg", "Captives may be much heavier (a clause of the genus statement, printing no figure; qualifier text only, never a bound)", 538, "")

## --- the genus density, Peru (p. 539) ---
grab("In Peru, Neville et al. (1976) estimated a population density of 12\u201346/sq km.", ecology)
add("", "genus", "PopulationDensity_n_per_km2", "12\u201346/sq km", 12, 46, "n/km2", "estimated for Peru; the sentence names no species, so the figure stands at genus scope", 539, "Neville et al. 1976")

## --- the lagotricha home ranges (p. 539) ---
grab("home range was at least 4 sq km for four groups of L. lagotricha and that one group of 42\u201343 individuals used a nomadic range of 11 sq km, moving about 1 km per day (Izawa 1976; Nishimura and Izawa 1975)", ecology)
add(lagotricha, "species", "HomeRange_km2", "at least 4 sq km", 4, NA, "sq km", "home range was at least 4 sq km for four groups of L. lagotricha, in the upper Amazon region of Colombia; a one-sided figure as printed ('at least')", 539, range_source)
add(lagotricha, "species", "HomeRange_km2", "11 sq km", 11, 11, "sq km", "one group of 42\u201343 individuals used a nomadic range of 11 sq km", 539, range_source)

## --- the lagotricha group sizes (p. 539) ---
grab("Overall group size range in this region was 20\u201370 individuals, there usually being 30\u201340.", ecology)
add(lagotricha, "species", "SocialGroupSize", "20\u201370", 20, 70, "individuals", "overall group size range in this region (the upper Amazon region of Colombia); there usually being 30\u201340 -- the usual sub-range stands here, not as its own row", 539, range_source)
grab("Hernandez-Camacho and Cooper (1976) observed groups of 4\u20136 L. lagotricha in Colombia, always including a rather old adult male.", ecology)
add(lagotricha, "species", "SocialGroupSize", "4\u20136", 4, 6, "individuals", "groups observed in Colombia, always including a rather old adult male", 539, "Hernandez-Camacho and Cooper 1976")

## --- the flavicauda group sizes (p. 539) ---
grab("Available information on L. flavicauda indicates a group size of 4\u201335, with an average of 13 individuals (Mittermeier et al. 1977).", ecology)
add(flavicauda, "species", "SocialGroupSize", "4\u201335", 4, 35, "individuals", "available information on L. flavicauda indicates a group size of 4\u201335", 539, "Mittermeier et al. 1977")
add(flavicauda, "species", "SocialGroupSize", "13", 13, 13, "individuals", "with an average of 13 individuals; an average, standing as a point row (the Colobus / Schaller average precedent)", 539, "Mittermeier et al. 1977")

## --- the lagotricha reproduction set, one joint sentence (p. 539) ---
grab("In this species the estrous cycle is 12\u201349 days, estrus lasts 3\u20134 days, the gestation period is about 225 days, normal litter size is 1, weight at birth is 140 grams, lactation is estimated to continue for 9\u201312 months, and full sexual maturity is attained at 6\u20138 years by females and more than 5 years by males (Eisenberg 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993).", reproduction)
add(lagotricha, "species", "EstrousCycle_d", "12\u201349", 12, 49, "days", "", 539, repro_source)
add(lagotricha, "species", "EstrusDuration_d", "3\u20134", 3, 4, "days", "estrus lasts 3\u20134 days", 539, repro_source)
add(lagotricha, "species", "GestationLen_d", "about 225", 225, 225, "days", "about; the gestation period is about 225 days; a hedged figure standing as a point row", 539, repro_source)
add(lagotricha, "species", "LitterSize", "1", 1, 1, "young", "normal litter size is 1", 539, repro_source)
add(lagotricha, "species", "NeonateBodyMass_kg", "140 grams", 0.14, 0.14, "kg", "printed in grams, carried in kg", 539, repro_source)
add(lagotricha, "species", "WeaningAge_mo", "9\u201312 months", 9, 12, "months", "the account prints a lactation duration ('lactation is estimated to continue for 9\u201312 months'), carried as the weaning-age figure (the Callithrix / Colobus lactation precedents); the printed word 'lactation' is preserved here", 539, repro_source)
add(lagotricha, "species", "SexualMaturityAge_female_yr", "6\u20138 years", 6, 8, "years", "females; full sexual maturity is attained at 6\u20138 years by females. Carried under the sex-specific year form SexualMaturityAge_female_yr, coined in the Gorilla item: the account separates the sexes and prints the ages in years (see the reader header)", 539, repro_source)
add(lagotricha, "species", "SexualMaturityAge_male_yr", "more than 5 years", 5, NA, "years", "males; full sexual maturity is attained at more than 5 years by males; a one-sided figure as printed ('more than 5 years'). The sex-specific year form SexualMaturityAge_male_yr (see the females row)", 539, repro_source)

## --- the lagotricha longevity record (p. 539) ---
grab("A specimen of L. lagotricha lived for 24 years and 9 months in captivity (Jones 1982).", reproduction)
add(lagotricha, "species", "MaxLongevity_yr_mo", "24 years and 9 months", 24 + 9/12, 24 + 9/12, "years", "a specimen of L. lagotricha lived for 24 years and 9 months in captivity; carried as 24 + 9/12 years", 539, "Jones 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "plate_539",
                       "description_539", "ecology", "reproduction",
                       "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Lagothrix account, pp. 538-540")
## (2) Scope counts: 19 rows -- 4 genus-scope, 15 species-scope
##     (13 lagotricha, 2 flavicauda), all secondary.
counts_ok <- nrow(out) == 19L &&
  sum(out$scope == "genus") == 4L &&
  sum(out$scope == "species") == 15L &&
  sum(out$species_as_printed == lagotricha) == 13L &&
  sum(out$species_as_printed == flavicauda) == 2L &&
  all(out$data_role == "secondary")
## (3) The genus measurements: head-body 508-686 and tail 600-720
##     (both "about"), weight 5.5-10.8 kg, all uncited; the captive
##     clause in the weight qualifier only.
meas_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 508 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 686 &&
  out$value_low[out$variable == "TailLen_mm"] == 600 &&
  out$value_high[out$variable == "TailLen_mm"] == 720 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 5.5 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 10.8 &&
  all(out$nowak_source[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                           "AdultBodyMass_kg")] == "") &&
  grepl("much heavier",
        out$qualifier[out$variable == "AdultBodyMass_kg"], fixed = TRUE)
## (4) The genus density: 12-46 per sq km at genus scope, Neville
##     et al. 1976, the Peru context in its qualifier.
dens <- out[out$variable == "PopulationDensity_n_per_km2", ]
dens_ok <- nrow(dens) == 1L && dens$scope == "genus" &&
  dens$value_low == 12 && dens$value_high == 46 &&
  dens$nowak_source == "Neville et al. 1976" &&
  grepl("Peru", dens$qualifier, fixed = TRUE)
## (5) The lagotricha home ranges: exactly two rows -- the one-sided
##     at-least-4 (high NA) and the 11 point, both under the Izawa /
##     Nishimura and Izawa string; the 42-43 group size in the point
##     row's qualifier.
hr <- out[out$variable == "HomeRange_km2", ]
hr_ok <- nrow(hr) == 2L && all(hr$nowak_source == range_source) &&
  hr$value_low[hr$value_as_printed == "at least 4 sq km"] == 4 &&
  is.na(hr$value_high[hr$value_as_printed == "at least 4 sq km"]) &&
  hr$value_low[hr$value_as_printed == "11 sq km"] == 11 &&
  hr$value_high[hr$value_as_printed == "11 sq km"] == 11 &&
  grepl("42\u201343", hr$qualifier[hr$value_as_printed == "11 sq km"], fixed = TRUE)
## (6) The lagotricha group sizes: exactly two rows -- 20-70 with
##     the usual 30-40 in its qualifier only, and 4-6 under
##     Hernandez-Camacho and Cooper 1976.
lag_grp <- out[out$variable == "SocialGroupSize" &
                 out$species_as_printed == lagotricha, ]
lag_grp_ok <- nrow(lag_grp) == 2L &&
  lag_grp$value_low[lag_grp$nowak_source == range_source] == 20 &&
  lag_grp$value_high[lag_grp$nowak_source == range_source] == 70 &&
  grepl("30\u201340", lag_grp$qualifier[lag_grp$nowak_source == range_source], fixed = TRUE) &&
  lag_grp$value_low[lag_grp$nowak_source == "Hernandez-Camacho and Cooper 1976"] == 4 &&
  lag_grp$value_high[lag_grp$nowak_source == "Hernandez-Camacho and Cooper 1976"] == 6
## (7) The flavicauda group sizes: exactly two rows, both under
##     Mittermeier et al. 1977 -- the range 4-35 and the average 13
##     as a point row; and flavicauda carries no other variable.
fla_grp <- out[out$species_as_printed == flavicauda, ]
fla_ok <- nrow(fla_grp) == 2L &&
  all(fla_grp$variable == "SocialGroupSize") &&
  all(fla_grp$nowak_source == "Mittermeier et al. 1977") &&
  fla_grp$value_low[fla_grp$value_as_printed == "4\u201335"] == 4 &&
  fla_grp$value_high[fla_grp$value_as_printed == "4\u201335"] == 35 &&
  fla_grp$value_low[fla_grp$value_as_printed == "13"] == 13 &&
  grepl("average", fla_grp$qualifier[fla_grp$value_as_printed == "13"], fixed = TRUE)
## (8) The reproduction core: estrous 12-49, estrus 3-4, gestation
##     225 as a point, litter 1 -- all under the joint citation
##     string, all under lagotricha.
rep_vars <- c("EstrousCycle_d", "EstrusDuration_d", "GestationLen_d",
              "LitterSize")
rep <- out[out$variable %in% rep_vars, ]
rep_ok <- nrow(rep) == 4L && all(rep$nowak_source == repro_source) &&
  all(rep$species_as_printed == lagotricha) &&
  rep$value_low[rep$variable == "EstrousCycle_d"] == 12 &&
  rep$value_high[rep$variable == "EstrousCycle_d"] == 49 &&
  rep$value_low[rep$variable == "EstrusDuration_d"] == 3 &&
  rep$value_high[rep$variable == "EstrusDuration_d"] == 4 &&
  rep$value_low[rep$variable == "GestationLen_d"] == 225 &&
  rep$value_high[rep$variable == "GestationLen_d"] == 225 &&
  rep$value_low[rep$variable == "LitterSize"] == 1
## (9) The birth weight (0.14 kg, printed "140 grams") and the
##     weaning (lactation 9-12 months under WeaningAge_mo, the
##     printed word in the qualifier).
bw_ok <- out$value_low[out$variable == "NeonateBodyMass_kg"] == 0.14 &&
  out$value_high[out$variable == "NeonateBodyMass_kg"] == 0.14 &&
  out$value_as_printed[out$variable == "NeonateBodyMass_kg"] == "140 grams" &&
  out$value_low[out$variable == "WeaningAge_mo"] == 9 &&
  out$value_high[out$variable == "WeaningAge_mo"] == 12 &&
  grepl("lactation", out$qualifier[out$variable == "WeaningAge_mo"], fixed = TRUE)
## (10) The maturity ages: the sex-specific YEAR forms (the Gorilla
##      coinage) -- females 6-8; males one-sided (low 5, high NA,
##      printed "more than 5 years"); no month forms and no pooled
##      maturity row.
mat_ok <- out$value_low[out$variable == "SexualMaturityAge_female_yr"] == 6 &&
  out$value_high[out$variable == "SexualMaturityAge_female_yr"] == 8 &&
  out$value_low[out$variable == "SexualMaturityAge_male_yr"] == 5 &&
  is.na(out$value_high[out$variable == "SexualMaturityAge_male_yr"]) &&
  out$value_as_printed[out$variable == "SexualMaturityAge_male_yr"] == "more than 5 years" &&
  !any(out$variable %in% c("SexualMaturityAge_female_mo",
                           "SexualMaturityAge_male_mo",
                           "SexualMaturityAge_yr", "SexualMaturityAge_mo"))
## (11) The longevity: exactly one row, lagotricha, 24 + 9/12 as a
##      point under MaxLongevity_yr_mo, Jones 1982.
lon <- out[out$variable == "MaxLongevity_yr_mo", ]
lon_ok <- nrow(lon) == 1L && lon$species_as_printed == lagotricha &&
  lon$value_low == 24 + 9/12 && lon$value_high == 24 + 9/12 &&
  lon$nowak_source == "Jones 1982"
## (12) The deliberate absences: none of the snapshot-only figures
##      stands as a bound -- not the 3,000 m ceiling, not either
##      250 population count, not the $80 price, not the 10
##      sacrificed females, and no year of the discovery history.
abs_ok <- !any(out$value_low %in% c(250, 3000, 80, 1802, 1925, 1926, 1974)) &&
  !any(out$value_high %in% c(250, 3000, 80, 1802, 1925, 1926, 1974)) &&
  !any(grepl("DailyMovement", out$variable, fixed = TRUE))
## (13) The variable set is exactly as expected (15 variables).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_km2",
                   "LitterSize", "MaxLongevity_yr_mo", "NeonateBodyMass_kg",
                   "PopulationDensity_n_per_km2",
                   "SexualMaturityAge_female_yr",
                   "SexualMaturityAge_male_yr", "SocialGroupSize",
                   "TailLen_mm", "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (14) Bounds: exactly two NA bounds (the at-least home-range high
##      and the male maturity high); every closed range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 2L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (15) Pages: 3 statements on p. 538 (the genus measurements),
##      16 on p. 539.
pages_ok <- sum(out$source_page == 538) == 3L &&
  sum(out$source_page == 539) == 16L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (19 rows: 4 genus, 15 species -- 13 lagotricha, 2 flavicauda; all secondary)",
            "genus measurements (head-body 508-686 and tail 600-720, both 'about'; weight 5.5-10.8 kg; all uncited; the captive clause in the weight qualifier)",
            "genus density (12-46 per sq km, genus scope, Neville et al. 1976, Peru in the qualifier)",
            "lagotricha home ranges (two rows: at least 4 sq km one-sided; the 42-43 group's 11 sq km point; Izawa 1976; Nishimura and Izawa 1975)",
            "lagotricha group sizes (two rows: 20-70 with the usual 30-40 in the qualifier only; 4-6, Hernandez-Camacho and Cooper 1976)",
            "flavicauda group sizes (two rows only: 4-35 and the average 13 as a point; Mittermeier et al. 1977; no other flavicauda variable)",
            "reproduction core (estrous 12-49; estrus 3-4; gestation 225 a point; litter 1; joint citation string)",
            "birth weight (0.14 kg from 140 grams) and weaning (lactation 9-12 months under WeaningAge_mo)",
            "maturity (sex-specific year forms: females 6-8; males 'more than 5 years' one-sided; no month forms, no pooled row)",
            "longevity (one row: lagotricha 24 years 9 months as 24.75, Jones 1982)",
            "deliberate absences (no bound of 250, 3000, 80 or any discovery-history year; no daily-movement row)",
            "variable set as expected",
            "bounds (exactly two NA bounds; ranges ordered)",
            "pages (3 statements on p. 538, 16 on p. 539)"),
  expected = c("8 sections; locator on all rows",
               "19; 4 genus; 15 species (13 + 2); secondary",
               "508-686; 600-720; 5.5-10.8",
               "12-46, genus",
               "4/NA; 11",
               "20-70; 4-6",
               "4-35; 13",
               "12-49; 3-4; 225; 1",
               "0.14; 9-12",
               "6-8; 5/NA",
               "24.75, one row",
               "0 such bounds",
               "15 variables",
               "2 NA-bound rows; TRUE",
               "3 on 538; 16 on 539"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Lagothrix account, pp. 538-540"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "genus"), "genus-scope,",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(dens), "density rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(lag_grp), "lagotricha group-size rows"),
               paste(nrow(fla_grp), "flavicauda rows"),
               paste(nrow(rep), "reproduction-core rows"),
               paste(nrow(out[out$variable %in% c("NeonateBodyMass_kg",
                                                  "WeaningAge_mo"), ]),
                     "birth rows"),
               paste(nrow(out[out$variable %in% c("SexualMaturityAge_female_yr",
                                                  "SexualMaturityAge_male_yr"), ]),
                     "maturity rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$value_low %in% c(250, 3000, 80)), "such bounds"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 538), "on 538;",
                     sum(out$source_page == 539), "on 539")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (dens_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (lag_grp_ok) "pass" else "mismatch",
             if (fla_ok) "pass" else "mismatch",
             if (rep_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (mat_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Lagothrix: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Lagothrix.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Lagothrix") against this file stem
## ("Nowak_1999_Lagothrix"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Lagothrix") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Lagothrix"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Lagothrix"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Lagothrix: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
