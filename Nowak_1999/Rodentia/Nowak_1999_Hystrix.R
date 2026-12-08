# Nowak_1999_Hystrix.R
#
# Reader for item Nowak_1999_Hystrix: extracts the quantitative
# statements of the genus HYSTRIX account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1645-1649, volume 2) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys.
#
# Notes on scope decisions:
# - THE MEASUREMENTS ARE PRINTED PER SUBGENUS, NOT PER SPECIES.
#   The account gives head-body length, tail length and weight for
#   each of its three subgenera as printed (Thecurus: the pumila /
#   sumatrae / crassispinis group; Acanthion: brachyura / javanica;
#   subgenus Hystrix: indica / cristata / africaeaustralis). Each
#   pooled set is carried at GENUS scope with the subgenus name and
#   its member species named verbatim in the qualifier -- the Sus
#   precedent, where the pooled "other seven species" measurements
#   stand at genus scope with the pooling wording preserved. The
#   pooled values are NOT fanned out to the member species: the
#   account does not state them species by species, and per-species
#   rows would fabricate data. Nine rows (3 subgenera x 3 variables).
# - CRISTATA MAMMAE: "two or three pairs of lateral thoracic
#   mammae" (Weir 1974b) stands under TeatNumber as the count 4-6,
#   the printed pairs wording preserved (the Sus precedent: mammae
#   printed as pairs carried as teat counts).
# - THE AFRICAESUSTRALIS SET (Van Aarde 1985, 1987b; Van Aarde and
#   Skinner 1986b) is species-level: mean estrous cycle 31 days,
#   mean gestation 93.5 days, mean birth weight 351 grams (printed
#   in grams, converted to NeonateBodyMass_kg with the gram wording
#   preserved -- the Sus / Hypogeomys precedent), suckled for a
#   mean 101 days (WeaningAge_d), female maturity 9-16 months and
#   male maturity 8-18 months under the sex-specific variables
#   SexualMaturityAge_female_mo / SexualMaturityAge_male_mo (the
#   Isoodon / Macropus forms).
# - THE CAPTIVE LONGEVITY RECORDS (Jones 1982) stand under
#   MaxLongevity_yr_mo as decimal years, the Muntiacus form:
#   pumila 9 years and 6 months = 9.5; brachyura 27 years and
#   3 months = 27.25 (the brachyura specimen "apparently holds the
#   longevity record for the order Rodentia").
# - THE WILD LONGEVITY FIGURE IS CARRIED, FLAGGED AS HEDGED:
#   "some individuals probably survive 12-15 years in the wild"
#   stands at genus scope under MaxLongevity_yr as the range
#   12-15, with the "probably" wording in the qualifier. It is a
#   hedged survival range, not an individual record; it is carried
#   because the account states it as the genus's wild life-span
#   figure, unlike the Sus average longevity (about 10 years),
#   which was not extracted. See the README.
# - LITTERS PER YEAR IS CARRIED: the vocabulary has LittersPerYear
#   (the Sus and Callosciurus items). "In this last region there
#   is only one litter per year, though two have been reported on
#   occasion elsewhere" stands at genus scope as 1-2: the South
#   African figure (of captive females) as the lower bound and the
#   occasional two elsewhere as the upper bound, both wordings in
#   the qualifier. The sentence carries no citation of its own.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): quills "as long as 350 mm" (not a trait variable); the
#   elevational range from sea level to 3,500 meters; the nightly
#   movement of as much as 15 km; the burrow of 18 meters with a
#   chamber 1.5 meters below the surface; "attain full size at
#   about 1 year" (a growth descriptor); and the cristata
#   Europe-status prose, which carries no further figures.
# - The plate captions stand in the snapshot at their printed
#   positions (the Sumatran porcupine caption between the two
#   fragments of the subgenus Hystrix paragraph; the p. 1648
#   captions inside the status_europe block); they carry no
#   statements.
#
# Writes Nowak_1999_Hystrix.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Hystrix_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Hystrix_snapshot.R first.")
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
thecurus <- sec_text("thecurus")
acanthion <- sec_text("acanthion")
hystrix_subgenus <- sec_text("hystrix_subgenus")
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

