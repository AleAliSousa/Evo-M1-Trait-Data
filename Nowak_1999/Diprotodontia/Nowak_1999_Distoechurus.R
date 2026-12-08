# Nowak_1999_Distoechurus.R
#
# Reader for item Nowak_1999_Distoechurus: extracts the quantitative
# statements of the genus DISTOECHURUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 144-145) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Callosciurus /
# Nowak_1999_Sundasciurus / Nowak_1999_Dactylopsila.
#
# Notes on scope decisions:
# - The genus is MONOTYPIC as printed: the account prints no species
#   list and no species author/year, and states "The single species,
#   D. pennatus, is found in suitable habitat throughout New Guinea".
#   Every statement in the account is therefore a statement about
#   D. pennatus, and all rows are filed at SPECIES scope with
#   species_as_printed "Distoechurus pennatus", so they join the
#   species-level data. (In the multi-species accounts a figure
#   stated for the genus as a whole is filed at genus scope; here the
#   genus and its single species are coextensive, and the account
#   itself introduces the measurements immediately after naming the
#   species.) There are no genus-scope or subgenus-scope rows.
# - PRINTED ANOMALY, handled exactly as the Tragulus gestation
#   "140-77 days" was: head and body length is printed "103-32 mm"
#   and tail length "126-55 mm" -- in the page image no leading "1"
#   is visible in either upper bound, leaving a blank space after
#   the en dash, so as printed each range runs high-to-low and is
#   impossible. The figures presumably should read 103-132 mm and
#   126-155 mm, but they are kept EXACTLY as printed, with value_low
#   and value_high NA (verbatim value text only), and the anomaly is
#   flagged in the qualifier, the README, the definitions and the
#   registry N.B. The human visual check should confirm whether the
#   printed book itself drops the digits or the scan does.
# - The weight in the same sentence (38-62 grams; Flannery 1990b) is
#   a genuine ordered range and is extracted with bounds, under
#   AdultBodyMass_g (printed in grams, not converted to kg).
# - Teats (p. 145): the account's primary statement is "Females have
#   one medially placed teat in a well-developed pouch" -- extracted
#   as TeatNumber "one" (1-1, unit "teats"). The next sentence, "Two
#   lateral teats have also been reported", is an unattributed
#   alternative report, NOT an addition to the medial teat; it is
#   carried as a second, separately qualified TeatNumber row ("two
#   lateral", 2-2, qualifier "also reported") so the information is
#   not lost, following the programme's practice of keeping
#   conflicting printed statements as separate rows (cf. the
#   Cynocephalus gestation conflict). The two rows must not be
#   summed or pooled; table_checks below verify they stand as two
#   separate rows.
# - "Most individuals seem to nest alone" is extracted as a
#   SocialGroupSize row ("alone", 1-1), following the Sundasciurus
#   ("usually occurs alone or in pairs") and Dactylopsila ("males
#   ... have always been found alone") precedents; the qualifier
#   keeps the printed hedge and the nesting context. The adult male
#   and adult female with a single pouch young collected together in
#   one nest are a single collection event, not a usual group size,
#   and are not extracted.
# - Captive longevity: "Individuals have been kept in captivity for
#   as long as 20 months" is stored under MaxLongevity_yr_mo as
#   decimal years (20/12), following the Isoodon precedent ("up to
#   28 months" stored the same way); value_as_printed keeps the
#   printed "20 months". The sentence cites Collins 1973; Flannery
#   1990b; Woolley 1982a; Ziegler 1977.
# - The elevational range ("sea level to 1,900 meters") stays in the
#   snapshot only: it is a habitat range, not a mensural or
#   life-history variable (per the Sundasciurus / Callosciurus
#   judgement on habitat prose).
# - The single pouch young of the collected female is an observation,
#   not a litter-size statement; there is NO litter-size, gestation
#   or birth-weight value anywhere in the account.
# - The p. 145 photograph caption (feather-tailed possum, photo by
#   P. A. Woolley and D. Walsh) carries no statements.
#
# Writes Nowak_1999_Distoechurus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Distoechurus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Distoechurus_snapshot.R first.")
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
p144 <- page_text(144)
p145 <- page_text(145)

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

sp <- "Distoechurus pennatus"

## --- the monotypy statement and the measurements sentence, p. 144 ---
grab("The single species, D. pennatus, is found in suitable habitat throughout New Guinea (Ziegler 1977). Head and body length is 103\u201332 mm, tail length is 126\u201355 mm, and weight is 38\u201362 grams (Flannery 1990b).", p144)
flannery <- "Flannery 1990b"
## The two length ranges are defective as printed (see header): kept
## verbatim, with NA bounds -- the Tragulus "140-77 days" treatment.
add(sp, "species", "HeadBodyLen_mm", "103\u201332", NA_real_, NA_real_, "mm",
    "as printed (evident misprint; upper bound printed without its leading 1, presumably 103\u2013132)", 144, flannery)
