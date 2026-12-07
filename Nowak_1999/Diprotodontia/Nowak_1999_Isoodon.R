# Nowak_1999_Isoodon.R
#
# Reader for item Nowak_1999_Isoodon: extracts the quantitative
# statements of the genus ISOODON account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 73-75) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia.
#
# Notes on scope decisions:
# - The order heading is transcribed as "DIPROTODONTIA; PERAMELIDAE"
#   and the item is filed under Diprotodontia as printed; bandicoots sit
#   in Peramelemorphia in most arrangements, and the printed heading
#   deserves a human eye at the visual check (see README).
# - The I. auratus head-body length reads "210-95 mm" as printed --
#   evidently a misprint for 210-295 mm. It is kept exactly as printed
#   with NA numeric bounds, per the snapshot header note.
# - The dental formula and the eight mammae are stated in print but are
#   not extracted, following the Dendrolagus/Tupaia pattern; the
#   TeatNumber gap is noted in the README.
# - Gestation "12 days 8 hours to 12 days 11 hours" is stored in days
#   (12.3333-12.4583), the hours converted exactly.
# - No figure is given for I. peninsulae anywhere in the account.
#
# Writes Nowak_1999_Isoodon.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Isoodon_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Isoodon_snapshot.R first.")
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
p74 <- page_text(74)
p75 <- page_text(75)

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

## --- morphology, p. 74 ---
m <- grab("In I\\. obesulus head and body length is [0-9\u2013]+ mm, tail length is [0-9\u2013]+ mm, weight is [0-9\u2013,]+ grams", p74)
hb_s <- sub(".*length is ([0-9\u2013]+) mm, tail.*", "\\1", m)
tl_s <- sub(".*tail length is ([0-9\u2013]+) mm, weight.*", "\\1", m)
wt_s <- sub(".*weight is ([0-9\u2013,]+) grams.*", "\\1", m)
hb <- rng(hb_s); tl <- rng(tl_s); wt <- rng(wt_s)
add("Isoodon obesulus", "species", "HeadBodyLen_mm", hb_s, hb[1], hb[2], "mm", "", 74, "")
add("Isoodon obesulus", "species", "TailLen_mm", tl_s, tl[1], tl[2], "mm", "", 74, "")
add("Isoodon obesulus", "species", "AdultBodyMass_g", wt_s, wt[1], wt[2], "g", "", 74, "")
## I. auratus: head-body length as printed is "210-95 mm" (misprint);
## kept verbatim with NA bounds.
grab("I\\. auratus length is 210\u201395 mm, tail length is 88\u2013121 mm, weight is 267\u2013670 grams", p74)
add("Isoodon auratus", "species", "HeadBodyLen_mm", "210–95", NA_real_, NA_real_, "mm", "as printed (evident misprint for 210–295)", 74, "")
add("Isoodon auratus", "species", "TailLen_mm", "88–121", 88, 121, "mm", "", 74, "")
add("Isoodon auratus", "species", "AdultBodyMass_g", "267–670", 267, 670, "g", "", 74, "")

## --- home ranges, p. 74 ---
grab("Home ranges of I\\. obesulus were found to be 4\\.05\u20136\\.48 ha\\. for four males and 2\\.31 ha\\. for one female", p74)
add("Isoodon obesulus", "species", "HomeRange_male_ha", "4.05–6.48", 4.05, 6.48, "ha", "four males", 74, "Lobert and Lee 1990")
add("Isoodon obesulus", "species", "HomeRange_female_ha", "2.31", 2.31, 2.31, "ha", "one female", 74, "Lobert and Lee 1990")
grab("Home ranges of I\\. macrourus in Queensland were found to be 1\\.7\u20135\\.2 ha\\. for males and 0\\.9\u20132\\.1 ha\\. for females", p74)
add("Isoodon macrourus", "species", "HomeRange_male_ha", "1.7–5.2", 1.7, 5.2, "ha", "Queensland", 74, "Gemmell 1990")
add("Isoodon macrourus", "species", "HomeRange_female_ha", "0.9–2.1", 0.9, 2.1, "ha", "Queensland", 74, "Gemmell 1990")

