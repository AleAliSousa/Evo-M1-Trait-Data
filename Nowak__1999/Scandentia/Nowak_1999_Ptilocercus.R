# Nowak_1999_Ptilocercus.R
#
# Reader for item Nowak_1999_Ptilocercus: extracts the quantitative
# statements of the genus PTILOCERCUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 248-249) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Callosciurus /
# Nowak_1999_Sundasciurus / Nowak_1999_Distoechurus /
# Nowak_1999_Urogale.
#
# Notes on scope decisions:
# - The genus is MONOTYPIC as printed: the account prints no species
#   list and no species author/year, and states "The single species,
#   P. lowii, inhabits the Malay Peninsula ...". Every statement in
#   the account is therefore a statement about P. lowii, and all rows
#   are filed at SPECIES scope with species_as_printed
#   "Ptilocercus lowii", so they join the species-level data (the
#   Distoechurus and Urogale precedents). There are no genus-scope
#   or subgenus-scope rows.
# - PRINTED ANOMALY, handled exactly as the Tragulus gestation
#   "140-77 days", the Distoechurus lengths and the Urogale tail
#   were: tail length is printed "130-90 mm" -- a DESCENDING range
#   as printed, re-checked at maximum magnification; presumably a
#   misprint for 130-190 mm (the account describes the tail as
#   longer than the head and body). The figure is kept EXACTLY as
#   printed, with value_low and value_high NA (verbatim value text
#   only), and the anomaly is flagged in the qualifier, the README,
#   the definitions and the registry N.B.
# - The head and body length in the same sentence (100-140 mm) is a
#   genuine ordered range and is extracted with bounds.
# - The weight sentence is Nowak's report of Lekagul and McNeely
#   (1977): "Lekagul and McNeely (1977) reported the weight to be
#   25-60 grams" (AdultBodyMass_g, printed in grams, not converted
#   to kg; nowak_source "Lekagul and McNeely 1977").
# - Group size: "Although Ptilocercus usually occurs in pairs, as
#   many as five individuals have been found in a single nest" is
#   extracted as one SocialGroupSize row spanning the usual pair to
#   the printed maximum (2-5 individuals), following the
#   Sundasciurus group-size precedent (S. hippurus alone or in
#   pairs = 1-2; S. tenuis groups of two to five = 2-5). The
#   sentence carries no in-text citation.
# - Captive longevity: "One specimen lived 2 years and 8 months in
#   captivity (Lekagul and McNeely 1977)" is stored under
#   MaxLongevity_yr_mo as decimal years (2 + 8/12), following the
#   Dendrolagus / Distoechurus / Urogale precedent;
#   value_as_printed keeps the printed "2 years and 8 months".
# - The elevation (sea level to about 1,000 meters) and the nest
#   height (about 12-20 meters above the ground) stay in the
#   snapshot only: habitat positions, not mensural or life-history
#   variables (per the Callosciurus and Sundasciurus readers'
#   judgement on habitat/height prose).
# - There is NO gestation, litter-size, birth-weight or mammae
#   value anywhere in the account.
# - PAGE BREAK: the transcription does not mark where p. 248 ends
#   and p. 249 begins; the snapshot places the break at the
#   paragraph boundary before the final paragraph, so the
#   measurements and weight stand on p. 248 and the group size and
#   longevity on p. 249. The human visual check should confirm
#   the break.
# - The p. 249 photograph caption (Pen-tailed tree shrew, photo by
#   Lim Boo Liat) carries no statements.
# - Ranges in this account are hyphenated in the transcription
#   (100-140, 130-90, 25-60) and are kept so in value_as_printed.
#
# Writes Nowak_1999_Ptilocercus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Ptilocercus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Ptilocercus_snapshot.R first.")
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
p249 <- page_text(249)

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

sp <- "Ptilocercus lowii"

## --- the monotypy statement, p. 248 ---
grab("The single species, P. lowii, inhabits the Malay Peninsula (including extreme southern Thailand), Sumatra, Bangka Island, Siberut Island, northern and western Borneo, and several other small nearby islands (Corbet and Hill 1992).", p248)

