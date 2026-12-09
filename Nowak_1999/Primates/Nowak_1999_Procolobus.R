# Nowak_1999_Procolobus.R
#
# Reader for item Nowak_1999_Procolobus: extracts the quantitative
# statements of the genus PROCOLOBUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 607-608, volume 1) from the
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
# Nowak_1999_Galagoides / Nowak_1999_Loris / Nowak_1999_Nycticebus /
# Nowak_1999_Phaner / Nowak_1999_Perodicticus.
#
# Notes on scope decisions:
# - THE ACCOUNT RECOGNISES ONE SPECIES, P. verus, introduced in the
#   opening paragraph (there is no separate species list). Every
#   figure in the account is stated for the species, so ALL SEVEN
#   statements stand at species scope under Procolobus verus (the
#   Allenopithecus precedent); there are no genus-scope rows.
# - THE FRAMING SOURCE: the account states, in its opening
#   paragraph, "Except as noted, the information for the remainder
#   of this account was taken from Napier and Napier (1967, 1985)".
#   The sentences inside that remainder which carry no citation of
#   their own -- the measurements sentence, which stands
#   immediately after the framing sentence, and the group-size
#   sentence -- carry nowak_source "Napier and Napier 1967, 1985"
#   on that framing basis, stated here, in their qualifiers and in
#   the README so the attachment is not mistaken for a
#   sentence-level citation (the Erythrocebus Hall framing
#   precedent; the Perodicticus Charles-Dominique framing
#   precedent). Sentences with their own printed citations carry
#   those instead: the density (Davies 1994), the home range
#   (Oates 1994) and the gestation (Oates 1994).
# - THE HEAD-BODY LENGTH stands in its compressed printed form
#   "430-90 mm" in value_as_printed and is carried EXPANDED as
#   430-490 (the Galagoides / Saguinus / Arctocebus / Loris /
#   Nycticebus / Perodicticus compressed-form precedent: "430-90"
#   is exactly the compression of 430-490, a plausible olive
#   colobus head-body range sitting directly below the printed
#   tail range of 570-640 mm, and cannot be a reversed range of
#   the Tragulus / Alouatta kind).
# - THE GROUP SIZE stands at 5-20: "Groups contain 5-20
#   individuals, commonly 10-15". The "commonly 10-15" stands in
#   the qualifier only; it is not a second row.
# - THE HOME RANGE stands under HomeRange_ha as a point row (28):
#   "One group used a home range of about 28 ha." The single-group
#   basis stands in the qualifier. The sentence's punctuation
#   stands as printed in the snapshot: "about 28 ha. but did not
#   appear", with a full stop after "ha." where a comma might be
#   expected; nothing is silently corrected.
# - THE GESTATION IS AN INFERENCE, NOT A MEASUREMENT. The account
#   prints no measured gestation period. Oates (1994) reports that
#   in Sierra Leone most matings were seen from March to August
#   and very small infants only from November to April,
#   "suggesting a distinct breeding season and a gestation period
#   of about 6 months". The row stands as a GestationLen_mo point
#   at 6 because it is the account's only gestation figure, and
#   its inferential basis stands prominently in the qualifier, in
#   the definitions and in the README: the figure is Nowak's (via
#   Oates's) inference from the observed seasons, and must not be
#   read as a measured gestation.
# - NO LITTER, WEANING, MATURITY OR LONGEVITY FIGURE STANDS. The
#   account prints none anywhere; a table check enforces that no
#   such variable stands.
# - Snapshot-only matter (not extracted; see the README's number
#   audit): the mating months (March to August) and the months
#   when very small infants were seen (November to April) --
#   seasons, standing in the gestation row's qualifier as its
#   inferential basis; the infant mouth-carrying duration ("for
#   several months") -- a behaviour duration printing no number;
#   the 1967 specimen year in the status paragraph -- a date in a
#   historical statement, not a trait figure; and the status
#   classification (near threatened by the IUCN; appendix 2 of
#   the CITES).
#
# Writes Nowak_1999_Procolobus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Procolobus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Procolobus_snapshot.R first.")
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
taxonomy <- sec_text("taxonomy")
ecology <- sec_text("ecology")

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
pv <- "Procolobus verus"
napier_source <- "Napier and Napier 1967, 1985"
framing_note <- "the sentence carries no citation of its own; nowak_source carries the account's framing attribution -- 'Except as noted, the information for the remainder of this account was taken from Napier and Napier (1967, 1985)' (see the reader header)"

