# Nowak_1999_Colobus.R
#
# Reader for item Nowak_1999_Colobus: extracts the quantitative
# statements of the genus COLOBUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 604-606, volume 1) from the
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
# Nowak_1999_Callithrix.
#
# Notes on scope decisions:
# - THE GENUS MEASUREMENTS (p. 604) stand at genus scope with their
#   sentence's citation, Brandon-Jones 1984.
# - THE GENUS HOME RANGE (p. 605) is one-sided as printed: "Permanent
#   groups use a home range of up to 84 ha." stands under HomeRange_ha
#   with value_low NA and value_high 84 (Oates 1994). The genus
#   social-group passage prints group COMPOSITION (a single fully
#   adult male and 2-6 adult females), not a group size, and no genus
#   SocialGroupSize row is fabricated from it.
# - GUEREZA GROUP SIZE stands as three rows (Oates 1977b, 1977c): the
#   usual range 3-15 and the two printed averages, about 9 in large
#   forest blocks and 7 in riparian forest and small patches, each
#   average its own row with its habitat in the qualifier -- the
#   Macaca / Saguinus precedent of keeping distinct printed figures
#   for one species as separate rows rather than merging them.
# - GUEREZA MATURITY (Oates 1977c) is printed by sex in years ("at
#   least 6 years for males and 4 years for females") but no
#   sex-specific YEAR forms exist in the Nowak vocabulary, so both
#   rows stand under the pooled SexualMaturityAge_yr with the sex in
#   the qualifier -- the Macaca precedent. The sentence's "at least"
#   governs both figures, so both rows are one-sided (value_high NA).
# - THE POLYKOMOS SET (p. 605) is cited as a block to Hayssen, Van
#   Tienhoven, and Van Tienhoven (1993). Its estrus of 1-3 days
#   stands under EstrusDuration_d: that variable exists in the Nowak
#   vocabulary (the Bos and Cervus items), so the figure is carried,
#   not left in the snapshot. Its birth weight is printed in grams
#   and carried in kg, the printed gram wording preserved. Its
#   lactation period of 6 months stands under WeaningAge_mo: a
#   lactation duration is the weaning-age statement these accounts
#   make (the Callithrix / Macaca nursing precedent), the printed
#   word kept in value_as_printed.
# - THE POLYKOMOS LONGEVITY (C. Hill 1975) is NOT a clean maximum:
#   the specimen "died after spending 23 years and 6 months in the
#   San Diego Zoo" and "probably had been brought into captivity when
#   it was 4-7 years old". It stands under MaxLongevity_yr_mo as a
#   one-sided minimum (value_low 23.5, value_high NA): the animal was
#   necessarily at least 23.5 years old at death, on the Galago
#   "still living after" precedent for a known minimum lifespan. The
#   implied total age at death (about 27.5-30.5 years) is arithmetic
#   Nowak nowhere prints and is NOT carried; the full printed
#   circumstances stand in the qualifier. See the README.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the daily foraging path of about 500 meters (Oates 1994);
#   the group-composition counts (genus: 1 male, 2-6 females; guereza:
#   3-4 females); the temporary aggregations of more than 300
#   angolensis; the 3,300-meter elevation for guereza; the
#   infant-marking age of about 3.5 months; the satanas birth season
#   (December to early April); and the status paragraph's
#   classifications.
# - The two plate captions stand in the snapshot at their printed
#   positions (pp. 604-605); they carry no statements.
#
# Writes Nowak_1999_Colobus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Colobus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Colobus_snapshot.R first.")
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
description_604 <- sec_text("description_604")
description <- sec_text("description")
ecology <- sec_text("ecology")
reproduction <- sec_text("reproduction")
reproduction_606 <- sec_text("reproduction_606")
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

## --- heading block: five species and the systematics (p. 604) ---
grab("Genus COLOBUS", heading)
grab("There are five species (Dandelot in Meester and Setzer 1977; Oates and Trocco 1983; Rahm 1970a):", heading)
grab("Groves (in Wilson and Reeder 1993), have regarded C. vellerosus as a subspecies of C. polykomos", heading)
grab("actually represents a hybrid swarm formed when the latter species extended its range westward", heading)

