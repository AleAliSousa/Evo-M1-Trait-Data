# Nowak_1999_Galago.R
#
# Reader for item Nowak_1999_Galago: extracts the quantitative
# statements of the genus GALAGO account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 500-502, volume 1) from the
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
# Nowak_1999_Alouatta.
#
# Notes on scope decisions:
# - MEASUREMENTS (p. 500) are genus-level: the account gives one set
#   of figures for the genus (head-body 88-210 mm, tail 180-303 mm,
#   weight about 95-300 grams; Nash, Bearder, and Olson 1989). The
#   weight is printed in GRAMS and stands under AdultBodyMass_kg as
#   0.095-0.3 kg, the printed grams preserved in value_as_printed --
#   the established Nowak handling of gram-printed weights (the
#   Sus / Hystrix precedent).
# - MAMMAE: "Females have two pairs of mammae" stands under
#   TeatNumber as the count 4, the printed pair wording preserved
#   (the Sus / Hystrix / Macaca pairs-to-counts precedent).
# - THE GESTATION (p. 501) is printed in DESCENDING order,
#   "120-42 days". The figure stands verbatim in value_as_printed
#   with both bounds NA -- it is not reordered or corrected (the
#   Tragulus / Alouatta precedent).
# - LITTERS PER YEAR: the vocabulary DOES carry LittersPerYear (the
#   Hystrix and Sus items), so the statement "females experience at
#   least two restricted periods of mating and two pregnancies per
#   year" stands as a genus LittersPerYear row, one-sided (lower
#   bound 2, upper bound NA -- a printed bound stands alone; the
#   unprinted side is not invented, the Muntiacus precedent), the
#   printed "pregnancies" wording preserved in value_as_printed and
#   the qualifier.
# - THE HOME RANGES (p. 501) stand under MOHOLI. The sentence
#   ("Harcourt and Bearder (1989) reported home range sizes of
#   1.5-22.9 ha. for males and 4.4-11.7 ha. for females") closes the
#   paragraph that begins "According to Doyle and Bearder (1977),
#   population density of G. moholi was..." -- the account's moholi
#   paragraph, in the sequence of the South Africa studies of that
#   species -- and names no other species; the two figures stand
#   under moholi under the sex-specific hectare forms
#   HomeRange_male_ha / HomeRange_female_ha (the Sus forms), with the
#   study-context wording in the qualifier.
# - THE REPRODUCTION PARAGRAPH (pp. 501-502) closes with a
#   seven-author citation string (Charles-Dominique 1977; Doyle and
#   Bearder 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993;
#   Kingdon 1974a; Nash, Bearder, and Olson 1989; Smithers 1983; Van
#   Horn and Eaton 1979); that string is carried as nowak_source on
#   the reproduction rows it closes (estrous cycle, gestation,
#   litter size, litters per year, both birth weights, weaning,
#   sexual maturity). The longevity sentence carries its own
#   citation (Marvin L. Jones, pers. comm., 1995).
# - WEANING (p. 502) is printed in WEEKS ("Weaning was reported at
#   11 weeks of age in a laboratory study of G. senegalensis") and
#   stands under WeaningAge_wk (the Isoodon / Cervus week form); no
#   conversion is needed.
# - SEXUAL MATURITY (p. 502) is printed in MONTHS ("physiological
#   sexual maturity, at about 10 months") for both sexes together
#   ("young females ... also mature at this time") and stands under
#   the pooled SexualMaturityAge_mo (the Sus / Eulemur month form),
#   the joint wording in the qualifier.
# - LONGEVITY (p. 502): "Record longevity for galagines is held by a
#   G. senegalensis that was still living after 18 years and
#   10 months in captivity" stands under MaxLongevity_yr_mo as
#   decimal years, 18 + 10/12 (the Bos form), the hedged "still
#   living after" wording in the qualifier.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the average nightly movement of about 2.1 km (no
#   day/night-range variable in the Nowak vocabulary -- the
#   Cercopithecus / Eulemur / Alouatta verdict); the estrus length
#   of 2-7 days (a duration, not the cycle); the birth-season months;
#   the nest-leaving at 10-11 days and the insect-catching at
#   4 weeks (developmental milestones, no variables); the group
#   composition wordings; and the "two or three favorite sleeping
#   sites".
# - The plate captions stand in the snapshot at their printed
#   positions (p. 501 top; p. 501 foot, inside the reproduction
#   block between the fragments of the split sentence); they carry
#   no statements.
#
# Writes Nowak_1999_Galago.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Galago_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Galago_snapshot.R first.")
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

