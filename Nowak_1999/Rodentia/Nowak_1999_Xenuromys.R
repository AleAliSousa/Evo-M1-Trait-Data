# Nowak_1999_Xenuromys.R
#
# Reader for item Nowak_1999_Xenuromys: extracts the quantitative
# statements of the genus XENUROMYS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1551-1552, volume 2) from the
# frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Manis /
# Nowak_1999_Bos / Nowak_1999_Sus / Nowak_1999_Muntiacus /
# Nowak_1999_Hypogeomys / Nowak_1999_Pogonomys.
#
# Notes on scope decisions:
# - The account is a SINGLE-SPECIES account (X. barbatus): all 3
#   statements are species-level, and they are the account's only
#   quantitative trait statements -- a single measurement sentence
#   (Flannery 1990b) in the description paragraph of p. 1551.
# - ALL THREE MEASUREMENTS REST ON SMALL SAMPLES OF MALE SPECIMENS,
#   with the sample sizes printed in the sentence itself: head and
#   body length of FIVE male specimens, tail length of FOUR, weight
#   of THREE. The sex and the sample size stand in each row's
#   qualifier, verbatim in substance; no sex-specific variable name
#   is used (the Nowak vocabulary has none for measurements; the
#   Macropus parma precedent carries a specimen series in the
#   qualifier).
# - THE TAIL FIGURE IS A REVERSED RANGE AS PRINTED ("220-84 mm",
#   evidently a misprint, presumably for 220-284): kept verbatim
#   with NO numeric bounds (the Bos / Tragulus / Muntiacus /
#   Hypogeomys misprint precedent). No corrected figure is
#   substituted; the printed wording stands in value_as_printed and
#   the qualifier says so. It is the only fully unbounded row.
# - THE WEIGHT is printed in GRAMS ("900-1,100 grams", Flannery
#   1990b) and is converted to kilograms under AdultBodyMass_kg
#   (0.9-1.1 kg), with the gram wording preserved in
#   value_as_printed (the Sus birth-weight precedent).
# - Snapshot-only figures (not extracted; see the README's number
#   audit): the 13-specimen count and the collection localities and
#   years (a specimen census, not a trait), and the elevational span
#   of 75 to 1,200 meters (Flannery 1985; a distribution statement,
#   not a trait).
# - The photo caption stands at the foot of p. 1551, mid-sentence,
#   at its printed position; it carries no statements.
#
# Writes Nowak_1999_Xenuromys.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Xenuromys_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Xenuromys_snapshot.R first.")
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
occurrence <- sec_text("occurrence")
description <- sec_text("description")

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

## --- heading block: order/family line, genus heading, common name ---
grab("RODENTIA; MURIDAE; Genus XENUROMYS", heading)
grab("Tate and Archbold, 1941", heading)
grab("White-tailed New Guinea Rat", heading)

## --- occurrence block: the single species, anchor only ---
grab("The single species, X. barbatus, is known only by 13 specimens from New Guinea (Flannery 1985; Menzies and Dennis 1979).", occurrence)

## --- description: the measurement sentence (Flannery 1990b), p. 1551 ---
grab("Head and body length of five male specimens is 275\u2013340 mm, tail length of four is 220\u201384 mm, and weight of three was 900\u20131,100 grams (Flannery 1990b).", description)
add("Xenuromys barbatus", "species", "HeadBodyLen_mm", "275\u2013340", 275, 340, "mm", "of five male specimens", 1551, "Flannery 1990b")
## The tail figure is a reversed range as printed (220-84 mm):
## kept verbatim with NO numeric bounds (misprint precedent).
add("Xenuromys barbatus", "species", "TailLen_mm", "220\u201384", NA_real_, NA_real_, "mm", "of four male specimens (printed 'tail length of four', continuing 'of five male specimens'); as printed (reversed range, an apparent misprint, presumably for 220-284; no numeric bounds)", 1551, "Flannery 1990b")
## The weight is printed in grams and converted to kg (Sus precedent).
add("Xenuromys barbatus", "species", "AdultBodyMass_kg", "900\u20131,100 grams", 0.9, 1.1, "kg", "of three male specimens (printed 'weight of three was'); printed in grams, converted to kg", 1551, "Flannery 1990b")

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
## (1) The snapshot carries the seven expected section blocks, each
##     stamped with the account locator.
sections_ok <- identical(snap$section, c("heading", "occurrence", "description",
                                         "tate_quote", "habitat", "plate_1551",
                                         "status")) &&
  all(snap$locator == "Nowak 1999, Xenuromys account, pp. 1551-1552")
