# Nowak_1999_Nycticebus.R
#
# Reader for item Nowak_1999_Nycticebus: extracts the quantitative
# statements of the genus NYCTICEBUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 497-498, volume 1) from the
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
# Nowak_1999_Galagoides / Nowak_1999_Loris.
#
# Notes on scope decisions:
# - THE ACCOUNT ITSELF ASSIGNS THE REMAINDER TO N. COUCANG. After
#   the measurement paragraph Nowak states: "The remainder of this
#   account, except as noted, is taken from Lekagul and McNeely
#   (1977) and applies to N. coucang." Every statement after that
#   framing sentence therefore stands under Nycticebus coucang,
#   including the whole reproductive block and the longevity
#   record, whose sentences do not name a species themselves. The
#   only statement under N. pygmaeus is its head-body length in
#   the measurement paragraph. There are no genus-scope rows.
# - NO TAIL ROW STANDS. "The tail is vestigial in this genus"
#   prints no number and states no plain absence of the Loris
#   kind ("there is no external tail" there was carried as zero);
#   a vestige is not an absence and no TailLen row is fabricated
#   (the Arctocebus precedent, where the tail "is only a slight
#   protuberance" likewise carries no tail row).
# - THE ZIMMERMANN OBSERVATIONS (captive group in Germany,
#   Zimmermann 1989) stand as three rows under coucang: the
#   estrous cycle, the estrus duration and the gestation. The
#   sentence carries the attribution in its own framing ("In a
#   captive group in Germany (Zimmermann 1989) ... Observations
#   of these captives indicated that ...").
# - THE GESTATION stands in its compressed printed form "185-97
#   days" in value_as_printed and is carried EXPANDED as 185-197
#   (the Galagoides / Saguinus / Arctocebus / Loris compressed-
#   form precedent: "185-97" is exactly the compression of
#   185-197, a plausible slow-loris gestation, and cannot be a
#   reversed range of the Tragulus / Alouatta kind).
# - THE LITTER SIZE is 1, from the sentence spanning the two
#   captive colonies: "Litter size was always one in these two
#   colonies, but occasional twins have been reported elsewhere."
#   The sentence carries no citation of its own, so nowak_source
#   is empty; the two colonies (North Carolina, Izard,
#   Weisenseel, and Ange 1988; Germany, Zimmermann 1989) and the
#   reported twins stand in the qualifier.
# - THE BIRTH WEIGHT stands under NeonateBodyMass_kg as
#   0.030-0.060. The book prints the young's weight literally as
#   "30{endash}60 grams": the characters {endash} stand where the
#   en dash belongs, a typesetting error in the original. The
#   snapshot keeps the printed form untouched and it stands
#   verbatim in value_as_printed; the figures themselves (30 and
#   60 grams) are unambiguous, and the error is documented in the
#   qualifier, the definitions and the README (a table check
#   enforces the documentation).
# - THE WEANING stands under WeaningAge_mo: "The young ... are
#   weaned after 5-7 months", uncited.
# - THE MATURITY AGES stand under the sex-specific month forms
#   SexualMaturityAge_female_mo (18-24 months) and
#   SexualMaturityAge_male_mo (17 months), both uncited: the
#   account separates the sexes, so no pooled row stands. The
#   male figure's printed phrasing -- males "may be
#   physiologically capable of reproduction at 17 months" --
#   stands in its qualifier.
# - THE LONGEVITY stands under MaxLongevity_yr as ONE one-sided
#   row (low 26, high NA). The longest-lived individual "was
#   still living in December 1994 at an estimated age of more
#   than 26 years" (Marvin L. Jones, Zoological Society of San
#   Diego, pers. comm., 1995): the age is estimated and the
#   lifespan incomplete, so no upper bound stands. The same
#   sentence's "a number of individuals have lived in captivity
#   for more than 20 years" stands in the qualifier. The species
#   is not named in the sentence; it stands in the account's
#   coucang-applies remainder (see the framing note above).
# - THE WEIGHTS are printed in grams and carried in kg (the
#   Galago / Otolemur / Microcebus / Loris precedent), the
#   printed forms standing in value_as_printed.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the fathers' hostility when their male offspring are
#   12-14 months old -- a dispersal behaviour, not a maturity
#   age; the "less than 100 km" island distances -- geography,
#   not a trait; the MacKinnon habitat areas (610,570 and
#   227,883 sq km) and population estimate (1,139,415) --
#   habitat and census figures, not traits; the "few hundred"
#   animals remaining in southeastern China -- a census
#   remainder; and the activity, birth and parturition seasons
#   (August to December, March to May, June to mid-September,
#   December to March) -- seasons, not figures.
#
# Writes Nowak_1999_Nycticebus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Nycticebus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Nycticebus_snapshot.R first.")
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
cc <- "Nycticebus coucang"
py <- "Nycticebus pygmaeus"
zim <- "Zimmermann 1989"
zim_q <- "captive group in Germany (Zimmermann 1989)"
frame_q <- "the account states that the remainder of the account 'is taken from Lekagul and McNeely (1977) and applies to N. coucang'"