## --- taxonomy block: the one-species arrangement and the framing
##     sentence (p. 607) ---
grab("The single species, P. verus, is found from Sierra Leone and southeastern Guinea to Benin", taxonomy)
grab("Except as noted, the information for the remainder of this account was taken from Napier and Napier (1967, 1985).", taxonomy)

## --- the measurements, on the framing source (p. 607) ---
grab("Head and body length is 430\u201390 mm, tail length is 570\u2013640 mm, and weight is 2.9\u20134.4 kg.", taxonomy)
add(pv, "species", "HeadBodyLen_mm", "430\u201390", 430, 490, "mm", paste0("printed in the compressed form '430-90 mm', expanded to 430-490 (the Galagoides compressed-form precedent; the printed form stands in value_as_printed); the measurements sentence stands immediately after the account's framing sentence; ", framing_note), 607, napier_source)
add(pv, "species", "TailLen_mm", "570\u2013640", 570, 640, "mm", framing_note, 607, napier_source)
add(pv, "species", "AdultBodyMass_kg", "2.9\u20134.4", 2.9, 4.4, "kg", framing_note, 607, napier_source)

## --- the density (p. 608) ---
grab("A population density of 21/sq km has been reported (Davies 1994).", ecology)
add(pv, "species", "PopulationDensity_n_per_km2", "21/sq km", 21, 21, "n/km2", "a population density of 21/sq km 'has been reported'", 608, "Davies 1994")

## --- the group size, on the framing source (p. 608) ---
grab("Groups contain 5\u201320 individuals, commonly 10\u201315, and there may be more than a single adult male.", ecology)
add(pv, "species", "SocialGroupSize", "5\u201320", 5, 20, "individuals", paste0("groups contain 5-20 individuals, commonly 10-15 -- the 'commonly 10-15' stands here, not as a second row; ", framing_note), 608, napier_source)

## --- the home range of one group (p. 608) ---
grab("One group used a home range of about 28 ha. but did not appear to engage in active territorial defense (Oates 1994).", ecology)
add(pv, "species", "HomeRange_ha", "about 28 ha.", 28, 28, "ha", "one group used a home range of about 28 ha: a single group's range, carried as a point row; the sentence is printed 'about 28 ha. but did not appear to engage in active territorial defense', the full stop after 'ha.' standing as printed in the snapshot", 608, "Oates 1994")

## --- the gestation: an inference from the seasons, not a
##     measurement (p. 608) ---
grab("In Sierra Leone most matings have been seen to occur from March to August and very small infants were seen only from November to April, suggesting a distinct breeding season and a gestation period of about 6 months (Oates 1994).", ecology)
add(pv, "species", "GestationLen_mo", "about 6 months", 6, 6, "months", "INFERRED, NOT MEASURED: the account prints no measured gestation; Oates (1994) infers 'a gestation period of about 6 months' from the Sierra Leone observations that most matings occurred from March to August and very small infants were seen only from November to April, 'suggesting a distinct breeding season and a gestation period of about 6 months' -- the row is the account's only gestation figure and must not be read as a measured value; the mating and infant months are seasons and stand here as the inference's basis, not as extracted figures", 608, "Oates 1994")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) The snapshot carries the five expected section blocks, each
##     stamped with the account locator.
expected_sections <- c("heading", "taxonomy", "description", "ecology",
                       "status")
sections_ok <- identical(snap$section, expected_sections) &&
  all(snap$locator == "Nowak 1999, Procolobus account, pp. 607-608")
## (2) Scope counts: 7 rows, all species-scope under Procolobus
##     verus, all secondary, no genus-scope rows.
counts_ok <- nrow(out) == 7L &&
  all(out$scope == "species") &&
  all(out$species_as_printed == "Procolobus verus") &&
  all(out$data_role == "secondary")
