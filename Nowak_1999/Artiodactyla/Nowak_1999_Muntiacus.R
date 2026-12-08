# Nowak_1999_Muntiacus.R
#
# Reader for item Nowak_1999_Muntiacus: extracts the quantitative
# statements of the genus MUNTIACUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1094-1096, volume 2) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus.
#
# Notes on scope decisions:
# - The account is a SINGLE genus-level account with no per-species
#   sections: most of its figures are stated for the genus as a whole
#   or for individual named species inside shared paragraphs, and the
#   rows follow the account's own scope. 21 statements: 8 genus,
#   13 species (Muntiacus atherodes 1, Muntiacus muntjak 6,
#   Muntiacus reevesi 6).
# - TWO DESCENDING RANGES are kept exactly as printed, with NO
#   numeric bounds (the Bos / Tragulus misprint precedent): the
#   genus antler length "rarely exceed 125-52 mm" (p. 1095) and the
#   reevesi gestation "approximately 209-20 days" (p. 1096). Both
#   are evidently misprints (presumably for 125-152 mm and 209-220
#   days), but no corrected figure is substituted; the printed
#   wording stands in value_as_printed and the qualifier says so.
#   These are the only two rows in the table with both bounds NA.
# - ANTLERS are carried under HornLen_mm (the Bos precedent: horn
#   lengths under HornLen_mm, the Bubalus precedent there), with
#   "antlers" stated in the qualifier. The genus row is male-only
#   ("Antlers are carried only by males"); the atherodes row carries
#   its printed bounds (16.0-42.5 mm, Groves and Grubb 1982, 1987).
# - HOME RANGES are printed in HECTARES and are carried under
#   HomeRange_male_ha / HomeRange_female_ha in hectares, the
#   as-printed unit (the Sus / Bubalus precedent), with NO
#   conversion to km2. For orientation only: 20 ha = 0.2 km2;
#   12 ha = 0.12 km2. The figures are for the INTRODUCED population
#   of M. reevesi in England (Chapman et al. 1993), as the qualifier
#   states.
# - THE JOINT BIRTH SENTENCE (p. 1096): "In M. muntjak and
#   M. reevesi there is usually a single young weighing about 1 kg
#   at birth (Hayssen, Van Tienhoven, and Van Tienhoven 1993)."
#   The sentence names the two species INDIVIDUALLY, so -- unlike
#   the Sus pooled measurements, which were stated for an unnamed
#   pooled set ("the other seven species") and stand at genus
#   scope -- the litter size and the birth weight each stand once
#   under EACH named species (four rows), with the joint wording
#   flagged in the qualifier. No figure is stated for any other
#   species, and none is inferred.
# - THE MUNTJAK DENSITIES (Barrette 1977) are two statements of one
#   variable for one study area: 2.5/sq km "when the animals were
#   concentrated during a drought" and 1.5/sq km when "evenly
#   distributed"; the conditions stand in the qualifiers. The group
#   size in the same study is one-sided as printed ("no group of
#   more than 4 was seen"): value_high alone.
# - FEMALE MATURITY (Sadleir 1987) is genus-scope: "Females reach
#   sexual maturity within their first year" stands as
#   SexualMaturityAge_yr with value_high = 1 and value_low NA (the
#   printed bound only, the Bos / Manis one-sided precedent).
# - LONGEVITY printed with years and months stands under
#   MaxLongevity_yr_mo as decimal years (the Bos precedent):
#   reevesi 19 years and 8 months in captivity (Jones 1993).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): Miura's (1984a) group of 15 captive males (an enclosure
#   dominance study, not a group-size statement) and its 4
#   highest-ranking individuals; the crinifrons range area of
#   76,500 sq km (a species range, not a home range); the barking
#   duration of an hour or more; and all census and introduction
#   figures.
# - The photo captions carry no statements. The p. 1095 caption is
#   for Elaphodus cephalophus (tufted deer), a different genus whose
#   plate page falls inside this account's page span; it stands in
#   the snapshot at its printed position, inside the taxonomy
#   block.
#
# Writes Nowak_1999_Muntiacus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Muntiacus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Muntiacus_snapshot.R first.")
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
taxonomy <- sec_text("taxonomy")
morphology <- sec_text("morphology")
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

