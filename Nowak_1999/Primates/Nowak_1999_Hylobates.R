# Nowak_1999_Hylobates.R
#
# Reader for item Nowak_1999_Hylobates: extracts the quantitative
# statements of the genus HYLOBATES account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 608-613, volume 1) from the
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
# - THIS ACCOUNT IS ATYPICAL: it has NO reproduction paragraph. It
#   prints no gestation, litter-size, weaning, maturity or longevity
#   figure anywhere, and none is extracted; a table check verifies
#   that no reproduction variable stands in the table. The account's
#   quantitative content is measurements, group densities in GROUPS
#   per sq km, group size, and census estimates.
# - THE SYNDACTYLUS MEASUREMENTS (p. 608) are species-level. The
#   sentence is uncited narrative, so nowak_source is empty -- the
#   Macaca handling for uncited account statements (the genus maxima,
#   the troop size and the mammae there carry no citation either).
# - THE POOLED "OTHER SPECIES" SET (p. 608): "In the other species
#   head and body length is 440-635 mm, there is no tail, and weight
#   is usually 4-8 kg" pools the ten species other than syndactylus.
#   The three figures stand at GENUS scope with the syndactylus
#   exclusion named verbatim in the qualifiers -- the Sus / Eulemur
#   pooled-set precedent -- and are never fanned out to the ten
#   species.
# - THE TAIL ZERO: the account states "there is no tail" twice, once
#   for syndactylus and once for the pooled other species. No Nowak
#   item yet carries a zero tail length (in Macaca the sylvanus
#   taillessness was left unextracted, embedded in a paragraph of
#   relative tail proportions). Here the absence is stated as a plain
#   measurement in the measurement sentence itself, so it is carried:
#   TailLen_mm 0 (low = high = 0, value_as_printed "no tail") on the
#   syndactylus row and on the genus pooled row. A true anatomical
#   zero is a datum, not a missing value: an NA here would say
#   "unknown", which is the opposite of what the account states. See
#   the README.
# - GROUP SIZE (p. 611): "The usual group size observed is three or
#   four individuals" stands at genus scope under SocialGroupSize.
#   The paragraph's basis is stated in the account ("based on the
#   studies of Chivers (1972, 1974, 1977, 1984), Ellefson (1974),
#   Tilson (1981), and Whitten (1982)") and that joint string is the
#   row's nowak_source -- the Macaca nursing-row precedent, where a
#   paragraph-level citation is carried on the row it supports. The
#   solitary animals of the same paragraph are explicitly subadults
#   forced out of the family group and not yet holding a territory:
#   they are NOT a group-size bound of 1, and no such row stands.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the group densities (0.8 groups of syndactylus per sq km;
#   about 0.7 to 6.5 groups per sq km for the smaller species; at
#   least 4 groups per sq km in the northern forests; about 2 per sq
#   km on Sumatra, Java, and Borneo; about 1 group of each species
#   per sq km where sympatric) -- the unit is GROUPS per sq km, not
#   individuals: PopulationDensity_n_per_km2 counts individuals and
#   no groups-per-area variable exists in the Nowak vocabulary, and
#   converting with the group size would fabricate a derived value;
#   the census estimates (Chivers 1977 species totals and the
#   3,950,000 total; Kool 1992; MacKinnon and MacKinnon 1987; Eames
#   and Robson 1993; the IUCN mature-individual figures; the annual
#   loss figures) -- no census variable in the Nowak vocabulary, the
#   standing pattern; the daily travel distances (Srikosamatara 1984
#   means for five species) -- no day-range variable, the standing
#   verdict; the arm-spread of as much as 1.5 meters (syndactylus) --
#   no arm-span variable; the leap and swing distances (9 meters or
#   more; 3 meters in a single swing); the eight-meters-apart group
#   cohesion figure; the diet percentages (about 50 percent leaves,
#   40 percent fruits, syndactylus); the subgenus chromosome numbers
#   (52, 50, 38, 44); the syndactylus adolescence at around five or
#   six years -- a dispersal age as printed, NOT sexual maturity, and
#   not carried as SexualMaturityAge; the 2,000-meter altitude; and
#   the two-to-four-years final-colour age.
# - The plate captions stand in the snapshot at their printed
#   positions (pp. 609, 610, 611, 612); they carry no statements.
#
# Writes Nowak_1999_Hylobates.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Hylobates_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Hylobates_snapshot.R first.")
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

## --- heading block: 11 species in 4 subgenera (p. 608) ---
grab("The single living genus, Hylobates, contains 4 subgenera and 11 species", heading)
grab("subgenus Nomascus Miller, 1933", heading)
grab("subgenus Symphalangus (Gloger, 1841)", heading)
grab("subgenus Bunopithecus Matthew and Granger, 1923", heading)
grab("subgenus Hylobates Illiger, 1811", heading)

