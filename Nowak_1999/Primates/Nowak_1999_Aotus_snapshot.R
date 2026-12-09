# Nowak_1999_Aotus_snapshot.R
#
# Snapshot for item Nowak_1999_Aotus: the genus AOTUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 551-553 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Aotus_pp551-553.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own structure and printed positions -- "heading" (p. 551: the
# order/family/genus line and author line, the common name, the
# two-species-groups intro sentence, and the gray-neck and red-neck
# species lists), "taxonomy" (p. 551: the long paragraph of competing
# taxonomic arrangements, which ends mid-sentence at the page turn
# with "In contrast, Groves (in Wilson and Reeder 1993),"),
# "plate_552" (the p. 552 photo caption, which heads the page),
# "taxonomy_552" (p. 552: the continuation of the taxonomy
# paragraph), "description" (p. 552: the measurements and description
# paragraph), "ecology" (p. 552: the habitat, density and territory
# paragraph), "ecology_553" (p. 553: the group-composition paragraph),
# "reproduction" (p. 553: the birth-season and captive-reproduction
# paragraph, closing with the Jones longevity record) and "status"
# (p. 553: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("240\u2013370 mm",
#   "8\u2013242 individuals"), and the dashes stand as transcribed;
#   the gestation stands in its compressed printed form
#   "133\u201341 days" (see the reader for its expansion to 133-141).
# - One break crosses the pp. 551-552 turn: the taxonomy paragraph
#   breaks mid-sentence ("In contrast, Groves (in Wilson and
#   Reeder 1993)," / "Hershkovitz (1977), and Schneider et al.
#   (1993) considered ...") with the p. 552 caption between the
#   fragments. The fragments stand in their own blocks at their
#   printed positions.
# - The territories sentence prints its periods inside the figures'
#   abbreviations: "averaging 9.2 ha. in rainforests and 5 ha. in dry
#   forest" stands exactly so.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, plate_552, taxonomy_552,
#                 description, ecology, ecology_553, reproduction,
#                 status
#   locator       "Nowak 1999, Aotus account, pp. 551-553" on every row
#   section_text  the section's account text, verbatim, "\n" between
#                 lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-08, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "PRIMATES; CEBIDAE; Genus AOTUS",
    "Humboldt, 1811",
    "Douroucoulis, or Night Monkeys",
    "Rylands, Mittermeier, and Luna (1995), based largely on the work of Hershkovitz (1983), recognized two species groups and ten species:",
    "primitive gray-neck group",
    "A. lemurinus, Panama, northern and western Colombia, western Venezuela;",
    "A. brumbacki, eastern Colombia;",
    "A. hershkovitzi, known only from the type locality on the east side of the Andes in central Colombia;",
    "A. trivirgatus, southern Venezuela, north-central Brazil;",
    "A. vociferans, southern Colombia, eastern Ecuador, northeastern Peru, northwestern Brazil;",
    "derived red-neck group",
    "A. miconax, north-central Peru;",
    "A. nigriceps, eastern Peru, western Brazil;",
    "A. nancymaae, northeastern Peru, northwestern Brazil;",
    "A. infulatus, east-central Brazil;",
    "A. azarai, Bolivia, Paraguay, northeastern Argentina."
  ), collapse = "\n"),
  taxonomy = paste(c(
    "Groves (in Wilson and Reeder 1993) accepted the above and used the spellings A. nancymaae and A. azarai, respectively, in place of the more commonly used A. nancymae and A. azarae. Based on analysis of cranial morphology, pelage characters, karyology, and blood protein variation, Ford (1994) generally accepted the above arrangement but concluded that A. lemurinus and A. brumbacki are part of A. vociferans and that the population of A. azarai in Bolivia actually is referable to A. infulatus; she also questioned whether A. infulatus is even specifically distinct from A. azarai and whether A. nancymaae is distinct from A. miconax. Pieczarka et al. (1993) reported chromosomal evidence that A. azarai and A. infulatus form a single intergrading species. Corbet and Hill (1991) considered the entire gray-neck group to compose only one species, A. trivirgatus, and the entire red-neck group to compose only one species, A. azarai. Other authorities, including Rathbun and Gache (1980) and Thorington and Vorek (1976), have recognized only the single species A. trivirgatus. E. R. Hall (1981) listed an additional species, A. bipunctatus, of the Azuero Peninsula of Panama, but stated that it was almost certainly no more than a subspecies of A. trivirgatus. Hall also noted that an old record of Aotus from Nicaragua probably involved a pet monkey that had been brought from elsewhere. On the basis of studies of chromosomes, Brumback (1974) suggested that there were three isolated species: A. griseimembra in Central America and northern South America, A. trivirgatus in the Amazon Valley, and A. azarai in the Parana-Paraguay River Valley in south-central South America. In addition to this diversity of opinion regarding the intrageneric composition of Aotus, there is profound disagreement with respect to the proper phylogenetic position of the genus itself. Most authorities place it in the Cebidae, or sometimes in the Atelidae if the latter is recognized as a separate family, and affinity with Callicebus is often suggested. Rosenberger, Setoguchi, and Shigehara (1990) regarded Aotus as part of a tribe, together with Callicebus and Xenothrix, that in turn is part of the subfamily Pitheciinae. In contrast, Groves (in Wilson and Reeder 1993),"
  ), collapse = "\n"),
  plate_552 = paste(c(
    "Douroucoulis, or night monkeys (Aotus sp.), inset showing baby riding on mother's back, photos by Ernest P. Walker."
  ), collapse = "\n"),
  taxonomy_552 = paste(c(
    "Hershkovitz (1977), and Schneider et al. (1993) considered Aotus to represent a monotypic subfamily, the Aotinae. Earlier, Groves (1989) had treated this group as a full family, the Aotidae, and suggested that it might be the most primitive component of all the Platyrrhini (New World primates). Utilizing various morphological, immunological, and behavioral evidence, Tyler (1991a) suggested that Aotus actually diverged from both the Platyrrhini and Catarrhini (Old World monkeys, apes, and humans) before the latter two groups separated from one another and that it is thus the most primitive member of the entire Anthropoidea."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 240\u2013370 mm and tail length is 316\u2013400 mm. Weight is about 0.6\u20131.0 kg. The pelage is short, dense, semiwoolly, and soft. Coloration varies but is usually silvery gray to dark gray above and gray, buff, or brownish beneath. The markings on the face are usually three dark brown or black lines separated and bordered by grayish areas, but in some this pattern is only faintly indicated or is lacking. The head is relatively round and the eyes are very large. The body is so heavily covered with fur that it appears to be short and thick. The densely furred, slightly club-shaped tail is not prehensile. In most forms the ears are small and almost completely concealed in the fur. A sac under the chin can be inflated at will and gives resonance to the voice."
  ), collapse = "\n"),
  ecology = paste(c(
    "Douroucoulis live in primary and secondary forests from sea level to about 3,200 meters (Aquino and Encarnaci\u00f3n 1994). In Colombia, Hernandez-Camacho and Cooper (1976) found them to be present at all levels in every major forest type except mangrove. Their day nests were located in tree hollows and/or woody climbing vines in accumulations of dry leaves and twigs. Aquino and Encarnaci\u00f3n (1994) found A. vociferans only in tree holes but found A. nancymaae in a variety of sleeping sites, including tree hollows, thick vegetation on branches, and termite nests. Aotus is nocturnal; it has good vision at night and is adept at running on tree limbs, leaping, and performing remarkable acrobatics. Wright (1994) reported that the average nightly foraging path of a group was 708 meters, being about twice as long on moonlit nights as on nights with no moon. Mittermeier and Coimbra-Filho (1977) stated that the diet consists mainly of fruits, nuts, leaves, bark, flowers, gums, insects, and small vertebrates. In Peru, Aquino and Encarnaci\u00f3n (1986) reported an average population density of 8.75 groups or 25 individuals per sq km. Aquino and Encarnaci\u00f3n (1994) listed other estimates of density, ranging from about 8 to 242 individuals and 2 to 70 groups per sq km, and indicated that the lower figures resulted from hunting pressure, deforestation and decreasing food resources, and cold temperatures at higher elevations. Thorington, Muckenhirn, and Montgomery (1976) determined that a radiotracked individual on Barro Colorado Island spent 72 percent of its time in an area of 800 sq meters. Wright (1994) indicated that groups maintain territories averaging 9.2 ha. in rainforests and 5 ha. in dry forest and that aggressive interaction sometimes is seen along boundaries."
  ), collapse = "\n"),
  ecology_553 = paste(c(
    "Douroucoulis are usually seen in family groups of two to five individuals, including an adult pair and their young of up to three reproductive seasons (Aquino and Encarnaci\u00f3n 1986, 1994; Izawa 1976). Subadults disperse from the natal group at about three years (Wright 1994). Any attempt to manage captives other than mated pairs invariably results in stress, conflict, and injury (Meritt 1980). The alarm or danger call is \u201cwook,\u201d and individuals give a deep resonant call of several seconds\u2019 duration by inflating the throat sac. The night calls are referred to variously as squeaks, hisses, and barks and are sometimes likened to the calls of cats (Felis). Ernest P. Walker learned from a pet that Aotus utters perhaps as many as 50 vocal sounds."
  ), collapse = "\n"),
  reproduction = paste(c(
    "In northern Argentina, Rathbun and Gache (1980) found no evidence of a marked birth season. Most births in Peru occur from November to January (Aquino and Encarnaci\u00f3n 1994). Observations of individuals in captivity (Dixson 1994; Gozalo and Montoya 1990; Meritt 1977) indicate that the estrous cycle lasts about 16 days, the gestation period is 133\u201341 days, females are capable of giving birth every eight months but the average interbirth interval is about 12.7 months, there is almost always a single young, birth weight is about 96 grams, and sexual maturity is usually attained at about 3 years in both sexes. A female more than 13 years old and a male more than 11 years old were still reproductively active. Fathers play a major role in carrying and otherwise providing for the infant (Wright 1994). According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a captive A. trivirgatus was still living at about 27 years."
  ), collapse = "\n"),
  status = paste(c(
    "Although Aotus seems more tolerant of human activity than many other New World primates, its habitat is being rapidly reduced in some areas through the total elimination of forests. It also is killed for its meat and fur and has been collected extensively for the pet trade and biomedical research (Wolfheim 1983). Aotus has proved to be of particular value in studies of malaria and diseases of the eyes (Baer 1994). Importation to the United States declined substantially after federal restrictions were implemented in the 1970s, but it continues and most animals that are captured actually die before leaving the country of origin (Aquino and Encarnaci\u00f3n 1994). All species are on appendix 2 of the CITES, but none is listed as endangered or threatened by the USDI. The IUCN now classifies the species A. lemurinus, A. brumbacki, and A. miconax as vulnerable and the subspecies A. lemurinus griseimembra, of Colombia and western Venezuela, as endangered. Aquino and Encarnaci\u00f3n (1994) expressed concern for the restricted habitat of those taxa, as well as that of A. nigriceps and A. trivirgatus."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Aotus account, pp. 551-553",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Aotus_snapshot.csv")
render <- function(path) {
  con <- file(path, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  utils::write.csv(frozen_source, con, row.names = FALSE,
                   fileEncoding = "UTF-8")
  close(con)
}
if (file.exists(out)) {
  tmp <- tempfile(fileext = ".csv")
  render(tmp)
  existing <- readBin(out, "raw", n = file.info(out)$size)
  fresh <- readBin(tmp, "raw", n = file.info(tmp)$size)
  unlink(tmp)
  if (!identical(existing, fresh)) {
    stop("Snapshot already exists with different content: ", out,
         " -- reconcile by hand; the frozen snapshot is not overwritten.")
  }
  message("Snapshot unchanged: ", out)
} else {
  render(out)
  message("Wrote snapshot: ", out, " (", nrow(frozen_source), " sections)")
}
