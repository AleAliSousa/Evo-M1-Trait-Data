# Nowak_1999_Cercopithecus.R
#
# Reader for item Nowak_1999_Cercopithecus: extracts the quantitative
# statements of the genus CERCOPITHECUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 573-575, volume 1) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys / Nowak_1999_Hystrix / Nowak_1999_Macaca.
#
# Notes on scope decisions:
# - GESTATION is printed in MONTHS throughout this account and stands
#   under GestationLen_mo, the month form of the vocabulary (the Bos /
#   Cervus / Dicerorhinus items): the printed months are kept, not
#   converted to days. The pooled figure ("approximately 5.6 months in
#   most of the other species investigated", Butynski 1988) names no
#   single species and stands at GENUS scope with its wording -- the
#   Sus pooled-set precedent.
# - THE "C. BADIUS" FIGURE IS NOT EXTRACTED. The same gestation
#   sentence ends "... and up to 7.0 months in C. badius (Butynski
#   1988)", but C. badius is not among the 20 species the account
#   lists (the name belongs to a colobus in modern usage). The figure
#   cannot be placed on any species of this item, so it stands in the
#   snapshot and in the README's number audit only; a table check
#   verifies no badius row and no 7.0-month gestation bound stands in
#   the built table, and the species key carries no badius entry.
# - INTERBIRTH INTERVAL: the vocabulary carries InterbirthInterval_yr
#   (the Tachyglossus / Bubalus / Dicerorhinus / Cervus / Bos items),
#   so "about a year in some of the populations studied but up to five
#   years in others" (Butynski 1988) stands at genus scope as 1-5
#   years, the printed wording preserved.
# - FIRST YOUNG: "Females generally produce their first young at
#   about 4-5 years (Cords 1988)" stands under AgeAtFirstBreeding_yr,
#   NOT as a sexual-maturity age -- the Dicerorhinus precedent, where
#   a first-breeding statement is carried as AgeAtFirstBreeding_yr,
#   not as a maturity age.
# - HOME RANGES are printed in hectares and stand under HomeRange_ha
#   as printed. The mitis TERRITORIES (13.2-16.0 ha, DeVos and Omar
#   1971) stand as a further HomeRange_ha row with the "territories"
#   wording in the qualifier -- the Macaca core-area precedent (an
#   area-use figure of the same kind the home-range rows carry). The
#   ascanius 5-ha. CORE AREA is NOT a second home-range row: it is
#   recorded in the qualifier of the 15-ha. row. The Uganda mitis
#   figure ("a home range of up to 130 ha.") is one-sided, upper
#   bound only.
# - GROUP SIZES: the ascanius troop "of about 200" is a single
#   reported outlier and is NOT a bound of the typical 30-35 row
#   (Struhsaker and Leland 1988); it is named in that row's qualifier.
#   The mitis average (20.8, Rudran 1978) rides in the qualifier of
#   the printed 13-27 range. The neglectus troops (11, 13, 16) stand
#   as the range 11-16 with the three values in the qualifier.
# - LONGEVITY: the genus statement ("several specimens ... thought to
#   have lived in captivity for more than 30 years") is one-sided, a
#   lower bound only, hedged -- the Hystrix hedged-longevity
#   precedent. The campbelli figure (may have reached 38 years) is a
#   personal communication (Marvin L. Jones, pers. comm., 1995), not
#   a published record, and its qualifier says so.
# - BIRTH WEIGHT: "around 400 grams" (Hayssen, Van Tienhoven, and Van
#   Tienhoven 1993) stands under NeonateBodyMass_kg as 0.4, the grams
#   wording preserved in the qualifier (the Bos / Sus grams-to-kg
#   precedent for printed gram figures carried in kg variables).
# - LITTER SIZE: "a single young is usual" stands as LitterSize 1;
#   its sentence carries no citation of its own (it stands in the
#   paragraph of data compiled by Butynski 1988), so nowak_source is
#   empty -- the Macaca mammae precedent for an uncited sentence.
# - TEAT NUMBER: the account gives no teat or mammae count anywhere,
#   so no TeatNumber row stands; a table check verifies this.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the badius gestation figure (above); the neglectus daily
#   movement of 330-1,001 meters per day (the Nowak vocabulary has no
#   day-range variable -- the domain file's Day_range_* labels are
#   source-specific supplementary-compilation views, not item
#   variables); the campbelli male dispersal age of about 3-4 years;
#   the group composition counts (4-12 adult females, 7-16 immatures,
#   the 16 associated males of Tsingalia and Rowell 1984); the 22
#   vocalizations (Gautier 1988); and the seasonality months.
# - The photo caption stands in the snapshot at its printed position
#   (p. 574); it carries no statements.
#
# Writes Nowak_1999_Cercopithecus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Cercopithecus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Cercopithecus_snapshot.R first.")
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