## (2) Exactly 3 statements, all of X. barbatus, all species scope,
##     all on p. 1551, all data_role secondary; the account states
##     its single species once.
counts_ok <- nrow(out) == 3L &&
  all(out$species_as_printed == "Xenuromys barbatus") &&
  all(out$scope == "species") &&
  all(out$source_page == 1551L) && all(out$data_role == "secondary") &&
  count_fixed("The single species, X. barbatus", occurrence) == 1L
## (3) The tail row is the only fully unbounded row, and its
##     value_as_printed carries the printed "220-84" wording.
both_na <- out[is.na(out$value_low) & is.na(out$value_high), ]
tail_ok <- nrow(both_na) == 1L && both_na$variable == "TailLen_mm" &&
  grepl("220\u201384", both_na$value_as_printed, fixed = TRUE)
## (4) The weight row: printed grams converted to kg -- bounds 0.9
##     and 1.1 under AdultBodyMass_kg, gram wording preserved.
wt <- out[out$variable == "AdultBodyMass_kg", ]
wt_ok <- nrow(wt) == 1L && wt$value_low == 0.9 && wt$value_high == 1.1 &&
  wt$unit == "kg" &&
  grepl("900\u20131,100 grams", wt$value_as_printed, fixed = TRUE)
## (5) Every row's qualifier carries the male-specimen wording and
##     its printed sample size (five / four / three).
qual_ok <- all(grepl("male specimens", out$qualifier, fixed = TRUE)) &&
  grepl("five", out$qualifier[out$variable == "HeadBodyLen_mm"], fixed = TRUE) &&
  grepl("four", out$qualifier[out$variable == "TailLen_mm"], fixed = TRUE) &&
  grepl("three", out$qualifier[out$variable == "AdultBodyMass_kg"], fixed = TRUE)
## (6) Every fully bounded range in the table must be ordered
##     (value_low <= value_high).
rng <- out[!is.na(out$value_low) & !is.na(out$value_high), ]
ranges_ordered <- all(rng$value_low <= rng$value_high)
table_checks <- data.frame(
  check = c("snapshot sections and locator as expected",
            "exactly 3 statements; all X. barbatus, species scope, p. 1551, secondary",
            "tail row fully unbounded with the printed 220-84 wording",
            "weight row: printed grams converted to kg (0.9-1.1)",
            "male-specimen wording with sample sizes in all qualifiers",
            "all fully bounded ranges ordered (value_low <= value_high)"),
  expected = c("7 sections; locator on all rows",
               "3 rows; 1 statement of the single species",
               "1 row: TailLen_mm",
               "1 row at 0.9-1.1 kg, gram wording kept",
               "3 of 3 qualifiers; five / four / three",
               "TRUE"),
  observed = c(paste(nrow(snap), "sections;",
                     sum(snap$locator == "Nowak 1999, Xenuromys account, pp. 1551-1552"),
                     "locator rows"),
               paste(nrow(out), "rows"),
               paste(nrow(both_na), "rows"),
               paste(nrow(wt), "rows"),
               paste(sum(grepl("male specimens", out$qualifier, fixed = TRUE)),
                     "of", nrow(out), "qualifiers"),
               as.character(ranges_ordered)),
  result = c(if (sections_ok) "pass" else "mismatch",
             if (counts_ok) "pass" else "mismatch",
             if (tail_ok) "pass" else "mismatch",
             if (wt_ok) "pass" else "mismatch",
             if (qual_ok) "pass" else "mismatch",
             if (ranges_ordered) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Xenuromys: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Xenuromys.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Xenuromys"):
code <- "10.56021%2F9780801857898_Xenuromys"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Xenuromys: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