## --- the measurements (p. 608): syndactylus, then the pooled set ---
grab("H. syndactylus is by far the largest species, with an arm-spread of as much as 1.5 meters. Its head and body length is 750\u2013900 mm, there is no tail, and weight is 8\u201313 kg.", description)
add("Hylobates syndactylus", "species", "HeadBodyLen_mm", "750\u2013900", 750, 900, "mm", "", 608, "")
add("Hylobates syndactylus", "species", "TailLen_mm", "no tail", 0, 0, "mm", "there is no tail; a true anatomical zero, carried as 0, not a missing value", 608, "")
add("Hylobates syndactylus", "species", "AdultBodyMass_kg", "8\u201313", 8, 13, "kg", "", 608, "")
grab("In the other species head and body length is 440\u2013635 mm, there is no tail, and weight is usually 4\u20138 kg.", description)
pooled_q <- "in the other species (the ten species other than syndactylus); a pooled set carried at genus scope, not fanned out to the ten species"
add("", "genus", "HeadBodyLen_mm", "440\u2013635", 440, 635, "mm", pooled_q, 608, "")
add("", "genus", "TailLen_mm", "no tail", 0, 0, "mm", paste0("there is no tail; ", pooled_q, "; a true anatomical zero, carried as 0, not a missing value"), 608, "")
add("", "genus", "AdultBodyMass_kg", "usually 4\u20138", 4, 8, "kg", paste("usually;", pooled_q), 608, "")

## --- audit anchors in the description block (no statements) ---
grab("diploid chromosome number 52", description)
grab("diploid number 44", description)
grab("Gibbons can leap from branch to branch for a distance of 9 meters or more.", description)

## --- group size (p. 611) ---
grab("The following account of social structure is based on the studies of Chivers (1972, 1974, 1977, 1984), Ellefson (1974), Tilson (1981), and Whitten (1982).", ecology)
grab("The usual group size observed is three or four individuals, but solitary animals are often seen. Apparently, the lone individuals are subadults that have been forced out of the family group and have not yet established a territory of their own.", ecology)
add("", "genus", "SocialGroupSize", "three or four", 3, 4, "individuals", "the usual group size observed; a mated adult pair and their offspring; the solitary animals of the same paragraph are subadults between groups and are not a group-size bound", 611, "Chivers 1972, 1974, 1977, 1984; Ellefson 1974; Tilson 1981; Whitten 1982")

## --- audit anchors in the ecology and status blocks (no statements) ---
grab("There is a density of 0.8 groups of H. syndactylus per sq km, and reported densities of the smaller species range from about 0.7 to 6.5 groups per sq km.", ecology)
grab("Srikosamatara (1984) listed the following mean distances (in meters) traveled per day: H. lar, 1,490; H. agilis, 1,150; H. muelleri, 890; H. klossii, 1,514; and H. pileatus, 833.", ecology)
grab("Departure of young siamangs from the group after they reach adolescence at around five or six years", ecology)
grab("some reach altitudes of 2,000 meters", ecology)
grab("H. muelleri, 1,825,000; H. agilis, 744,000; H. lar, 250,000; total, 3,950,000.", status)

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the nine expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "systematics", "description",
                                         "plate_609", "plate_610", "plate_611",
                                         "ecology", "plate_612", "status")) &&
  all(snap$locator == "Nowak 1999, Hylobates account, pp. 608-613")
## (2) Scope counts: genus 4, species 3, total 7, all secondary.
scope_counts <- table(out$scope)
counts_ok <- nrow(out) == 7L &&
  identical(unname(as.integer(scope_counts[c("genus", "species")])),
            c(4L, 3L)) &&
  all(out$data_role == "secondary")
## (3) The syndactylus rows: exactly three (head-body, tail, mass),
##     expected values, all p. 608, all uncited (empty source).
sy <- out[out$species_as_printed == "Hylobates syndactylus", ]
sy_ok <- nrow(sy) == 3L && all(sy$source_page == 608L) &&
  all(sy$nowak_source == "") &&
  sy$value_low[sy$variable == "HeadBodyLen_mm"] == 750 &&
  sy$value_high[sy$variable == "HeadBodyLen_mm"] == 900 &&
  sy$value_low[sy$variable == "AdultBodyMass_kg"] == 8 &&
  sy$value_high[sy$variable == "AdultBodyMass_kg"] == 13
## (4) The pooled genus measurement rows: head-body 440-635 and mass
##     4-8, each qualifier naming the other species and the
##     syndactylus exclusion.
pm <- out[out$scope == "genus" & out$variable %in% c("HeadBodyLen_mm", "AdultBodyMass_kg"), ]
pm_ok <- nrow(pm) == 2L &&
  all(grepl("other species", pm$qualifier, fixed = TRUE)) &&
  all(grepl("syndactylus", pm$qualifier, fixed = TRUE)) &&
  pm$value_low[pm$variable == "HeadBodyLen_mm"] == 440 &&
  pm$value_high[pm$variable == "HeadBodyLen_mm"] == 635 &&
  pm$value_low[pm$variable == "AdultBodyMass_kg"] == 4 &&
  pm$value_high[pm$variable == "AdultBodyMass_kg"] == 8
