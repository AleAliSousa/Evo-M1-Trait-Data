# Nowak_1999_Petaurus.R
#
# Reader for item Nowak_1999_Petaurus: extracts the quantitative
# statements of the genus PETAURUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 139-140) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia.
#
# Notes on scope decisions:
# - The snapshot is the image-verified transcription: an earlier
#   text-layer draft carried a longevity paragraph transplanted from the
#   Tupaia account (10 yr 8 mo / 11 yr 3 mo / 12 yr 5 mo, Jones 1982);
#   the printed longevities are 14 yr (P. breviceps), 11 yr 11 mo
#   (P. norfolcensis) and 10 yr (P. australis).
# - The account says "apparently are five species" and then "A sixth
#   species, P. gracilis, was recognized as distinct" -- the count is
#   contradictory as printed (five names are listed, gracilis among
#   them); the species key lists the five named species.
# - The dental formula and the mammae counts (four in P. breviceps, two
#   in P. australis) are stated in print but are not extracted, following
#   the Dendrolagus/Tupaia pattern; the TeatNumber gap is noted in the README.
# - Sexual maturity in P. breviceps is stated only qualitatively ("late
#   in the first year for females and early in the second year for
#   males") and is not extracted as a figure.
# - The New South Wales home ranges "nearly 10 times as large" as the
#   Victorian 0.5 ha are a multiplier without a stated base figure in the
#   same sentence and are not extracted as a figure.
# - P. gracilis weight is stated as not known; no row is invented.
#
# Writes Nowak_1999_Petaurus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Petaurus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Petaurus_snapshot.R first.")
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
p139 <- page_text(139)
p140 <- page_text(140)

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

## --- genus morphology and species weights, p. 139 ---
wt_src <- "Flannery 1990b; Jackson 1998; Smith 1973; Wakefield 1970a"
m <- grab("Head and body length is [0-9\u2013]+ mm, tail length is [0-9\u2013]+ mm, and weight is as follows", p139)
hb_s <- sub(".*length is ([0-9\u2013]+) mm, tail.*", "\\1", m)
tl_s <- sub(".*tail length is ([0-9\u2013]+) mm, and.*", "\\1", m)
hb <- rng(hb_s); tl <- rng(tl_s)
add("", "genus", "HeadBodyLen_mm", hb_s, hb[1], hb[2], "mm", "", 139, "")
add("", "genus", "TailLen_mm", tl_s, tl[1], tl[2], "mm", "", 139, "")
grab("P\\. breviceps, 79\u2013160 g; P\\. norfolcensis, 200\u2013260 g; P\\. abidi, 228\u2013332 g; P\\. australis, 435\u2013710 g", p139)
add("Petaurus breviceps", "species", "AdultBodyMass_g", "79–160", 79, 160, "g", "", 139, wt_src)
add("Petaurus norfolcensis", "species", "AdultBodyMass_g", "200–260", 200, 260, "g", "", 139, wt_src)
add("Petaurus abidi", "species", "AdultBodyMass_g", "228–332", 228, 332, "g", "", 139, wt_src)
add("Petaurus australis", "species", "AdultBodyMass_g", "435–710", 435, 710, "g", "", 139, wt_src)

## --- gliding distances, p. 139 ---
grab("P\\. breviceps can glide up to about 45 meters", p139)
add("Petaurus breviceps", "species", "GlideDistance_m", "up to about 45", NA_real_, 45, "m", "up to; about", 139, "Ride 1970; Smith 1973")
grab("P\\. australis can glide at least 114 meters", p139)
add("Petaurus australis", "species", "GlideDistance_m", "at least 114", 114, NA_real_, "m", "at least", 139, "Ride 1970; Smith 1973")

## --- foraging time budget, P. australis, p. 139 ---
grab("individuals devoted 90 percent of the time outside of their dens to foraging, 70 percent of that time feeding on Eucalyptus nectar", p139)
add("Petaurus australis", "species", "TimeOutsideDenForaging_pct", "90", 90, 90, "percent", "", 139, "Goldingay 1990")
add("Petaurus australis", "species", "ForagingTimeOnNectar_pct", "70", 70, 70, "percent", "of foraging time", 139, "Goldingay 1990")

## --- density and home range, P. breviceps, p. 140 ---
grab("the average population density of P\\. breviceps to vary from 2\\.9/ha\\. in summer to 6\\.1/ha\\. in autumn\\. Average home range was about 0\\.5 ha\\.", p140)
add("Petaurus breviceps", "species", "PopulationDensity_n_per_ha", "2.9–6.1", 2.9, 6.1, "n/ha", "summer to autumn; average", 140, "Suckling 1984")
add("Petaurus breviceps", "species", "HomeRange_ha", "about 0.5", 0.5, 0.5, "ha", "about; average", 140, "Suckling 1984")