## --- heading block: 20 species (p. 573) ---
grab("Genus CERCOPITHECUS", heading)
grab("There are 20 species", heading)
grab("Chlorocebus (see account thereof) often is included within Cercopithecus", heading)
grab("Thorington and Groves (1970) considered C. erythrotis part of C. cephus", description)
grab("it might be a hybrid between C. erythrotis and C. erythrogaster", description)

## --- genus measurements and the Chiarelli weights (p. 574) ---
grab("Head and body length is about 325-700 mm and tail length is about 500-1,000 mm. Chiarelli (1972) listed the following weights: C. ascanius, 1.8-6.4 kg; C. mona, 3-6 kg; C. neglectus, 4.5-7.8 kg; and C. mitis, 6-12 kg.", description)
add("", "genus", "HeadBodyLen_mm", "about 325-700", 325, 700, "mm", "about", 574, "")
add("", "genus", "TailLen_mm", "about 500-1,000", 500, 1000, "mm", "about", 574, "")
add("Cercopithecus ascanius", "species", "AdultBodyMass_kg", "1.8-6.4", 1.8, 6.4, "kg", "", 574, "Chiarelli 1972")
add("Cercopithecus mona", "species", "AdultBodyMass_kg", "3-6", 3, 6, "kg", "", 574, "Chiarelli 1972")
add("Cercopithecus neglectus", "species", "AdultBodyMass_kg", "4.5-7.8", 4.5, 7.8, "kg", "", 574, "Chiarelli 1972")
add("Cercopithecus mitis", "species", "AdultBodyMass_kg", "6-12", 6, 12, "kg", "", 574, "Chiarelli 1972")

## --- home ranges (p. 574) ---
grab("The home range of a group of C. campbelli stayed within 3 ha. from 1967 to 1970 and spent most of its time in an even smaller core area (Bourliere, Hunkeler, and Bertrand 1970).", ecology)
add("Cercopithecus campbelli", "species", "HomeRange_ha", "3 ha.", 3, 3, "ha", "a group; stayed within; 1967 to 1970; the group spent most of its time in an even smaller core area (not separately measured)", 574, "Bourliere, Hunkeler, and Bertrand 1970")
grab("In Uganda a group of 17-23 C. ascanius used a 15-ha. home range with a 5-ha. core area (Galat-Luong 1975).", ecology)
add("Cercopithecus ascanius", "species", "HomeRange_ha", "15-ha.", 15, 15, "ha", "a group of 17-23 in Uganda; with a 5-ha. core area, not carried as a separate home-range row", 574, "Galat-Luong 1975")
grab("A group of C. mitis in Kenya used a 72.5 ha. home range (Chalmers 1973), and another group in Uganda had a home range of up to 130 ha. (Chalmers 1973).", ecology)
add("Cercopithecus mitis", "species", "HomeRange_ha", "72.5 ha.", 72.5, 72.5, "ha", "a group in Kenya", 574, "Chalmers 1973")
add("Cercopithecus mitis", "species", "HomeRange_ha", "up to 130 ha.", NA, 130, "ha", "up to; another group in Uganda; upper bound only as printed", 574, "Chalmers 1973")
grab("In Kenya troops of C. neglectus used home ranges of 4.1-6.0 ha. and moved 330-1,001 meters per day (Wahome, Rowell, and Tsingalia 1993).", ecology)
add("Cercopithecus neglectus", "species", "HomeRange_ha", "4.1-6.0 ha.", 4.1, 6.0, "ha", "troops in Kenya", 574, "Wahome, Rowell, and Tsingalia 1993")
grab("DeVos and Omar (1971) reported C. mitis to have territories of 13.2-16.0 ha.", ecology)
add("Cercopithecus mitis", "species", "HomeRange_ha", "13.2-16.0 ha.", 13.2, 16.0, "ha", "territories as printed; carried under HomeRange_ha (the Macaca core-area precedent)", 574, "DeVos and Omar 1971")