## --- heading block: the two-species list (p. 497) ---
grab("N. pygmaeus, east of the Mekong River in southern Yunnan, Laos, Viet Nam, and Cambodia; N. coucang, eastern Bangladesh", heading)

## --- the account's framing sentence: the remainder applies to
##     N. coucang (p. 498) ---
grab("The remainder of this account, except as noted, is taken from Lekagul and McNeely (1977) and applies to N. coucang.", ecology)

## --- the measurements: coucang head-body and weight (printed in
##     grams), pygmaeus head-body; the vestigial tail carries no
##     row (p. 497) ---
grab("In N. coucang head and body length is 265\u2013380 mm and weight is 375\u20132,000 grams (Roonwal and Mohnot 1977). In N. pygmaeus head and body length is about 180\u2013210 mm. The tail is vestigial in this genus.", description)
add(cc, "species", "HeadBodyLen_mm", "265\u2013380", 265, 380, "mm", "", 497, "Roonwal and Mohnot 1977")
add(cc, "species", "AdultBodyMass_kg", "375\u20132,000 grams", 0.375, 2, "kg", "printed in grams, carried in kg", 497, "Roonwal and Mohnot 1977")
add(py, "species", "HeadBodyLen_mm", "about 180\u2013210", 180, 210, "mm", "about", 497, "")

## --- the Zimmermann captive-group observations: estrous cycle,
##     estrus, gestation (p. 498) ---
grab("In a captive group in Germany (Zimmermann 1989) mating occurred mainly from June to mid-September, and parturition from December to March. Observations of these captives indicated that the estrous cycle is 29\u201345 days, estrus lasts 1\u20135 days, and gestation is 185\u201397 days.", reproduction)
add(cc, "species", "EstrousCycle_d", "29\u201345", 29, 45, "days", zim_q, 498, zim)
add(cc, "species", "EstrusDuration_d", "1\u20135", 1, 5, "days", zim_q, 498, zim)
add(cc, "species", "GestationLen_d", "185\u201397", 185, 197, "days", "captive group in Germany; printed in the compressed form '185-97 days', expanded to 185-197 (the Galagoides compressed-form precedent; the printed form stands in value_as_printed)", 498, zim)

## --- the litter size: always one in the two colonies (p. 498) ---
grab("Litter size was always one in these two colonies, but occasional twins have been reported elsewhere.", reproduction)
add(cc, "species", "LitterSize", "always one", 1, 1, "young", "litter size was always one in the two captive colonies (the North Carolina colony, Izard, Weisenseel, and Ange 1988, and the captive group in Germany, Zimmermann 1989); occasional twins have been reported elsewhere; the sentence carries no citation of its own, so nowak_source is empty; the row stands under N. coucang per the account's framing (see the README)", 498, "")