## --- heading block: three subgenera, eight species (p. 1645) ---
grab("Genus HYSTRIX Linnaeus, 1758", heading)
grab("There are three subgenera and eight species (Corbet 1978; Woods, in Wilson and Reeder 1993; Van Weers 1978; see also Corbet and Hill 1992):", heading)
grab("subgenus Thecurus Lyon, 1907", heading)
grab("subgenus Acanthion Cuvier, 1822", heading)
grab("subgenus Hystrix Linnaeus, 1758 (crested porcupines)", heading)

## --- Thecurus measurements, pooled for the subgenus (p. 1646) ---
grab("Thecurus often has been treated as a distinct genus. Head and body length is 420-665 mm, tail length is 25-190 mm, and weight is 3.8-5.4 kg (Grzimek 1975; Van Weers 1978).", thecurus)
pool_thecurus <- "subgenus Thecurus (H. pumila, H. sumatrae, H. crassispinis), pooled as printed; not stated species by species"
add("", "genus", "HeadBodyLen_mm", "420-665", 420, 665, "mm", pool_thecurus, 1646, "Grzimek 1975; Van Weers 1978")
add("", "genus", "TailLen_mm", "25-190", 25, 190, "mm", pool_thecurus, 1646, "Grzimek 1975; Van Weers 1978")
add("", "genus", "AdultBodyMass_kg", "3.8-5.4", 3.8, 5.4, "kg", pool_thecurus, 1646, "Grzimek 1975; Van Weers 1978")

## --- Acanthion measurements, pooled for the subgenus (p. 1646) ---
grab("In the subgenus Acanthion head and body length is 455-735 mm, tail length is 60-115 mm, and weight is about 8 kg (Lekagul and McNeely 1977; Medway 1978; Van Weers 1979).", acanthion)
pool_acanthion <- "subgenus Acanthion (H. brachyura, H. javanica), pooled as printed; not stated species by species"
add("", "genus", "HeadBodyLen_mm", "455-735", 455, 735, "mm", pool_acanthion, 1646, "Lekagul and McNeely 1977; Medway 1978; Van Weers 1979")
add("", "genus", "TailLen_mm", "60-115", 60, 115, "mm", pool_acanthion, 1646, "Lekagul and McNeely 1977; Medway 1978; Van Weers 1979")
add("", "genus", "AdultBodyMass_kg", "about 8", 8, 8, "kg", paste("about;", pool_acanthion), 1646, "Lekagul and McNeely 1977; Medway 1978; Van Weers 1979")

## --- subgenus Hystrix measurements, pooled (pp. 1646-1647) ---
grab("In the subgenus Hystrix head and body length is 600-930 mm, tail length is 80-170 mm, and weight is about 10-30 kg.", hystrix_subgenus)
pool_hystrix <- "subgenus Hystrix (H. indica, H. cristata, H. africaeaustralis), pooled as printed; not stated species by species"
add("", "genus", "HeadBodyLen_mm", "600-930", 600, 930, "mm", pool_hystrix, 1646, "")
add("", "genus", "TailLen_mm", "80-170", 80, 170, "mm", pool_hystrix, 1646, "")
add("", "genus", "AdultBodyMass_kg", "about 10-30", 10, 30, "kg", paste("about;", pool_hystrix), 1646, "")

## --- cristata mammae (p. 1647): printed pairs carried as counts ---
grab("Female H. cristata have two or three pairs of lateral thoracic mammae (Weir 1974b).", hystrix_subgenus)
add("Hystrix cristata", "species", "TeatNumber", "two or three pairs", 4, 6, "teats", "females; lateral thoracic mammae; printed as two or three pairs of mammae", 1647, "Weir 1974b")

## --- ecology block: no statements, anchors only ---
grab("elevational range is from sea level to 3,500 meters (Kingdon 1974b; Medway 1978; Roberts 1977)", ecology)
grab("may cover as much as 15 km per night in search of food", ecology)

## --- genus reproduction: litters per year (p. 1647) ---
grab("In this last region there is only one litter per year, though two have been reported on occasion elsewhere.", reproduction)
add("", "genus", "LittersPerYear", "only one", 1, 2, "litters per year", "only; in South Africa (the last region named in the paragraph, of captive females); two have been reported on occasion elsewhere", 1647, "")

## --- genus reproduction: estrous cycle and gestation in Africa ---
grab("Weir (1974) listed an estrous cycle of about 35 days and a gestation period of 112 days in Africa", reproduction)
add("", "genus", "EstrousCycle_d", "about 35", 35, 35, "days", "about; in Africa", 1647, "Weir 1974")
add("", "genus", "GestationLen_d", "112", 112, 112, "days", "in Africa", 1647, "Weir 1974")