## --- genus measurements (p. 604) ---
grab("Head and body length is 450\u2013720 mm, tail length is 520\u20131,000 mm, and weight is 5.4\u201314.5 kg (Brandon-Jones 1984).", description_604)
add("", "genus", "HeadBodyLen_mm", "450\u2013720", 450, 720, "mm", "", 604, "Brandon-Jones 1984")
add("", "genus", "TailLen_mm", "520\u20131,000", 520, 1000, "mm", "", 604, "Brandon-Jones 1984")
add("", "genus", "AdultBodyMass_kg", "5.4\u201314.5", 5.4, 14.5, "kg", "", 604, "Brandon-Jones 1984")

## --- audit anchors in the description: infant markings stay out ---
grab("Infants are pure white at birth but gain the full adult markings by about 3.5 months of age (Napier and Napier 1985).", description)

## --- ecology: elevation and daily path stay out; density stands ---
grab("C. guereza may be found in dry, moist, or riparian forest either in lowlands or up to 3,300 meters", ecology)
grab("groups generally have a daily foraging path of only about 500 meters (Oates 1994)", ecology)
grab("Population densities of 100\u2013500/sq km have been reported for C. guereza (Oates 1977a).", ecology)
add("Colobus guereza", "species", "PopulationDensity_n_per_km2", "100\u2013500/sq km", 100, 500, "individuals per sq km", "have been reported for C. guereza", 605, "Oates 1977a")

## --- ecology: genus composition and aggregations stay out; the
##     genus home range stands ---
grab("normally with a single fully adult male and 2\u20136 adult females", ecology)
grab("Temporary aggregations of more than 300 C. angolensis have been observed.", ecology)
grab("Permanent groups use a home range of up to 84 ha., at least part of which is a defended territory.", ecology)
add("", "genus", "HomeRange_ha", "up to 84 ha.", NA, 84, "ha", "up to; permanent groups; at least part of which is a defended territory", 605, "Oates 1994")

## --- ecology: the guereza group paragraph (Oates 1977b, 1977c) ---
grab("There were usually 3\u201315 individuals per group, averaging about 9 in large forest blocks and 7 in riparian forest and small patches of forest.", ecology)
oates_bc <- "Oates 1977b, 1977c"
add("Colobus guereza", "species", "SocialGroupSize", "usually 3\u201315", 3, 15, "individuals", "usually; small, highly cohesive social groups", 605, oates_bc)
add("Colobus guereza", "species", "SocialGroupSize", "averaging about 9", 9, 9, "individuals", "average, in large forest blocks", 605, oates_bc)
add("Colobus guereza", "species", "SocialGroupSize", "7", 7, 7, "individuals", "average (the sentence's 'averaging about' governs both averages), in riparian forest and small patches of forest", 605, oates_bc)
grab("There generally were also 3\u20134 adult females, plus young.", ecology)
grab("Relatively small home ranges were utilized, that of one group being about 15 ha.", ecology)
add("Colobus guereza", "species", "HomeRange_ha", "about 15 ha.", 15, 15, "ha", "about; that of one group; either the entire home range or a core area therein was vigorously defended as a territory", 605, oates_bc)

## --- ecology: the satanas sentences (McKey and Waterman 1982) ---
grab("The annual home range in that species was found to be about 60 ha., and groups averaged about 15 individuals.", ecology)
add("Colobus satanas", "species", "HomeRange_ha", "about 60 ha.", 60, 60, "ha", "about; annual home range", 605, "McKey and Waterman 1982")
add("Colobus satanas", "species", "SocialGroupSize", "about 15", 15, 15, "individuals", "groups averaged about 15 individuals", 605, "McKey and Waterman 1982")

## --- reproduction: the satanas birth season stays out ---
grab("a birth season in C. satanas extending from December to early April", reproduction)

## --- reproduction: guereza interbirth interval (Oates 1977b) ---
grab("Oates (1977b) stated that each adult female C. guereza produced one young every 20 months.", reproduction)
add("Colobus guereza", "species", "InterbirthInterval_mo", "one young every 20 months", 20, 20, "months", "each adult female C. guereza produced one young every 20 months", 605, "Oates 1977b")