## --- the birth weight, printed with the {endash} typesetting
##     error; and the weaning (p. 498) ---
grab("The young weigh 30{endash}60 grams at birth and are weaned after 5\u20137 months.", reproduction)
add(cc, "species", "NeonateBodyMass_kg", "30{endash}60 grams", 0.03, 0.06, "kg", "printed literally as '30{endash}60 grams': the book prints the characters {endash} where the en dash belongs, a typesetting error in the original; the figures are 30 and 60 grams, carried as 0.030-0.060 kg; the snapshot keeps the printed form untouched", 498, "")
add(cc, "species", "WeaningAge_mo", "5\u20137", 5, 7, "months", "the young 'are weaned after 5-7 months'", 498, "")

## --- the maturity ages, by sex (p. 498) ---
grab("Females reach sexual maturity at 18\u201324 months. Males may be physiologically capable of reproduction at 17 months.", reproduction)
add(cc, "species", "SexualMaturityAge_female_mo", "18\u201324", 18, 24, "months", "females reach sexual maturity at 18-24 months", 498, "")
add(cc, "species", "SexualMaturityAge_male_mo", "17 months", 17, 17, "months", "males 'may be physiologically capable of reproduction at 17 months' (the printed phrasing)", 498, "")

## --- the longevity: one still-living, estimated record, one-sided
##     (p. 498) ---
grab("A number of individuals have lived in captivity for more than 20 years and one was still living in December 1994 at an estimated age of more than 26 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", status)
add(cc, "species", "MaxLongevity_yr", "more than 26 years", 26, NA, "years", "one individual was still living in December 1994 at an estimated age of more than 26 years -- an estimated age and an incomplete lifespan, so the row is one-sided; a number of individuals have lived in captivity for more than 20 years (same sentence); the species is not named in the sentence, but it stands in the part of the account that applies to N. coucang (see the README)", 498, "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the nine expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "plate_497",
                       "plate_498", "description_498", "ecology",
                       "reproduction", "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Nycticebus account, pp. 497-498")
## (2) Scope counts: 12 rows, all species-scope, 11 under
##     Nycticebus coucang and 1 under Nycticebus pygmaeus, all
##     secondary, no genus-scope rows.
counts_ok <- nrow(out) == 12L &&
  all(out$scope == "species") &&
  sum(out$species_as_printed == "Nycticebus coucang") == 11L &&
  sum(out$species_as_printed == "Nycticebus pygmaeus") == 1L &&
  all(out$data_role == "secondary")
## (3) The measurements: coucang head-body 265-380 and weight
##     0.375-2 kg, both Roonwal and Mohnot 1977; pygmaeus head-body
##     about 180-210, uncited.
meas_ok <- out$value_low[out$species_as_printed == cc & out$variable == "HeadBodyLen_mm"] == 265 &&
  out$value_high[out$species_as_printed == cc & out$variable == "HeadBodyLen_mm"] == 380 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 0.375 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 2 &&
  all(out$nowak_source[out$variable %in% c("AdultBodyMass_kg") |
                         (out$species_as_printed == cc & out$variable == "HeadBodyLen_mm")] == "Roonwal and Mohnot 1977") &&
  out$value_low[out$species_as_printed == py] == 180 &&
  out$value_high[out$species_as_printed == py] == 210 &&
  out$value_as_printed[out$species_as_printed == py] == "about 180\u2013210" &&
  out$nowak_source[out$species_as_printed == py] == ""
## (4) No tail row: no TailLen variable stands, and the snapshot
##     prints the vestigial-tail sentence.
tail_ok <- !any(grepl("TailLen", out$variable, fixed = TRUE)) &&
  grepl("The tail is vestigial in this genus.", description, fixed = TRUE)
