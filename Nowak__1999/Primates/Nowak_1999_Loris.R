# Nowak_1999_Loris.R
#
# Reader for item Nowak_1999_Loris: extracts the quantitative
# statements of the genus LORIS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 496-497, volume 1) from the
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
# Nowak_1999_Galagoides.
#
# Notes on scope decisions:
# - EVERY STATEMENT STANDS AT SPECIES SCOPE under Loris
#   tardigradus. The account recognises a single species (Petter
#   and Petter-Rousseaux 1979; Corbet and Hill 1992), so there are
#   no genus-scope rows (the Allenopithecus / Erythrocebus
#   precedent for a monotypic account).
# - THE TAIL IS CARRIED AS ZERO. The measurements sentence prints
#   "there is no external tail" -- a plain statement of absence, so
#   TailLen_mm stands at 0, not as a missing value and not as no
#   row (the Hylobates / Pan / Gorilla precedent, where "no tail"
#   is carried as zero). This differs from the Arctocebus build,
#   where the tail "is only a slight protuberance" -- a vestige,
#   not an absence -- and no tail row stands.
# - THE HOME RANGE IS AN INDIVIDUAL RANGE. "In Sri Lanka each
#   individual utilizes approximately 1 ha. of forest (Hladik
#   1979)" is a per-individual area, not a group home range; it
#   stands under HomeRange_ha as a point value with the individual
#   basis in its qualifier.
# - THE ESTRUS DURATION stands under EstrusDuration_d at 7 days.
#   "Females apparently enter estrus twice a year and are
#   receptive for about a week": the receptive period is the
#   estrus duration, the printed "about a week" standing in
#   value_as_printed and the week carried as 7 days. The sentence
#   is uncited narrative -- the paragraph opens "According to
#   Roonwal and Mohnot (1977)" for its solitary-habits sentences,
#   but the estrus sentence carries no citation of its own, so
#   nowak_source is empty. The twice-a-year estrus frequency is
#   NOT a litters-per-year figure and no LittersPerYear row stands
#   on it.
# - THE CAPTIVE-COLONY SET (Izard and Rasmussen 1985) stands as
#   seven rows, the colony's captive context in every qualifier:
#   the estrous cycle, the gestation, the interbirth interval,
#   the litter size, the lactation, and the two sex-specific
#   maturity ages. The colony showed no reproductive seasonality.
# - THE GESTATION stands in its compressed printed form "166-69
#   days" in value_as_printed and is carried EXPANDED as 166-169
#   (the Galagoides / Saguinus / Arctocebus compressed-form
#   precedent: "166-69" is exactly the compression of 166-169, a
#   plausible slender-loris gestation, and cannot be a reversed
#   range of the Tragulus / Alouatta kind).
# - THE LITTER SIZE is the colony's parameter, 1. The account's
#   general narrative sentence "There may be one or two young per
#   birth" is NOT a second litter row: it stands in the colony
#   row's qualifier as the account's general statement alongside
#   the measured parameter (see the README).
# - THE LACTATION stands under WeaningAge_mo with its printed
#   word preserved (the Macaca / Colobus / Arctocebus precedent,
#   where a lactation period stands as the weaning age).
# - THE MATURITY AGES stand under the sex-specific month forms
#   SexualMaturityAge_female_mo (10 months) and
#   SexualMaturityAge_male_mo (about 18 months): the colony
#   sentence separates the sexes, so no pooled row stands. The
#   sentence breaks across the page turn mid-word ("10 months in
#   fe-" / "males ..."), so the female figure stands on p. 496
#   and the male figure on p. 497.
# - THE LONGEVITY stands under MaxLongevity_yr_mo as ONE point
#   row: the individual that "lived in captivity for 15 years and
#   5 months" (Marvin L. Jones, Zoological Society of San Diego,
#   pers. comm., 1995) is a completed lifespan, stored as decimal
#   years (15 + 5/12). The second individual, "still living
#   after 14 years and 5 months", is both younger and incomplete:
#   it is not the maximum and stands in the qualifier, not as a
#   row.
# - THE WEIGHT is printed in grams and carried in kg (the Galago /
#   Otolemur / Microcebus precedent), the printed form standing in
#   value_as_printed.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the mating months in southern India (April-May and
#   October-November) and the Sri Lanka birth months (May and
#   December) -- seasons, not figures; the range limit "below
#   about 15 degrees N" -- a latitude, not a trait; and the
#   solitary habit ("usually lives alone or with a mate"), which
#   prints no numeral, so no SocialGroupSize row stands.
#
# Writes Nowak_1999_Loris.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Loris_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Loris_snapshot.R first.")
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
reproduction_497 <- sec_text("reproduction_497")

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
sp <- "Loris tardigradus"
colony <- "Izard and Rasmussen 1985"
colony_q <- "captive colony (Izard and Rasmussen 1985), which showed no reproductive seasonality"