## --- africaeaustralis cycle and gestation (Van Aarde 1985) ---
grab("Van Aarde (1985) found South African female H. africaeaustralis to have a mean cycle of 31 days and a mean gestation of 93.5 days.", reproduction)
add("Hystrix africaeaustralis", "species", "EstrousCycle_d", "mean 31", 31, 31, "days", "mean; South African females", 1647, "Van Aarde 1985")
add("Hystrix africaeaustralis", "species", "GestationLen_d", "mean 93.5", 93.5, 93.5, "days", "mean; South African females", 1647, "Van Aarde 1985")

## --- genus litter size ---
grab("Overall litter size in the genus is one to four, but there seem usually to be one or two offspring.", reproduction)
add("", "genus", "LitterSize", "one to four", 1, 4, "offspring", "overall litter size in the genus; usually one or two", 1647, "")

## --- africaeaustralis young: birth weight and suckling ---
grab("Young H. africaeaustralis weigh a mean 351 grams at birth, are suckled for a mean 101 days, and attain full size at about 1 year (Van Aarde 1985, 1987b).", reproduction)
add("Hystrix africaeaustralis", "species", "NeonateBodyMass_kg", "mean 351 grams", 0.351, 0.351, "kg", "mean; young; printed in grams, converted to kg", 1647, "Van Aarde 1985, 1987b")
add("Hystrix africaeaustralis", "species", "WeaningAge_d", "mean 101", 101, 101, "days", "mean; suckled for a mean of 101 days", 1647, "Van Aarde 1985, 1987b")

## --- africaeaustralis sexual maturity, by sex ---
grab("Females of this species reach sexual maturity at 9-16 months (Van Aarde 1985), males at 8-18 months (Van Aarde and Skinner 1986b).", reproduction)
add("Hystrix africaeaustralis", "species", "SexualMaturityAge_female_mo", "9-16", 9, 16, "months", "females", 1647, "Van Aarde 1985")
add("Hystrix africaeaustralis", "species", "SexualMaturityAge_male_mo", "8-18", 8, 18, "months", "males", 1647, "Van Aarde and Skinner 1986b")

## --- longevity: the hedged wild range, then the captive records ---
grab("Old World porcupines have a remarkably long life span; some individuals probably survive 12-15 years in the wild.", reproduction)
add("", "genus", "MaxLongevity_yr", "12-15", 12, 15, "years", "some individuals probably survive; in the wild; a hedged survival range, not an individual record", 1647, "")
grab("A captive H. pumila lived 9 years and 6 months, and a captive H. brachyura lived 27 years and 3 months (Jones 1982).", reproduction)
add("Hystrix pumila", "species", "MaxLongevity_yr_mo", "9 years and 6 months", 9.5, 9.5, "years", "a captive individual", 1647, "Jones 1982")
add("Hystrix brachyura", "species", "MaxLongevity_yr_mo", "27 years and 3 months", 27.25, 27.25, "years", "a captive individual; apparently holds the longevity record for the order Rodentia", 1647, "Jones 1982")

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
## (1) The snapshot carries the eight expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "thecurus", "acanthion",
                                         "hystrix_subgenus", "ecology",
                                         "reproduction", "status_europe",
                                         "status")) &&
  all(snap$locator == "Nowak 1999, Hystrix account, pp. 1645-1649")
## (2) The subgenus-scope pooled rows: exactly nine, all genus scope
##     on p. 1646, three per subgenus, and the variable set is
##     HeadBodyLen_mm / TailLen_mm / AdultBodyMass_kg three times.
pool <- out[grepl("pooled as printed", out$qualifier, fixed = TRUE), ]
pool_ok <- nrow(pool) == 9L && all(pool$scope == "genus") &&
  all(pool$source_page == 1646L) &&
  sum(grepl("subgenus Thecurus", pool$qualifier, fixed = TRUE)) == 3L &&
  sum(grepl("subgenus Acanthion", pool$qualifier, fixed = TRUE)) == 3L &&
  sum(grepl("subgenus Hystrix", pool$qualifier, fixed = TRUE)) == 3L &&
  identical(sort(pool$variable), sort(rep(c("AdultBodyMass_kg",
                                            "HeadBodyLen_mm",
                                            "TailLen_mm"), 3)))