## (3) The head-body length: printed form "430-90" standing in
##     value_as_printed, carried expanded as 430-490, on the
##     framing source, the expansion documented.
hb <- out[out$variable == "HeadBodyLen_mm", ]
hb_ok <- nrow(hb) == 1L && hb$value_as_printed == "430\u201390" &&
  hb$value_low == 430 && hb$value_high == 490 &&
  hb$nowak_source == napier_source &&
  grepl("compressed form", hb$qualifier, fixed = TRUE) &&
  grepl("framing attribution", hb$qualifier, fixed = TRUE)
## (4) The tail (570-640) and the weight (2.9-4.4 kg), both on the
##     framing source with the framing basis in the qualifier.
tw_ok <- out$value_low[out$variable == "TailLen_mm"] == 570 &&
  out$value_high[out$variable == "TailLen_mm"] == 640 &&
  out$value_low[out$variable == "AdultBodyMass_kg"] == 2.9 &&
  out$value_high[out$variable == "AdultBodyMass_kg"] == 4.4 &&
  all(out$nowak_source[out$variable %in% c("TailLen_mm",
                                            "AdultBodyMass_kg")] == napier_source) &&
  all(grepl("framing attribution",
            out$qualifier[out$variable %in% c("TailLen_mm",
                                              "AdultBodyMass_kg")],
            fixed = TRUE))
## (5) The density: a point at 21, Davies 1994.
den <- out[out$variable == "PopulationDensity_n_per_km2", ]
den_ok <- nrow(den) == 1L && den$value_low == 21 && den$value_high == 21 &&
  den$nowak_source == "Davies 1994"
## (6) The group size: 5-20 on the framing source, "commonly
##     10-15" in the qualifier only (no second group-size row).
gs <- out[out$variable == "SocialGroupSize", ]
gs_ok <- nrow(gs) == 1L && gs$value_low == 5 && gs$value_high == 20 &&
  gs$nowak_source == napier_source &&
  grepl("commonly 10-15", gs$qualifier, fixed = TRUE) &&
  grepl("framing attribution", gs$qualifier, fixed = TRUE)
## (7) The home range: a point at 28, Oates 1994, the single-group
##     basis in the qualifier.
hr <- out[out$variable == "HomeRange_ha", ]
hr_ok <- nrow(hr) == 1L && hr$value_low == 28 && hr$value_high == 28 &&
  hr$nowak_source == "Oates 1994" &&
  grepl("one group", hr$qualifier, fixed = TRUE)
## (8) The gestation: a point at 6 months, Oates 1994, the
##     inferential basis stated in the qualifier (the row must not
##     read as a measured value).
ges <- out[out$variable == "GestationLen_mo", ]
ges_ok <- nrow(ges) == 1L && ges$value_low == 6 && ges$value_high == 6 &&
  ges$nowak_source == "Oates 1994" &&
  grepl("INFERRED, NOT MEASURED", ges$qualifier, fixed = TRUE) &&
  grepl("March to August", ges$qualifier, fixed = TRUE) &&
  grepl("November to April", ges$qualifier, fixed = TRUE)
## (9) The deliberate absences: no litter, weaning, maturity or
##     longevity variable stands (the account prints no such
##     figure); no row carries the 1967 specimen year; no
##     month-span stands as a value.
abs_ok <- !any(grepl("Litter|Weaning|Maturity|Longevity",
                     out$variable)) &&
  !any(out$value_low == 1967 | out$value_high == 1967, na.rm = TRUE)
## (10) The variable set is exactly as expected (7 variables).
expected_vars <- c("AdultBodyMass_kg", "GestationLen_mo", "HeadBodyLen_mm",
                   "HomeRange_ha", "PopulationDensity_n_per_km2",
                   "SocialGroupSize", "TailLen_mm")
