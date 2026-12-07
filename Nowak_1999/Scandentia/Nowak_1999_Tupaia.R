# Nowak_1999_Tupaia.R
#
# Reader for item Nowak_1999_Tupaia: extracts the quantitative statements
# of the genus TUPAIA account (Nowak 1999, Walker's Mammals of the World,
# 6th ed., pp. 244-246) from the frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching (the
# snapshot text changed), the script stops rather than emitting a partial
# table silently.
#
# Output columns as for Nowak_1999_Cebus: species_as_printed ("" for
# genus-level statements), scope, variable, value_as_printed, value_low,
# value_high, unit, qualifier, source_page, nowak_source, data_role
# (secondary throughout: Nowak is himself a compilation).
#
# Two statement kinds deserve note. (1) The home-range figures are printed
# as sex-specific means in square meters and are extracted as printed,
# with the study population in nowak_source. (2) T. tana's 34 days is nest
# emergence, not weaning; it is extracted as EmergenceAge_d, and the
# absence of a Tupaia weaning figure beyond T. glis is part of the result.
#
# Writes Nowak_1999_Tupaia.csv beside this script and the TSV in
# __Public/comparative-data/ under the item's registry-encoded name.

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)
d <- item_dir
for (i in 1:8) { d <- dirname(d); if (file.exists(file.path(d, "__ReadMe.xlsx"))) break }
root_dir <- d

