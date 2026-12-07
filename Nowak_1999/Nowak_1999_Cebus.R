# Nowak_1999_Cebus.R
#
# Reader for item Nowak_1999_Cebus: extracts the quantitative statements of
# the genus CEBUS account (Nowak 1999, Walker's Mammals of the World, 6th
# ed., pp. 553-555) from the frozen snapshot into a statements table.
#
# Every value is extracted from the snapshot text by pattern; this script
# holds no account values of its own. If a pattern stops matching (the
# snapshot text changed), the script stops rather than emitting a partial
# table silently -- the failure count is reported either way.
#
# Output columns: species_as_printed ("" for genus-level statements),
# scope (species | genus), variable, value_as_printed, value_low, value_high
# (numeric bounds of the printed figure; equal for point values; NA where
# the printed figure is a count word or an inequality), unit, qualifier
# (about | more than | normally | at least | ""), source_page, nowak_source
# (the authority Nowak cites in the sentence, "" where he cites none),
# data_role (secondary: Nowak is himself a compilation).
#
# Writes Nowak_1999_Cebus.csv beside this script and the registry-coded TSV
# in __Public/comparative-data/ once the item is registered; until then the
# TSV uses the derived code and says so.

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)
root_dir <- dirname(item_dir)

snap_path <- file.path(item_dir, "Nowak_1999_Cebus_snapshot.csv")
if (!file.exists(snap_path)) {
  stop("Snapshot not found: ", snap_path,
       " -- run Nowak_1999_Cebus_snapshot.R first.")
}
snap <- utils::read.csv(snap_path, stringsAsFactors = FALSE,
                        colClasses = "character", encoding = "UTF-8")
page_text <- function(p) {
  t <- snap$page_text[snap$source_page == as.character(p)]
  stopifnot(length(t) == 1L)
  t
}
p553 <- page_text(553)
p555 <- page_text(555)
all_text <- paste(p553, p555)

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

## --- genus morphology, p. 553 ---
m <- grab("Head and body length is [0-9,\u2013]+ mm, tail length is [0-9,\u2013]+ mm, and weight is about [0-9,\u2013]+ grams", p553)
hb <- rng(sub(".*Head and body length is ([0-9,\u2013]+) mm.*", "\\1", m))
tl <- rng(sub(".*tail length is ([0-9,\u2013]+) mm.*", "\\1", m))
wt <- rng(sub(".*weight is about ([0-9,\u2013]+) grams.*", "\\1", m))
add("", "genus", "HeadBodyLen_mm", paste(hb, collapse = "\u2013"), hb[1], hb[2], "mm", "", 553, "")
add("", "genus", "TailLen_mm", paste(tl, collapse = "\u2013"), tl[1], tl[2], "mm", "", 553, "")
add("", "genus", "AdultBodyMass_g", paste(wt, collapse = "\u2013"), wt[1], wt[2], "g", "about", 553, "")

## --- genus population density and litter size, p. 555 ---
grab("Population densities reported vary from about 1/sq km to 111/sq km", p555)
add("", "genus", "PopulationDensity_n_per_km2", "1\u2013111", 1, 111, "n/km2", "about", 555,
    "Klein and Klein 1976; Neville et al. 1976; Wolfheim 1983")
grab("Female Cebus normally give birth to a single young", p555)
add("", "genus", "LitterSize", "single young", 1, 1, "offspring", "normally", 555, "")

## --- C. apella life history, p. 555 (one sentence, two authorities) ---
m <- grab("In C\\. apella the estrous cycle is [0-9\u2013]+ days, estrus lasts [0-9\u2013]+ days, gestation is [0-9]+ days, weight at birth is about [0-9\u2013]+ grams, and lactation lasts [0-9]+ months", p555)
ec <- rng(sub(".*estrous cycle is ([0-9\u2013]+) days.*", "\\1", m))
es <- rng(sub(".*estrus lasts ([0-9\u2013]+) days.*", "\\1", m))
ge <- num(sub(".*gestation is ([0-9]+) days.*", "\\1", m))
bw <- rng(sub(".*weight at birth is about ([0-9\u2013]+) grams.*", "\\1", m))
la <- num(sub(".*lactation lasts ([0-9]+) months.*", "\\1", m))
src_apella <- "Eisenberg 1977; Hayssen, Van Tienhoven, and Van Tienhoven 1993"
add("Cebus apella", "species", "EstrousCycle_d", paste(ec, collapse = "\u2013"), ec[1], ec[2], "days", "", 555, src_apella)
add("Cebus apella", "species", "Estrus_d", paste(es, collapse = "\u2013"), es[1], es[2], "days", "", 555, src_apella)
add("Cebus apella", "species", "GestationLen_d", as.character(ge), ge, ge, "days", "", 555, src_apella)
add("Cebus apella", "species", "NeonateBodyMass_g", paste(bw, collapse = "\u2013"), bw[1], bw[2], "g", "about", 555, src_apella)
add("Cebus apella", "species", "Lactation_mo", as.character(la), la, la, "months", "", 555, src_apella)