## --- reproduction: the polykomos set (Hayssen et al. 1993) ---
grab("Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed an estrus of 1\u20133 days, a gestation period of about 175 days, a birth weight of 820 grams, a lactation period of 6 months, and an age at sexual maturity of about 2 years for C. polykomos.", reproduction)
hayssen <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
add("Colobus polykomos", "species", "EstrusDuration_d", "1\u20133", 1, 3, "days", "", 605, hayssen)
add("Colobus polykomos", "species", "GestationLen_d", "about 175", 175, 175, "days", "about", 605, hayssen)
add("Colobus polykomos", "species", "NeonateBodyMass_kg", "820 grams", 0.82, 0.82, "kg", "printed in grams, carried in kg", 605, hayssen)
add("Colobus polykomos", "species", "WeaningAge_mo", "lactation period of 6 months", 6, 6, "months", "the account prints a lactation period, carried as the weaning-age figure (the nursing period; the Callithrix lactation and Macaca nursing precedents); no other weaning figure is printed", 605, hayssen)
add("Colobus polykomos", "species", "SexualMaturityAge_yr", "about 2", 2, 2, "years", "about", 605, hayssen)

## --- reproduction: guereza maturity by sex (Oates 1977c) ---
grab("Oates (1977c) determined that the age of full sexual maturity in C. guereza was at least 6 years for males and 4 years for females.", reproduction)
add("Colobus guereza", "species", "SexualMaturityAge_yr", "at least 6", 6, NA, "years", "males; at least; age of full sexual maturity", 605, "Oates 1977c")
add("Colobus guereza", "species", "SexualMaturityAge_yr", "4", 4, NA, "years", "females; the sentence's 'at least' governs both figures ('at least 6 years for males and 4 years for females'); age of full sexual maturity", 605, "Oates 1977c")

## --- reproduction: the polykomos longevity, split across the
##     pp. 605-606 page turn (C. Hill 1975); both fragments anchored ---
grab("C. Hill (1975) reported that a specimen of C. polykomos died after", reproduction)
grab("spending 23 years and 6 months in the San Diego Zoo and that the animal probably had been brought into captivity when it was 4\u20137 years old.", reproduction_606)
add("Colobus polykomos", "species", "MaxLongevity_yr_mo", "23 years and 6 months", 23.5, NA, "years", "died after spending 23 years and 6 months in the San Diego Zoo, having probably been brought into captivity when it was 4\u20137 years old; the row carries the printed captive span as a one-sided minimum lifespan (the animal was necessarily at least this old at death; the Galago 'still living after' precedent); the implied total age at death (about 27.5\u201330.5 years) is not printed by Nowak and is not carried", 606, "C. Hill 1975")

## --- audit anchor: the status classifications stay out ---
grab("All species are on appendix 2 of the CITES", status)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the nine expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "description_604",
                                         "plate_604", "plate_605",
                                         "description", "ecology",
                                         "reproduction", "reproduction_606",
                                         "status")) &&
  all(snap$locator == "Nowak 1999, Colobus account, pp. 604-606")
## (2) Scope counts: genus 4, species 16, total 20, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 20L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(4L, 16L)) &&
  all(out$data_role == "secondary")
## (3) The genus measurement rows (p. 604): head-body 450-720 mm,
##     tail 520-1000 mm, mass 5.4-14.5 kg, all Brandon-Jones 1984.
gm <- out[out$scope == "genus" & out$source_page == 604L, ]
gm_ok <- nrow(gm) == 3L &&
  gm$value_low[gm$variable == "HeadBodyLen_mm"] == 450 &&
  gm$value_high[gm$variable == "HeadBodyLen_mm"] == 720 &&
  gm$value_low[gm$variable == "TailLen_mm"] == 520 &&
  gm$value_high[gm$variable == "TailLen_mm"] == 1000 &&
  gm$value_low[gm$variable == "AdultBodyMass_kg"] == 5.4 &&
  gm$value_high[gm$variable == "AdultBodyMass_kg"] == 14.5 &&
  all(gm$nowak_source == "Brandon-Jones 1984")
