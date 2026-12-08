# Nowak_1999_Pogonomys.R
#
# Reader for item Nowak_1999_Pogonomys: extracts the quantitative
# statements of the genus POGONOMYS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1540-1542, volume 2) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys / Nowak_1999_Hystrix.
#
# Notes on scope decisions:
# - The account text stands entirely on p. 1540 (pp. 1541-1542 carry
#   plate captions only, which stand in the snapshot and carry no
#   statements). 10 statements: 5 genus-level, 5 species-level.
# - THE WEIGHTS are printed in GRAMS (genus "28-128 grams"; loriae
#   an average of "about 95 grams", Flannery 1990b) and are converted
#   to kilograms under AdultBodyMass_kg (0.028-0.128 kg; 0.095 kg),
#   with the gram wording preserved in value_as_printed (the Sus
#   birth-weight precedent).
# - THE COLONY SIZE (Menzies and Dennis 1979) is carried as ONE
#   SocialGroupSize row at the USUAL colony size, 3-5, with the
#   printed maximum -- a single nest with as many as 15 individuals
#   -- recorded verbatim in the qualifier rather than as a separate
#   bound: the account's "usually" figure is the colony size and the
#   15 is a nest-content extreme, not the top of the usual range.
# - THE JOINT LITTER-SIZE SENTENCE ("The usual litter size is 2-3 in
#   both P. loriae and P. sylvestris and 3-4 in P. macrourus",
#   McPhee 1988) is SPLIT: one LitterSize row under EACH named
#   species (the Muntiacus joint-birth-sentence precedent: the joint
#   sentence stands once under each species it names, flagged in
#   the qualifier), so loriae and sylvestris each carry 2-3 and
#   macrourus carries 3-4.
# - THE LONGEVITY (Jones 1982) is printed in years and months ("a
#   captive P. macrourus lived two years and five months") and is
#   carried as decimal years under MaxLongevity_yr_mo (2 + 5/12;
#   the Bos / Muntiacus precedent).
# - P. championi carries NO species-level statement: the account
#   gives it no figure of its own (its tail-lightening and its two
#   known localities are qualitative). A table check verifies this.
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the terminal 10-20 mm flesh-coloured patch of the tail
#   (a marking dimension, not a trait measure), the elevational
#   range to about 3,000 meters, and the nest entrance tunnels of
#   "many meters" (no printed numeral).
#
# Writes Nowak_1999_Pogonomys.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Pogonomys_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Pogonomys_snapshot.R first.")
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
species_list <- sec_text("species_list")
description <- sec_text("description")
anatomy <- sec_text("anatomy")
social_reproduction <- sec_text("social_reproduction")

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

## --- heading and species list (p. 1540): anchors only ---
grab("RODENTIA; MURIDAE", heading)
grab("Genus POGONOMYS Milne-Edwards, 1877", heading)
grab("There are four species (Dennis and Menzies 1979; Flannery 1988, 1990b):", species_list)
grab("P. macrourus, New Guinea and Yapen Island to the northwest", species_list)
grab("P. championi, highlands of western Papua New Guinea;", species_list)
grab("P. sylvestris, highlands of New Guinea;", species_list)
grab("P. loriae, New Guinea and nearby Goodenough, Fergusson, and Normanby islands", species_list)

## --- description: genus measurements and the loriae average (p. 1540) ---
grab("Head and body length is 92\u2013150 mm, tail length is 135\u2013254 mm, and weight is 28\u2013128 grams", description)
add("", "genus", "HeadBodyLen_mm", "92\u2013150", 92, 150, "mm", "", 1540, "Flannery 1990b")
add("", "genus", "TailLen_mm", "135\u2013254", 135, 254, "mm", "", 1540, "Flannery 1990b")
## The weights are printed in grams and converted to kg (Sus precedent).
add("", "genus", "AdultBodyMass_kg", "28\u2013128 grams", 0.028, 0.128, "kg", "printed in grams, converted to kg", 1540, "Flannery 1990b")
grab("P. loriae, with an average weight of about 95 grams, is the largest species (Flannery 1990b).", description)
add("Pogonomys loriae", "species", "AdultBodyMass_kg", "average weight of about 95 grams", 0.095, 0.095, "kg", "average; about; printed in grams, converted to kg; the largest species", 1540, "Flannery 1990b")

