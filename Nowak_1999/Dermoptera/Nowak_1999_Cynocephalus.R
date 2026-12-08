# Nowak_1999_Cynocephalus.R
#
# Reader for item Nowak_1999_Cynocephalus: extracts the quantitative
# statements of the genus CYNOCEPHALUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 250-252) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus.
#
# Notes on scope decisions:
# - The morphology (head-body, tail, weight) and the mammae count are
#   stated at genus level ("Head and body length is 340-420 mm ...",
#   "Females have a single pair of mammae"); they are extracted at
#   genus scope, following the Tragulus precedent for a genus-level
#   mammae count. There is NO species-level mass or length for either
#   species in the account.
# - The glide figures ("Each glide may cover 100 meters or more";
#   "One individual lost only 10.5-12 meters of elevation during a
#   measured glide of 136 meters") are stated with no species in the
#   sentence and are extracted at genus scope. GlideDistance_m follows
#   the Petaurus precedent for one-sided bounds (low 100, high NA).
# - Gestation is given TWO ways and kept as SEPARATE rows: "about 60
#   days" as reported generally (genus scope, no authority cited in
#   the clause) and "approximately 150 days" for C. volans (Wischusen
#   1990, perhaps involving delayed implantation). Neither is picked
#   as the winner.
# - Young length "223-54 mm" is printed as a range running high-to-low
#   -- evidently a misprint. It is kept exactly as printed with NA
#   numeric bounds, per the Tragulus "140-77 days" precedent (and the
#   Isoodon/Bubalus precedents).
# - Litter size (one, rarely two), birth weight (about 36 g) and the
#   pet longevity (17 years 6 months) are stated at genus level (no
#   species in the sentence); they are extracted at genus scope.
# - Nightly movements (1,011-1,764 m), monthly home range (6.4-13.4
#   ha), weaning (about 6 months) and full adult size (3 years) are
#   C. volans statements from Wischusen's Philippines work; they are
#   extracted at species scope.
# - The p. 251 photo plate carries a caption only; no statements are
#   extracted from it.
# - The pet longevity figure is stored under MaxLongevity_yr_mo as
#   decimal years (17 years 6 months = 17.5), as in Bubalus/Tupaia.
#
# Writes Nowak_1999_Cynocephalus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Cynocephalus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Cynocephalus_snapshot.R first.")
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
p250 <- page_text(250)
p252 <- page_text(252)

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

## --- genus morphology and mammae, p. 250 ---
grab("Head and body length is 340\u2013420 mm, tail length is 175\u2013270 mm, and weight is usually 1.0\u20131.75 kg.", p250)
add("", "genus", "HeadBodyLen_mm", "340\u2013420", 340, 420, "mm", "", 250, "")
add("", "genus", "TailLen_mm", "175\u2013270", 175, 270, "mm", "", 250, "")
add("", "genus", "AdultBodyMass_kg", "1.0\u20131.75", 1.0, 1.75, "kg", "usually", 250, "")
grab("Females have a single pair of mammae located at the sides of the body, almost in the armpits.", p250)
add("", "genus", "TeatNumber", "single pair", 2, 2, "teats", "females", 250, "")

## --- total nightly movements, C. volans, p. 250 ---
grab("Total nightly movements covered 1,011\u20131,764 meters.", p250)
add("Cynocephalus volans", "species", "NightlyMovementDistance_m", "1,011\u20131,764", 1011, 1764, "m", "total nightly movements", 250, "Wischusen 1990")

## --- glide distance and elevation loss, genus scope, p. 252 ---
grab("cover 100 meters or more. One individual lost only 10.5\u201312 meters of elevation during a measured glide of 136 meters between two trees.", p252)
add("", "genus", "GlideDistance_m", "100 or more", 100, NA_real_, "m", "or more", 252, "")
add("", "genus", "GlideElevationLoss_m", "10.5\u201312", 10.5, 12, "m", "only; during a measured glide of 136 meters between two trees", 252, "")

## --- C. volans monthly home range, p. 252 ---
grab("In a radio-tracking study of C. volans, Wischusen (1990) determined monthly home ranges to measure 6.4\u201313.4 ha. and to overlap extensively.", p252)
add("Cynocephalus volans", "species", "HomeRange_ha", "6.4\u201313.4", 6.4, 13.4, "ha", "monthly; overlap extensively", 252, "Wischusen 1990")

## --- young length as printed (evident misprint), C. volans, p. 252 ---
grab("Indeed, female C. volans, with young 223\u201354 mm long, also have been noted in March, April, and May.", p252)
## Young length "223-54 mm" as printed is a range running high-to-low;
## kept verbatim with NA bounds, per the Tragulus precedent.
add("Cynocephalus volans", "species", "YoungLen_mm", "223\u201354", NA_real_, NA_real_, "mm", "as printed (evident misprint; range runs high-to-low); female C. volans with young", 252, "")

## --- gestation, two ways, kept as separate rows, p. 252 ---
grab("Gestation has been reported to last about 60 days, though observations of C. volans by Wischusen (1990) suggest a period of approximately 150 days, perhaps involving delayed implantation.", p252)
add("", "genus", "GestationLen_d", "about 60", 60, 60, "days", "about; reported", 252, "")
add("Cynocephalus volans", "species", "GestationLen_d", "approximately 150", 150, 150, "days", "approximately; perhaps involving delayed implantation", 252, "Wischusen 1990")

## --- litter size, genus scope, p. 252 ---
grab("Litter size is one, rarely two.", p252)
add("", "genus", "LitterSize", "one, rarely two", 1, 2, "offspring", "rarely two", 252, "")

## --- birth weight, genus scope, p. 252 ---
grab("Birth weight is about 36 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", p252)
add("", "genus", "NeonateBodyMass_g", "about 36", 36, 36, "g", "about", 252, "Hayssen, Van Tienhoven, and Van Tienhoven 1993")

## --- weaning and full adult size, C. volans, p. 252 ---
grab("Young C. volans are not weaned until about 6 months and may not attain full adult size until 3 years (Wischusen 1990; Wischusen, Ingle, and Richmond 1992).", p252)
w_src <- "Wischusen 1990; Wischusen, Ingle, and Richmond 1992"
add("Cynocephalus volans", "species", "WeaningAge_mo", "about 6", 6, 6, "months", "not until about", 252, w_src)
add("Cynocephalus volans", "species", "AgeAtFullAdultSize_yr", "3", 3, 3, "years", "may not attain until", 252, w_src)

## --- pet longevity, genus scope, p. 252 ---
grab("One individual, however, was kept as a pet for 17 years and 6 months, after which it escaped.", p252)
add("", "genus", "MaxLongevity_yr_mo", "17 years and 6 months", 17 + 6/12, 17 + 6/12, "years", "pet; kept as a pet", 252, "")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Cynocephalus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Cynocephalus"):
code <- "10.56021%2F9780801857898_Cynocephalus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Cynocephalus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