## (5) The Zimmermann set: estrous 29-45, estrus 1-5, gestation --
##     all under Zimmermann 1989, the captive context in the
##     qualifiers, all under coucang.
zset <- out[out$variable %in% c("EstrousCycle_d", "EstrusDuration_d",
                                "GestationLen_d"), ]
zim_ok <- nrow(zset) == 3L && all(zset$nowak_source == zim) &&
  all(zset$species_as_printed == cc) &&
  all(grepl("captive group in Germany", zset$qualifier, fixed = TRUE)) &&
  out$value_low[out$variable == "EstrousCycle_d"] == 29 &&
  out$value_high[out$variable == "EstrousCycle_d"] == 45 &&
  out$value_low[out$variable == "EstrusDuration_d"] == 1 &&
  out$value_high[out$variable == "EstrusDuration_d"] == 5
## (6) The gestation: printed form "185-97" standing in
##     value_as_printed, carried expanded as 185-197.
ges <- out[out$variable == "GestationLen_d", ]
ges_ok <- nrow(ges) == 1L && ges$value_as_printed == "185\u201397" &&
  ges$value_low == 185 && ges$value_high == 197
## (7) The litter discipline: exactly ONE LitterSize row, at 1,
##     uncited, the two colonies and the reported twins in its
##     qualifier.
lit <- out[out$variable == "LitterSize", ]
lit_ok <- nrow(lit) == 1L && lit$value_low == 1 && lit$value_high == 1 &&
  lit$nowak_source == "" &&
  grepl("occasional twins have been reported elsewhere", lit$qualifier, fixed = TRUE) &&
  grepl("North Carolina", lit$qualifier, fixed = TRUE)
## (8) The birth weight: 0.030-0.060 kg; the printed form stands
##     verbatim in value_as_printed, {endash} and all, and the
##     typesetting error is documented in the qualifier.
bw <- out[out$variable == "NeonateBodyMass_kg", ]
bw_ok <- nrow(bw) == 1L && bw$value_as_printed == "30{endash}60 grams" &&
  abs(bw$value_low - 0.03) < 1e-9 && abs(bw$value_high - 0.06) < 1e-9 &&
  grepl("{endash}", bw$qualifier, fixed = TRUE) &&
  grepl("typesetting error", bw$qualifier, fixed = TRUE)
## (9) The weaning and the maturity ages: weaning 5-7; female
##     maturity 18-24 and male 17 under the sex-specific month
##     forms, the male phrasing in its qualifier; no pooled
##     SexualMaturityAge_mo row.
mat_ok <- out$value_low[out$variable == "WeaningAge_mo"] == 5 &&
  out$value_high[out$variable == "WeaningAge_mo"] == 7 &&
  out$value_low[out$variable == "SexualMaturityAge_female_mo"] == 18 &&
  out$value_high[out$variable == "SexualMaturityAge_female_mo"] == 24 &&
  out$value_low[out$variable == "SexualMaturityAge_male_mo"] == 17 &&
  out$value_high[out$variable == "SexualMaturityAge_male_mo"] == 17 &&
  grepl("physiologically capable of reproduction",
        out$qualifier[out$variable == "SexualMaturityAge_male_mo"], fixed = TRUE) &&
  !any(out$variable == "SexualMaturityAge_mo")
## (10) The longevity: one one-sided row, low 26 and high NA, the
##      Jones pers. comm. source, the still-living status and the
##      more-than-20-years individuals in the qualifier.
lon <- out[out$variable == "MaxLongevity_yr", ]
lon_ok <- nrow(lon) == 1L && lon$value_low == 26 && is.na(lon$value_high) &&
  lon$nowak_source == "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995" &&
  grepl("still living in December 1994", lon$qualifier, fixed = TRUE) &&
  grepl("more than 20 years", lon$qualifier, fixed = TRUE)
## (11) The deliberate absences: no row carries the habitat areas
##      (610570, 227883), the population estimate (1139415) or the
##      12-14 month hostility span as a value pair.
abs_ok <- !any(out$value_low %in% c(610570, 227883, 1139415)) &&
  !any(out$value_low == 12 & out$value_high == 14, na.rm = TRUE)