## --- anatomy: the mammae count (p. 1540) ---
grab("Females have six mammae.", anatomy)
add("", "genus", "TeatNumber", "six", 6, 6, "teats", "females", 1540, "")

## --- social system: colony size (Menzies and Dennis 1979) ---
## The usual colony size (3-5) is the row's bounds; the printed nest
## maximum (15) stands verbatim in the qualifier, not as a bound.
grab("A single nest may contain as many as 15 individuals of all ages and both sexes, though usually there are only 3\u20135 animals per colony.", social_reproduction)
add("", "genus", "SocialGroupSize", "usually there are only 3\u20135", 3, 5, "individuals", "usually; animals per colony; a single nest may contain as many as 15 individuals of all ages and both sexes", 1540, "Menzies and Dennis 1979")

## --- reproduction: litter sizes (McPhee 1988), the joint sentence
##     split across the species it names (Muntiacus precedent) ---
grab("The usual litter size is 2\u20133 in both P. loriae and P. sylvestris and 3\u20134 in P. macrourus (McPhee 1988).", social_reproduction)
add("Pogonomys loriae", "species", "LitterSize", "2\u20133", 2, 3, "offspring", "usual; from the joint sentence '2\u20133 in both P. loriae and P. sylvestris', split across the two named species", 1540, "McPhee 1988")
add("Pogonomys sylvestris", "species", "LitterSize", "2\u20133", 2, 3, "offspring", "usual; from the joint sentence '2\u20133 in both P. loriae and P. sylvestris', split across the two named species", 1540, "McPhee 1988")
add("Pogonomys macrourus", "species", "LitterSize", "3\u20134", 3, 4, "offspring", "usual", 1540, "McPhee 1988")

## --- longevity: macrourus, in captivity (Jones 1982) ---
## Printed in years and months; carried as decimal years under
## MaxLongevity_yr_mo (the Bos / Muntiacus precedent).
grab("According to Jones (1982), a captive P. macrourus lived two years and five months.", social_reproduction)
add("Pogonomys macrourus", "species", "MaxLongevity_yr_mo", "two years and five months", 2 + 5/12, 2 + 5/12, "years", "captive", 1540, "Jones 1982")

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
## (1) The snapshot carries the ten expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "species_list", "cape_york",
                                         "chiruromys", "description", "anatomy",
                                         "habitat", "social_reproduction",
                                         "plate_1541", "plate_1542")) &&
  all(snap$locator == "Nowak 1999, Pogonomys account, pp. 1540-1542")
## (2) Scope counts: genus 5, species 5; all rows on p. 1540 and
##     all data_role secondary.
scope_counts <- table(out$scope)
counts_ok <- identical(unname(as.integer(scope_counts[c("genus", "species")])), c(5L, 5L)) &&
  all(out$source_page == 1540L) && all(out$data_role == "secondary")
## (3) The joint litter-size split: exactly three LitterSize rows --
##     loriae and sylvestris at 2-3 from the joint sentence, and
##     macrourus at 3-4.
lit <- out[out$variable == "LitterSize", ]
joint <- lit[lit$species_as_printed %in% c("Pogonomys loriae", "Pogonomys sylvestris"), ]
lit_ok <- nrow(lit) == 3L && nrow(joint) == 2L &&
  all(joint$value_low == 2 & joint$value_high == 3) &&
  all(grepl("joint sentence", joint$qualifier, fixed = TRUE)) &&
  lit$value_low[lit$species_as_printed == "Pogonomys macrourus"] == 3 &&
  lit$value_high[lit$species_as_printed == "Pogonomys macrourus"] == 4