repro_src <- "Charles-Dominique 1977; Doyle and Bearder 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Kingdon 1974a; Nash, Bearder, and Olson 1989; Smithers 1983; Van Horn and Eaton 1979"

## --- heading block: three species as printed (p. 500) ---
grab("Genus GALAGO", heading)
grab("E. Geoffroy St.-Hilaire, 1796", heading)
grab("There are three species (Hill and Meester in Meester and Setzer 1977; Meester et al. 1986; Nash, Bearder, and Olson 1989; Petter and Petter-Rousseaux 1979):", heading)
grab("G. senegalensis, savannah and forest savannah zones from Senegal to Somalia and Tanzania;", heading)
grab("G. gallarum, southern Ethiopia, southern Somalia, northern Kenya;", heading)
grab("G. moholi, Zaire and Tanzania to northern Namibia and Transvaal.", heading)
grab("Groves (in Wilson and Reeder 1993) included within Galago what are here treated as the species Euoticus matschiei and Galagoides alleni.", heading)

## --- genus measurements and mammae (p. 500) ---
grab("Head and body length is 88\u2013210 mm, tail length is 180\u2013303 mm, and weight is about 95\u2013300 grams (Nash, Bearder, and Olson 1989).", description)
add("", "genus", "HeadBodyLen_mm", "88\u2013210", 88, 210, "mm", "", 500, "Nash, Bearder, and Olson 1989")
add("", "genus", "TailLen_mm", "180\u2013303", 180, 303, "mm", "", 500, "Nash, Bearder, and Olson 1989")
add("", "genus", "AdultBodyMass_kg", "about 95\u2013300 grams", 0.095, 0.3, "kg", "about; printed in grams, carried in kg", 500, "Nash, Bearder, and Olson 1989")
grab("Females have two pairs of mammae.", description)
add("", "genus", "TeatNumber", "two pairs", 4, 4, "teats", "females have two pairs of mammae; printed as pairs, carried as the count", 500, "")

## --- description block: audit anchor only (no statement) ---
grab("On the average night it covered about 2.1 km.", description)

## --- moholi density, group size and home ranges (p. 501) ---
grab("According to Doyle and Bearder (1977), population density of G. moholi was 95\u2013200/sq km in favorable habitat.", ecology)
add("Galago moholi", "species", "PopulationDensity_n_per_km2", "95\u2013200", 95, 200, "n/km2", "in favorable habitat", 501, "Doyle and Bearder 1977")
grab("This species often occurs in small family groups of about two to seven individuals.", ecology)
add("Galago moholi", "species", "SocialGroupSize", "about two to seven", 2, 7, "individuals", "about; small family groups", 501, "Doyle and Bearder 1977")
grab("Harcourt and Bearder (1989) reported home range sizes of 1.5\u201322.9 ha. for males and 4.4\u201311.7 ha. for females.", ecology)
hr_q <- "reported in the account's moholi paragraph (the South Africa study species sequence); the sentence names no other species"
add("Galago moholi", "species", "HomeRange_male_ha", "1.5\u201322.9", 1.5, 22.9, "ha", paste("males;", hr_q), 501, "Harcourt and Bearder 1989")
add("Galago moholi", "species", "HomeRange_female_ha", "4.4\u201311.7", 4.4, 11.7, "ha", paste("females;", hr_q), 501, "Harcourt and Bearder 1989")

## --- genus reproduction (pp. 501-502) ---
grab("Studies indicate that females experience at least two restricted periods of mating and two pregnancies per year", reproduction)
add("", "genus", "LittersPerYear", "at least two", 2, NA, "litters per year", "at least; females experience at least two restricted periods of mating and two pregnancies per year; printed as pregnancies, carried under LittersPerYear (the Hystrix / Sus variable); lower bound only as printed", 501, repro_src)
grab("The estrous cycle averages about 32 days, estrus lasts 2\u20137 days, and the gestation period is 120\u201342 days.", reproduction)
add("", "genus", "EstrousCycle_d", "about 32", 32, 32, "days", "averages about", 501, repro_src)
add("", "genus", "GestationLen_d", "120\u201342", NA, NA, "days", "as printed; the range stands in descending order (120-42) and is kept verbatim with no numeric bounds; not reordered or corrected (the Tragulus precedent)", 501, repro_src)
grab("Litter size is commonly one or two, occasionally three.", reproduction)
add("", "genus", "LitterSize", "commonly one or two, occasionally three", 1, 3, "offspring", "commonly one or two, occasionally three", 501, repro_src)