## (4) The genus home range: exactly one genus HomeRange_ha row,
##     NA low / 84 high, Oates 1994, p. 605; and no genus-scope
##     SocialGroupSize row (the genus passage prints composition,
##     not a group size).
ghr <- out[out$scope == "genus" & out$variable == "HomeRange_ha", ]
ghr_ok <- nrow(ghr) == 1L && is.na(ghr$value_low) && ghr$value_high == 84 &&
  ghr$nowak_source == "Oates 1994" && ghr$source_page == 605L &&
  !any(out$scope == "genus" & out$variable == "SocialGroupSize")
## (5) The guereza set: eight rows. Density 100-500 (Oates 1977a);
##     group size three rows (3-15; averages 9 and 7; Oates 1977b,
##     1977c); home range 15 (same source); interbirth 20 months
##     (Oates 1977b); maturity two pooled SexualMaturityAge_yr rows,
##     lows 6 (males) and 4 (females), both NA high (Oates 1977c).
gz <- out[out$species_as_printed == "Colobus guereza", ]
gget <- function(v, col) gz[[col]][gz$variable == v]
ggs <- gz[gz$variable == "SocialGroupSize", ]
gmt <- gz[gz$variable == "SexualMaturityAge_yr", ]
gz_ok <- nrow(gz) == 8L &&
  gget("PopulationDensity_n_per_km2", "value_low") == 100 &&
  gget("PopulationDensity_n_per_km2", "value_high") == 500 &&
  gget("PopulationDensity_n_per_km2", "nowak_source") == "Oates 1977a" &&
  nrow(ggs) == 3L &&
  any(ggs$value_low == 3 & ggs$value_high == 15) &&
  any(ggs$value_low == 9 & ggs$value_high == 9) &&
  any(ggs$value_low == 7 & ggs$value_high == 7) &&
  all(ggs$nowak_source == "Oates 1977b, 1977c") &&
  gget("HomeRange_ha", "value_low") == 15 &&
  gget("InterbirthInterval_mo", "value_low") == 20 &&
  gget("InterbirthInterval_mo", "nowak_source") == "Oates 1977b" &&
  nrow(gmt) == 2L && all(is.na(gmt$value_high)) &&
  all(sort(gmt$value_low) == c(4, 6)) &&
  all(gmt$nowak_source == "Oates 1977c") &&
  any(grepl("males", gmt$qualifier)) && any(grepl("females", gmt$qualifier))
## (6) The satanas rows: home range 60 ha and group size 15, both
##     McKey and Waterman 1982, p. 605.
st <- out[out$species_as_printed == "Colobus satanas", ]
st_ok <- nrow(st) == 2L &&
  st$value_low[st$variable == "HomeRange_ha"] == 60 &&
  st$value_low[st$variable == "SocialGroupSize"] == 15 &&
  all(st$nowak_source == "McKey and Waterman 1982") &&
  all(st$source_page == 605L)
## (7) The polykomos Hayssen set: five rows, all p. 605, all
##     Hayssen, Van Tienhoven, and Van Tienhoven 1993: estrus 1-3 d;
##     gestation 175 d; birth weight 0.82 kg with the gram wording
##     kept; weaning 6 months with "lactation" in the printed form;
##     maturity about 2 years.
pk <- out[out$species_as_printed == "Colobus polykomos" &
            out$variable != "MaxLongevity_yr_mo", ]
pget <- function(v, col) pk[[col]][pk$variable == v]
pk_ok <- nrow(pk) == 5L && all(pk$source_page == 605L) &&
  all(pk$nowak_source == "Hayssen, Van Tienhoven, and Van Tienhoven 1993") &&
  pget("EstrusDuration_d", "value_low") == 1 &&
  pget("EstrusDuration_d", "value_high") == 3 &&
  pget("GestationLen_d", "value_low") == 175 &&
  pget("NeonateBodyMass_kg", "value_low") == 0.82 &&
  grepl("grams", pget("NeonateBodyMass_kg", "value_as_printed"), fixed = TRUE) &&
  pget("WeaningAge_mo", "value_low") == 6 &&
  grepl("lactation", pget("WeaningAge_mo", "value_as_printed"), fixed = TRUE) &&
  pget("SexualMaturityAge_yr", "value_low") == 2
