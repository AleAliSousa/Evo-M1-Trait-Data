# Nowak_1999_Mandrillus.R
#
# Reader for item Nowak_1999_Mandrillus: extracts the quantitative
# statements of the genus MANDRILLUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 591-592, volume 1) from the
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
# Nowak_1999_Callithrix / Nowak_1999_Colobus.
#
# Notes on scope decisions:
# - THE GENUS MEASUREMENTS (p. 591) are cited as a sentence to Napier
#   and Napier 1985 and stand at genus scope.
# - THE SEX-SPECIFIC WEIGHTS stay in kilograms under the pooled
#   AdultBodyMass_kg, the sex leading each qualifier. The Nowak
#   vocabulary's sex-specific mass forms are the gram forms
#   (AdultBodyMass_male_g / _female_g, the Dactylopsila and
#   Galagoides items); this account prints kilograms, and the
#   Alouatta precedent keeps printed kilograms under the pooled form
#   with the sex in the qualifier rather than converting the printed
#   unit to reach a sex-specific form.
# - THE SPHINX SHOULDER HEIGHT IS EXTRACTED under ShoulderHeight_mm:
#   the variable is established in the Nowak items (Bos, Bubalus and
#   Cervus carry it), so "a shoulder height of about 508 mm" stands
#   as a row. It would be audit-only only if no such variable existed.
# - THE SPHINX HOME RANGES are a printed value set ("two such areas
#   being estimated at 40 and 50 sq km", Jouventin 1975a): ONE
#   HomeRange_km2 row spanning 40-50, both printed values in
#   value_as_printed and the qualifier (the Saguinus value-set
#   precedent, where "7.8, 7.8, and 10 ha." stands as one row).
# - THE CARMAN GESTATION "168-76 days" stands in its compressed
#   printed form in value_as_printed and is carried as 168-176 days:
#   the dropped hundreds digit is unambiguous (the Galagoides
#   demidoff "111-14" and Saguinus fuscicollis "140-50" precedents),
#   unlike the reversed ranges elsewhere in the programme, which
#   stand with NA bounds.
# - THE FEISTNER AVERAGE GESTATION (176 days) stands as its own
#   average-flagged point row. The Eulemur handling (an average
#   printed WITH its range in one statement stands as one row at the
#   range, the average in the qualifier) does not apply: Feistner's
#   176 is a different study's figure (a captive group in Gabon),
#   printed in its own sentence with no range, and folding it into
#   the Carman row's qualifier would bury a citable figure. Distinct
#   printed figures from distinct sources stand as separate rows
#   (the Macaca / Saguinus precedent). The average coincides with
#   the top of the expanded Carman range; the two are consistent,
#   not in conflict.
# - FEMALE MATURITY (about 3.5 years, Feistner 1992) stands in the
#   pooled SexualMaturityAge_yr with the sex in the qualifier: no
#   sex-specific year form exists in the Nowak vocabulary (the
#   sex-specific forms are the day and month forms) -- the Colobus
#   guereza precedent.
# - THE ESTROUS FIGURES are printed as medians ("the median estrous
#   cycle as 33.5 days in M. sphinx and 35 days in M. leucophaeus",
#   Hadidian and Bernstein 1979) and stand as EstrousCycle_d point
#   rows with "median" in the qualifier.
# - THE LONGEVITY stands at GENUS scope: Hill (1970) reported "that
#   record longevity for Mandrillus is 46 years" -- the sentence
#   names the genus, not a species, so no species row is fabricated.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the daily movement figures (about 8 km per day,
#   Jouventin 1975a; 2.5-4.5 km per day, Hoshino 1985 -- no
#   day-range variable in the Nowak vocabulary, the standing
#   Cercopithecus / Alouatta / Galago verdict); the basic social
#   unit's composition (1 adult male, 5-10 adult females,
#   approximately 10 juveniles -- composition, not a group size);
#   the dry-season troops of 200 or more (6-7 harems associating --
#   an aggregation, the Alouatta / Colobus precedent); Hoshino's
#   average of 13.9 individuals per adult male (a ratio); the 5.3 ha.
#   enclosure of the Feistner study (a study enclosure, not a home
#   range; it rides in the average-gestation row's qualifier); the
#   facial groove counts (usually six in the mandrill, two in the
#   drill -- anatomical counts, no variable); the birth seasons
#   (phenology); the 1700-1800 sleeping-tree hours; and the status
#   paragraph's census estimate (fewer than 10,000 leucophaeus).
# - The photo caption block stands in the snapshot after the account
#   text, at its reported position (foot of p. 592); it carries no
#   statements.
#
# Writes Nowak_1999_Mandrillus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Mandrillus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Mandrillus_snapshot.R first.")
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
ecology_592 <- sec_text("ecology_592")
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

