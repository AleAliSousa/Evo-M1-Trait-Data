# Nowak_1999_Zaglossus.R
#
# Reader for item Nowak_1999_Zaglossus: extracts the quantitative
# statements of the genus ZAGLOSSUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 11-12) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia.
#
# Notes on scope decisions:
# - The printed account treats Zaglossus as a SINGLE species, Z. bruijni
#   (spelled with one i in the species epithet as set here); the earlier
#   text-layer draft's three-species list and 21-day gestation were
#   inventions and are superseded in full. The account gives NO gestation
#   figure. The species key maps printed Z. bruijni to harmonised
#   Z. bruijnii.
# - The "4-6 young at a time" is what local hunters say, not a measured
#   litter size; it is kept as printed with that qualifier (monotremes
#   lay a single egg).
# - The Taronga Zoo individual "may be still older" carries no number
#   and is not extracted; the two dated captive longevities are.
# - The tail is "only a slight projection" with no measurement; no row.
#
# Writes Nowak_1999_Zaglossus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Zaglossus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Zaglossus_snapshot.R first.")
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
p11 <- page_text(11)
p12 <- page_text(12)

sp <- "Zaglossus bruijni"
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

## --- morphology, p. 11 ---
m <- grab("Head and body length is about [0-9\u2013]+ mm", p11)
hb_s <- sub(".*about ([0-9\u2013]+) mm.*", "\\1", m)
hb <- rng(hb_s)
add(sp, "species", "HeadBodyLen_mm", hb_s, hb[1], hb[2], "mm", "about", 11, "")

## --- mass, p. 12 ---
m <- grab("usually weighs [0-9\u2013]+ kg; one individual in the London Zoological Gardens weighed more than 16 kg", p12)
wt_s <- sub(".*weighs ([0-9\u2013]+) kg;.*", "\\1", m)
wt <- rng(wt_s)
add(sp, "species", "AdultBodyMass_kg", wt_s, wt[1], wt[2], "kg", "usually", 12, "")
add(sp, "species", "AdultBodyMass_max_kg", "more than 16", 16, NA_real_, "kg", "more than; excessively fat captive", 12, "")

## --- snout proportion, p. 12 ---
grab("the long snout accounts for two-thirds of the length of the head", p12)
add(sp, "species", "SnoutProportionOfHeadLen", "two-thirds", 2/3, 2/3, "proportion", "", 12, "")

## --- elevation, body temperature, tongue, p. 12 ---
grab("may occur in alpine meadows at an elevation of 4,000 meters", p12)
add(sp, "species", "MaxElevation_m", "4,000", 4000, 4000, "m", "may occur in alpine meadows at an elevation of", 12, "Griffiths 1978")
grab("had a body temperature of approximately 30", p12)
add(sp, "species", "BodyTemp_C", "30", 30, 30, "degC", "approximately", 12, "Dawson, Fanning, and Bergin 1978")
m <- grab("the tongue protrudes only [0-9\u2013]+ cm beyond the end of the snout", p12)
tg_s <- sub(".*protrudes only ([0-9\u2013]+) cm.*", "\\1", m)
tg <- rng(tg_s)
add(sp, "species", "TongueProtrusion_cm", tg_s, tg[1], tg[2], "cm", "only", 12, "Griffiths, Wells, and Barrie 1991")

## --- reproduction as reported, p. 12 (no gestation figure in print) ---
m <- grab("is said by local hunters to have [0-9\u2013]+ young at a time", p12)
lit_s <- sub(".*have ([0-9\u2013]+) young.*", "\\1", m)
lit <- rng(lit_s)
add(sp, "species", "LitterSize", lit_s, lit[1], lit[2], "offspring", "said by local hunters", 12, "Flannery 1990b")

## --- captive longevities, p. 12 ---
grab("One captive specimen lived in the London Zoo for 30 years and 8 months, another lived at the Berlin Zoo for 30 years and 7 months", p12)
add(sp, "species", "MaxLongevity_yr_mo", "30 years and 8 months", 30 + 8/12, 30 + 8/12, "years", "captive, London Zoo", 12, "")
add(sp, "species", "MaxLongevity_yr_mo", "30 years and 7 months", 30 + 7/12, 30 + 7/12, "years", "captive, Berlin Zoo", 12, "")

## --- population density and total, p. 12 ---
grab("the average population density of Zaglossus has been estimated at 1\\.6/sq km, which would indicate a total of about 300,000 animals", p12)
add(sp, "species", "PopulationDensity_n_per_km2", "1.6", 1.6, 1.6, "n/km2", "average; estimated", 12, "Thornback and Jenkins 1982")
add(sp, "species", "PopulationSize_total", "about 300,000", 300000, 300000, "animals", "about", 12, "Thornback and Jenkins 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Zaglossus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Zaglossus"):
code <- "10.56021%2F9780801857898_Zaglossus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Zaglossus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