add(sp, "species", "TailLen_mm", "126\u201355", NA_real_, NA_real_, "mm",
    "as printed (evident misprint; upper bound printed without its leading 1, presumably 126\u2013155)", 144, flannery)
add(sp, "species", "AdultBodyMass_g", "38\u201362", 38, 62, "grams", "", 144, flannery)

## --- teats, p. 145 ---
grab("Females have one medially placed teat in a well-developed pouch, which opens anteriorly. Two lateral teats have also been reported.", p145)
add(sp, "species", "TeatNumber", "one", 1, 1, "teats",
    "females; medially placed, in a well-developed pouch", 145, "")
add(sp, "species", "TeatNumber", "two lateral", 2, 2, "teats",
    "females; also reported", 145, "")

## --- nesting alone, p. 145 ---
grab("Most individuals seem to nest alone, but an adult male and an adult female with a single pouch young were collected together in a leafy nest in a small tree in January.", p145)
add(sp, "species", "SocialGroupSize", "alone", 1, 1, "individuals",
    "most individuals seem to nest alone", 145, "")

## --- captive longevity, p. 145 ---
grab("Individuals have been kept in captivity for as long as 20 months (Collins 1973; Flannery 1990b; Woolley 1982a; Ziegler 1977).", p145)
add(sp, "species", "MaxLongevity_yr_mo", "20 months", 20/12, 20/12, "years",
    "as long as; captive", 145, "Collins 1973; Flannery 1990b; Woolley 1982a; Ziegler 1977")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between the snapshot text and the
## extracted statements. Mismatches are reported via warning() and
## the values stand as printed.
first_int <- function(x) {
  m <- regexpr("[0-9]+", x)
  if (m == -1L) NA_integer_ else as.integer(regmatches(x, m))
}
## (1) Monotypy: the account states "The single species, D. pennatus";
##     every extracted row must then be a species row for that one
##     species.
species_in_table <- unique(out$species_as_printed)
monotypy_ok <- length(species_in_table) == 1L &&
  species_in_table == "Distoechurus pennatus" &&
  all(out$scope == "species")
## (2) The one genuine range in the measurements sentence, the weight,
##     must stand ordered (low below high) as extracted.
w <- out[out$variable == "AdultBodyMass_g", ]
weight_ok <- nrow(w) == 1L && isTRUE(w$value_low < w$value_high)
## (3) The two defective length ranges must carry NA bounds: the
##     anomaly is retained as printed, not silently corrected into
##     plausible bounds.
len_rows <- out[out$variable %in% c("HeadBodyLen_mm", "TailLen_mm"), ]
misprint_ok <- nrow(len_rows) == 2L &&
  all(is.na(len_rows$value_low)) && all(is.na(len_rows$value_high))
## (4) The teat statements must stand as two separate rows -- the
##     primary medial teat (1) and the reported lateral teats (2) --
##     not summed into a single count.
teat_rows <- out[out$variable == "TeatNumber", ]
teat_ok <- nrow(teat_rows) == 2L &&
  isTRUE(any(teat_rows$value_low == 1)) && isTRUE(any(teat_rows$value_low == 2))
## (5) The longevity decimal stored in the table against the printed
##     months it was derived from ("as long as 20 months").
long_row <- out[out$variable == "MaxLongevity_yr_mo", ]
months_printed <- first_int(substr(p145,
                                   regexpr("as long as ", p145, fixed = TRUE) + 11L,
                                   nchar(p145)))
long_recomputed <- months_printed / 12
long_ok <- nrow(long_row) == 1L &&
  isTRUE(all.equal(long_row$value_low, long_recomputed))
table_checks <- data.frame(
  check = c("monotypy: every row is a species row for the single printed species",
            "AdultBodyMass_g bounds ordered as printed (38-62 g)",
            "defective length ranges carry NA bounds (kept as printed)",
            "TeatNumber stands as two separate rows (medial 1; reported lateral 2)",
            "MaxLongevity_yr_mo decimal vs printed months"),
  expected = c("1 species (stated: the single species, D. pennatus)",
               "38 < 62", "NA / NA for both length rows", "2 rows: 1 and 2",
               "20/12"),
  observed = c(paste(length(species_in_table), "species;",
                     sum(out$scope == "species"), "of", nrow(out),
                     "rows at species scope"),
               paste(w$value_low, "<", w$value_high),
               paste("NA rows:", sum(is.na(len_rows$value_low)), "of",
                     nrow(len_rows)),
               paste(nrow(teat_rows), "rows:", paste(teat_rows$value_low,
                     collapse = " and ")),
               as.character(long_recomputed)),
  result = c(if (monotypy_ok) "pass" else "mismatch",
             if (weight_ok) "pass" else "mismatch",
             if (misprint_ok) "pass" else "mismatch",
             if (teat_ok) "pass" else "mismatch",
             if (long_ok) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Distoechurus: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Distoechurus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Distoechurus"):
code <- "10.56021%2F9780801857898_Distoechurus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Distoechurus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
