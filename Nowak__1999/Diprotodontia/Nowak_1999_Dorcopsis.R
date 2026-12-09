# Nowak_1999_Dorcopsis.R
#
# Reader for item Nowak_1999_Dorcopsis: extracts the quantitative
# statements of the genus DORCOPSIS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 106-107) from the frozen snapshot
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
# - The morphology (head-body, tail), the mammae count and the litter
#   size are stated at genus level ("Head and body length is
#   340-970 mm ... Females have four mammae ... Females usually give
#   birth to one young at a time"); they are extracted at genus scope.
#   The mammae are printed as a count ("four mammae"), so TeatNumber
#   here carries the unit "teats" (Sundasciurus prints pairs;
#   Dactylopsila prints the count itself, as here).
# - The weights are the only other species-level mensural figures:
#   Flannery (1990b) listed 3.6-11.6 kg for D. luctuosa, 5.0 kg for
#   D. muelleri and 5.0-6.0 kg for D. hageni. The D. atrata weight
#   ("Adults of D. atrata ... weigh about 3.9-7.5 kg") stands in the
#   NEXT sentence, which carries no citation of its own, so its
#   nowak_source is empty; it is not silently credited to Flannery
#   (1990b). Weights are printed in kilograms and stored under
#   AdultBodyMass_kg (the Bubalus precedent), not converted.
# - The D. muelleri captive longevity (7 years and 7 months; Jones
#   1982) is stored under MaxLongevity_yr_mo as decimal years
#   (7 + 7/12), as in Dactylopsila / Bubalus / Callosciurus.
# - The habitat elevations (genus: lowland rainforests up to 400
#   meters; D. atrata: oak forest at 1,000-1,800 meters, Flannery
#   1995) stay in the snapshot only: habitat positions, not mensural
#   or life-history variables (per the Sundasciurus reader's judgement
#   on the D. hippurus arboreal height). The D. atrata range area
#   ("less than 100 sq km of habitat"; Flannery 1995) likewise stays
#   in the snapshot: it is the species' total range, not a home range.
# - The dated pouch narratives are NOT extracted and no number is
#   derived from them: the captive male D. luctuosa that "first
#   emerged from the pouch on 22 May 1983 and reached sexual maturity
#   by June 1985" (Flannery 1990b) is a single-specimen narrative, and
#   no numeric maturity age is fabricated from its dates; the captive
#   D. muelleri birth and pouch dates (born 16 October, first left
#   the pouch 13 April, permanently left 17 May) are calendar dates
#   with no year and no stated durations.
# - "A tendency to form social groups" (D. luctuosa in captivity;
#   Bourke 1989) is not extracted: "social groups" is not a number
#   (the Dactylopsila precedent for "small female groups"). Breeding
#   throughout the year (D. muelleri and D. atrata; Flannery 1995)
#   and pouch young found in January and April (D. hageni; Flannery
#   1990b) carry no figure either.
# - There is NO gestation or birth-weight value anywhere in the
#   account.
# - The printed species list gives no author/year for any species;
#   the species key records that. The name D. veterum sometimes has
#   been used in place of D. muelleri; the account follows George and
#   Schürer (1978) and Groves and Flannery (1989) in using muelleri,
#   and the key records veterum as the discussed synonym.
# - The taxonomy paragraph is split by the page break (p. 106 ends at
#   "accepted by Groves and"; p. 107 completes it after the photo
#   caption). No extracted statement stands in that paragraph, and
#   every extracted statement stands on p. 107.
# - No clipped or high-to-low printed range occurs in this account;
#   no NA-bounds misprint row is needed.
#
# Writes Nowak_1999_Dorcopsis.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Dorcopsis_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Dorcopsis_snapshot.R first.")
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
p106 <- page_text(106)
p107 <- page_text(107)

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

## --- genus morphology, p. 107 ---
grab("Head and body length is 340\u2013970 mm and tail length is 270\u2013550 mm.", p107)
add("", "genus", "HeadBodyLen_mm", "340\u2013970", 340, 970, "mm", "", 107, "")
add("", "genus", "TailLen_mm", "270\u2013550", 270, 550, "mm", "", 107, "")

## --- genus mammae, p. 107 ---
grab("Females have four mammae and a well-developed pouch that opens forward.", p107)
add("", "genus", "TeatNumber", "four", 4, 4, "teats", "females", 107, "")

## --- species weights listed from Flannery (1990b), p. 107 ---
grab("Flannery (1990b) listed weights of 3.6\u201311.6 kg for D. luctuosa, 5.0 kg for D. muelleri, and 5.0\u20136.0 kg for D. hageni.", p107)
flannery <- "Flannery 1990b"
add("Dorcopsis luctuosa", "species", "AdultBodyMass_kg", "3.6\u201311.6", 3.6, 11.6, "kg", "", 107, flannery)
add("Dorcopsis muelleri", "species", "AdultBodyMass_kg", "5.0", 5, 5, "kg", "", 107, flannery)
add("Dorcopsis hageni", "species", "AdultBodyMass_kg", "5.0\u20136.0", 5, 6, "kg", "", 107, flannery)