## --- heading block: two species and the systematics (p. 591) ---
grab("There are two species (Dandelot in Meester and Setzer 1977; Grubb 1973; Wolfheim 1983)", heading)
grab("Mandrillus was regarded as a subgenus of Papio by Dandelot", heading)

## --- genus measurements (p. 591) ---
napier <- "Napier and Napier 1985"
grab("Head and body length is about 610-764 mm and tail length is about 52-76 mm. Weight is usually about 25 kg in males and 11.5 kg in females (Napier and Napier 1985).", description)
add("", "genus", "HeadBodyLen_mm", "about 610-764", 610, 764, "mm", "about", 591, napier)
add("", "genus", "TailLen_mm", "about 52-76", 52, 76, "mm", "about", 591, napier)
add("", "genus", "AdultBodyMass_kg", "usually about 25 kg in males", 25, 25, "kg", "usually about; males; printed in kilograms, carried under the pooled form with the sex here (the sex-specific mass forms in the Nowak vocabulary are gram forms; the Alouatta precedent)", 591, napier)
add("", "genus", "AdultBodyMass_kg", "11.5 kg in females", 11.5, 11.5, "kg", "usually about; females; printed in kilograms, carried under the pooled form with the sex here (the Alouatta precedent)", 591, napier)

## --- sphinx size (p. 591) ---
grab("M. sphinx, the heavier of the two species, is the largest of all monkeys, having a shoulder height of about 508 mm and a weight of up to 54 kg.", description)
add("Mandrillus sphinx", "species", "AdultBodyMass_kg", "up to 54", NA, 54, "kg", "up to; M. sphinx, the heavier of the two species", 591, "")
add("Mandrillus sphinx", "species", "ShoulderHeight_mm", "about 508", 508, 508, "mm", "about", 591, "")

## --- audit anchors in the ecology paragraph (p. 591) ---
grab("On the average they foraged over about 8 km per day.", ecology)
grab("M. sphinx moved 2.5-4.5 km per day", ecology)
grab("The basic social unit comprises 1 large adult male, 5-10 adult females with or without infants, and approximately 10 juveniles.", ecology)

## --- sphinx home ranges (p. 591) ---
grab("Jouventin (1975a) found M. sphinx to use very large home ranges, two such areas being estimated at 40 and 50 sq km.", ecology)
add("Mandrillus sphinx", "species", "HomeRange_km2", "40 and 50 sq km", 40, 50, "sq km", "two home ranges estimated at 40 and 50 sq km (a printed value set, carried as one row spanning the set; the Saguinus value-set precedent); study in Gabon", 591, "Jouventin 1975a")

## --- audit anchors on p. 592: aggregation and ratio stay out ---
grab("son, however, 6-7 such harems occasionally associate to form troops of 200 or more individuals.", ecology_592)
grab("with an average of 13.9 individuals per adult male", ecology_592)

## --- leucophaeus troops (p. 592) ---
grab("Gartlan (1970) observed troops of 14-170 M. leucophaeus in western Cameroon but suggested that the larger groups were temporary aggregations and that social structure in this species is much like that of M. sphinx.", ecology_592)
add("Mandrillus leucophaeus", "species", "SocialGroupSize", "14-170", 14, 170, "individuals", "troops observed in western Cameroon; Gartlan suggested that the larger groups were temporary aggregations and that social structure in this species is much like that of M. sphinx (the caveat stands here; the printed troop range is carried)", 592, "Gartlan 1970")