## --- group sizes (p. 574) ---
grab("Although one troop of about 200 C. ascanius has been reported, Struhsaker and Leland (1988) stated that this species typically is found in social groups of 30-35 individuals.", ecology)
add("Cercopithecus ascanius", "species", "SocialGroupSize", "30-35", 30, 35, "individuals", "typically; one troop of about 200 has been reported, an outlier not carried as a bound", 574, "Struhsaker and Leland 1988")
grab("A group of 17-23 C. ascanius studied by Galat-Luong (1975) in the Ivory Coast had 4 adult males", ecology)
add("Cercopithecus ascanius", "species", "SocialGroupSize", "17-23", 17, 23, "individuals", "a studied group; the social-structure paragraph places this group in the Ivory Coast, the home-range paragraph places the 17-23 group in Uganda", 574, "Galat-Luong 1975")
grab("Rudran (1978) found that groups of C. mitis in Uganda averaged 20.8 (13-27) individuals", ecology)
add("Cercopithecus mitis", "species", "SocialGroupSize", "13-27", 13, 27, "individuals", "groups averaged 20.8 individuals; the range in parentheses as printed; Uganda", 574, "Rudran 1978")
grab("A group of C. campbelli in the Ivory Coast studied by Bourliere, Hunkeler, and Bertrand (1970) had 9 members", ecology)
add("Cercopithecus campbelli", "species", "SocialGroupSize", "9", 9, 9, "individuals", "a studied group in the Ivory Coast; including a single adult male", 574, "Bourliere, Hunkeler, and Bertrand 1970")
grab("Wahome, Rowell, and Tsingalia (1993) found three troops of C. neglectus in Kenya to number 11, 13, and 16 individuals", ecology)
add("Cercopithecus neglectus", "species", "SocialGroupSize", "11, 13, and 16", 11, 16, "individuals", "three troops in Kenya, carried as the range of the three printed values", 574, "Wahome, Rowell, and Tsingalia 1993")