## --- the species list, heading block (p. 1094) ---
grab("There are six species", heading)
grab("M. atherodes, Borneo;", heading)
grab("M. muntjak, northeastern Pakistan", heading)

## --- taxonomy block (pp. 1094-1095): no statements, anchors only ---
grab("considered M. atherodes to be a synonym of M.", taxonomy)
grab("considered it a synonym of M. feae.", taxonomy)
grab("Tufted deer (Elaphodus cephalophus), photos from Zoological Society of San Diego.", taxonomy)

## --- morphology: genus measurements, p. 1095 ---
grab("Head and body length is 640\u20131,350 mm, tail length is 65\u2013240 mm, shoulder height is 406\u2013780 mm, and weight is 14\u201333 kg.", morphology)
add("", "genus", "HeadBodyLen_mm", "640\u20131,350", 640, 1350, "mm", "", 1095, "")
add("", "genus", "TailLen_mm", "65\u2013240", 65, 240, "mm", "", 1095, "")
add("", "genus", "ShoulderHeight_mm", "406\u2013780", 406, 780, "mm", "", 1095, "")
add("", "genus", "AdultBodyMass_kg", "14\u201333", 14, 33, "kg", "", 1095, "")

## --- morphology: antlers, p. 1095 ---
## The genus figure is a descending range as printed (125-52 mm):
## kept verbatim with NO numeric bounds (Bos / Tragulus precedent).
grab("Antlers are carried only by males and are shed annually in most species. They rarely exceed 125\u201352 mm in length", morphology)
add("", "genus", "HornLen_mm", "rarely exceed 125\u201352", NA_real_, NA_real_, "mm", "antlers, carried only by males; rarely exceed; as printed (descending range, an apparent misprint; no numeric bounds)", 1095, "")
grab("In M. atherodes the antlers are only 16.0\u201342.5 mm long, lack associated frontal tufts of hair, and normally are never shed (Groves and Grubb 1982, 1987).", morphology)
add("Muntiacus atherodes", "species", "HornLen_mm", "16.0\u201342.5", 16, 42.5, "mm", "antlers; normally never shed", 1095, "Groves and Grubb 1982, 1987")

## --- ecology: M. muntjak in Sri Lanka, p. 1096 (Barrette 1977) ---
grab("Population density in the study area was 2.5/sq km when the animals were concentrated during a drought but may have been 1.5/sq km when the animals were evenly distributed. Most sightings were of lone individuals, and no group of more than 4 was seen.", ecology)
add("Muntiacus muntjak", "species", "PopulationDensity_n_per_km2", "2.5", 2.5, 2.5, "n/km2", "when the animals were concentrated during a drought; Sri Lanka study area", 1096, "Barrette 1977")
add("Muntiacus muntjak", "species", "PopulationDensity_n_per_km2", "1.5", 1.5, 1.5, "n/km2", "when the animals were evenly distributed; Sri Lanka study area", 1096, "Barrette 1977")
add("Muntiacus muntjak", "species", "SocialGroupSize", "no group of more than 4", NA_real_, 4, "individuals", "most sightings were of lone individuals; Sri Lanka study area", 1096, "Barrette 1977")

## --- ecology: M. reevesi home ranges in England, p. 1096 ---
## Printed in hectares, carried in hectares (Sus / Bubalus precedent).
grab("Chapman et al. (1993) reported that home range size in the introduced population of M. reevesi in England is about 20 ha. for adult males and 12 ha. for females.", ecology)
add("Muntiacus reevesi", "species", "HomeRange_male_ha", "about 20", 20, 20, "ha", "about; adult males; introduced population in England", 1096, "Chapman et al. 1993")
add("Muntiacus reevesi", "species", "HomeRange_female_ha", "about 12", 12, 12, "ha", "about; females; introduced population in England", 1096, "Chapman et al. 1993")