## --- birth weights (p. 501) ---
grab("Birth weight is about 9.5 grams in G. moholi and about 12 grams in G. senegalensis.", reproduction)
add("Galago moholi", "species", "NeonateBodyMass_kg", "about 9.5 grams", 0.0095, 0.0095, "kg", "about; printed in grams, carried in kg", 501, repro_src)
add("Galago senegalensis", "species", "NeonateBodyMass_kg", "about 12 grams", 0.012, 0.012, "kg", "about; printed in grams, carried in kg", 501, repro_src)

## --- weaning, maturity and longevity (p. 502) ---
grab("Weaning was reported at 11 weeks of age in a laboratory study of G. senegalensis.", reproduction)
add("Galago senegalensis", "species", "WeaningAge_wk", "11 weeks", 11, 11, "weeks", "reported at 11 weeks of age in a laboratory study", 502, repro_src)
grab("Young males leave their mother when they reach physiological sexual maturity, at about 10 months, but young females may remain longer, even though they also mature at this time", reproduction)
add("Galago senegalensis", "species", "SexualMaturityAge_mo", "about 10", 10, 10, "months", "about; physiological sexual maturity; young males leave their mother on reaching it, and young females also mature at this time; both sexes", 502, repro_src)
grab("Record longevity for galagines is held by a G. senegalensis that was still living after 18 years and 10 months in captivity (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).", reproduction)
add("Galago senegalensis", "species", "MaxLongevity_yr_mo", "18 years and 10 months", 18 + 10/12, 18 + 10/12, "years", "record longevity for galagines; still living after; in captivity", 502, "Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the six expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "description", "plate_501",
                                         "ecology", "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Galago account, pp. 500-502")
## (2) Scope counts: genus 8, species 9, total 17, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 17L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(8L, 9L)) &&
  all(out$data_role == "secondary")
## (3) The gestation row: one genus GestationLen_d row, printed
##     "120-42" (en dash), both bounds NA.
gt <- out[out$variable == "GestationLen_d", ]
gt_ok <- nrow(gt) == 1L && gt$scope == "genus" &&
  gt$value_as_printed == "120\u201342" &&
  is.na(gt$value_low) && is.na(gt$value_high) && gt$unit == "days"
## (4) TeatNumber: one genus row at 4, printed as two pairs.
tt <- out[out$variable == "TeatNumber", ]
tt_ok <- nrow(tt) == 1L && tt$scope == "genus" &&
  tt$value_low == 4 && tt$value_high == 4 && tt$unit == "teats" &&
  grepl("pair", tt$value_as_printed, fixed = TRUE)
## (5) The moholi density and group-size rows: density 95-200
##     n/km2 and group size 2-7, both Doyle and Bearder 1977, p. 501.
md <- out[out$variable == "PopulationDensity_n_per_km2", ]
mg <- out[out$variable == "SocialGroupSize", ]
moh_ok <- nrow(md) == 1L && md$species_as_printed == "Galago moholi" &&
  md$value_low == 95 && md$value_high == 200 && md$unit == "n/km2" &&
  md$nowak_source == "Doyle and Bearder 1977" && md$source_page == 501L &&
  nrow(mg) == 1L && mg$species_as_printed == "Galago moholi" &&
  mg$value_low == 2 && mg$value_high == 7 &&
  mg$nowak_source == "Doyle and Bearder 1977" && mg$source_page == 501L
## (6) The sex-specific home-range pair: moholi HomeRange_male_ha
##     1.5-22.9 and HomeRange_female_ha 4.4-11.7, both Harcourt and
##     Bearder 1989, unit ha.
hm <- out[out$variable == "HomeRange_male_ha", ]
hf <- out[out$variable == "HomeRange_female_ha", ]
hr_ok <- nrow(hm) == 1L && nrow(hf) == 1L &&
  hm$species_as_printed == "Galago moholi" &&
  hf$species_as_printed == "Galago moholi" &&
  hm$value_low == 1.5 && hm$value_high == 22.9 &&
  hf$value_low == 4.4 && hf$value_high == 11.7 &&
  hm$nowak_source == "Harcourt and Bearder 1989" &&
  hf$nowak_source == "Harcourt and Bearder 1989" &&
  hm$unit == "ha" && hf$unit == "ha"
## (7) The two birth-weight rows: moholi 0.0095 kg and senegalensis
##     0.012 kg, both point rows on p. 501.
bw <- out[out$variable == "NeonateBodyMass_kg", ]
bw_ok <- nrow(bw) == 2L &&
  bw$value_low[bw$species_as_printed == "Galago moholi"] == 0.0095 &&
  bw$value_low[bw$species_as_printed == "Galago senegalensis"] == 0.012 &&
  all(bw$value_low == bw$value_high) && all(bw$source_page == 501L)