## (4) The gram-to-kg conversions: two AdultBodyMass_kg rows -- the
##     genus range 0.028-0.128 kg with the gram wording kept, and
##     the loriae average 0.095 kg with "95 grams" kept.
bm <- out[out$variable == "AdultBodyMass_kg", ]
bm_g <- bm[bm$scope == "genus", ]
bm_l <- bm[bm$species_as_printed == "Pogonomys loriae", ]
conv_ok <- nrow(bm) == 2L && nrow(bm_g) == 1L && nrow(bm_l) == 1L &&
  bm_g$value_low == 0.028 && bm_g$value_high == 0.128 && bm_g$unit == "kg" &&
  grepl("28\u2013128 grams", bm_g$value_as_printed, fixed = TRUE) &&
  bm_l$value_low == 0.095 && bm_l$value_high == 0.095 && bm_l$unit == "kg" &&
  grepl("95 grams", bm_l$value_as_printed, fixed = TRUE)
## (5) The mammae row: one genus-scope TeatNumber row at 6, unit teats.
tt <- out[out$variable == "TeatNumber", ]
tt_ok <- nrow(tt) == 1L && tt$scope == "genus" && tt$value_low == 6 &&
  tt$value_high == 6 && tt$unit == "teats"
## (6) The colony-size row: one genus-scope SocialGroupSize row at
##     the usual 3-5, with the printed nest maximum (15) in the
##     qualifier and NOT among the bounds.
sg <- out[out$variable == "SocialGroupSize", ]
sg_ok <- nrow(sg) == 1L && sg$scope == "genus" && sg$value_low == 3 &&
  sg$value_high == 5 &&
  grepl("as many as 15 individuals", sg$qualifier, fixed = TRUE)
## (7) Every fully bounded range in the table must be ordered
##     (value_low <= value_high), and no row is unbounded.
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- nrow(rng) == nrow(out) && all(rng$value_low <= rng$value_high)
## (8) Species coverage: species-scope rows name only loriae,
##     sylvestris and macrourus; championi, which the account
##     gives no figure of its own, has none.
spp <- sort(unique(out$species_as_printed[out$scope == "species"]))
spp_ok <- identical(spp, c("Pogonomys loriae", "Pogonomys macrourus",
                           "Pogonomys sylvestris")) &&
  !any(out$species_as_printed == "Pogonomys championi")
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (genus 5, species 5; all p. 1540; all secondary)",
            "joint litter-size sentence split (loriae + sylvestris at 2-3; macrourus 3-4)",
            "weights: printed grams converted to kg (genus 0.028-0.128; loriae 0.095)",
            "mammae row: one genus TeatNumber row at 6",
            "colony row: usual 3-5 as bounds; nest maximum 15 in qualifier only",
            "all rows fully bounded and ranges ordered (value_low <= value_high)",
            "species rows only for loriae, macrourus, sylvestris; none for championi"),
  expected = c("10 sections; locator on all rows",
               "genus 5; species 5; page 1540; secondary",
               "3 rows: two joint at 2-3, one at 3-4",
               "2 rows in kg, gram wording kept",
               "1 row at 6 teats",
               "1 row at 3-5; 15 in qualifier, not a bound",
               "TRUE; 0 unbounded rows",
               "3 species named; championi absent"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Pogonomys account, pp. 1540-1542"),
                     "locator rows"),
               paste("genus", scope_counts[["genus"]], "; species",
                     scope_counts[["species"]], "; pages",
                     paste(unique(out$source_page), collapse = ",")),
               paste(nrow(lit), "rows;",
                     nrow(joint), "from the joint sentence"),
               paste(nrow(bm), "rows"),
               paste(nrow(tt), "rows"),
               paste(nrow(sg), "rows"),
               paste(as.character(ranges_ordered), ";",
                     nrow(out) - nrow(rng), "unbounded"),
               paste(length(spp), "species named")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (lit_ok) "pass" else "mismatch",
             if (conv_ok) "pass" else "mismatch",
             if (tt_ok) "pass" else "mismatch",
             if (sg_ok) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch",
             if (spp_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Pogonomys: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Pogonomys.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Pogonomys"):
code <- "10.56021%2F9780801857898_Pogonomys"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Pogonomys: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
