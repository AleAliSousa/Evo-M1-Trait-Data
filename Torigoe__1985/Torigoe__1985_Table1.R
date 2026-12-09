## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Torigoe, T. (1985). Comparison of object manipulation among 74 species
## of non-human primates. Primates, 26(2), 182-194.
## https://doi.org/10.1007/BF02382017
##
## TABLE 1 (printed p. 183): "Species observed. The numbers of subjects
## are indicated in parentheses" -- a running list in genus groups naming
## every taxon observed in the study and the number of subjects of each.
## SOURCE: the scanned publisher PDF in this folder
## ('Torigoe-1985-Comparison of object manipulation.pdf', 13 pp. =
## printed pp. 182-194, complete). The snapshot was transcribed by hand
## from the rendered page images (350 dpi, doubtful spellings re-checked
## at 600 dpi); no OCR/text layer was used as numerical authority.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the
## snapshot transcribes the whole of Table 1 -- all 74 printed entries
## with their subject counts -- and the analysis CSV builds the whole
## table, one row per printed entry (74 rows). Later entries within a
## genus are abbreviated in print to the genus initial (three entries to
## genus + species initial); the names are expanded in full in the
## snapshot, the counts are as printed.
##
## WHAT THE ENTRIES ARE. The paper calls the 74 entries "species" (74
## species, 24 genera of six families, Abstract and p. 183), but four
## entries are at subspecies rank (Macaca fuscata fuscata, M. f. yakui,
## Cercocebus torquatus lunulatus, C. galeritus chrysogaster), so the 74
## entries cover 71 species: Macaca fuscata appears only through its two
## subspecies, while C. torquatus and C. galeritus appear both at species
## rank and through one subspecies each. The counts are of subjects
## housed in groups of two to seven (at least one adult male and one
## adult female per group) at the Japan Monkey Centre (JMC) and the
## Primate Research Institute of Kyoto University, Inuyama, except
## Ateles paniscus, Colobus guereza and Hylobates moloch, which were
## housed individually, and Cercocebus albigena and C. galeritus, housed
## in a cage (printed p. 184). Some groups included infants (less than
## one year old), whose data were excluded from the manipulation
## analysis; the paper does not state whether the Table 1 counts include
## those infants, so no age class is encoded (see the item README).
##
## PROVENANCE. All 74 rows are primary: the roster and the subject
## counts are this study's own sample, first published here. Nothing in
## Table 1 is re-reported from an earlier source.
##
## PRINTED SPELLINGS. Three names are printed in spellings that differ
## from the currently accepted binomials and are kept as printed in
## species_as_published and species (the misprint precedent):
## Saguinus weddelli (accepted Saguinus weddellii, now Leontocebus
## weddellii), Hylobates agillis (accepted Hylobates agilis) and
## Hylobates klosii (accepted Hylobates klossii) -- each verified letter
## by letter on the 600-dpi page image. Further 1985 names have since
## moved genus (e.g. Cebus apella, now Sapajus apella); the proposed
## modern equivalents are recorded in the species key, not substituted
## in the data.
##
## NOT BUILT. The study's quantitative results are not in any table.
## The 506 manipulation patterns (254 rope only, 157 cube only, 95 both;
## 449 primary and 57 secondary manipulations, printed pp. 184-185) are
## scored per species, but the per-species counts are published only as
## unlabelled dots, one per species, in Figs. 1, 5 and 6 (printed
## pp. 186, 190, 191): the dots are grouped by species group and no dot
## is tied to a named species, so per-species repertoire sizes cannot be
## recovered from the paper. The 74 (species) x 21 (actions) one-zero
## matrix behind the Hayashi quantification model III analysis (printed
## p. 188) is likewise not printed (Figs. 3-4 plot the ordination only).
## Table 2 (printed p. 185: the 21 action categories with definitions
## and the study-wide number of primary manipulation patterns of each)
## and Table 3 (printed p. 186: the body-part categories with the
## study-wide number of kinds of manipulation patterns engaging each)
## are the study's category schemes with study-wide counts, not
## species-level data, and are not built; the candidates sheet asks for
## Table 1 only. All of this is documented in the item README.
##
## OVERLAP. No Torigoe rows exist in the compiled dataset (0 hits in
## 185,449 rows of the 4 Dec 2026 compiled build) and no Torigoe item is
## registered. The candidates sheet's check note is answered as follows:
## Heldstab et al. (2016, Sci Rep 6:24528; registered as
## Heldstab_etal_2016_TableS1, secondary) score manipulation complexity
## (MC) from their own zoo observations of 37 species; their built Table
## S1 cites no Torigoe data, their measure is a complexity index rather
## than Torigoe's pattern counts, and Torigoe's per-species pattern
## counts were never published in tabular form -- so there is no
## data overlap and no double-counting with this item. The dependency
## is topical only (same trait family) and is recorded in the item
## README and the registry row.
options(scipen = 999)
.sp <- local({
  for (fr in rev(sys.frames())) {
    p <- fr$ofile; if (is.null(p)) p <- fr$file
    if (is.character(p) && length(p) == 1L && grepl("\\.R$", p) && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run the saved item script with Rscript, source(), or RStudio Source.")
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- folder
while (dirname(base) != base && !file.exists(file.path(base, "__ReadMe.xlsx"))) base <- dirname(base)

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
names(raw) <- c("Species", "N")
stopifnot(nrow(raw) == 74L)
n_subj <- suppressWarnings(as.integer(raw$N))
stopifnot(all(!is.na(n_subj)), all(n_subj >= 1L))

common_names <- c(
  "Lemur catta" = "ring-tailed lemur",
  "Lemur macaco" = "black lemur",
  "Lemur variegatus" = "ruffed lemur",
  "Callithrix penicillata" = "black-tufted marmoset",
  "Callithrix jacchus" = "common marmoset",
  "Callithrix argentata" = "silvery marmoset",
  "Saguinus weddelli" = "Weddell's saddle-back tamarin",
  "Saguinus labiatus" = "red-bellied tamarin",
  "Saguinus mystax" = "moustached tamarin",
  "Saguinus midas" = "red-handed tamarin",
  "Ateles geoffroyi" = "Geoffroy's spider monkey",
  "Ateles belzebuth" = "white-bellied spider monkey",
  "Ateles paniscus" = "red-faced spider monkey",
  "Lagothrix lagotricha" = "brown woolly monkey",
  "Cebus nigrivittatus" = "weeper capuchin",
  "Cebus capucinus" = "white-faced capuchin",
  "Cebus apella" = "tufted capuchin",
  "Cebus albifrons" = "white-fronted capuchin",
  "Saimiri sciureus" = "common squirrel monkey",
  "Callicebus moloch" = "dusky titi",
  "Aotus trivirgatus" = "three-striped night monkey",
  "Macaca sylvanus" = "Barbary macaque",
  "Macaca fuscata fuscata" = "Japanese macaque",
  "Macaca fuscata yakui" = "Yakushima macaque",
  "Macaca arctoides" = "stump-tailed macaque",
  "Macaca thibetana" = "Tibetan macaque",
  "Macaca nemestrina" = "southern pig-tailed macaque",
  "Macaca mulatta" = "rhesus macaque",
  "Macaca assamensis" = "Assam macaque",
  "Macaca cyclopis" = "Formosan rock macaque",
  "Macaca sinica" = "toque macaque",
  "Macaca radiata" = "bonnet macaque",
  "Macaca fascicularis" = "crab-eating macaque",
  "Macaca silenus" = "lion-tailed macaque",
  "Macaca maura" = "Moor macaque",
  "Cercopithecus hamlyni" = "Hamlyn's monkey",
  "Cercopithecus petaurista" = "lesser spot-nosed guenon",
  "Cercopithecus aethiops" = "grivet",
  "Cercopithecus albogularis" = "Sykes' monkey",
  "Cercopithecus ascanius" = "red-tailed monkey",
  "Cercopithecus l'hoesti" = "L'Hoest's monkey",
  "Cercopithecus talapoin" = "Angolan talapoin",
  "Cercopithecus cephus" = "moustached guenon",
  "Cercopithecus neglectus" = "De Brazza's monkey",
  "Cercopithecus mona" = "mona monkey",
  "Cercopithecus nigroviridis" = "Allen's swamp monkey",
  "Cercocebus torquatus" = "red-capped mangabey",
  "Cercocebus torquatus lunulatus" = "white-naped mangabey",
  "Cercocebus atys" = "sooty mangabey",
  "Cercocebus albigena" = "grey-cheeked mangabey",
  "Cercocebus galeritus" = "Tana River mangabey",
  "Cercocebus galeritus chrysogaster" = "golden-bellied mangabey",
  "Erythrocebus patas" = "patas monkey",
  "Mandrillus leucophaeus" = "drill",
  "Mandrillus sphinx" = "mandrill",
  "Papio hamadryas" = "hamadryas baboon",
  "Papio cynocephalus" = "yellow baboon",
  "Papio anubis" = "olive baboon",
  "Theropithecus gelada" = "gelada",
  "Colobus guereza" = "mantled guereza",
  "Presbytis francoisi" = "Francois' langur",
  "Presbytis obscurus" = "dusky leaf monkey",
  "Presbytis pileatus" = "capped langur",
  "Presbytis entellus" = "Hanuman langur",
  "Presbytis cristatus" = "silvery lutung",
  "Nasalis larvatus" = "proboscis monkey",
  "Hylobates lar" = "lar gibbon",
  "Hylobates agillis" = "agile gibbon",
  "Hylobates moloch" = "silvery gibbon",
  "Hylobates klosii" = "Kloss's gibbon",
  "Symphalangus syndactylus" = "siamang",
  "Pongo pygmaeus" = "Bornean orangutan",
  "Pan troglodytes" = "common chimpanzee",
  "Gorilla gorilla" = "western gorilla")
stopifnot(all(raw$Species %in% names(common_names)))

prov <- paste0("number of subjects observed as printed in Table 1 (parenthesis after the species name); ",
               "subjects housed at the Japan Monkey Centre and the Primate Research Institute of Kyoto University, ",
               "Inuyama, in groups of two to seven including at least one adult male and one adult female, except ",
               "Ateles paniscus, Colobus guereza and Hylobates moloch (housed individually) and Cercocebus albigena ",
               "and C. galeritus (housed in a cage); first published here")
final.dataframe <- data.frame(
  species_as_published = raw$Species,
  species = raw$Species,
  common_name = unname(common_names[raw$Species]),
  strain = "", sex = "", age_class = "",
  n_specimens = n_subj,
  individual_id = "",
  structure = "Species sample",
  measure = "Number of subjects observed",
  value = n_subj,
  unit = "individuals",
  data_role = "primary",
  provenance = prov,
  source = item_name,
  stringsAsFactors = FALSE)

## In-memory table checks (never written to a file). Mismatches warn;
## values stay as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 74L)

## (1) Coverage against the title, Abstract and text (printed pp. 182,
## 184): 74 species in 24 genera. The snapshot holds 74 entries in 24
## genera; four entries are trinomials, so the entries cover 71 species
## (Macaca fuscata is present only through its two subspecies).
genera <- sub(" .*", "", raw$Species)
message(item_name, ": entries = ", nrow(raw), "; genera = ", length(unique(genera)))
if (length(unique(genera)) != 24L)
  warning(item_name, ": genus count is not the 24 of the Abstract")
n_words <- lengths(strsplit(raw$Species, " ", fixed = TRUE))
trinomials <- raw$Species[n_words == 3L]
species_covered <- unique(sub("^((\\S+ \\S+)).*", "\\1", raw$Species))
message(item_name, ": trinomial (subspecies) entries = ", length(trinomials),
        " (", paste(trinomials, collapse = "; "), "); species covered = ",
        length(species_covered))
if (length(trinomials) != 4L || length(species_covered) != 71L)
  warning(item_name, ": entry / species arithmetic disagrees with the README account (74 entries, 71 species)")

## (2) The three species the text names as housed individually (printed
## p. 184) must each print a single subject; exactly four entries print
## one subject (those three plus Cercocebus albigena).
indiv <- c("Ateles paniscus", "Colobus guereza", "Hylobates moloch")
n1 <- raw$Species[n_subj == 1L]
message(item_name, ": entries with 1 subject: ", paste(n1, collapse = "; "))
if (!all(indiv %in% n1) || length(n1) != 4L)
  warning(item_name, ": the single-subject entries disagree with the housing account on printed p. 184")

## (3) Counts range and total. Groups were of two to seven members
## (printed p. 183), so no count above 7 is expected; no total is
## printed in the paper -- the sum is reported for the record only.
message(item_name, ": subject counts range ", min(n_subj), "-", max(n_subj),
        "; total subjects = ", sum(n_subj), " (no total is printed in the paper)")
if (max(n_subj) > 7L)
  warning(item_name, ": a subject count exceeds the stated maximum group size of seven")
if (raw$Species[which.max(n_subj)] != "Cebus apella")
  warning(item_name, ": the largest subject count is not at Cebus apella")

## (4) The 11 species groups of the analysis (printed p. 186) against
## the roster: grouped species 3 + 7 + 4 + 4 + 13 + 11 + 4 + 6 + 7 + 5 +
## 3 = 67, plus the four species the text places in no group (Saimiri
## sciureus, Callicebus moloch, Aotus trivirgatus, Erythrocebus patas)
## = 71 species.
group_species <- list(
  lemurs = c("Lemur catta", "Lemur macaco", "Lemur variegatus"),
  marmosets = c("Callithrix penicillata", "Callithrix jacchus", "Callithrix argentata",
                "Saguinus weddelli", "Saguinus labiatus", "Saguinus mystax", "Saguinus midas"),
  spider = c("Ateles geoffroyi", "Ateles belzebuth", "Ateles paniscus", "Lagothrix lagotricha"),
  cebus = c("Cebus nigrivittatus", "Cebus capucinus", "Cebus apella", "Cebus albifrons"),
  ungrouped = c("Saimiri sciureus", "Callicebus moloch", "Aotus trivirgatus", "Erythrocebus patas"))
n_grouped <- sum(vapply(group_species, length, integer(1)))
message(item_name, ": species in the five fully enumerated check groups = ", n_grouped,
        " of 71 (the remaining six groups are checked by the genus counts in check 1)")
if (!all(unlist(group_species) %in% species_covered))
  warning(item_name, ": a species named in the group account (printed p. 186) is missing from Table 1")
message(item_name, ": table checks done (74 analysis rows from the 74 printed entries)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, as in the Lange 1975
## reader): this VM has no readxl installed, so the registry lookup is
## attempted only when the package is present. The built CSV and the checks
## above do not depend on it; when the item is unregistered the outcome is
## the same either way (TSV withheld).
if (requireNamespace("readxl", quietly = TRUE)) {
  for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
    f <- file.path(base, wb)
    if (is.na(item_encoded) && file.exists(f)) {
      filecodes <- readxl::read_excel(f, sheet = "Sheet1")
      i <- which(!is.na(filecodes[["Item name"]]) & key(filecodes[["Item name"]]) == key(item_name))
      if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
    }
  }
}
if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) && !grepl("_$", item_encoded)) {
  out <- file.path(base, "__Public", "comparative-data")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  utils::write.table(final.dataframe, file.path(out, paste0(item_encoded, ".tsv")),
                     sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
} else warning("Analysis CSV built; public TSV withheld until owner registration and Item encoded recalculation. No proposed identifier is treated as registry authority.")
message(item_name, ": ", nrow(final.dataframe), " analysis rows")