snap_path <- file.path(item_dir, "Nowak_1999_Tupaia_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Tupaia_snapshot.R first.")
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
p245 <- page_text(245)
p246 <- page_text(246)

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
grab <- function(pattern, text) {
  m <- regmatches(text, regexpr(pattern, text, perl = TRUE))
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

## --- genus morphology, p. 245 ---
m <- grab("Head and body length is about [0-9\u2013]+ mm", p245)
hb <- rng(sub(".*about ([0-9\u2013]+) mm.*", "\\1", m))
add("", "genus", "HeadBodyLen_mm", paste(hb, collapse = "\u2013"), hb[1], hb[2], "mm", "about", 245, "")
m <- grab("The weight is about [0-9\u2013]+ grams", p245)
wt <- rng(sub(".*about ([0-9\u2013]+) grams.*", "\\1", m))
add("", "genus", "AdultBodyMass_g", paste(wt, collapse = "\u2013"), wt[1], wt[2], "g", "about", 245, "")

## --- genus-level birth weight, p. 246 (no species in the sentence) ---
m <- grab("Birth weight is about [0-9\u2013]+ grams", p246)
bw <- rng(sub(".*about ([0-9\u2013]+) grams.*", "\\1", m))
add("", "genus", "NeonateBodyMass_g", paste(bw, collapse = "\u2013"), bw[1], bw[2], "g", "about", 246,
    "Hayssen, Van Tienhoven, and Van Tienhoven 1993")

## --- T. glis population density, p. 245 ---
m <- grab("population density of T\\. glis has been reported to be about [0-9\u2013]+/ha\\. in Thailand and [0-9\u2013]+/ha\\. in peninsular Malaysia", p245)
d1 <- rng(sub(".*about ([0-9\u2013]+)/ha\\. in Thailand.*", "\\1", m))
d2 <- rng(sub(".*and ([0-9\u2013]+)/ha\\. in peninsular Malaysia.*", "\\1", m))
add("Tupaia glis", "species", "PopulationDensity_n_per_ha_Thailand", paste(d1, collapse = "\u2013"), d1[1], d1[2], "n/ha", "about", 245,
    "Langham 1982; Lekagul and McNeely 1977; Sorenson 1974")
add("Tupaia glis", "species", "PopulationDensity_n_per_ha_Malaysia", paste(d2, collapse = "\u2013"), d2[1], d2[2], "n/ha", "about", 245,
    "Langham 1982; Lekagul and McNeely 1977; Sorenson 1974")

## --- T. glis home range (sex-specific means), p. 246 ---
m <- grab("Home range size in the study area averaged [0-9,]+ sq meters for males and [0-9,]+ sq meters for females", p246)
hrm <- num(sub(".*averaged ([0-9,]+) sq meters for males.*", "\\1", m))
hrf <- num(sub(".*and ([0-9,]+) sq meters for females.*", "\\1", m))
add("Tupaia glis", "species", "HomeRange_male_m2", as.character(hrm), hrm, hrm, "m2", "", 246,
    "Kawamichi and Kawamichi 1979, 1982 (Singapore study population)")
add("Tupaia glis", "species", "HomeRange_female_m2", as.character(hrf), hrf, hrf, "m2", "", 246,
    "Kawamichi and Kawamichi 1979, 1982 (Singapore study population)")

## --- T. montana reproduction, p. 246 ---
m <- grab("Females of T\\. montana exhibit a [0-9]+- to [0-9]+-day estrous cycle, a [0-9]+- to [0-9]+-day pseudopregnancy cycle, and a [0-9]+- to [0-9]+-day gestation period", p246)
ec <- c(num(sub(".*exhibit a ([0-9]+)- to.*", "\\1", m)), num(sub(".*a [0-9]+- to ([0-9]+)-day estrous cycle.*", "\\1", m)))
ps <- c(num(sub(".*cycle, a ([0-9]+)- to.*", "\\1", m)), num(sub(".*a [0-9]+- to ([0-9]+)-day pseudopregnancy cycle.*", "\\1", m)))
ge <- c(num(sub(".*and a ([0-9]+)- to.*", "\\1", m)), num(sub(".*and a [0-9]+- to ([0-9]+)-day gestation period.*", "\\1", m)))
src_montana <- "Sorenson and Conway 1968"
add("Tupaia montana", "species", "EstrousCycle_d", paste(ec, collapse = "\u2013"), ec[1], ec[2], "days", "", 246, src_montana)
add("Tupaia montana", "species", "PseudopregnancyCycle_d", paste(ps, collapse = "\u2013"), ps[1], ps[2], "days", "", 246, src_montana)
add("Tupaia montana", "species", "GestationLen_d", paste(ge, collapse = "\u2013"), ge[1], ge[2], "days", "", 246, src_montana)

## --- T. glis reproduction, p. 246 ---
m <- grab("In T\\. glis the estrous cycle is [0-9\u2013]+ days, reported gestation is [0-9\u2013]+ days, and litter size is one to three", p246)
ec <- rng(sub(".*estrous cycle is ([0-9\u2013]+) days.*", "\\1", m))
ge <- rng(sub(".*reported gestation is ([0-9\u2013]+) days.*", "\\1", m))
src_glis <- "Gensch 1963a; Hasler and Sorenson 1974; Mallinson 1974"
add("Tupaia glis", "species", "EstrousCycle_d", paste(ec, collapse = "\u2013"), ec[1], ec[2], "days", "", 246, src_glis)
add("Tupaia glis", "species", "GestationLen_d", paste(ge, collapse = "\u2013"), ge[1], ge[2], "days", "reported", 246, src_glis)
add("Tupaia glis", "species", "LitterSize", "one to three", 1, 3, "offspring", "", 246, src_glis)

## --- T. glis development and maturity (Martin 1968), p. 246 ---
grab("The young emerged and moved to the parental nest to sleep at about 36 days, by which time they were weaned", p246)
add("Tupaia glis", "species", "WeaningAge_d", "36", 36, 36, "days", "about", 246, "Martin 1968")
grab("Sexual maturity was attained at about 3 months in both sexes, and females produced their first young at 4\\.5 months", p246)
add("Tupaia glis", "species", "AgeSexualMaturity_mo", "3", 3, 3, "months", "about", 246, "Martin 1968")
add("Tupaia glis", "species", "AgeAtFirstBirth_mo", "4.5", 4.5, 4.5, "months", "", 246, "Martin 1968")

## --- T. tana emergence (not weaning), p. 246 ---
grab("The young emerged from the nest at about 34 days", p246)
add("Tupaia tana", "species", "EmergenceAge_d", "34", 34, 34, "days", "about", 246, "Emmons and Biun 1991")

## --- longevity, p. 246 ---
grab("Record longevity for Tupaia is held by a captive T\\. glis that lived 12 years and 5 months", p246)
add("Tupaia glis", "species", "MaxLongevity_yr_mo", "12 years and 5 months", 12 + 5/12, 12 + 5/12, "years", "", 246, "Jones 1982")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Tupaia.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item. The item's registry
## row (same citation as the book row, Item number "Tupaia") gives:
code <- "10.56021%2F9780801857898_Tupaia"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Tupaia: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