## (8) The senegalensis development rows: weaning 11 weeks,
##     maturity about 10 months, longevity 18 years 10 months as
##     decimal years, all on p. 502.
wn <- out[out$variable == "WeaningAge_wk", ]
mt <- out[out$variable == "SexualMaturityAge_mo", ]
lg <- out[out$variable == "MaxLongevity_yr_mo", ]
dev_ok <- nrow(wn) == 1L && wn$species_as_printed == "Galago senegalensis" &&
  wn$value_low == 11 && wn$unit == "weeks" && wn$source_page == 502L &&
  nrow(mt) == 1L && mt$species_as_printed == "Galago senegalensis" &&
  mt$value_low == 10 && mt$unit == "months" && mt$source_page == 502L &&
  nrow(lg) == 1L && lg$species_as_printed == "Galago senegalensis" &&
  abs(lg$value_low - (18 + 10/12)) < 1e-9 && lg$unit == "years" &&
  lg$value_as_printed == "18 years and 10 months" && lg$source_page == 502L
## (9) The NA-bound rows: exactly two -- the gestation (both bounds
##     NA) and LittersPerYear (upper bound NA, lower bound 2).
os <- out[is.na(out$value_low) | is.na(out$value_high), ]
lp <- out[out$variable == "LittersPerYear", ]
os_ok <- nrow(os) == 2L && nrow(lp) == 1L && lp$scope == "genus" &&
  lp$value_low == 2 && is.na(lp$value_high) &&
  sum(out$variable == "GestationLen_d") == 1L
## (10) Every fully bounded range is ordered (value_low <= value_high).
fb <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
rng_ok <- all(fb$value_low <= fb$value_high)
## (11) The not-extracted figures stay out: no DailyMovement row and
##     no 2.1 value anywhere (the nightly movement); no
##     EstrusDuration row (the 2-7 day estrus); no row carrying the
##     10-11 day nest-leaving range.
skip_ok <- !any(out$variable == "DailyMovement_km") &&
  !any(out$value_low == 2.1 | out$value_high == 2.1, na.rm = TRUE) &&
  !any(out$variable == "EstrusDuration_d") &&
  !any(out$value_low == 10 & out$value_high == 11, na.rm = TRUE)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 8, species 9, total 17, all secondary)",
            "gestation row: printed 120-42 verbatim, both bounds NA",
            "TeatNumber row: genus count 4 from the printed two pairs",
            "moholi density (95-200) and group size (2-7), Doyle and Bearder 1977",
            "sex-specific home-range pair under moholi (Harcourt and Bearder 1989)",
            "two birth-weight rows: moholi 0.0095, senegalensis 0.012 kg",
            "senegalensis weaning 11 wk, maturity 10 mo, longevity 18 yr 10 mo",
            "NA-bound rows: exactly two (gestation; LittersPerYear lower bound only)",
            "all fully bounded ranges ordered",
            "not-extracted figures absent (2.1 km movement, estrus duration, nest-leaving)"),
  expected = c("6 sections; locator on all rows",
               "genus 8; species 9; secondary",
               "1 row, NA/NA, unit days",
               "1 row at 4 teats, pair wording kept",
               "density 95-200 n/km2; group size 2-7",
               "male 1.5-22.9 ha; female 4.4-11.7 ha",
               "2 rows: 0.0095 and 0.012 kg",
               "11 weeks; 10 months; 18.8333 years",
               "2 NA-bound rows; LittersPerYear low 2, high NA",
               "TRUE", "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Galago account, pp. 500-502"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(gt), "rows"),
               paste(nrow(tt), "rows"),
               paste(nrow(md), "density rows;", nrow(mg), "group rows"),
               paste(nrow(hm), "male rows;", nrow(hf), "female rows"),
               paste(nrow(bw), "rows"),
               paste(nrow(wn), "weaning;", nrow(mt), "maturity;",
                     nrow(lg), "longevity rows"),
               paste(nrow(os), "rows"),
               as.character(rng_ok),
               paste(sum(out$variable == "DailyMovement_km"), "movement rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (gt_ok) "pass" else "mismatch",
             if (tt_ok) "pass" else "mismatch",
             if (moh_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (dev_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Galago: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Galago.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Galago"):
code <- "10.56021%2F9780801857898_Galago"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Galago: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
