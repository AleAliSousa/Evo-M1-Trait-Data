# Nowak_1999_Tachyglossus.R
#
# Reader for item Nowak_1999_Tachyglossus: extracts the quantitative
# statements of the genus TACHYGLOSSUS account (Nowak 1999, Walker's
# Mammals of the World, 6th ed., pp. 10-11) from the frozen snapshot
# into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching, the
# script stops rather than emitting a partial table silently.
#
# Output columns as for Nowak_1999_Cebus / Nowak_1999_Tupaia.
#
# Notes on scope decisions:
# - Single-species genus (T. aculeatus); every statement is species-level.
# - The spine length (50-60 mm) is stated twice on p. 10 and extracted
#   once. The "Females have no pouch..." sentence stands at the foot of
#   p. 10 and is repeated at the head of p. 11 as printed; it carries no
#   figure either way.
# - The 32 degC figure is both the retreat threshold (Grant 1983) and the
#   upper end of the observed foraging range (Abensperg-Traun and De Boer
#   1992); it is extracted once, as the foraging range, and the retreat
#   threshold is noted in the README.
# - The estrous cycle "from 9 days to a month" is stored as 9-30 days,
#   a month taken as 30 days; the qualifier says so.
# - The dental formula (0/0 throughout, adults have no teeth) is stated
#   in print but not extracted, following the Dendrolagus/Tupaia pattern.
#
# Writes Nowak_1999_Tachyglossus.csv beside this script and the TSV in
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

snap_path <- file.path(item_dir, "Nowak_1999_Tachyglossus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Tachyglossus_snapshot.R first.")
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
p10 <- page_text(10)
p11 <- page_text(11)

sp <- "Tachyglossus aculeatus"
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

## --- morphology, p. 10 (spine length stated twice on the page) ---
morph_src <- "Augee 1982; Griffiths 1968, 1978; Ride 1970"
m <- grab("Head and body length is [0-9\u2013]+ mm, and weight is [0-9\u2013.]+ kg", p10)
hb_s <- sub(".*length is ([0-9\u2013]+) mm, and.*", "\\1", m)
wt_s <- sub(".*weight is ([0-9\u2013.]+) kg.*", "\\1", m)
hb <- rng(hb_s); wt <- rng(wt_s)
add(sp, "species", "HeadBodyLen_mm", hb_s, hb[1], hb[2], "mm", "", 10, morph_src)
add(sp, "species", "AdultBodyMass_kg", wt_s, wt[1], wt[2], "kg", "", 10, morph_src)
m <- grab("The spines are [0-9\u2013]+ mm long", p10)
spn_s <- sub(".*spines are ([0-9\u2013]+) mm long.*", "\\1", m)
spn <- rng(spn_s)
add(sp, "species", "SpineLen_mm", spn_s, spn[1], spn[2], "mm", "", 10, morph_src)

## --- temperature and hibernation, p. 11 ---
grab("observed no foraging below 9\u00b0 C or above 32\u00b0 C", p11)
add(sp, "species", "ForagingTempRange_C", "9–32", 9, 32, "degC", "no foraging below 9 or above 32", 11, "Abensperg-Traun and De Boer 1992")
grab("experiences severe heat stress if maintained above 35\u00b0 C", p11)
add(sp, "species", "HeatStressThreshold_C", "above 35", 35, NA_real_, "degC", "severe heat stress if maintained above", 11, "Grant 1983")
hib_src <- "Beard, Grigg, and Augee 1992; Grigg, Augee, and Beard 1992"
grab("with body temperature falling as low as 3\\.7\u00b0 C and weight losses of 2\u20133 percent per month", p11)
add(sp, "species", "HibernationBodyTempMin_C", "3.7", 3.7, 3.7, "degC", "body temperature falling as low as", 11, hib_src)
add(sp, "species", "HibernationWeightLoss_pct_per_mo", "2–3", 2, 3, "percent per month", "", 11, hib_src)
grab("periodic arousals, up to 24 hours long", p11)
add(sp, "species", "HibernationArousalDuration_h", "up to 24", 24, 24, "hours", "up to", 11, hib_src)