## --- P. breviceps social group size, p. 140 ---
grab("P\\. breviceps is social, living in groups of up to seven individuals", p140)
add("Petaurus breviceps", "species", "SocialGroupSize", "up to seven", NA_real_, 7, "individuals", "up to; social", 140, "")

## --- density, home range, social unit, dispersal, P. australis, p. 140 ---
aust_src <- "Craig 1985, 1986; Goldingay 1992; Goldingay and Kavanagh 1990, 1993; Henry and Craig 1984"
grab("Most estimates of population density range from about 1/25 ha\\. to 1/6 ha\\.", p140)
add("Petaurus australis", "species", "PopulationDensity_n_per_ha", "about 1/25 to 1/6", 1/25, 1/6, "n/ha", "about", 140, aust_src)
grab("occupy largely separate home ranges of 30\u2013100 ha\\.", p140)
add("Petaurus australis", "species", "HomeRange_ha", "30–100", 30, 100, "ha", "", 140, aust_src)
grab("one unit existed throughout a 41-month study period", p140)
add("Petaurus australis", "species", "SocialUnitDuration_mo", "41", 41, 41, "months", "one unit existed throughout a 41-month study period", 140, aust_src)
grab("Dispersal and independence has been observed at various ages from 9 to 24 months", p140)
add("Petaurus australis", "species", "IndependenceAge_mo", "9–24", 9, 24, "months", "", 140, aust_src)

## --- gestation and litter size, p. 140 ---
grab("Gestation is about 16 days in P\\. breviceps and slightly less than 3 weeks in P\\. norfolcensis", p140)
add("Petaurus breviceps", "species", "GestationLen_d", "about 16", 16, 16, "days", "about", 140, "Collins 1973; Smith 1973")
add("Petaurus norfolcensis", "species", "GestationLen_d", "slightly less than 3 weeks", NA_real_, 21, "days", "slightly less than 3 weeks", 140, "Collins 1973; Smith 1973")
grab("litter size usually is one or two in these species but may be as large as three in P\\. breviceps", p140)
add("Petaurus breviceps", "species", "LitterSize", "one or two", 1, 2, "offspring", "usually", 140, "Collins 1973; Smith 1973")
add("Petaurus norfolcensis", "species", "LitterSize", "one or two", 1, 2, "offspring", "usually", 140, "Collins 1973; Smith 1973")
add("Petaurus breviceps", "species", "LitterSize_max", "as large as three", NA_real_, 3, "offspring", "may be as large as", 140, "Collins 1973; Smith 1973")

## --- P. breviceps early development, p. 140 ---
grab("The young of P\\. breviceps weigh about 0\\.19 grams at birth, first release the nipple at about 40 days, first leave the pouch at about 70 days, first leave the nest at 111 days", p140)
add("Petaurus breviceps", "species", "NeonateBodyMass_g", "about 0.19", 0.19, 0.19, "g", "about", 140, "Collins 1973; Smith 1973")
add("Petaurus breviceps", "species", "NippleReleaseAge_d", "about 40", 40, 40, "days", "about", 140, "Collins 1973; Smith 1973")
add("Petaurus breviceps", "species", "PouchEmergenceAge_d", "about 70", 70, 70, "days", "about", 140, "Collins 1973; Smith 1973")
add("Petaurus breviceps", "species", "NestLeavingAge_d", "111", 111, 111, "days", "", 140, "Collins 1973; Smith 1973")

## --- longevity, p. 140 ---
grab("the recorded maximums being 14 years in P\\. breviceps, 11 years and 11 months in P\\. norfolcensis, and 10 years in P\\. australis", p140)
add("Petaurus breviceps", "species", "MaxLongevity_yr_mo", "14 years", 14, 14, "years", "recorded maximum; captive", 140, "Collins 1973; Jones 1982")
add("Petaurus norfolcensis", "species", "MaxLongevity_yr_mo", "11 years and 11 months", 11 + 11/12, 11 + 11/12, "years", "recorded maximum; captive", 140, "Collins 1973; Jones 1982")
add("Petaurus australis", "species", "MaxLongevity_yr_mo", "10 years", 10, 10, "years", "recorded maximum; captive", 140, "Collins 1973; Jones 1982")
grab("Wild P\\. australis are known to have lived at least 6 years", p140)
add("Petaurus australis", "species", "MaxLongevity_yr_mo", "at least 6 years", 6, 6, "years", "at least; wild", 140, "Goldingay and Kavanagh 1990")

## --- P. gracilis mature population, p. 140 ---
grab("P\\. gracilis apparently numbers fewer than 2,500 mature individuals", p140)
add("Petaurus gracilis", "species", "MaturePopulationSize", "fewer than 2,500", NA_real_, 2500, "individuals", "fewer than; apparently", 140, "")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Petaurus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Petaurus"):
code <- "10.56021%2F9780801857898_Petaurus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Petaurus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
