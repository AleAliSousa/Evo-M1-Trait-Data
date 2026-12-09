# Nowak_1999_Phalanger.R
#
# Reader for item Nowak_1999_Phalanger: extracts the quantitative
# statements of the genus PHALANGER account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 96-97) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia.
#
# Notes on scope decisions:
# - The account lists fifteen species, but species-level figures exist
#   only for P. orientalis (home range, diet breadth); every other
#   statement is genus-level, including the single pouch young and the
#   captive longevity of at least 11 years (no species named for either).
# - The dental formula and the four mammae are stated in print but are
#   not extracted, following the Dendrolagus/Tupaia pattern (morphology
#   counts, not trait statements); the TeatNumber gap is noted in the README.
# - The 4,000-5,000-year introduction date for island P. orientalis
#   populations is archaeology, not an organismal trait, and is not extracted.
#
# Writes Nowak_1999_Phalanger.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Phalanger_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Phalanger_snapshot.R first.")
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
p96 <- page_text(96)
p97 <- page_text(97)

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
grab <- function(pattern, text, fixed = FALSE) {
  m <- regmatches(text, regexpr(pattern, text, perl = TRUE, fixed = fixed))
  if (length(m) == 0L || !nzchar(m)) {
    stop("Pattern not found in snapshot text: ", pattern)
  }
  invisible(m)
}
num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))
rng <- function(s) {
  parts <- strsplit(s, "\u2013", fixed = TRUE)[[1]]
  c(num(parts[1]), num(parts[length(parts)]))
}

## --- genus morphology, p. 96 ---
morph_src <- "Flannery 1990b; Laurie and Hill 1954; Menzies and Pernetta 1986"
m <- grab("Head and body length is [0-9\u2013]+ mm, tail length is [0-9\u2013]+ mm, and weight is [0-9\u2013.]+ kg", p96)
hb_s <- sub(".*length is ([0-9\u2013]+) mm, tail.*", "\\1", m)
tl_s <- sub(".*tail length is ([0-9\u2013]+) mm, and.*", "\\1", m)
wt_s <- sub(".*weight is ([0-9\u2013.]+) kg.*", "\\1", m)
hb <- rng(hb_s)
tl <- rng(tl_s)
wt <- rng(wt_s)
add("", "genus", "HeadBodyLen_mm", hb_s, hb[1], hb[2], "mm", "", 96, morph_src)
add("", "genus", "TailLen_mm", tl_s, tl[1], tl[2], "mm", "", 96, morph_src)
add("", "genus", "AdultBodyMass_kg", wt_s, wt[1], wt[2], "kg", "", 96, morph_src)

## --- P. orientalis diet breadth and home range, p. 97 ---
grab("P\\. orientalis is reported to eat the leaves of about 30 species of trees and shrubs", p97)
add("Phalanger orientalis", "species", "DietPlantSpecies_n", "about 30", 30, 30, "species", "about", 97, "Menzies and Pernetta 1986")
grab("P\\. orientalis is reported to be solitary and to have a home range of about 1 ha\\.", p97)
add("Phalanger orientalis", "species", "HomeRange_ha", "1", 1, 1, "ha", "about", 97, "Menzies and Pernetta 1986")

## --- genus breeding and longevity, p. 97 (no species named) ---
grab("there is single pouch young", p97)
add("", "genus", "LitterSize", "single pouch young", 1, 1, "offspring", "", 97, "")
grab("A captive was known to be at least 11 years old", p97)
add("", "genus", "MaxLongevity_yr_mo", "at least 11 years", 11, 11, "years", "at least", 97, "")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Phalanger.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Phalanger"):
code <- "10.56021%2F9780801857898_Phalanger"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Phalanger: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