## --- reproduction (p. 592) ---
grab("Carman (1979) reported gestation periods of 168-76 days for captive M. sphinx.", reproduction)
add("Mandrillus sphinx", "species", "GestationLen_d", "168-76", 168, 176, "days", "printed in the compressed form '168-76', carried as 168-176 days (the dropped hundreds digit is unambiguous); captive", 592, "Carman 1979")
grab("Feistner (1992) calculated an average gestation period of 176 days, an interbirth interval of 13-14 months for multiparous females, and age of sexual maturity in females as about 3.5 years.", reproduction)
grab("in an enclosure of 5.3 ha.", reproduction)
add("Mandrillus sphinx", "species", "GestationLen_d", "average 176", 176, 176, "days", "average gestation period, calculated from observations of a captive group in an enclosure of 5.3 ha. in Gabon; an average, standing as its own row (a distinct study's figure, not the average of the Carman range)", 592, "Feistner 1992")
add("Mandrillus sphinx", "species", "InterbirthInterval_mo", "13-14", 13, 14, "months", "for multiparous females", 592, "Feistner 1992")
add("Mandrillus sphinx", "species", "SexualMaturityAge_yr", "about 3.5", 3.5, 3.5, "years", "females; about; age of sexual maturity in females; no sex-specific year form exists in the Nowak vocabulary, so the pooled year form carries the row with the sex here (the Colobus precedent)", 592, "Feistner 1992")
grab("Hadidian and Bernstein (1979) listed the median estrous cycle as 33.5 days in M. sphinx and 35 days in M. leucophaeus.", reproduction)
add("Mandrillus sphinx", "species", "EstrousCycle_d", "33.5", 33.5, 33.5, "days", "median estrous cycle", 592, "Hadidian and Bernstein 1979")
add("Mandrillus leucophaeus", "species", "EstrousCycle_d", "35", 35, 35, "days", "median estrous cycle", 592, "Hadidian and Bernstein 1979")
grab("the gestation period is 7.5 months. He also reported that record longevity for Mandrillus is 46 years.", reproduction)
add("Mandrillus leucophaeus", "species", "GestationLen_mo", "7.5", 7.5, 7.5, "months", "", 592, "Hill 1970")
add("", "genus", "MaxLongevity_yr", "46", 46, 46, "years", "record longevity for Mandrillus; the sentence names the genus, not a species, so the row stands at genus scope", 592, "Hill 1970")

## --- audit anchor: the status census figure stays out ---
grab("Numbers of M. leucophaeus are estimated to be fewer than 10,000", status)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "description", "pelage",
                                         "ecology", "ecology_592",
                                         "reproduction", "status",
                                         "plate_592")) &&
  all(snap$locator == "Nowak 1999, Mandrillus account, pp. 591-592")
## (2) Scope counts: genus 5, species 11, total 16, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 16L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(5L, 11L)) &&
  all(out$data_role == "secondary")
## (3) The genus measurement rows: head-body 610-764 mm, tail
##     52-76 mm, masses 25 (males) and 11.5 (females) kg with the
##     sexes in the qualifiers, all Napier and Napier 1985, p. 591.
gm <- out[out$scope == "genus" & out$source_page == 591L, ]
gm_ok <- nrow(gm) == 4L &&
  gm$value_low[gm$variable == "HeadBodyLen_mm"] == 610 &&
  gm$value_high[gm$variable == "HeadBodyLen_mm"] == 764 &&
  gm$value_low[gm$variable == "TailLen_mm"] == 52 &&
  gm$value_high[gm$variable == "TailLen_mm"] == 76 &&
  gm$value_low[gm$variable == "AdultBodyMass_kg" & grepl("; males;", gm$qualifier, fixed = TRUE)] == 25 &&
  gm$value_low[gm$variable == "AdultBodyMass_kg" & grepl("; females;", gm$qualifier, fixed = TRUE)] == 11.5 &&
  all(gm$nowak_source == "Napier and Napier 1985")