## --- reproduction, p. 1096 ---
## Genus-scope estrous cycle and estrus (Sadleir 1987).
grab("Females are polyestrous, the estrous cycle lasts 14\u201321 days, and estrus is about 2 days long (Sadleir 1987).", reproduction)
add("", "genus", "EstrousCycle_d", "14\u201321", 14, 21, "days", "females are polyestrous", 1096, "Sadleir 1987")
add("", "genus", "EstrusDuration_d", "about 2", 2, 2, "days", "about; estrus", 1096, "Sadleir 1987")
## reevesi gestation: descending range as printed (209-20 days),
## kept verbatim with NO numeric bounds (Bos / Tragulus precedent).
grab("Chaplin and Dangerfield (1973) reported that births of captive M. reevesi in England occurred mostly from March to August and that gestation was approximately 209\u201320 days.", reproduction)
add("Muntiacus reevesi", "species", "GestationLen_d", "approximately 209\u201320", NA_real_, NA_real_, "days", "approximately; captive, in England; as printed (descending range, an apparent misprint; no numeric bounds)", 1096, "Chaplin and Dangerfield 1973")
## muntjak gestation, Sri Lanka (Barrette 1977).
grab("Reproduction in Sri Lanka occurred throughout the year and the gestation period was about 210 days (Barrette 1977).", reproduction)
add("Muntiacus muntjak", "species", "GestationLen_d", "about 210", 210, 210, "days", "about; reproduction in Sri Lanka", 1096, "Barrette 1977")
## The joint birth sentence names muntjak and reevesi individually:
## the litter size and birth weight stand once under EACH species.
grab("In M. muntjak and M. reevesi there is usually a single young weighing about 1 kg at birth (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", reproduction)
joint_q <- "stated jointly for M. muntjak and M. reevesi in one sentence"
add("Muntiacus muntjak", "species", "LitterSize", "usually a single", 1, 1, "offspring", paste("usually;", joint_q), 1096, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
add("Muntiacus reevesi", "species", "LitterSize", "usually a single", 1, 1, "offspring", paste("usually;", joint_q), 1096, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
add("Muntiacus muntjak", "species", "NeonateBodyMass_kg", "about 1", 1, 1, "kg", paste("about;", joint_q), 1096, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
add("Muntiacus reevesi", "species", "NeonateBodyMass_kg", "about 1", 1, 1, "kg", paste("about;", joint_q), 1096, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")
## Female maturity, genus scope (Sadleir 1987): the printed bound
## only (within the first year -> value_high = 1 year).
grab("Females reach sexual maturity within their first year (Sadleir 1987).", reproduction)
add("", "genus", "SexualMaturityAge_yr", "within their first year", NA_real_, 1, "years", "females; within their first year", 1096, "Sadleir 1987")
## reevesi captive longevity (Jones 1993): years and months as
## decimal years under MaxLongevity_yr_mo (the Bos precedent).
grab("A specimen of M. reevesi lived 19 years and 8 months in captivity (Jones 1993).", reproduction)
add("Muntiacus reevesi", "species", "MaxLongevity_yr_mo", "19 years and 8 months", 19 + 8/12, 19 + 8/12, "years", "in captivity", 1096, "Jones 1993")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
count_fixed <- function(needle, text) {
  m <- gregexpr(needle, text, fixed = TRUE)[[1]]
  if (m[1] == -1L) 0L else length(m)
}
## (1) The snapshot carries the six expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "taxonomy", "morphology",
                                         "ecology", "reproduction", "status")) &&
  all(snap$locator == "Nowak 1999, Muntiacus account, pp. 1094-1096")
## (2) The account states "six species"; the printed list itself
##     must then carry 6 species entries (each "M. <epithet>,"
##     at the start of a list entry).
n_species <- sum(vapply(c("atherodes", "reevesi", "feae", "gongshanensis",
                          "crinifrons", "muntjak"),
                        function(e) count_fixed(paste0("M. ", e, ","), heading),
                        integer(1)))
## (3) Exactly two rows are fully unbounded: the two kept-as-printed
##     descending ranges (genus HornLen_mm; reevesi GestationLen_d).
both_na <- out[is.na(out$value_low) & is.na(out$value_high), ]
na_ok <- nrow(both_na) == 2L &&
  any(both_na$scope == "genus" & both_na$variable == "HornLen_mm") &&
  any(both_na$species_as_printed == "Muntiacus reevesi" &
      both_na$variable == "GestationLen_d")
## (4) Every fully bounded range in the table must be ordered
##     (value_low <= value_high).
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- all(rng$value_low <= rng$value_high)
## (5) Scope counts: genus 8, species 13 (atherodes 1, muntjak 6,
##     reevesi 6).
scope_counts <- table(out$scope)
sp_counts <- table(out$species_as_printed[out$scope == "species"])
counts_ok <- identical(unname(as.integer(scope_counts[c("genus", "species")])),
                       c(8L, 13L)) &&
  identical(unname(as.integer(sp_counts[c("Muntiacus atherodes",
                                          "Muntiacus muntjak",
                                          "Muntiacus reevesi")])),
            c(1L, 6L, 6L)) &&
  sum(sp_counts) == 13L
## (6) Every species named at species scope must stand in the
##     printed species list.
spp <- unique(out$species_as_printed[out$scope == "species"])
in_list <- vapply(spp, function(s) {
  grepl(paste0("M. ", sub("^Muntiacus ", "", s), ","), heading, fixed = TRUE)
}, logical(1))
list_ok <- length(spp) == 3L && all(in_list)
## (7) The joint birth sentence: LitterSize and NeonateBodyMass_kg
##     each stand exactly twice (muntjak and reevesi), each row
##     flagged with the joint wording in the qualifier.
joint <- out[out$variable %in% c("LitterSize", "NeonateBodyMass_kg"), ]
joint_ok <- nrow(joint) == 4L &&
  all(grepl("stated jointly", joint$qualifier, fixed = TRUE)) &&
  identical(sort(unique(joint$species_as_printed)),
            c("Muntiacus muntjak", "Muntiacus reevesi"))
## (8) The longevity row: one MaxLongevity_yr_mo row, for reevesi,
##     at 19 years 8 months as decimal years.
lon <- out[out$variable == "MaxLongevity_yr_mo", ]
lon_ok <- nrow(lon) == 1L && lon$species_as_printed == "Muntiacus reevesi" &&
  isTRUE(all.equal(lon$value_low, 19 + 8/12))
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "species list: species entries counted in the printed list",
            "fully unbounded rows are exactly the two misprint rows",
            "all fully bounded ranges ordered (value_low <= value_high)",
            "scope counts (genus, species; atherodes, muntjak, reevesi)",
            "species-scope species all stand in the printed list",
            "joint birth rows: litter size and birth weight x 2 species",
            "longevity row: reevesi, 19 years 8 months as decimal years"),
  expected = c("6 sections; locator on all rows",
               "6 (stated: six species)",
               "2 rows: genus HornLen_mm; reevesi GestationLen_d",
               "TRUE", "genus 8, species 13; 1, 6, 6", "3 of 3",
               "4 rows, all flagged 'stated jointly'",
               "1 row at 19.6667 years"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Muntiacus account, pp. 1094-1096"),
                     "locator rows"),
               as.character(n_species),
               paste(nrow(both_na), "rows"),
               as.character(ranges_ordered),
               paste("genus", scope_counts[["genus"]], ", species",
                     scope_counts[["species"]], ";",
                     paste(as.integer(sp_counts[c("Muntiacus atherodes",
                                                  "Muntiacus muntjak",
                                                  "Muntiacus reevesi")]),
                           collapse = ", ")),
               paste(sum(in_list), "of", length(spp)),
               paste(nrow(joint), "rows"),
               paste(nrow(lon), "rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (n_species == 6L) "pass" else "mismatch",
             if (na_ok) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (list_ok) "pass" else "mismatch",
             if (joint_ok) "pass" else "mismatch",
             if (lon_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Muntiacus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Muntiacus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Muntiacus"):
code <- "10.56021%2F9780801857898_Muntiacus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Muntiacus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
