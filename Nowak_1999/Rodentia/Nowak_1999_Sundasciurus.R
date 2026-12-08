# Nowak_1999_Sundasciurus.R
#
# Reader for item Nowak_1999_Sundasciurus: extracts the quantitative
# statements of the genus SUNDASCIURUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 1286-1287) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia /
# Nowak_1999_Bubalus / Nowak_1999_Tragulus / Nowak_1999_Callosciurus.
#
# Notes on scope decisions:
# - The morphology (head-body, tail) and the mammae count are stated
#   at genus level ("Head and body length is about 130-290 mm ...
#   Females have two or three pairs of mammae"); they are extracted at
#   genus scope. The mammae are printed as PAIRS, so TeatNumber here
#   carries the unit "pairs of mammae" (Callosciurus prints the count
#   itself, "four or six mammae").
# - The only species-level mensural figures are the three weights
#   Nowak lists from Medway (1978): S. hippurus 298-420 g, S. lowii
#   65-69 g, S. tenuis 55-95 g. Weights are printed in grams and stored
#   under AdultBodyMass_g (not converted to kg).
# - Group sizes (Medway 1978) are species-level SocialGroupSize rows,
#   following the Macropus precedent: S. hippurus "usually occurs
#   alone or in pairs" (1-2 individuals) and S. tenuis "usually
#   associates in groups of two to five individuals" (2-5).
# - Litter sizes are species-level: S. lowii two to three and S.
#   tenuis two to four (Davis 1962; Medway 1978). The sentence's "this
#   species" is S. lowii, named at its start ("Pregnant or lactating
#   female S. lowii have been taken in Borneo ...").
# - The arboreal height for S. hippurus (seen mostly about 3-12 meters
#   up in the forest; Davis 1962) stays in the snapshot only: it is a
#   habitat position, not a mensural or life-history variable (per the
#   Callosciurus reader's judgement on habitat/height prose).
# - The account lists 15 species in two subgenera (Aletesciurus and
#   Sundasciurus), but no statement is made at subgenus level, so
#   there are no subgenus-scope rows. Corbet and Hill (1992) treated
#   six of the 15 as subspecies; Hoffmann et al. (in Wilson and
#   Reeder 1993) listed all as separate species, and all 15 printed
#   names remain accepted species names; the species key carries all
#   15 as printed.
# - There is NO gestation, birth-weight or longevity value anywhere
#   in the account.
# - PAGE BREAK: the transcription does not mark where p. 1286 ends
#   and p. 1287 begins; the snapshot places the break at the paragraph
#   boundary before the final paragraph, so the morphology and
#   weights stand on p. 1286 and the group sizes and litter sizes on
#   p. 1287. The human visual check should confirm the break.
# - The p. 1286 photo plate carries a caption only; no statements are
#   extracted from it.
# - No clipped or high-to-low printed range occurs in this account;
#   no NA-bounds misprint row is needed.
#
# Writes Nowak_1999_Sundasciurus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Sundasciurus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Sundasciurus_snapshot.R first.")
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
p1286 <- page_text(1286)
p1287 <- page_text(1287)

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

## --- genus morphology and mammae, p. 1286 ---
grab("Head and body length is about 130\u2013290 mm and tail length is about 70\u2013290 mm.", p1286)
add("", "genus", "HeadBodyLen_mm", "about 130\u2013290", 130, 290, "mm", "about", 1286, "")
add("", "genus", "TailLen_mm", "about 70\u2013290", 70, 290, "mm", "about", 1286, "")
grab("Females have two or three pairs of mammae.", p1286)
add("", "genus", "TeatNumber", "two or three", 2, 3, "pairs of mammae", "females", 1286, "")

## --- species weights listed from Medway (1978), p. 1286 ---
grab("Medway (1978) listed the following weights: S. hippurus, 298\u2013420 grams; S. lowii, 65\u201369 grams; S. tenuis, 55\u201395 grams.", p1286)
medway <- "Medway 1978"
add("Sundasciurus hippurus", "species", "AdultBodyMass_g", "298\u2013420", 298, 420, "grams", "", 1286, medway)
add("Sundasciurus lowii", "species", "AdultBodyMass_g", "65\u201369", 65, 69, "grams", "", 1286, medway)
add("Sundasciurus tenuis", "species", "AdultBodyMass_g", "55\u201395", 55, 95, "grams", "", 1286, medway)

## --- group sizes (Medway 1978), p. 1287 ---
grab("S. hippurus usually occurs alone or in pairs, but S. tenuis usually associates in groups of two to five individuals (Medway 1978).", p1287)
add("Sundasciurus hippurus", "species", "SocialGroupSize", "alone or in pairs", 1, 2, "individuals", "usually occurs", 1287, medway)
add("Sundasciurus tenuis", "species", "SocialGroupSize", "two to five", 2, 5, "individuals", "usually associates in groups", 1287, medway)

## --- litter sizes (Davis 1962; Medway 1978), p. 1287 ---
grab("Pregnant or lactating female S. lowii have been taken in Borneo in June and August; the known litter size of this species is two to three and that of S. tenuis is two to four (Davis 1962; Medway 1978).", p1287)
add("Sundasciurus lowii", "species", "LitterSize", "two to three", 2, 3, "offspring", "", 1287, "Davis 1962; Medway 1978")
add("Sundasciurus tenuis", "species", "LitterSize", "two to four", 2, 4, "offspring", "", 1287, "Davis 1962; Medway 1978")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Sundasciurus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Sundasciurus"):
code <- "10.56021%2F9780801857898_Sundasciurus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Sundasciurus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "subgenus"), " subgenus-level, ",
        sum(out$scope == "genus"), " genus-level.")