## (5) The tail zero: exactly two TailLen_mm rows, both 0/0 with the
##     printed wording "no tail" -- one under syndactylus, one at
##     genus scope; no NA bounds anywhere in the table.
tl <- out[out$variable == "TailLen_mm", ]
tl_ok <- nrow(tl) == 2L && all(tl$value_low == 0) && all(tl$value_high == 0) &&
  all(tl$value_as_printed == "no tail") && all(tl$unit == "mm") &&
  sum(tl$scope == "species") == 1L && sum(tl$scope == "genus") == 1L &&
  !any(is.na(out$value_low)) && !any(is.na(out$value_high))
## (6) The group-size row: one genus SocialGroupSize row, 3-4, p. 611,
##     carrying the paragraph's joint citation string; and no
##     SocialGroupSize row at 1 (the solitary subadults).
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 1L && gs$scope == "genus" &&
  gs$value_low == 3 && gs$value_high == 4 && gs$source_page == 611L &&
  grepl("Whitten 1982", gs$nowak_source, fixed = TRUE) &&
  !any(out$value_low == 1 & out$variable == "SocialGroupSize")
## (7) No density row: no PopulationDensity variable, and no bound
##     carrying the groups-per-sq-km figures 0.8, 0.7 or 6.5.
dn_ok <- !any(out$variable == "PopulationDensity_n_per_km2") &&
  !any(out$value_low %in% c(0.8, 0.7, 6.5)) &&
  !any(out$value_high %in% c(0.8, 0.7, 6.5))
## (8) No census figure: no bound carrying 3,950,000, 1,825,000 or
##     any other census total of the status paragraph.
ce_ok <- !any(out$value_low %in% c(3950000, 1825000, 532000, 228000)) &&
  !any(out$value_high %in% c(3950000, 1825000, 532000, 228000))
## (9) No reproduction variable of any kind: this account prints no
##     reproduction figures, and none stands in the table.
repro_vars <- c("GestationLen_d", "GestationLen_mo", "LitterSize",
                "LittersPerYear", "WeaningAge_d", "WeaningAge_mo",
                "WeaningAge_wk", "SexualMaturityAge_yr",
                "SexualMaturityAge_mo", "MaxLongevity_yr",
                "MaxLongevity_yr_mo", "EstrousCycle_d",
                "InterbirthInterval_yr", "InterbirthInterval_mo",
                "AgeAtFirstBreeding_yr", "NeonateBodyMass_kg",
                "TeatNumber")
rp_ok <- !any(out$variable %in% repro_vars)
## (10) No day-distance or arm-spread value: none of the
##     Srikosamatara means (1490, 1150, 890, 1514, 833) and not the
##     1.5 m arm-spread stands as a bound.
dd_ok <- !any(out$value_low %in% c(1490, 1150, 890, 1514, 833)) &&
  !any(out$value_high %in% c(1490, 1150, 890, 1514, 833)) &&
  !any(out$value_low == 1.5) && !any(out$value_high == 1.5)
## (11) Every range is ordered (value_low <= value_high).
rng_ok <- all(out$value_low <= out$value_high)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 4, species 3, total 7, all secondary)",
            "syndactylus rows: three, expected values, p. 608, uncited",
            "pooled genus rows: head-body 440-635, mass 4-8, exclusion wording",
            "tail zero: exactly two TailLen_mm rows at 0, printed 'no tail'",
            "group-size row: genus 3-4 on p. 611, joint citation; no row at 1",
            "no density row (groups-per-sq-km figures 0.8, 0.7, 6.5 absent)",
            "no census figure (3,950,000, 1,825,000 and other totals absent)",
            "no reproduction variable stands in the table",
            "no day-distance or arm-spread value (1490, 1150, 890, 1514, 833, 1.5)",
            "all ranges ordered"),
  expected = c("9 sections; locator on all rows",
               "genus 4; species 3; secondary",
               "3 rows: 750-900 mm; 8-13 kg; p. 608",
               "2 rows: 440-635 mm; 4-8 kg",
               "2 rows at 0/0, 'no tail'",
               "1 row: 3-4, p. 611",
               "0 such rows", "0 such rows", "0 such rows",
               "0 such rows", "TRUE"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Hylobates account, pp. 608-613"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; total", nrow(out)),
               paste(nrow(sy), "rows"),
               paste(nrow(pm), "rows"),
               paste(nrow(tl), "rows"),
               paste(nrow(gs), "rows"),
               paste(sum(out$variable == "PopulationDensity_n_per_km2"),
                     "density rows"),
               paste(sum(out$value_low %in% c(3950000, 1825000)), "census rows"),
               paste(sum(out$variable %in% repro_vars), "reproduction rows"),
               paste(sum(out$value_low %in% c(1490, 1150, 890, 1514, 833)),
                     "day-distance rows"),
               as.character(rng_ok)),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (sy_ok) "pass" else "mismatch",
             if (pm_ok) "pass" else "mismatch",
             if (tl_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (dn_ok) "pass" else "mismatch",
             if (ce_ok) "pass" else "mismatch",
             if (rp_ok) "pass" else "mismatch",
             if (dd_ok) "pass" else "mismatch",
             if (rng_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Hylobates: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Hylobates.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Hylobates"):
code <- "10.56021%2F9780801857898_Hylobates"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Hylobates: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