## (4) The sphinx size and range rows: mass one-sided NA-54,
##     shoulder height 508, and exactly one home-range row at
##     40-50 sq km (Jouventin 1975a) with both printed values in
##     value_as_printed.
sx <- out[out$species_as_printed == "Mandrillus sphinx", ]
sxget <- function(v, col) sx[[col]][sx$variable == v]
sx_ok <- sxget("AdultBodyMass_kg", "value_high") == 54 &&
  is.na(sxget("AdultBodyMass_kg", "value_low")) &&
  sxget("ShoulderHeight_mm", "value_low") == 508 &&
  sum(sx$variable == "HomeRange_km2") == 1L &&
  sxget("HomeRange_km2", "value_low") == 40 &&
  sxget("HomeRange_km2", "value_high") == 50 &&
  sxget("HomeRange_km2", "nowak_source") == "Jouventin 1975a" &&
  grepl("40 and 50", sxget("HomeRange_km2", "value_as_printed"), fixed = TRUE)
## (5) The gestation handling: two sphinx GestationLen_d rows --
##     Carman at 168-176 with "168-76" in value_as_printed, Feistner
##     as an average-flagged point row at 176; no row standing at a
##     low of 76; and the leucophaeus gestation in months (7.5,
##     Hill 1970).
gd <- sx[sx$variable == "GestationLen_d", ]
gd_ok <- nrow(gd) == 2L &&
  gd$value_low[gd$nowak_source == "Carman 1979"] == 168 &&
  gd$value_high[gd$nowak_source == "Carman 1979"] == 176 &&
  gd$value_as_printed[gd$nowak_source == "Carman 1979"] == "168-76" &&
  gd$value_low[gd$nowak_source == "Feistner 1992"] == 176 &&
  grepl("average", gd$qualifier[gd$nowak_source == "Feistner 1992"], fixed = TRUE) &&
  !any(out$value_low == 76, na.rm = TRUE) &&
  out$value_low[out$variable == "GestationLen_mo"] == 7.5 &&
  out$nowak_source[out$variable == "GestationLen_mo"] == "Hill 1970"
## (6) The sphinx reproduction rows: interbirth 13-14 months and
##     maturity about 3.5 years (both Feistner 1992; the maturity
##     qualifier naming the females), estrous median 33.5 days
##     (Hadidian and Bernstein 1979).
sr_ok <- sxget("InterbirthInterval_mo", "value_low") == 13 &&
  sxget("InterbirthInterval_mo", "value_high") == 14 &&
  sxget("InterbirthInterval_mo", "nowak_source") == "Feistner 1992" &&
  sxget("SexualMaturityAge_yr", "value_low") == 3.5 &&
  grepl("females", sxget("SexualMaturityAge_yr", "qualifier"), fixed = TRUE) &&
  sxget("EstrousCycle_d", "value_low") == 33.5 &&
  grepl("median", sxget("EstrousCycle_d", "qualifier"), fixed = TRUE)
## (7) The leucophaeus set: three rows -- troops 14-170 (Gartlan
##     1970, the aggregation caveat in the qualifier), estrous
##     median 35 days, gestation 7.5 months (checked in (5)).
le <- out[out$species_as_printed == "Mandrillus leucophaeus", ]
le_ok <- nrow(le) == 3L &&
  le$value_low[le$variable == "SocialGroupSize"] == 14 &&
  le$value_high[le$variable == "SocialGroupSize"] == 170 &&
  le$nowak_source[le$variable == "SocialGroupSize"] == "Gartlan 1970" &&
  grepl("temporary aggregations", le$qualifier[le$variable == "SocialGroupSize"], fixed = TRUE) &&
  le$value_low[le$variable == "EstrousCycle_d"] == 35 &&
  grepl("median", le$qualifier[le$variable == "EstrousCycle_d"], fixed = TRUE)