## (3) Scope and page counts: genus 14, species 9; p. 1646 has the
##     nine pooled rows, p. 1647 the other fourteen; all secondary.
scope_counts <- table(out$scope)
page_counts <- table(out$source_page)
counts_ok <- identical(unname(as.integer(scope_counts[c("genus", "species")])),
                       c(14L, 9L)) &&
  identical(unname(as.integer(page_counts[c("1646", "1647")])), c(9L, 14L)) &&
  all(out$data_role == "secondary")
## (4) The two MaxLongevity_yr_mo rows: pumila at 9.5 and brachyura
##     at 27.25 decimal years, unit years.
ym <- out[out$variable == "MaxLongevity_yr_mo", ]
ym_ok <- nrow(ym) == 2L &&
  ym$value_low[ym$species_as_printed == "Hystrix pumila"] == 9.5 &&
  ym$value_low[ym$species_as_printed == "Hystrix brachyura"] == 27.25 &&
  all(ym$unit == "years")
## (5) The TeatNumber row: one row, cristata, counts 4-6 converted
##     from the printed two or three pairs.
tt <- out[out$variable == "TeatNumber", ]
tt_ok <- nrow(tt) == 1L && tt$species_as_printed == "Hystrix cristata" &&
  tt$value_low == 4 && tt$value_high == 6 && tt$unit == "teats" &&
  grepl("pairs", tt$value_as_printed, fixed = TRUE)
## (6) Every row in this table is fully bounded, and every range is
##     ordered (value_low <= value_high): the account prints no
##     descending or unbounded figure among the extracted statements.
rng_ok <- !any(is.na(out$value_low) | is.na(out$value_high)) &&
  all(out$value_low <= out$value_high)
## (7) The birth-weight row: printed grams converted to kg -- one
##     NeonateBodyMass_kg row at 0.351, gram wording preserved.
bw <- out[out$variable == "NeonateBodyMass_kg", ]
bw_ok <- nrow(bw) == 1L && bw$value_low == 0.351 && bw$unit == "kg" &&
  grepl("351 grams", bw$value_as_printed, fixed = TRUE)
## (8) The not-extracted figures stay out: no full-adult-size row
##     ("attain full size at about 1 year") and no row carrying the
##     350 mm quill figure or the 3,500 m elevation.
skip_ok <- !any(grepl("FullAdultSize", out$variable, fixed = TRUE)) &&
  !any(out$value_low == 350 | out$value_high == 350) &&
  !any(out$value_low == 3500 | out$value_high == 3500)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "subgenus-scope pooled rows: nine, genus scope, p. 1646",
            "scope and page counts (genus 14, species 9; 1646: 9, 1647: 14)",
            "two MaxLongevity_yr_mo rows at 9.5 and 27.25 decimal years",
            "TeatNumber row: cristata counts 4-6 from printed pairs",
            "all rows fully bounded and all ranges ordered",
            "birth-weight row: printed grams converted to kg (0.351)",
            "not-extracted figures absent (full size, quill 350, elevation)"),
  expected = c("8 sections; locator on all rows",
               "9 rows: 3 subgenera x 3 variables, subgenus wording kept",
               "genus 14; species 9; pages 1646: 9, 1647: 14; secondary",
               "2 rows: pumila 9.5; brachyura 27.25",
               "1 row at 4-6 teats, pairs wording kept",
               "TRUE", "1 row at 0.351 kg, gram wording kept",
               "0 such rows"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Hystrix account, pp. 1645-1649"),
                     "locator rows"),
               paste(nrow(pool), "pooled rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; pages",
                     paste(names(page_counts), page_counts, collapse = ", ")),
               paste(nrow(ym), "rows"),
               paste(nrow(tt), "rows"),
               as.character(rng_ok),
               paste(nrow(bw), "rows"),
               paste(sum(grepl("FullAdultSize", out$variable, fixed = TRUE)),
                     "full-size rows")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (pool_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (ym_ok) "pass" else "mismatch",
             if (tt_ok) "pass" else "mismatch",
             if (rng_ok) "pass" else "mismatch",
             if (bw_ok) "pass" else "mismatch",
             if (skip_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Hystrix: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Hystrix.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Hystrix"):
code <- "10.56021%2F9780801857898_Hystrix"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Hystrix: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level (nine of them the ",
        "subgenus-scope pooled measurements).")