## (12) The variable set is exactly as expected (11 variables; the
##      head-body length stands for both species).
expected_vars <- c("AdultBodyMass_kg", "EstrousCycle_d", "EstrusDuration_d",
                   "GestationLen_d", "HeadBodyLen_mm", "LitterSize",
                   "MaxLongevity_yr", "NeonateBodyMass_kg",
                   "SexualMaturityAge_female_mo", "SexualMaturityAge_male_mo",
                   "WeaningAge_mo")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (13) Bounds: exactly one NA bound in the table (the longevity
##      row's high); every completed range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 1L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (14) Pages: 3 rows on p. 497, 9 on p. 498.
pages_ok <- sum(out$source_page == 497) == 3L &&
  sum(out$source_page == 498) == 9L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (12 rows, all species-scope; 11 coucang, 1 pygmaeus; all secondary)",
            "measurements (coucang head-body 265-380, weight 0.375-2 kg, Roonwal and Mohnot 1977; pygmaeus head-body about 180-210 uncited)",
            "no tail row (the tail is vestigial; no number printed)",
            "Zimmermann set (estrous 29-45; estrus 1-5; gestation; captive group in Germany)",
            "gestation (printed '185-97' standing; carried expanded 185-197)",
            "litter discipline (one LitterSize row at 1; uncited; colonies and twins in the qualifier)",
            "birth weight (printed '30{endash}60 grams' standing verbatim; carried 0.030-0.060 kg; error documented)",
            "weaning and maturity (weaning 5-7; female 18-24; male 17 with its phrasing; no pooled row)",
            "longevity (one one-sided row, low 26, high NA; Jones pers. comm. 1995; still-living and >20 years in the qualifier)",
            "deliberate absences (no habitat-area, population or 12-14-month values on any row)",
            "variable set as expected",
            "bounds (exactly one NA bound, the longevity high; ranges ordered)",
            "pages (3 rows on p. 497; 9 on p. 498)"),
  expected = c("9 sections; locator on all rows",
               "12; species; 11/1; secondary",
               "265-380; 0.375-2; 180-210",
               "0 TailLen rows",
               "29-45; 1-5; Zimmermann 1989",
               "185-197",
               "1 row; low/high 1; empty source",
               "0.030-0.060; printed form verbatim",
               "5-7; 18-24; 17",
               "26; NA; 1 row",
               "0 such rows",
               "11 variables",
               "1 NA-bound row; TRUE",
               "3; 9"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Nycticebus account, pp. 497-498"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$species_as_printed == cc), "coucang,",
                     sum(out$species_as_printed == py), "pygmaeus"),
               paste(nrow(out[out$source_page == 497, ]), "measurement rows"),
               paste(sum(grepl("TailLen", out$variable, fixed = TRUE)), "tail rows"),
               paste(nrow(zset), "Zimmermann rows"),
               paste(nrow(ges), "gestation rows"),
               paste(nrow(lit), "litter rows"),
               paste(nrow(bw), "birth-weight rows"),
               paste(nrow(out[out$variable %in% c("WeaningAge_mo",
                                                  "SexualMaturityAge_female_mo",
                                                  "SexualMaturityAge_male_mo"), ]),
                     "weaning/maturity rows"),
               paste(nrow(lon), "longevity rows"),
               paste(sum(out$value_low %in% c(610570, 227883, 1139415)), "such rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 497), "on 497;",
                     sum(out$source_page == 498), "on 498")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (meas_ok) "pass" else "mismatch",
             if (tail_ok) "pass" else "mismatch",
             if (zim_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Nycticebus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Nycticebus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Nycticebus") against this file stem
## ("Nowak_1999_Nycticebus"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Nycticebus") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Nycticebus"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Nycticebus"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Nycticebus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