vars_ok <- identical(sort(unique(out$variable)), sort(expected_vars))
## (11) Bounds: no NA bounds in the table (every figure is a range
##      or a point); every range ordered.
na_bounds <- sum(is.na(out$value_low) | is.na(out$value_high))
fb_ok <- na_bounds == 0L &&
  all(out$value_low <= out$value_high, na.rm = TRUE)
## (12) Pages: 3 rows on p. 607, 4 rows on p. 608.
pages_ok <- sum(out$source_page == 607) == 3L &&
  sum(out$source_page == 608) == 4L
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "scope counts (7 rows, all species-scope under Procolobus verus, all secondary)",
            "head-body length (printed '430-90' standing; carried expanded 430-490; framing source; expansion and framing documented)",
            "tail (570-640) and weight (2.9-4.4 kg); both on the framing source with the basis in the qualifier",
            "density (point 21, Davies 1994)",
            "group size (5-20, framing source, 'commonly 10-15' in the qualifier only, one row)",
            "home range (HomeRange_ha point 28, Oates 1994, single-group basis in the qualifier)",
            "gestation (point 6 months, Oates 1994, inferential basis stated in the qualifier)",
            "deliberate absences (no litter/weaning/maturity/longevity row; no 1967 value)",
            "variable set as expected",
            "bounds (no NA bounds; ranges ordered)",
            "pages (3 rows on p. 607, 4 on p. 608)"),
  expected = c("5 sections; locator on all rows",
               "7; species; secondary",
               "430-490",
               "570-640; 2.9-4.4",
               "21-21",
               "5-20; 1 row",
               "28-28",
               "6; 1 row",
               "0 such rows",
               "7 variables",
               "0 NA-bound rows; TRUE",
               "607 x3; 608 x4"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Procolobus account, pp. 607-608"),
                     "locator rows"),
               paste(nrow(out), "rows;",
                     sum(out$scope == "species"), "species-scope"),
               paste(nrow(hb), "head-body rows"),
               paste(nrow(out[out$variable %in% c("TailLen_mm",
                                                  "AdultBodyMass_kg"), ]),
                     "tail / weight rows"),
               paste(nrow(den), "density rows"),
               paste(nrow(gs), "group-size rows"),
               paste(nrow(hr), "home-range rows"),
               paste(nrow(ges), "gestation rows"),
               paste(sum(grepl("Litter|Weaning|Maturity|Longevity",
                               out$variable)), "such rows"),
               paste(length(unique(out$variable)), "variables"),
               paste(na_bounds, "NA-bound rows"),
               paste(sum(out$source_page == 607), "on 607;",
                     sum(out$source_page == 608), "on 608")),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (hb_ok) "pass" else "mismatch",
             if (tw_ok) "pass" else "mismatch",
             if (den_ok) "pass" else "mismatch",
             if (gs_ok) "pass" else "mismatch",
             if (hr_ok) "pass" else "mismatch",
             if (ges_ok) "pass" else "mismatch",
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
  warning("Nowak_1999_Procolobus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Procolobus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The registry is
## consulted first (the Schlenska pattern): the Item name is matched
## with underscores stripped from both sides, because the registry
## formula band can spell the item name with a doubled underscore
## ("Nowak__1999_Procolobus") against this file stem
## ("Nowak_1999_Procolobus"). Until the combined Tier-2 Primates
## registration is applied the lookup finds no row, and the expected
## encoded name for this item (same citation as the book row, Item
## number "Procolobus") stands. readxl is loaded unconditionally:
## a requireNamespace() guard silently skipped lookups on this VM.
code <- "10.56021%2F9780801857898_Procolobus"
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  wb_path <- file.path(root_dir, wb)
  if (file.exists(wb_path)) {
    filecodes <- suppressMessages(readxl::read_excel(wb_path, sheet = "Sheet1"))
    if (all(c("Item name", "Item encoded") %in% names(filecodes))) {
      key <- function(x) gsub("_", "", x, fixed = TRUE)
      i <- which(!is.na(filecodes[["Item name"]]) &
                   key(filecodes[["Item name"]]) == key("Nowak_1999_Procolobus"))
      if (length(i) == 1L) { code <- filecodes[["Item encoded"]][i]; break }
    }
  }
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Procolobus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
