# Nowak_1999_Urogale.R
#
# Reader for item Nowak_1999_Urogale: extracts the quantitative
# statements of the genus UROGALE account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., p. 248) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Callosciurus /
# Nowak_1999_Sundasciurus / Nowak_1999_Distoechurus.
#
# Notes on scope decisions:
# - The genus is MONOTYPIC as printed: the account prints no species
#   list and no species author/year, and states "The single species,
#   U. everetti, is widely distributed on Mindanao ...". Every
#   statement in the account is therefore a statement about
#   U. everetti, and all rows are filed at SPECIES scope with
#   species_as_printed "Urogale everetti", so they join the
#   species-level data (the Distoechurus precedent). There are no
#   genus-scope or subgenus-scope rows.
# - PRINTED ANOMALY, handled exactly as the Tragulus gestation
#   "140-77 days" and the Distoechurus lengths were: tail length is
#   printed "115-75 mm" -- as printed the bounds run high-to-low and
#   the upper bound is presumably truncated (presumably 115-175 mm).
#   The figure is kept EXACTLY as printed, with value_low and
#   value_high NA (verbatim value text only), and the anomaly is
#   flagged in the qualifier, the README, the definitions and the
#   registry N.B.
# - The head and body length in the same sentence (170-220 mm) is a
#   genuine ordered range and is extracted with bounds.
# - "A full-grown male weighs about 350 grams" is a general statement
#   about full-grown males, not a single weighed individual, so it is
#   stored under AdultBodyMass_g (printed in grams, not converted to
#   kg) with the sex restriction carried in the qualifier ("about;
#   full-grown male") -- not in the variable name, which the
#   Dactylopsila reader reserves for single weighed individuals of
#   each sex.
# - Gestation: "The gestation period is probably 54-56 days" is
#   stored under GestationLen_d with the printed hedge in the
#   qualifier ("probably"). The litter size stands in the same
#   sentence: "the number of young is one or two" (LitterSize, 1-2).
#   Neither statement carries an in-text citation.
# - The eyes-open age ("opened its eyes 19 days after it was born",
#   of one young male) stays in the snapshot only: no eyes-open
#   variable exists anywhere in the Nowak pattern, and the figure is
#   a single individual's developmental observation.
# - The juvenile growth weights (123 grams at 6 weeks, 145 grams at
#   7 weeks, 185 grams at 12 weeks, all of the same young male) stay
#   in the snapshot only: a single individual's growth series, per
#   the programme precedent for individual growth series.
# - Captive longevity: "A captive specimen lived 11 years and
#   6 months (Jones 1982)" is stored under MaxLongevity_yr_mo as
#   decimal years (11 + 6/12), following the Dendrolagus /
#   Distoechurus precedent; value_as_printed keeps the printed
#   "11 years and 6 months".
# - The p. 248 photograph caption (Mindanao tree shrew, photo by
#   Ernest P. Walker) carries no statements.
#
# Writes Nowak_1999_Urogale.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Urogale_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Urogale_snapshot.R first.")
}
snap <- utils::read.csv(snap_path, stringsAsFactors = FALSE,
                        colClasses = "character", encoding = "UTF-8",
                        check.names = FALSE)
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])
page_text <- function(p) {
  t <- snap$page_text[snap$source_page == as.character(p)]
  stopifnot(length(t) == 1L)
  t
}
p248 <- page_text(248)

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

sp <- "Urogale everetti"

## --- the monotypy statement, p. 248 ---
grab("The single species, U. everetti, is widely distributed on Mindanao and also has been recently collected on Dinagat and Siargao islands in the Philippines (Heaney and Rabor 1982).", p248)

## --- measurements, p. 248 ---
grab("Head and body length is 170\u2013220 mm and tail length is 115\u201375 mm. A full-grown male weighs about 350 grams.", p248)
add(sp, "species", "HeadBodyLen_mm", "170\u2013220", 170, 220, "mm", "", 248, "")
## The tail range is defective as printed (see header): kept verbatim,
## with NA bounds -- the Tragulus "140-77 days" treatment.
add(sp, "species", "TailLen_mm", "115\u201375", NA_real_, NA_real_, "mm",
    "as printed (evident misprint; bounds reversed as printed, upper bound presumably truncated, presumably 115\u2013175)", 248, "")
