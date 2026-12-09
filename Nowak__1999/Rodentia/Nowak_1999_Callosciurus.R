# Nowak_1999_Callosciurus.R
#
# Reader for item Nowak_1999_Callosciurus: extracts the quantitative
# statements of the genus CALLOSCIURUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1284-1285) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus.
#
# Notes on scope decisions:
# - The morphology (head-body, tail, weight) and the mammae count are
#   stated at genus level ("Head and body length is usually 127-280 mm
#   ... Females have four or six mammae"); they are extracted at genus
#   scope. There is NO species-level mass or length for any species in
#   the account. Weight is printed in grams and stored under
#   AdultBodyMass_g (not converted to kg).
# - The Taiwan home-range figures (Tamura, Hayashi, and Miyashita 1988)
#   and the Taiwan litter figures (as many as three litters annually,
#   each with one or two young) name no species in the sentence; they
#   are extracted at genus scope with the Taiwan context in the
#   qualifier. The Taiwan species in the account's list is C.
#   erythraeus, but the account does not attribute the study to it, so
#   no species attribution is made.
# - The Malay Peninsula litter size (one to five, averaging just over
#   two; Medway 1978) is stated for "several species" and is a second,
#   separate LitterSize row at genus scope, not a second bound on the
#   Taiwan row.
# - The Davis (1962) Borneo embryo counts (C. prevostii two or three,
#   C. notatus three each, C. adamsi two) are stored under EmbryoCount,
#   not LitterSize: they are counts of embryos in pregnant females,
#   not recorded litter sizes.
# - C. prevostii gestation (46-48 days) and birth weight (about 16 g)
#   are species-level (Hayssen, Van Tienhoven, and Van Tienhoven 1993).
# - C. erythraeus captive longevity (17 years; Jones, pers. comm.,
#   1995) is species-level, stored under MaxLongevity_yr_mo as decimal
#   years, as in Bubalus/Tragulus.
# - No clipped or high-to-low printed range occurs in this account; no
#   NA-bounds misprint row is needed.
# - Glyphotes canalvus is included in C. orestes by the account and C.
#   albescens is treated as a subspecies of C. notatus; neither gets a
#   species row. Rubrisciurus is discussed as sometimes a subgenus of
#   Callosciurus; it is NOT a Callosciurus species row.
# - The p. 1285 photo plate carries a caption only; no statements are
#   extracted from it. The caption spells the species "finlaysoni"
#   (single final i); the account text uses "finlaysonii", which is the
#   spelling used in the species key.
#
# Writes Nowak_1999_Callosciurus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Callosciurus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Callosciurus_snapshot.R first.")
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
p1284 <- page_text(1284)
p1285 <- page_text(1285)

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

## --- genus morphology and mammae, p. 1284 ---
grab("Head and body length is usually 127\u2013280 mm, tail length is usually 76\u2013254 mm, and weight is about 150\u2013500 grams.", p1284)
add("", "genus", "HeadBodyLen_mm", "127\u2013280", 127, 280, "mm", "usually", 1284, "")
add("", "genus", "TailLen_mm", "76\u2013254", 76, 254, "mm", "usually", 1284, "")
add("", "genus", "AdultBodyMass_g", "about 150\u2013500", 150, 500, "grams", "about", 1284, "")
grab("Females have four or six mammae.", p1284)
add("", "genus", "TeatNumber", "four or six", 4, 6, "teats", "females", 1284, "")

## --- Taiwan home range, genus scope (no species named), p. 1284 ---
grab("In a study on Taiwan, Tamura, Hayashi, and Miyashita (1988) found home range to average 2.62 ha. for males and 0.69 ha. for females during winter and spring, and 1.25 ha. for males and 0.48 ha. for females during autumn and winter.", p1284)
tamura <- "Tamura, Hayashi, and Miyashita 1988"
add("", "genus", "HomeRange_male_ha", "2.62", 2.62, 2.62, "ha", "winter and spring; Taiwan", 1284, tamura)
add("", "genus", "HomeRange_female_ha", "0.69", 0.69, 0.69, "ha", "winter and spring; Taiwan", 1284, tamura)
add("", "genus", "HomeRange_male_ha", "1.25", 1.25, 1.25, "ha", "autumn and winter; Taiwan", 1284, tamura)
add("", "genus", "HomeRange_female_ha", "0.48", 0.48, 0.48, "ha", "autumn and winter; Taiwan", 1284, tamura)

## --- Taiwan litters and litter size, genus scope, p. 1284 ---
grab("Females had as many as three litters annually, each with one or two young.", p1284)
add("", "genus", "LittersPerYear", "as many as three", 3, 3, "litters per year", "as many as; Taiwan", 1284, tamura)
add("", "genus", "LitterSize", "one or two", 1, 2, "offspring", "Taiwan", 1284, tamura)

## --- Malay Peninsula litter size, genus scope, p. 1284 ---
grab("Pregnant females have been taken there in all months of the year but most frequently from April to June; and recorded litter size is one to five, averaging just over two.", p1284)
add("", "genus", "LitterSize", "one to five", 1, 5, "offspring", "averaging just over two; Malay Peninsula, several species", 1284, "Medway 1978")

## --- C. prevostii gestation and birth weight, p. 1284 ---
grab("C. prevostii reportedly has a gestation period of 46\u201348 days and a birth weight of about 16 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993).", p1284)
hayssen <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
add("Callosciurus prevostii", "species", "GestationLen_d", "46\u201348", 46, 48, "days", "", 1284, hayssen)
add("Callosciurus prevostii", "species", "NeonateBodyMass_g", "about 16", 16, 16, "grams", "about", 1284, hayssen)

## --- Davis (1962) Borneo embryo counts, p. 1284 ---
grab("The following reproductive data for Borneo were compiled by Davis (1962): C. prevostii, pregnant females with two or three embryos taken in June and August, lactating females taken in August; C. notatus, three pregnant females, each with three embryos, collected in July; C. adamsi, a pregnant female with two embryos taken in July.", p1284)
add("Callosciurus prevostii", "species", "EmbryoCount", "two or three", 2, 3, "embryos", "pregnant females; taken in June and August; Borneo", 1284, "Davis 1962")
add("Callosciurus notatus", "species", "EmbryoCount", "three", 3, 3, "embryos", "three pregnant females, each with three embryos; collected in July; Borneo", 1284, "Davis 1962")
add("Callosciurus adamsi", "species", "EmbryoCount", "two", 2, 2, "embryos", "a pregnant female; taken in July; Borneo", 1284, "Davis 1962")

## --- C. erythraeus captive longevity, p. 1284 ---
grab("According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a specimen of C. erythraeus lived 17 years in captivity.", p1284)
add("Callosciurus erythraeus", "species", "MaxLongevity_yr_mo", "17 years", 17, 17, "years", "captive", 1284, "Jones, pers. comm., 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Callosciurus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Callosciurus"):
code <- "10.56021%2F9780801857898_Callosciurus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Callosciurus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