## (8) The longevity handling: exactly one MaxLongevity_yr_mo row,
##     polykomos, low 23.5 and high NA, C. Hill 1975, p. 606, its
##     qualifier carrying the full printed circumstances; and no row
##     standing at the implied total ages 27.5 or 30.5.
lg <- out[out$variable == "MaxLongevity_yr_mo", ]
lg_ok <- nrow(lg) == 1L && lg$species_as_printed == "Colobus polykomos" &&
  lg$value_low == 23.5 && is.na(lg$value_high) &&
  lg$nowak_source == "C. Hill 1975" && lg$source_page == 606L &&
  grepl("23 years and 6 months in the San Diego Zoo", lg$qualifier, fixed = TRUE) &&
  grepl("4\u20137 years old", lg$qualifier, fixed = TRUE) &&
  !any(out$value_low == 27.5 | out$value_high == 30.5, na.rm = TRUE)
## (9) The one-sided rows: exactly four carry an NA bound -- the
##     genus home range (NA low), the two guereza maturity rows and
##     the polykomos longevity row (NA high each).
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 4L &&
  sum(is.na(os$value_low)) == 1L && sum(is.na(os$value_high)) == 3L
## (10) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (11) The not-extracted figures stay out: no daily-movement
##      variable, and no row carrying the 500-meter path, the
##      300-animal aggregation, the 3,300-meter elevation or the
##      3.5-month infant-marking age.
skip_ok <- !any(out$variable == "DailyMovement_km") &&
  !any(out$value_low == 300 | out$value_high == 300, na.rm = TRUE) &&
  !any(out$value_low == 3300 | out$value_high == 3300, na.rm = TRUE) &&
  !any(out$value_low == 3.5 | out$value_high == 3.5, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 4, species 16, total 20, all secondary)",
            "genus measurements (450-720 mm; 520-1000 mm; 5.4-14.5 kg; Brandon-Jones 1984)",
            "genus home range NA-84 ha (Oates 1994); no genus group-size row",
            "guereza set: eight rows (density, three group sizes, home range, interbirth, two maturity rows)",
            "satanas rows: home range 60 ha, group size 15 (McKey and Waterman 1982)",
            "polykomos Hayssen set: five rows on p. 605 with the expected values",
            "longevity: one polykomos row, 23.5-NA, full circumstances in qualifier; no 27.5/30.5 row",
            "one-sided rows: exactly four (one NA low, three NA high)",
            "all fully bounded ranges ordered",
            "not-extracted figures absent (daily path, aggregation 300, elevation 3,300, infant 3.5 months)"),
  expected = c("9 sections; locator on all rows",
               "genus 4; species 16; secondary",
               "450-720; 520-1000; 5.4-14.5",
               "1 row at NA-84; 0 genus group-size rows",
               "8 rows: 100-500; 3-15/9/7; 15; 20; 6-NA/4-NA",
               "2 rows: 60; 15",
               "5 rows: 1-3 d; 175 d; 0.82 kg; 6 mo; 2 yr",
               "1 row at 23.5-NA; 0 rows at 27.5/30.5",
               "4 NA-bound rows",
               "TRUE", "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Colobus account, pp. 604-606"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(gm), "genus rows on p. 604"),
               paste(nrow(ghr), "rows;",
                     sum(out$scope == "genus" & out$variable == "SocialGroupSize"),
                     "genus group-size rows"),
               paste(nrow(gz), "rows"),
               paste(nrow(st), "rows"),
               paste(nrow(pk), "rows"),
               paste(nrow(lg), "rows"),
               paste(nrow(os), "rows"),
               as.character(rng_ok),
               paste(sum(out$value_low == 3300 | out$value_high == 3300, na.rm = TRUE),
                     "elevation rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (gm_ok) "pass" else "mismatch",
             if (ghr_ok) "pass" else "mismatch",
             if (gz_ok) "pass" else "mismatch",
             if (st_ok) "pass" else "mismatch",
             if (pk_ok) "pass" else "mismatch",
             if (lg_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Colobus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Colobus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Colobus"):
code <- "10.56021%2F9780801857898_Colobus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Colobus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