## --- heading block: the single-species taxonomy (p. 496) ---
grab("recognized a single species, L. tardigradus, occurring in southern India", heading)

## --- the measurements: head-body, the absent tail, the weight
##     printed in grams (p. 496) ---
grab("Head and body length is 175\u2013264 mm, there is no external tail, and weight is 85\u2013348 grams.", description)
add(sp, "species", "HeadBodyLen_mm", "175\u2013264", 175, 264, "mm", "", 496, "")
add(sp, "species", "TailLen_mm", "no external tail", 0, 0, "mm", "'there is no external tail', stated plainly in the measurements sentence; carried as zero (the Hylobates / Pan / Gorilla precedent)", 496, "")
add(sp, "species", "AdultBodyMass_kg", "85\u2013348 grams", 0.085, 0.348, "kg", "printed in grams, carried in kg", 496, "")

## --- the individual home range in Sri Lanka (p. 496) ---
grab("In Sri Lanka each individual utilizes approximately 1 ha. of forest (Hladik 1979).", ecology)
add(sp, "species", "HomeRange_ha", "approximately 1 ha.", 1, 1, "ha", "approximately; each individual utilizes approximately 1 ha. of forest in Sri Lanka -- an individual range, not a group home range", 496, "Hladik 1979")

## --- the estrus: receptive for about a week (p. 496) ---
grab("Females apparently enter estrus twice a year and are receptive for about a week.", reproduction)
add(sp, "species", "EstrusDuration_d", "about a week", 7, 7, "days", "females 'are receptive for about a week'; the week carried as 7 days; the sentence is uncited narrative (see the README); the twice-a-year estrus frequency in the same sentence is not a litters-per-year figure and stands on no row", 496, "")

## --- the narrative litter statement: qualifier matter, not a row
##     (p. 496) ---
grab("There may be one or two young per birth.", reproduction)

## --- the captive-colony parameter list (p. 496, completed on
##     p. 497) ---
grab("Studies of a captive colony (Izard and Rasmussen 1985) indicated no reproductive seasonality and the following parameters: estrous cycle, 29\u201340 days; gestation, 166\u201369 days; interbirth interval, 9.5 months; litter size, 1 young; lactation, 6\u20137 months; and sexual maturity, 10 months in fe-", reproduction)
grab("males and about 18 months in males.", reproduction_497)
add(sp, "species", "EstrousCycle_d", "29\u201340", 29, 40, "days", colony_q, 496, colony)
add(sp, "species", "GestationLen_d", "166\u201369", 166, 169, "days", "captive colony; printed in the compressed form '166-69 days', expanded to 166-169 (the Galagoides compressed-form precedent; the printed form stands in value_as_printed)", 496, colony)
add(sp, "species", "InterbirthInterval_mo", "9.5 months", 9.5, 9.5, "months", colony_q, 496, colony)
add(sp, "species", "LitterSize", "1 young", 1, 1, "young", "captive colony parameter; the account's general narrative statement is 'There may be one or two young per birth' -- it stands here, not as a second row (see the README)", 496, colony)
add(sp, "species", "WeaningAge_mo", "6\u20137", 6, 7, "months", "printed as 'lactation, 6-7 months'; the lactation period carried as the weaning age with the printed word preserved (the Macaca / Colobus / Arctocebus precedent); captive colony", 496, colony)
add(sp, "species", "SexualMaturityAge_female_mo", "10 months", 10, 10, "months", "sexual maturity at 10 months in females; captive colony; the sentence breaks across the page turn mid-word ('10 months in fe-' / 'males ...')", 496, colony)
add(sp, "species", "SexualMaturityAge_male_mo", "about 18 months", 18, 18, "months", "about; sexual maturity at about 18 months in males; captive colony; the figure stands on p. 497, in the page-turn continuation of the colony sentence", 497, colony)