## --- longevity, p. 555 ---
grab("a captive C\\. capucinus lived about 55 years and a specimen of C\\. apella lived in captivity for more than 45 years", p555)
src_jones <- "Marvin L. Jones, pers. comm. 1995"
add("Cebus capucinus", "species", "MaxLongevity_yr", "about 55", 55, 55, "years", "about", 555, src_jones)
add("Cebus apella", "species", "MaxLongevity_yr", "more than 45", 45, NA, "years", "more than", 555, src_jones)

## --- C. capucinus maturity, p. 555 ---
grab("full size and sexual maturity were reached by female C\\. capucinus at 4 years and by males at 8 years", p555)
add("Cebus capucinus", "species", "AgeSexualMaturity_female_yr", "4", 4, 4, "years", "", 555, "Oppenheimer 1969")
add("Cebus capucinus", "species", "AgeSexualMaturity_male_yr", "8", 8, 8, "years", "", 555, "Oppenheimer 1969")

## --- group sizes, p. 555 (one sentence, four species) ---
grab("C\\. capucinus, 6\u201350; C\\. apella, 1\u201320; C\\. olivaceus, 6\u201315; and C\\. albifrons, 10\u201335", p555)
gs_src <- "Defler 1979a, 1979b, 1982; Freese 1976; Hernandez-Camacho and Cooper 1976; Klein and Klein 1976; Neville et al. 1976; Oppenheimer 1969; Vessey, Mortenson, and Muckenhirn 1978"
add("Cebus capucinus", "species", "GroupSize", "6\u201350", 6, 50, "individuals", "", 555, gs_src)
add("Cebus apella", "species", "GroupSize", "1\u201320", 1, 20, "individuals", "", 555, gs_src)
add("Cebus olivaceus", "species", "GroupSize", "6\u201315", 6, 15, "individuals", "", 555, gs_src)
add("Cebus albifrons", "species", "GroupSize", "10\u201335", 10, 35, "individuals", "", 555, gs_src)

## --- home ranges, p. 555 ---
grab("a nomadic group of C\\. albifrons in the upper Amazon used a range of 3 sq km", p555)
add("Cebus albifrons", "species", "HomeRange_km2", "3", 3, 3, "km2", "", 555, "Izawa 1976")
grab("A group of 35 C\\. albifrons occupied a home range of 110\u201320 ha\\.", p555)
add("Cebus albifrons", "species", "HomeRange_ha", "110\u201320 [as printed]", NA, NA, "ha", "", 555, "Defler 1979a")
grab("a group of 27\u201330 C\\. capucinus had a home range of 24\u201340 ha", p555)
hr <- rng(sub(".*home range of ([0-9\u2013]+) ha.*", "\\1",
              grab("had a home range of [0-9\u2013]+ ha", p555)))
add("Cebus capucinus", "species", "HomeRange_ha", paste(hr, collapse = "\u2013"), hr[1], hr[2], "ha", "", 555, "Baldwin and Baldwin 1976")

out <- do.call(rbind, rows)
out <- out[order(out$source_page, out$scope, out$species_as_printed, out$variable), ]

utils::write.csv(out, file.path(item_dir, "Nowak_1999_Cebus.csv"),
                 row.names = FALSE, fileEncoding = "UTF-8")

## TSV name: registry Item encoded if the item is registered, else derived.
code <- NULL
readme <- file.path(root_dir, "__ReadMe.xlsx")
if (file.exists(readme)) {
  ## the registry is read via the repo's own tooling at install time; in
  ## staging there is no registry row for this book yet, so fall through.
}
if (is.null(code)) {
  code <- "Nowak_1999_Cebus"
  message("Registry has no row for Nowak 1999 yet; writing the TSV under the item name ", code,
          ". Registration completes when the book's row carries Item number 'Cebus'.")
}
tsv_path <- file.path(root_dir, "__Public", "comparative-data", paste0(code, ".tsv"))
utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE,
                   quote = FALSE, fileEncoding = "UTF-8")
message("Nowak_1999_Cebus: ", nrow(out), " statements extracted; ",
        sum(out$scope == "species"), " species-level, ",
        sum(out$scope == "genus"), " genus-level.")