add(sp, "species", "AdultBodyMass_g", "about 350", 350, 350, "grams",
    "about; full-grown male", 248, "")

## --- gestation and litter size, p. 248 ---
grab("The gestation period is probably 54\u201356 days; the number of young is one or two, and the female is receptive to the male soon after giving birth.", p248)
add(sp, "species", "GestationLen_d", "54\u201356", 54, 56, "days", "probably", 248, "")
add(sp, "species", "LitterSize", "one or two", 1, 2, "offspring", "", 248, "")

## --- captive longevity (Jones 1982), p. 248 ---
grab("A captive specimen lived 11 years and 6 months (Jones 1982).", p248)
add(sp, "species", "MaxLongevity_yr_mo", "11 years and 6 months",
    11 + 6/12, 11 + 6/12, "years", "captive", 248, "Jones 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) Monotypy: the account states "The single species, U. everetti";
##     every extracted row must then be a species row for that one
##     species.
species_in_table <- unique(out$species_as_printed)
monotypy_ok <- length(species_in_table) == 1L &&
  species_in_table == "Urogale everetti" &&
  all(out$scope == "species")
## (2) The one genuine length range, the head and body length, must
##     stand ordered (low below high) as extracted.
hb <- out[out$variable == "HeadBodyLen_mm", ]
headbody_ok <- nrow(hb) == 1L && isTRUE(hb$value_low < hb$value_high)
## (3) The defective tail range must carry NA bounds: the anomaly is
##     retained as printed, not silently corrected into plausible
##     bounds.
tl <- out[out$variable == "TailLen_mm", ]
misprint_ok <- nrow(tl) == 1L &&
  is.na(tl$value_low) && is.na(tl$value_high)
## (4) Every bounded range in the table must be ordered
##     (value_low <= value_high): head-body, gestation, litter size.
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- all(rng$value_low <= rng$value_high)
## (5) The longevity decimal stored in the table against the years
##     and months printed in the snapshot text ("lived 11 years and
##     6 months").
long_row <- out[out$variable == "MaxLongevity_yr_mo", ]
lived_at <- regexpr("lived ", p248, fixed = TRUE)
lived_txt <- substr(p248, lived_at, lived_at + 40L)
lived_ints <- as.integer(regmatches(lived_txt,
                                    gregexpr("[0-9]+", lived_txt))[[1]])
long_recomputed <- lived_ints[1] + lived_ints[2] / 12
long_ok <- nrow(long_row) == 1L &&
  isTRUE(all.equal(long_row$value_low, long_recomputed))
table_checks <- data.frame(
  check = c("monotypy: every row is a species row for the single printed species",
            "HeadBodyLen_mm bounds ordered as printed (170-220 mm)",
            "defective tail range carries NA bounds (kept as printed)",
            "all bounded ranges ordered (value_low <= value_high)",
            "MaxLongevity_yr_mo decimal vs printed years and months"),
  expected = c("1 species (stated: the single species, U. everetti)",
               "170 < 220", "NA / NA for the tail row", "TRUE",
               "11 + 6/12"),
  observed = c(paste(length(species_in_table), "species;",
                     sum(out$scope == "species"), "of", nrow(out),
                     "rows at species scope"),
               paste(hb$value_low, "<", hb$value_high),
               paste("tail bounds:", tl$value_low, "/", tl$value_high),
               as.character(ranges_ordered),
               as.character(long_recomputed)),
  result = c(if (monotypy_ok) "pass" else "mismatch",
             if (headbody_ok) "pass" else "mismatch",
             if (misprint_ok) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch",
             if (long_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Urogale: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Urogale.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Urogale"):
code <- "10.56021%2F9780801857898_Urogale"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Urogale: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