## --- home ranges, p. 11 ---
grab("a definite home range averaging about 800 meters in diameter", p11)
add(sp, "species", "HomeRangeDiameter_m", "about 800", 800, 800, "m", "about; averaging", 11, "Augee, Ealey, and Price 1975")
grab("with home range size being 24\u201376 ha\\. in the Snowy Mountains of New South Wales", p11)
add(sp, "species", "HomeRange_ha", "24–76", 24, 76, "ha", "Snowy Mountains of New South Wales", 11, "Augee, Beard, and Grigg 1992")
grab("24\u2013192 ha\\. for adults and 6\u201348 ha\\. for juveniles in wheatbelt reserves of Western Australia", p11)
add(sp, "species", "HomeRange_adult_ha", "24–192", 24, 192, "ha", "wheatbelt reserves of Western Australia", 11, "Abensperg-Traun 1991a")
add(sp, "species", "HomeRange_juvenile_ha", "6–48", 6, 48, "ha", "wheatbelt reserves of Western Australia", 11, "Abensperg-Traun 1991a")

## --- reproduction, p. 11 (Griffiths 1968, 1978 except as noted) ---
repr_src <- "Griffiths 1968, 1978"
hayssen <- "Hayssen, Van Tienhoven, and Van Tienhoven 1993"
grab("A single egg apparently is deposited into the pouch directly from the cloaca", p11)
add(sp, "species", "LitterSize", "single egg", 1, 1, "offspring", "single egg", 11, repr_src)
grab("have an interbirth interval of 2 years and an estrous cycle of from 9 days to a month", p11)
add(sp, "species", "InterbirthInterval_yr", "2", 2, 2, "years", "estimated", 11, hayssen)
add(sp, "species", "EstrousCycle_d", "9 days to a month", 9, 30, "days", "from 9 days to a month; month taken as 30 days", 11, hayssen)
grab("indicating a possible range from at least 9 days to 27 days", p11)
add(sp, "species", "GestationLen_d", "at least 9 days to 27 days", 9, 27, "days", "possible range; at least 9 days", 11, repr_src)
grab("Incubation in the pouch, during which the greater part of embryogenesis occurs, lasts about 10\u201311 days", p11)
add(sp, "species", "Incubation_d", "about 10–11", 10, 11, "days", "about", 11, repr_src)
m <- grab("The young is ejected from the pouch when it is about 55 days old and [0-9\u2013]+ cm long", p11)
len_s <- sub(".*old and ([0-9\u2013]+) cm long.*", "\\1", m)
len <- rng(len_s)
add(sp, "species", "PouchEjectionAge_d", "about 55", 55, 55, "days", "about", 11, repr_src)
add(sp, "species", "PouchEjectionLength_cm", len_s, len[1], len[2], "cm", "", 11, repr_src)
m <- grab("the young echidna is weaned when about 200 days old and [0-9,]+ grams in weight", p11)
wm_s <- sub(".*old and ([0-9,]+) grams in weight.*", "\\1", m)
add(sp, "species", "WeaningAge_d", "about 200", 200, 200, "days", "about", 11, "Abensperg-Traun 1989; Green, Griffiths, and Newgrain 1992")
add(sp, "species", "WeaningBodyMass_g", "1,300", num(wm_s), num(wm_s), "g", "about", 11, "Abensperg-Traun 1989; Green, Griffiths, and Newgrain 1992")
grab("Dispersal from the natal home range occurs at about 12 months", p11)
add(sp, "species", "DispersalAge_mo", "about 12", 12, 12, "months", "about", 11, "Abensperg-Traun 1991a")
grab("Sexual maturity has been estimated to occur at 1\u20132 years", p11)
add(sp, "species", "SexualMaturityAge_yr", "1–2", 1, 2, "years", "estimated", 11, hayssen)

## --- longevity, p. 11 ---
grab("wild individuals have been known to survive for about 20 years, and one captive lived to be more than 50 years old", p11)
add(sp, "species", "MaxLongevity_yr_mo", "about 20", 20, 20, "years", "about; wild", 11, "")
add(sp, "species", "MaxLongevity_yr_mo", "more than 50", 50, NA_real_, "years", "more than; captive", 11, "")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Tachyglossus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: the registry Item encoded for this item (same citation as the
## book row, Item number "Tachyglossus"):
code <- "10.56021%2F9780801857898_Tachyglossus"
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Tachyglossus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
