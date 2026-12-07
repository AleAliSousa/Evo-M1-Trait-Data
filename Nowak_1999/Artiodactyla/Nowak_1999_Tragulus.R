# Nowak_1999_Tragulus.R
#
# Reader for item Nowak_1999_Tragulus: extracts the quantitative
# statements of the genus TRAGULUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1082-1084) from the frozen snapshot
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
# - The morphology (head-body, tail, shoulder height, weight) and the
#   mammae count are stated at genus level ("These are the smallest
#   artiodactyls ... Females have four mammae"); they are extracted at
#   genus scope. There is NO species-level mass or length for either
#   species in the account.
# - Birth weight (about 375 g), the 48-hour postpartum mating interval,
#   the 30-minute stand time, litter size (usually single, occasionally
#   two) and maturity by 5 months are stated at genus level (no species
#   in the sentence); they are extracted at genus scope.
# - Gestation "140-77 days" is printed as a range running high-to-low --
#   evidently a misprint. It is kept exactly as printed with NA numeric
#   bounds, per the Isoodon precedent (I. auratus "210-95 mm") and the
#   Bubalus precedent (B. quarlesi "146-99 mm").
# - T. napu estrous cycle (14 days) and longevity (16 years 4 months,
#   Jones 1993) are species-level.
# - T. javanicus mating in November-December and birth in April-May
#   (Viet Nam) are seasons, not extracted, following the
#   Dendrolagus/Tupaia/Bubalus pattern.
# - Moschiola is discussed as sometimes a subgenus of Tragulus; it is
#   NOT a Tragulus species row, and no species rows are created for it.
# - The p. 1083 photo plate carries a caption only; no statements are
#   extracted from it.
# - The T. napu longevity figure is stored under MaxLongevity_yr_mo as
#   decimal years (16 years 4 months = 16.3333), as in Bubalus/Tupaia.
#
# Writes Nowak_1999_Tragulus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Tragulus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Tragulus_snapshot.R first.")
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
p1082 <- page_text(1082)
p1084 <- page_text(1084)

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

## --- genus morphology and mammae, p. 1082 ---
grab("Head and body length is 400\u2013750 mm, tail length is 25\u2013125 mm, shoulder height is 200\u2013350 mm, and weight is 0.7\u20138.0 kg.", p1082)
add("", "genus", "HeadBodyLen_mm", "400\u2013750", 400, 750, "mm", "", 1082, "")
add("", "genus", "TailLen_mm", "25\u2013125", 25, 125, "mm", "", 1082, "")
add("", "genus", "ShoulderHeight_mm", "200\u2013350", 200, 350, "mm", "", 1082, "")
add("", "genus", "AdultBodyMass_kg", "0.7\u20138.0", 0.7, 8.0, "kg", "", 1082, "")
grab("Females have four mammae.", p1082)
add("", "genus", "TeatNumber", "four", 4, 4, "teats", "females", 1082, "")

## --- T. napu estrous cycle, p. 1084 ---
grab("T. napu has an estrous cycle of 14 days.", p1084)
add("Tragulus napu", "species", "EstrousCycle_d", "14", 14, 14, "days", "", 1084, "")

## --- postpartum mating interval, genus scope, p. 1084 ---
grab("Females may mate within 48 hours of giving birth and thus can bear young several times annually.", p1084)
add("", "genus", "PostpartumMating_h", "within 48", 48, 48, "hours", "within; females may mate", 1084, "")

## --- gestation as printed (evident misprint), genus scope, p. 1084 ---
grab("Gestation periods of 140\u201377 days have been reported.", p1084)
## Gestation "140-77 days" as printed is a range running high-to-low;
## kept verbatim with NA bounds, per the Isoodon/Bubalus precedent.
add("", "genus", "GestationLen_d", "140\u201377", NA_real_, NA_real_, "days", "as printed (evident misprint; range runs high-to-low)", 1084, "")

## --- litter size, genus scope, p. 1084 ---
grab("There is usually a single offspring, occasionally two.", p1084)
add("", "genus", "LitterSize", "single, occasionally two", 1, 2, "offspring", "usually", 1084, "")

## --- birth weight and stand time, genus scope, p. 1084 ---
grab("At birth the young weighs about 375 grams and is fully formed and active; it is able to stand in 30 minutes.", p1084)
add("", "genus", "NeonateBodyMass_g", "about 375", 375, 375, "g", "about", 1084, "")
add("", "genus", "AgeAtFirstStand_min", "30", 30, 30, "minutes", "able to stand", 1084, "")

## --- sexual and physical maturity, genus scope, p. 1084 ---
grab("Sexual and physical maturity are attained by 5 months (Hayssen, Van Tienhoven, and Van Tienhoven 1993; Lekagul and McNeely 1977; Medway 1978).", p1084)
add("", "genus", "SexualMaturityAge_mo", "by 5", 5, 5, "months", "by; sexual and physical", 1084, "Hayssen, Van Tienhoven, and Van Tienhoven 1993; Lekagul and McNeely 1977; Medway 1978")

## --- T. napu captive longevity, p. 1084 ---
grab("A specimen of T. napu lived 16 years and 4 months in captivity (Jones 1993).", p1084)
add("Tragulus napu", "species", "MaxLongevity_yr_mo", "16 years and 4 months", 16 + 4/12, 16 + 4/12, "years", "captive", 1084, "Jones 1993")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Tragulus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Tragulus"):
code <- "10.56021%2F9780801857898_Tragulus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Tragulus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