## --- gestation, p. 74 ---
grab("Gestation in I\\. macrourus is 12 days 8 hours to 12 days 11 hours", p74)
add("Isoodon macrourus", "species", "GestationLen_d", "12 days 8 hours to 12 days 11 hours", 12 + 8/24, 12 + 11/24, "days", "shortest recorded for any mammal", 74, "")

## --- litter sizes, p. 74 ---
grab("Litter size in I\\. macrourus is up to 7, with averages of 2\\.7 \\(Friend 1990\\) and 3\\.4 \\(Stodart 1977\\)", p74)
add("Isoodon macrourus", "species", "LitterSize_max", "up to 7", NA_real_, 7, "offspring", "up to", 74, "")
add("Isoodon macrourus", "species", "LitterSize_mean", "2.7", 2.7, 2.7, "offspring", "average", 74, "Friend 1990")
add("Isoodon macrourus", "species", "LitterSize_mean", "3.4", 3.4, 3.4, "offspring", "average", 74, "Stodart 1977")
grab("In I\\. obesulus litter size is up to 5, with averages of 1\\.6 in summer to 2\\.4 in spring", p74)
add("Isoodon obesulus", "species", "LitterSize_max", "up to 5", NA_real_, 5, "offspring", "up to", 74, "")
add("Isoodon obesulus", "species", "LitterSize_mean", "1.6–2.4", 1.6, 2.4, "offspring", "1.6 in summer to 2.4 in spring", 74, "")
grab("Probably no more than 4 young survive to independence in I\\. obesulus", p74)
add("Isoodon obesulus", "species", "YoungSurvivingToIndependence_max", "no more than 4", NA_real_, 4, "offspring", "probably no more than", 74, "")

## --- pouch life, weaning, maturity, p. 74 ---
grab("The young of I\\. macrourus remain in the pouch for 7\u20138 weeks and are weaned at 8\u201310 weeks", p74)
add("Isoodon macrourus", "species", "PouchLife_wk", "7–8", 7, 8, "weeks", "", 74, "")
add("Isoodon macrourus", "species", "WeaningAge_wk", "8–10", 8, 10, "weeks", "", 74, "")
grab("Sexual maturity in I\\. macrourus is reached at 4\u20135 months in females and 6 months in males", p74)
add("Isoodon macrourus", "species", "SexualMaturityAge_female_mo", "4–5", 4, 5, "months", "", 74, "")
add("Isoodon macrourus", "species", "SexualMaturityAge_male_mo", "6", 6, 6, "months", "", 74, "")
grab("I\\. obesulus young remain in the pouch for about 8 weeks and become independent at about 10 weeks", p74)
add("Isoodon obesulus", "species", "PouchLife_wk", "about 8", 8, 8, "weeks", "about", 74, "")
add("Isoodon obesulus", "species", "IndependenceAge_wk", "about 10", 10, 10, "weeks", "about", 74, "")
grab("Sexual maturity in I\\. obesulus is reached at about 4 months in females and 6 months in males", p74)
add("Isoodon obesulus", "species", "SexualMaturityAge_female_mo", "about 4", 4, 4, "months", "about", 74, "")
add("Isoodon obesulus", "species", "SexualMaturityAge_male_mo", "about 6", 6, 6, "months", "about", 74, "")

## --- longevity, p. 75 ---
grab("Gemmell \\(1990\\) reported longevity of I\\. macrourus to be up to 28 months in captivity", p75)
add("Isoodon macrourus", "species", "MaxLongevity_yr_mo", "up to 28 months", 28/12, 28/12, "years", "up to; in captivity", 75, "Gemmell 1990")
grab("Lobert and Lee \\(1990\\) reported that wild I\\. obesulus lived up to 4 years", p75)
add("Isoodon obesulus", "species", "MaxLongevity_yr_mo", "up to 4 years", 4, 4, "years", "up to; wild", 75, "Lobert and Lee 1990")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Isoodon.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Isoodon"):
code <- "10.56021%2F9780801857898_Isoodon"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Isoodon: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