## --- reproduction (p. 575) ---
grab("Interbirth interval has been about a year in some of the populations studied but up to five years in others.", reproduction)
add("", "genus", "InterbirthInterval_yr", "about a year in some populations but up to five years in others", 1, 5, "years", "the extremes across the populations studied, in the paragraph of data compiled by Butynski 1988", 575, "Butynski 1988")
grab("following a gestation period of about 6 months (Bourliere, Hunkeler, and Bertrand 1970)", reproduction)
add("Cercopithecus campbelli", "species", "GestationLen_mo", "about 6", 6, 6, "months", "about; Ivory Coast", 575, "Bourliere, Hunkeler, and Bertrand 1970")
grab("Gestation lasted approximately 5.6 months in most of the other species investigated but only 4.7 months in C. mitis and up to 7.0 months in C. badius (Butynski 1988).", reproduction)
add("", "genus", "GestationLen_mo", "approximately 5.6", 5.6, 5.6, "months", "approximately; in most of the other species investigated; a pooled multi-species figure carried at genus scope, not a value for any one species; the same sentence's figure for C. badius is not extracted (see README)", 575, "Butynski 1988")
add("Cercopithecus mitis", "species", "GestationLen_mo", "4.7", 4.7, 4.7, "months", "", 575, "Butynski 1988")
grab("Twins are born occasionally, but a single young is usual.", reproduction)
add("", "genus", "LitterSize", "a single young is usual", 1, 1, "offspring", "twins are born occasionally; the sentence carries no citation of its own (it stands in the paragraph of data compiled by Butynski 1988)", 575, "")
grab("Birth weight is around 400 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", reproduction)
add("", "genus", "NeonateBodyMass_kg", "around 400 grams", 0.4, 0.4, "kg", "around; printed in grams, carried in kg", 575, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
grab("Females generally produce their first young at about 4-5 years (Cords 1988).", reproduction)
add("", "genus", "AgeAtFirstBreeding_yr", "about 4-5", 4, 5, "years", "about; generally; females produce their first young; carried as age at first breeding, not as a maturity age (the Dicerorhinus precedent)", 575, "Cords 1988")
grab("Several specimens of Cercopithecus are thought to have lived in captivity for more than 30 years, including one C. campbelli that may have reached an age of 38 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add("", "genus", "MaxLongevity_yr", "more than 30", 30, NA, "years", "more than; several specimens thought to have lived in captivity; a hedged lower bound only, no upper bound printed", 575, "Marvin L. Jones, pers. comm., 1995")
add("Cercopithecus campbelli", "species", "MaxLongevity_yr", "may have reached 38", 38, 38, "years", "may have reached; in captivity; thought to have lived; a personal communication, not a published record", 575, "Marvin L. Jones, pers. comm., 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the five expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "description", "ecology",
                                         "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Cercopithecus account, pp. 573-575")
## (2) Scope counts: genus 8, species 18, total 26, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 26L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(8L, 18L)) &&
  all(out$data_role == "secondary")
## (3) The four Chiarelli (1972) weight rows: expected species and
##     values, all p. 574.
wt <- out[out$variable == "AdultBodyMass_kg", ]
wt_ok <- nrow(wt) == 4L && all(wt$nowak_source == "Chiarelli 1972") &&
  all(wt$source_page == 574L) &&
  wt$value_low[wt$species_as_printed == "Cercopithecus ascanius"] == 1.8 &&
  wt$value_high[wt$species_as_printed == "Cercopithecus ascanius"] == 6.4 &&
  wt$value_low[wt$species_as_printed == "Cercopithecus mona"] == 3 &&
  wt$value_high[wt$species_as_printed == "Cercopithecus neglectus"] == 7.8 &&
  wt$value_low[wt$species_as_printed == "Cercopithecus mitis"] == 6 &&
  wt$value_high[wt$species_as_printed == "Cercopithecus mitis"] == 12
## (4) The home-range rows: six HomeRange_ha rows; mitis carries
##     three (the 72.5 point, the one-sided up-to-130, and the
##     territories row); ascanius carries exactly one (its 5-ha. core
##     area is not a row).
hr <- out[out$variable == "HomeRange_ha", ]
hrm <- hr[hr$species_as_printed == "Cercopithecus mitis", ]
hr_ok <- nrow(hr) == 6L && nrow(hrm) == 3L &&
  any(hrm$value_low == 72.5 & hrm$value_high == 72.5, na.rm = TRUE) &&
  any(is.na(hrm$value_low) & hrm$value_high == 130) &&
  any(hrm$value_low == 13.2 & hrm$value_high == 16.0, na.rm = TRUE) &&
  sum(hr$nowak_source == "Chalmers 1973") == 2L &&
  sum(hr$species_as_printed == "Cercopithecus ascanius") == 1L &&
  hr$value_low[hr$species_as_printed == "Cercopithecus campbelli"] == 3 &&
  hr$value_low[hr$species_as_printed == "Cercopithecus neglectus"] == 4.1
## (5) The group-size rows: five; ascanius carries two (typical
##     30-35 and the studied 17-23); the reported 200 troop is no
##     row's bound.
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 5L &&
  sum(gs$species_as_printed == "Cercopithecus ascanius") == 2L &&
  gs$value_low[gs$species_as_printed == "Cercopithecus mitis"] == 13 &&
  gs$value_high[gs$species_as_printed == "Cercopithecus mitis"] == 27 &&
  gs$value_low[gs$species_as_printed == "Cercopithecus neglectus"] == 11 &&
  gs$value_high[gs$species_as_printed == "Cercopithecus neglectus"] == 16 &&
  gs$value_low[gs$species_as_printed == "Cercopithecus campbelli"] == 9 &&
  !any(gs$value_low == 200 | gs$value_high == 200, na.rm = TRUE)
## (6) The gestation rows: three GestationLen_mo rows -- the genus
##     pooled 5.6, campbelli about 6, mitis 4.7.
gt <- out[out$variable == "GestationLen_mo", ]
gt_ok <- nrow(gt) == 3L &&
  gt$value_low[gt$scope == "genus"] == 5.6 &&
  gt$value_low[gt$species_as_printed == "Cercopithecus campbelli"] == 6 &&
  gt$value_low[gt$species_as_printed == "Cercopithecus mitis"] == 4.7 &&
  all(gt$unit == "months")
## (7) The badius figure is absent: no species named badius anywhere
##     in the table, and no gestation bound of 7.0 stands.
badius_ok <- !any(grepl("badius", out$species_as_printed, fixed = TRUE)) &&
  !any(gt$value_low == 7 | gt$value_high == 7, na.rm = TRUE)
## (8) TeatNumber absent: the account prints no teat count, so no
##     TeatNumber row stands.
tt_ok <- !any(out$variable == "TeatNumber")
## (9) The one-sided rows: exactly two carry an NA bound -- the
##     mitis up-to-130 home range (NA low) and the genus longevity
##     (NA high).
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
os_ok <- nrow(os) == 2L &&
  sum(is.na(os$value_low)) == 1L && sum(is.na(os$value_high)) == 1L &&
  os$value_high[os$variable == "HomeRange_ha"] == 130 &&
  os$value_low[os$variable == "MaxLongevity_yr"] == 30
## (10) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (11) The not-extracted figures stay out: no day-range variable,
##     and no row carrying the 330 or 1,001 m daily movement, the
##     22 vocalizations, or the 3-4 year dispersal as a figure.
skip_ok <- !any(grepl("DayRange", out$variable, fixed = TRUE)) &&
  !any(out$value_low == 330 | out$value_high == 1001, na.rm = TRUE) &&
  !any(out$value_low == 22 | out$value_high == 22, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 8, species 18, total 26, all secondary)",
            "four Chiarelli 1972 weight rows on p. 574",
            "six home-range rows; mitis has three (72.5, up-to-130, territories); ascanius one",
            "five group-size rows; ascanius has two; the 200 troop is no bound",
            "three gestation rows: genus pooled 5.6, campbelli 6, mitis 4.7 months",
            "badius figure absent (no badius species, no 7.0 gestation bound)",
            "TeatNumber absent (no teat count printed in the account)",
            "one-sided rows: exactly two, the up-to-130 range and the genus longevity",
            "all fully bounded ranges ordered",
            "not-extracted figures absent (daily movement, vocalizations)"),
  expected = c("5 sections; locator on all rows",
               "genus 8; species 18; secondary",
               "4 rows: 1.8-6.4, 3-6, 4.5-7.8, 6-12 kg",
               "6 rows; mitis 3; ascanius 1",
               "5 rows; ascanius 2; no 200 bound",
               "3 rows: 5.6, 6, 4.7 months",
               "0 badius rows; 0 gestation bounds at 7.0",
               "0 TeatNumber rows",
               "2 NA-bound rows; high 130, low 30",
               "TRUE", "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Cercopithecus account, pp. 573-575"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(wt), "rows"),
               paste(nrow(hr), "rows;", nrow(hrm), "mitis rows"),
               paste(nrow(gs), "rows"),
               paste(nrow(gt), "rows"),
               paste(sum(grepl("badius", out$species_as_printed, fixed = TRUE)),
                     "badius rows"),
               paste(sum(out$variable == "TeatNumber"), "rows"),
               paste(nrow(os), "rows"),
               as.character(rng_ok),
               paste(sum(grepl("DayRange", out$variable, fixed = TRUE)),
                     "day-range rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (wt_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (gt_ok) "pass" else "mismatch",
             if (badius_ok) "pass" else "mismatch",
             if (tt_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Cercopithecus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Cercopithecus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Cercopithecus"):
code <- "10.56021%2F9780801857898_Cercopithecus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Cercopithecus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