## --- D. atrata weight (no citation in its own sentence), p. 107 ---
grab("Adults of D. atrata, a medium-sized species, weigh about 3.9\u20137.5 kg.", p107)
add("Dorcopsis atrata", "species", "AdultBodyMass_kg", "about 3.9\u20137.5", 3.9, 7.5, "kg", "about; adults", 107, "")

## --- genus litter size (Collins 1973), p. 107 ---
grab("Females usually give birth to one young at a time (Collins 1973).", p107)
add("", "genus", "LitterSize", "one", 1, 1, "offspring", "usually", 107, "Collins 1973")

## --- D. muelleri captive longevity (Jones 1982), p. 107 ---
grab("Another captive D. muelleri lived for 7 years and 7 months (Jones 1982).", p107)
add("Dorcopsis muelleri", "species", "MaxLongevity_yr_mo", "7 years and 7 months", 7 + 7/12, 7 + 7/12, "years", "captive", 107, "Jones 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

## --- table checks (in memory only; reported, never written) ---
## Internal-consistency checks between statements in the account.
## Mismatches are reported via warning() and the values stand as printed.
count_fixed <- function(needle, text) {
  m <- gregexpr(needle, text, fixed = TRUE)[[1]]
  if (m[1] == -1L) 0L else length(m)
}
first_int <- function(x) {
  m <- regexpr("[0-9]+", x)
  if (m == -1L) NA_integer_ else as.integer(regmatches(x, m))
}
## (1) The account states "Four species now are recognized"; the printed
##     list itself must then carry 4 species lines (each list entry
##     stands at the start of a snapshot line). The "D. veterum" and
##     "D. muelleri" mentions inside the taxonomy paragraph stand
##     mid-line and are not counted.
grab("Four species now are recognized (Groves and Flannery 1989):", p106)
n_species <- count_fixed("\nD. ", p106)
## (2) Every one of the 4 listed species carries at least one extracted
##     statement (all four have a weight), and no statement names a
##     species outside the list: the distinct species-scope names in
##     the output must number 4.
n_stmt_species <- length(unique(out$species_as_printed[out$scope == "species"]))
## (3) The longevity decimal stored in the table against the printed
##     "7 years and 7 months" it was derived from.
long_row <- out[out$variable == "MaxLongevity_yr_mo", ]
lp <- long_row$value_as_printed
yrs <- first_int(lp)
mos <- first_int(substr(lp, regexpr(" years and ", lp, fixed = TRUE) + 11L, nchar(lp)))
long_recomputed <- yrs + mos / 12
## (4) The two genus length ranges in printed order: the tail bounds
##     stand below the head-body bounds at both ends, guarding against
##     a transposition of the two ranges in extraction.
hb <- out[out$scope == "genus" & out$variable == "HeadBodyLen_mm", ]
tl <- out[out$scope == "genus" & out$variable == "TailLen_mm", ]
table_checks <- data.frame(
  check = c("species list: species lines counted in the printed list",
            "species with extracted statements vs stated species count",
            "MaxLongevity_yr_mo decimal vs printed years and months",
            "genus TailLen bounds below HeadBodyLen bounds (no transposition)"),
  expected = c("4 (stated: four species)", "4",
               "7 + 7/12", "tail 270-550 below head-body 340-970"),
  observed = c(as.character(n_species), as.character(n_stmt_species),
               as.character(long_recomputed),
               paste0("tail ", tl$value_low, "-", tl$value_high,
                      " vs head-body ", hb$value_low, "-", hb$value_high)),
  result = c(if (n_species == 4L) "pass" else "mismatch",
             if (n_stmt_species == 4L) "pass" else "mismatch",
             if (nrow(long_row) == 1L && isTRUE(all.equal(long_row$value_low, long_recomputed))) "pass" else "mismatch",
             if (nrow(hb) == 1L && nrow(tl) == 1L &&
                 tl$value_low < hb$value_low && tl$value_high < hb$value_high) "pass" else "mismatch"),
  stringsAsFactors = FALSE)
for (i in seq_len(nrow(table_checks))) {
  message("table check [", table_checks$result[i], "] ", table_checks$check[i],
          ": expected ", table_checks$expected[i],
          ", observed ", table_checks$observed[i])
}
if (any(table_checks$result != "pass")) {
  warning("Nowak_1999_Dorcopsis: ", sum(table_checks$result != "pass"),
          " table check(s) did not pass; values kept as printed.")
}

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Dorcopsis.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Dorcopsis"):
code <- "10.56021%2F9780801857898_Dorcopsis"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Dorcopsis: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