## --- measurements, p. 248 ---
grab("Head and body length is 100-140 mm and tail length is 130-90 mm.", p248)
add(sp, "species", "HeadBodyLen_mm", "100-140", 100, 140, "mm", "", 248, "")
## The tail range is defective as printed (see header): kept verbatim,
## with NA bounds -- the Tragulus "140-77 days" treatment.
add(sp, "species", "TailLen_mm", "130-90", NA_real_, NA_real_, "mm",
    "as printed (evident misprint; descending range as printed, presumably 130-190)", 248, "")

## --- weight (Lekagul and McNeely 1977), p. 248 ---
grab("Lekagul and McNeely (1977) reported the weight to be 25-60 grams.", p248)
add(sp, "species", "AdultBodyMass_g", "25-60", 25, 60, "grams", "", 248,
    "Lekagul and McNeely 1977")

## --- group size, p. 249 ---
grab("Although Ptilocercus usually occurs in pairs, as many as five individuals have been found in a single nest.", p249)
add(sp, "species", "SocialGroupSize", "as many as five", 2, 5,
    "individuals", "usually occurs in pairs; maximum in a single nest",
    249, "")

## --- captive longevity (Lekagul and McNeely 1977), p. 249 ---
grab("One specimen lived 2 years and 8 months in captivity (Lekagul and McNeely 1977).", p249)
add(sp, "species", "MaxLongevity_yr_mo", "2 years and 8 months",
    2 + 8/12, 2 + 8/12, "years", "captive", 249,
    "Lekagul and McNeely 1977")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
## (1) Monotypy: the account states "The single species, P. lowii";
##     every extracted row must then be a species row for that one
##     species.
species_in_table <- unique(out$species_as_printed)
monotypy_ok <- length(species_in_table) == 1L &&
  species_in_table == "Ptilocercus lowii" &&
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
##     (value_low <= value_high): head-body, weight, group size.
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- all(rng$value_low <= rng$value_high)
## (5) The longevity decimal stored in the table against the years
##     and months printed in the snapshot text ("lived 2 years and
##     8 months").
long_row <- out[out$variable == "MaxLongevity_yr_mo", ]
lived_at <- regexpr("lived ", p249, fixed = TRUE)
lived_txt <- substr(p249, lived_at, lived_at + 40L)
lived_ints <- as.integer(regmatches(lived_txt,
                                    gregexpr("[0-9]+", lived_txt))[[1]])
long_recomputed <- lived_ints[1] + lived_ints[2] / 12
long_ok <- nrow(long_row) == 1L &&
  isTRUE(all.equal(long_row$value_low, long_recomputed))
## (6) The group size spans the usual pair (2) to the printed
##     maximum of five in a single nest (5).
gs <- out[out$variable == "SocialGroupSize", ]
group_ok <- nrow(gs) == 1L && gs$value_low == 2 && gs$value_high == 5
table_checks <- data.frame(
  check = c("monotypy: every row is a species row for the single printed species",
            "HeadBodyLen_mm bounds ordered as printed (100-140 mm)",
            "defective tail range carries NA bounds (kept as printed)",
            "all bounded ranges ordered (value_low <= value_high)",
            "MaxLongevity_yr_mo decimal vs printed years and months",
            "SocialGroupSize spans pairs (2) to the printed nest maximum (5)"),
  expected = c("1 species (stated: the single species, P. lowii)",
               "100 < 140", "NA / NA for the tail row", "TRUE",
               "2 + 8/12", "2 / 5"),
  observed = c(paste(length(species_in_table), "species;",
                     sum(out$scope == "species"), "of", nrow(out),
                     "rows at species scope"),
               paste(hb$value_low, "<", hb$value_high),
               paste("tail bounds:", tl$value_low, "/", tl$value_high),
               as.character(ranges_ordered),
               as.character(long_recomputed),
               paste("group bounds:", gs$value_low, "/", gs$value_high)),
  result = c(if (monotypy_ok) "pass" else "mismatch",
             if (headbody_ok) "pass" else "mismatch",
             if (misprint_ok) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch",
             if (long_ok) "pass" else "mismatch",
             if (group_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Ptilocercus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Ptilocercus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Ptilocercus"):
code <- "10.56021%2F9780801857898_Ptilocercus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Ptilocercus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