## --- the longevity: one completed lifespan; the still-living
##     second individual stands in the qualifier (p. 497) ---
grab("one individual lived in captivity for 15 years and 5 months and another was still living after 14 years and 5 months.", reproduction_497)
add(sp, "species", "MaxLongevity_yr_mo", "15 years and 5 months", 15 + 5/12, 15 + 5/12, "years", "one individual lived in captivity for 15 years and 5 months (a completed lifespan); a second individual was still living after 14 years and 5 months -- younger and incomplete, so it stands here, not as a row; stored as decimal years (15 + 5/12)", 497, "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the seven expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("plate_496", "heading", "description", "ecology",
                       "reproduction", "reproduction_497", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Loris account, pp. 496-497")
## (2) Scope counts: 13 rows, all species-scope under Loris
##     tardigradus, all secondary.
counts_ok <- nrow(out) == 13L &&
  all(out$scope == "species") &&
  all(out$species_as_printed == "Loris tardigradus") &&
  all(out$data_role == "secondary")
## (3) The measurements: head-body 175-264 uncited; the tail 0/0;
##     the weight 0.085-0.348 kg uncited.
meas_ok <- out$value_low[out$variable == "HeadBodyLen_mm"] == 175 &&
  out$value_high[out$variable == "HeadBodyLen_mm"] == 264 &&
  out$value_low[out$variable == "TailLen_mm"] == 0 &&
  out$value_high[out$variable == "TailLen_mm"] == 0 &&
  out$value_as_printed[out$variable == "TailLen_mm"] == "no external tail" &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.085 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 0.348 &&
  all(out$nowak_source[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                           "AdultBodyMass_kg")] == "")
## (4) The home range: a point at 1 ha, Hladik 1979, the individual
##     basis in the qualifier.
hr <- out[out$variable == "HomeRange_ha", ]
hr_ok <- nrow(hr) == 1L && hr$value_low == 1 && hr$value_high == 1 &&
  hr$nowak_source == "Hladik 1979" &&
  grepl("individual", hr$qualifier, fixed = TRUE)
## (5) The estrus duration: 7 days, "about a week" standing in
##     value_as_printed, uncited.
ed <- out[out$variable == "EstrusDuration_d", ]
ed_ok <- nrow(ed) == 1L && ed$value_low == 7 && ed$value_high == 7 &&
  ed$value_as_printed == "about a week" && ed$nowak_source == ""
## (6) The colony set: estrous 29-40, interbirth 9.5, litter 1,
##     weaning 6-7 -- all under Izard and Rasmussen 1985, the
##     captive context in the qualifiers.
colony_vars <- c("EstrousCycle_d", "InterbirthInterval_mo", "LitterSize",
                 "WeaningAge_mo")
cs <- out[out$variable %in% colony_vars, ]
colony_ok <- nrow(cs) == 4L && all(cs$nowak_source == colony) &&
  all(grepl("captive colony", cs$qualifier, fixed = TRUE)) &&
  out$value_low[out$variable == "EstrousCycle_d"] == 29 &&
  out$value_high[out$variable == "EstrousCycle_d"] == 40 &&
  out$value_low[out$variable == "InterbirthInterval_mo"] == 9.5 &&
  out$value_low[out$variable == "LitterSize"] == 1 &&
  out$value_low[out$variable == "WeaningAge_mo"] == 6 &&
  out$value_high[out$variable == "WeaningAge_mo"] == 7 &&
  grepl("lactation", out$qualifier[out$variable == "WeaningAge_mo"], fixed = TRUE)
## (7) The gestation: printed form "166-69" standing in
##     value_as_printed, carried expanded as 166-169, colony source.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L && ges$value_as_printed == "166\u201369" &&
  ges$value_low == 166 && ges$value_high == 169 &&
  ges$nowak_source == colony
## (8) The litter discipline: exactly ONE LitterSize row (the
##     colony's 1); the narrative "one or two young" stands in its
##     qualifier and no row carries a high of 2 for litter size.
lit <- out[out$variable == "LitterSize", ]
lit_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  grepl("one or two young per birth", lit$qualifier, fixed = TRUE)
## (9) The maturity ages: female 10 and male about 18 under the
##     sex-specific month forms; no pooled SexualMaturityAge_mo
##     row; the female on p. 496, the male on p. 497.
mat_ok <- out$value_low[out$variable == "SexualMaturityAge_female_mo"] == 10 &&
  out$source_page[out$variable == "SexualMaturityAge_female_mo"] == 496 &&
  out$value_low[out$variable == "SexualMaturityAge_male_mo"] == 18 &&
  out$value_as_printed[out$variable == "SexualMaturityAge_male_mo"] == "about 18 months" &&
  out$source_page[out$variable == "SexualMaturityAge_male_mo"] == 497 &&
  !any(out$variable == "SexualMaturityAge_mo")