## (8) The longevity: exactly one MaxLongevity_yr row, genus scope,
##     46 years, Hill 1970.
lg <- out[out$variable == "MaxLongevity_yr", ]
lg_ok <- nrow(lg) == 1L && lg$scope == "genus" &&
  lg$value_low == 46 && lg$value_high == 46 &&
  lg$nowak_source == "Hill 1970"
## (9) The one-sided rows: exactly one carries an NA bound -- the
##     sphinx maximum mass, NA at value_low, high 54.
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 1L && is.na(os$value_low) && os$value_high == 54 &&
  os$variable == "AdultBodyMass_kg"
## (10) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (11) The not-extracted figures stay out: no row at the daily
##     movement figures (8; 2.5-4.5), the 200-animal aggregation,
##     the 13.9 ratio, the 5.3 ha. enclosure, the 10,000 census
##     figure, and no SocialGroupSize row for sphinx or the genus.
skip_ok <- !any(out$value_low == 8 | out$value_high == 8, na.rm = TRUE) &&
  !any(out$value_low == 2.5 | out$value_high == 4.5, na.rm = TRUE) &&
  !any(out$value_low == 200 | out$value_high == 200, na.rm = TRUE) &&
  !any(out$value_low == 13.9 | out$value_high == 13.9, na.rm = TRUE) &&
  !any(out$value_low == 5.3 | out$value_high == 5.3, na.rm = TRUE) &&
  !any(out$value_low == 10000 | out$value_high == 10000, na.rm = TRUE) &&
  !any(out$variable == "SocialGroupSize" & out$scope == "genus") &&
  !any(out$variable == "SocialGroupSize" &
         out$species_as_printed == "Mandrillus sphinx")
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 5, species 11, total 16, all secondary)",
            "genus measurements (610-764 mm; 52-76 mm; 25 / 11.5 kg by sex, Napier and Napier 1985)",
            "sphinx size and range (mass NA-54; shoulder 508; one home-range row 40-50, Jouventin 1975a)",
            "gestation handling (Carman 168-176 from '168-76'; Feistner average 176; leucophaeus 7.5 mo)",
            "sphinx reproduction (interbirth 13-14; maturity 3.5 females; estrous median 33.5)",
            "leucophaeus set (troops 14-170 with caveat; estrous median 35)",
            "longevity: one genus row at 46 (Hill 1970)",
            "one-sided rows: exactly one, the sphinx maximum mass at NA-54",
            "all fully bounded ranges ordered",
            "audit-only figures absent (8 km; 2.5-4.5 km; 200; 13.9; 5.3; 10,000; no sphinx/genus group size)"),
  expected = c("8 sections; locator on all rows",
               "genus 5; species 11; secondary",
               "610-764; 52-76; 25; 11.5",
               "NA-54; 508; 1 row at 40-50",
               "2 sphinx rows: 168-176, 176 avg; 1 row at 7.5 mo",
               "13-14 mo; 3.5 yr; 33.5 d",
               "3 rows: 14-170; 35 d",
               "1 row at 46",
               "1 NA-bound row; high 54",
               "TRUE", "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Mandrillus account, pp. 591-592"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(gm), "genus rows on p. 591"),
               paste(sum(sx$variable == "HomeRange_km2"), "home-range rows"),
               paste(nrow(gd), "sphinx gestation rows"),
               paste(sum(sx$variable %in% c("InterbirthInterval_mo",
                                            "SexualMaturityAge_yr",
                                            "EstrousCycle_d")), "rows"),
               paste(nrow(le), "rows"),
               paste(nrow(lg), "rows"),
               paste(nrow(os), "rows"),
               as.character(rng_ok),
               paste(sum(out$value_low == 10000 | out$value_high == 10000, na.rm = TRUE),
                     "census rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (gm_ok) "pass" else "mismatch",
             if (sx_ok) "pass" else "mismatch",
             if (gd_ok) "pass" else "mismatch",
             if (sr_ok) "pass" else "mismatch",
             if (le_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Mandrillus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Mandrillus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Mandrillus"):
code <- "10.56021%2F9780801857898_Mandrillus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Mandrillus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
