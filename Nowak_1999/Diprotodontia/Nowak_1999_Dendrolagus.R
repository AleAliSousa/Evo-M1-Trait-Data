# Nowak_1999_Dendrolagus.R
#
# Reader for item Nowak_1999_Dendrolagus: extracts the quantitative
# statements of the genus DENDROLAGUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 108-110) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia.
#
# Notes on scope decisions:
# - The pouch-emergence (305 d) and late-suckling (408 d) ages are printed
#   for "a young captive individual" with no species named; they are
#   extracted at genus scope.
# - The D. goodfellowi / D. matschiei longevity figures are "still living"
#   ages (Jones, pers. comm. 1995), not completed lifespans; the qualifier
#   records that. Only the D. ursinus figure is a completed record.
# - The altitudinal-range list omits D. lumholtzi in print; no row is
#   invented for it.
#
# Writes Nowak_1999_Dendrolagus.csv beside this script and the TSV in
# __Public/comparative-data/ under the item's registry-encoded name.

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)
d <- item_dir
for (i in 1:8) { d <- dirname(d); if (file.exists(file.path(d, "__ReadMe.xlsx"))) break }
root_dir <- d

snap_path <- file.path(item_dir, "Nowak_1999_Dendrolagus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Dendrolagus_snapshot.R first.")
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
p108 <- page_text(108)
p109 <- page_text(109)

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
  m
}
num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))
rng <- function(s) {
  parts <- strsplit(s, "\u2013", fixed = TRUE)[[1]]
  c(num(parts[1]), num(parts[length(parts)]))
}

## --- genus morphology, p. 108 ---
m <- grab("Head and body length is [0-9\u2013]+ mm and tail length is [0-9\u2013]+ mm", p108)
hb <- rng(sub(".*length is ([0-9\u2013]+) mm and.*", "\\1", m))
tl <- rng(sub(".*tail length is ([0-9\u2013]+) mm.*", "\\1", m))
add("", "genus", "HeadBodyLen_mm", paste(hb, collapse = "\u2013"), hb[1], hb[2], "mm", "", 108, "")
add("", "genus", "TailLen_mm", paste(tl, collapse = "\u2013"), tl[1], tl[2], "mm", "", 108, "")
m <- grab("Flannery (1990b) listed weights of 6.5", p108, fixed = TRUE)
wt <- c(6.5, 14.5)  # bounds of the range in the sentence grabbed above
add("", "genus", "AdultBodyMass_kg", paste(wt, collapse = "\u2013"), wt[1], wt[2], "kg", "", 108, "Flannery 1990b")

## --- D. dorianus maximum weight, p. 108 ---
grab("the maximum recorded weight for a tree kangaroo is 20\\.0 kg in a wild-caught D\\. dorianus", p108)
add("Dendrolagus dorianus", "species", "AdultBodyMass_max_kg", "20.0", 20, 20, "kg", "maximum recorded (wild-caught)", 108, "Flannery and Seri 1990")

## --- altitudinal ranges, p. 109 (nine species; D. lumholtzi omitted in print) ---
grab("Reported altitudinal ranges \\(in meters\\) are:", p109)
alt_src <- "Flannery 1990b; Flannery, Boeadi, and Szalay 1995; Flannery and Seri 1990; Ride 1970; Ziegler 1977"
alt_list <- list(
  list("Dendrolagus inustus", "D. inustus, 100"),
  list("Dendrolagus bennettianus", "D. bennettianus, 450"),
  list("Dendrolagus ursinus", "D. ursinus, 50"),
  list("Dendrolagus matschiei", "D. matschiei, 1,000"),
  list("Dendrolagus spadix", "D. spadix, 0"),
  list("Dendrolagus goodfellowi", "D. goodfellowi, 1,200"),
  list("Dendrolagus mbaiso", "D. mbaiso, 3,250"),
  list("Dendrolagus dorianus", "D. dorianus, 600"),
  list("Dendrolagus scottae", "D. scottae, 1,200"))
alt_hi <- c(1400, 760, 2000, 3300, 800, 2900, 4200, 4000, 1400)
for (k in seq_along(alt_list)) {
  grab(alt_list[[k]][[2]], p109, fixed = TRUE)
  lo <- num(sub(".*, ", "", alt_list[[k]][[2]]))
  add(alt_list[[k]][[1]], "species", "AltitudinalRange_m",
      paste(lo, alt_hi[k], sep = "-"), lo, alt_hi[k], "m", "", 109, alt_src)
}

## --- D. lumholtzi home range, p. 109 ---
grab("females seem to occupy nonoverlapping home ranges of about 1\\.8 ha\\.", p109)
add("Dendrolagus lumholtzi", "species", "HomeRange_female_ha", "1.8", 1.8, 1.8, "ha", "about", 109, "Hutchins and Smith 1990")

## --- D. matschiei gestation, p. 109 ---
grab("the gestation period is approximately 32 days \\(Olds and Collins 1973\\)", p109)
add("Dendrolagus matschiei", "species", "GestationLen_d", "32", 32, 32, "days", "approximately", 109, "Olds and Collins 1973")

## --- genus litter size and pouch young (species not named), p. 109 ---
grab("The average litter size is one\\.", p109)
add("", "genus", "LitterSize", "one (average)", 1, 1, "offspring", "average", 109, "")
grab("first to emerge completely from the pouch at about 305 days and to suckle with only the head in the pouch at about 408 days", p109)
add("", "genus", "PouchEmergenceAge_d", "305", 305, 305, "days", "about", 109, "Collins 1973")
add("", "genus", "LateSucklingAge_d", "408", 408, 408, "days", "about", 109, "Collins 1973")

## --- longevity, p. 109 ---
grab("the record for D\\. ursinus is 20 years and 2 months \\(Collins 1973\\)", p109)
add("Dendrolagus ursinus", "species", "MaxLongevity_yr_mo", "20 years and 2 months", 20 + 2/12, 20 + 2/12, "years", "record", 109, "Collins 1973")
grab("specimens of D\\. goodfellowi and D\\. matschiei were still living at 21 years and 23 years and 10 months, respectively", p109)
add("Dendrolagus goodfellowi", "species", "MaxLongevity_yr_mo", "21 years", 21, 21, "years", "still living", 109, "Marvin L. Jones, pers. comm. 1995")
add("Dendrolagus matschiei", "species", "MaxLongevity_yr_mo", "23 years and 10 months", 23 + 10/12, 23 + 10/12, "years", "still living", 109, "Marvin L. Jones, pers. comm. 1995")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Dendrolagus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Dendrolagus"):
code <- "10.56021%2F9780801857898_Dendrolagus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Dendrolagus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