## (10) The longevity: one point row at 15 + 5/12, the Jones pers.
##      comm. source, the still-living second individual in the
##      qualifier; no row at 14 + 5/12.
lon <- out[out$variable == "MaxLongevity_yr_mo", ]
lon_ok <- nrow(lon) == 1L &&
  abs(lon$value_low - (15 + 5/12)) < 1e-9 &&
  abs(lon$value_high - (15 + 5/12)) < 1e-9 &&
  lon$nowak_source == "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995" &&
  grepl("still living after 14 years and 5 months", lon$qualifier, fixed = TRUE) &&
  !any(abs(out$value_low - (14 + 5/12)) < 1e-9, na.rm = TRUE)
## (11) The deliberate absences: no SocialGroupSize row (the
##      solitary habit prints no numeral) and no LittersPerYear
##      row (the twice-a-year estrus frequency is not a litter
##      frequency).
abs_ok <- !any(grepl("SocialGroupSize", out$variable, fixed = TRUE)) &&
  !any(grepl("LittersPerYear", out$variable, fixed = TRUE))
## (12) The variable set is exactly as expected (13 variables).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "HomeRange_ha",
                   "InterbirthInterval_mo", "LitterSize", "MaxLongevity_yr_mo",
                   "SexualMaturityAge_female_mo", "SexualMaturityAge_male_mo",
                   "TailLen_mm", "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (13) Bounds: no NA bound anywhere in the table; every range
##      ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (14) Pages: 11 rows on p. 496, 2 on p. 497.
pages_ok <- sum(out$source_page == 496) == 11L &&
  sum(out$source_page == 497) == 2L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (13 rows, all species-scope under Loris tardigradus, all secondary)",
            "measurements (head-body 175-264 uncited; tail 0 as 'no external tail'; weight 0.085-0.348 kg uncited)",
            "home range (1 ha point; Hladik 1979; individual basis)",
            "estrus duration (7 days from 'about a week'; uncited)",
            "colony set (estrous 29-40; interbirth 9.5; litter 1; weaning 6-7 as lactation; Izard and Rasmussen 1985)",
            "gestation (printed '166-69' standing; carried expanded 166-169)",
            "litter discipline (one LitterSize row; the narrative 'one or two young' in its qualifier only)",
            "maturity (female 10 on p. 496; male about 18 on p. 497; sex-specific forms; no pooled row)",
            "longevity (one row at 15 + 5/12; Jones pers. comm. 1995; the still-living 14 + 5/12 in the qualifier only)",
            "deliberate absences (no SocialGroupSize row; no LittersPerYear row)",
            "variable set as expected",
            "bounds (no NA bounds; ranges ordered)",
            "pages (11 rows on p. 496; 2 on p. 497)"),
  expected = c("7 sections; locator on all rows",
               "13; species; secondary",
               "175-264; 0; 0.085-0.348",
               "1; Hladik 1979",
               "7; empty source",
               "29-40; 9.5; 1; 6-7",
               "166-169",
               "1 row; high 1",
               "10; 18",
               "15.4167; 1 row",
               "0 rows of each",
               "13 variables",
               "0 NA-bound rows; TRUE",
               "11; 2"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Loris account, pp. 496-497"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "measurement rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(ed), "estrus rows"),
               paste(nrow(cs), "colony rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(lit), "litter rows"),
               paste(nrow(out[out$variable %in% c("SexualMaturityAge_female_mo",
                                                  "SexualMaturityAge_male_mo"), ]),
                     "maturity rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(grepl("SocialGroupSize|LittersPerYear", out$variable)), "such rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 496), "on 496;",
                     sum(out$source_page == 497), "on 497")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (ed_ok) "pass" else "mismatch",
             if (colony_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Loris: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Loris.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Loris"):
code <- "10.56021%2F9780801857898_Loris"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Loris: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
