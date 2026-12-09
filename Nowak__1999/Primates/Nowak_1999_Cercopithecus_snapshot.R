# Nowak_1999_Cercopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Cercopithecus: the genus CERCOPITHECUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 573-575
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Cercopithecus_pp573-575.md and this
# script embeds it verbatim. Words hyphenated across line breaks were
# joined by the transcriber, except where a word is split across a
# page turn (see below). Running heads are not part of the blocks.
#
# Layout of this snapshot: FIVE section blocks following the account's
# own paragraph structure -- "heading" (p. 573: the order/family line,
# the genus heading, the common name, the 20-species list, and the
# Chlorocebus paragraph that breaks off mid-word at the foot of
# p. 573), "description" (p. 574: the continuation of the Chlorocebus
# paragraph, the measurements paragraph, the pelage paragraph, the
# habitat paragraph and the diet paragraph), "ecology" (p. 574: the
# home-range paragraph, the De Brazza's monkeys photo caption, the six
# social-structure paragraphs, and the territorial paragraph that
# breaks off mid-word at the foot of p. 574), "reproduction" (p. 575:
# the continuation of the territorial paragraph with the vocalization
# count, and the long reproduction paragraph) and "status" (p. 575:
# the IUCN paragraph, the USDI paragraph and the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("325-700 mm", "4.1-6.0 ha.", "13-27"), and the hyphens stand as
#   printed; comma thousands separators ("500-1,000 mm",
#   "330-1,001 meters") likewise.
# - Two sentences break across page turns mid-word: the Chlorocebus
#   paragraph ends p. 573 with "have included Al-" and resumes on
#   p. 574 with "lenopithecus, ..."; and the territorial paragraph
#   ends p. 574 with "Rudran (1978) stat-" and resumes on p. 575 with
#   "ed that aggressive interaction ...". The fragments stand in their
#   own blocks at their printed positions.
# - The photo caption on p. 574 stands at its printed position inside
#   the ecology block, in the form in which it stands in the filed
#   transcription (the bracketed "[Photo caption: ...]" line is the
#   transcriber's marker for the caption).
# - The gestation sentence on p. 575 attributes its longest figure to
#   "C. badius", a name that is NOT among the account's 20 listed
#   species; the name stands in the snapshot exactly as printed. See
#   the reader and README for how it is (not) carried.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, reproduction, status
#   locator       "Nowak 1999, Cercopithecus account, pp. 573-575" on
#                 every row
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
    "PRIMATES; CERCOPITHECIDAE; Genus CERCOPITHECUS",
    "Linnaeus, 1758",
    "Guenons",
    "There are 20 species (Colyn, Gautier-Hion, and Thys van den Audenaerde 1991; Dandelot in Meester and Setzer 1977; Dutrillaux et al. 1988; Harrison 1988; Kuroda, Kano, and Muhindo 1985; Lernould 1988; Oates 1988; Sineo, Stanyon, and Chiarelli 1986; Thorington and Groves 1970):",
    "C. nictitans (white-nosed guenon), Liberia, Ivory Coast, Nigeria to Congo and Zaire north of Congo River, island of Bioko (Fernado Poo); C. mitis (blue monkey), forested areas west of Rift Valley in southern Sudan, Ethiopia, Uganda, Kenya, Zaire, Angola, Zambia; C. albogularis (Sykes monkey), east of Rift Valley from Somalia south to eastern Cape Province in South Africa, islands of Phylax, Zanzibar, and Mafia; C. ascanius (black-cheeked white-nosed monkey), Central African Republic to western Kenya and Angola; C. petaurista (lesser white-nosed guenon), Guinea to Benin; C. erythrogaster (red-bellied guenon), southern Nigeria to west of Niger River; C. sclateri, southeastern Nigeria between Niger and Cross rivers; C. erythrotis (russet-eared guenon), southeastern Nigeria east of Cross River, Cameroon, island of Bioko; C. cephus (mustached monkey), southern Cameroon, Equatorial Guinea, Gabon, Congo, western Central African Republic; C. campbelli, Gambia to Ghana; C. mona (mona monkey), Ghana to southwestern Cameroon; C. pogonias, southeastern Nigeria, Cameroon, Equatorial Guinea, Gabon, Congo, Central African Republic, northwestern Zaire; C. wolfi, Zaire, western Uganda; C. diana (Diana monkey), Sierra Leone to Ghana; C. dryas, central Zaire; C. neglectus (De Brazza's monkey), forested zones from southeastern Cameroon to southern Ethiopia and southern Zaire; C. hamlyni (owl-faced monkey), eastern Zaire, Rwanda; C. lhoesti (L'Hoest's monkey), northeastern Zaire, Rwanda, Burundi, Uganda; C. solatus, central Gabon; C. preussi, southeastern Nigeria, western Cameroon, and the island of Bioko.",
    "Chlorocebus (see account thereof) often is included within Cercopithecus. Various authorities also have included Al-"
  ), collapse = "\n"),
  description = paste(c(
    "lenopithecus, Cercocebus, Erythrocebus, Miopithecus, Papio, and Theropithecus. Thorington and Groves (1970) considered C. erythrotis part of C. cephus and thought C. albogularis might be a subspecies of C. mitis. Corbet and Hill (1991), Groves (in Wilson and Reeder 1993), and Lawes (1990) agreed with such allocation for C. albogularis, but Lernould (1988) retained it as a separate species. Groves, as well as Lernould, listed C. sclateri as a separate species, though Lernould indicated that it might be a hybrid between C. erythrotis and C. erythrogaster. Lernould also showed the presence of a hybrid zone between C. erythrotis and C. cephus along the Sanaga River in southwestern Cameroon, and he listed numerous other records of wild and captive hybrids between various species and subspecies of Cercopithecus.",
    "Head and body length is about 325-700 mm and tail length is about 500-1,000 mm. Chiarelli (1972) listed the following weights: C. ascanius, 1.8-6.4 kg; C. mona, 3-6 kg; C. neglectus, 4.5-7.8 kg; and C. mitis, 6-12 kg.",
    "Some forms have long white whiskers associated with a blackish or dark red belly. There may be a white brow band and a tuft of hair on the chin; others have variously colored whiskers with or without a nasal spot, a patch of yellow or grayish yellow hair on the cheek defined by a black stripe above and below. The nasal spot may be white, red, or blue. Some forms have white or buff stripes on the thighs. Some guenons are known for the beauty of their pelage\u2014the individual hairs ringed with different colors combined with speckled black and gray. The upper parts are often greenish gray, but browns, grays, and intermediate shades are the common colors. The color of underparts also varies considerably. The skin of part of the face in some forms is blue or violet. Cercopithecus is quite variable cranially but generally can be distinguished from Chlorocebus by the characters discussed in the account of the latter. Cheek pouches are present. Guenons may be characterized by their roundish head, slender body, long hind limbs, and long tail. The nostrils are close together, a beard is often present, and the side whiskers are well developed. The common name comes from the French word guenon, meaning \"fright,\" and refers to the fact that these animals grimace and expose teeth when they are excited or angry.",
    "Guenons inhabit forests, woodlands, and savannahs, usually near rivers and streams. C. mona has been found to live successfully in mangroves (Gartlan and Struhsaker 1972). Guenons are diurnal; they are most active in the early morning and again in the late afternoon or evening. Some forms spend nearly all of their time in trees, jumping from one tree to another. The tail in young guenons is prehensile, but adults normally use the tail as a balancing organ. Some guenons often run about on the ground, but all take shelter in trees when alarmed. They sleep in trees, probably in a sitting position holding onto branches or to each other.",
    "The diet is varied but consists mainly of fruits and the seeds thereof (Gautier-Hion 1988). A substantial amount of leaves also is eaten, some grain and roots, and, at least on occasion, young birds, birds' eggs, small reptiles, and insects."
  ), collapse = "\n"),
  ecology = paste(c(
    "The home range of a group of C. campbelli stayed within 3 ha. from 1967 to 1970 and spent most of its time in an even smaller core area (Bourliere, Hunkeler, and Bertrand 1970). In Uganda a group of 17-23 C. ascanius used a 15-ha. home range with a 5-ha. core area (Galat-Luong 1975). A group of C. mitis in Kenya used a 72.5 ha. home range (Chalmers 1973), and another group in Uganda had a home range of up to 130 ha. (Chalmers 1973). In Kenya troops of C. neglectus used home ranges of 4.1-6.0 ha. and moved 330-1,001 meters per day (Wahome, Rowell, and Tsingalia 1993).",
    "[Photo caption: De Brazza's monkeys (Cercopithecus neglectus), photo from San Diego Zoological Society.]",
    "There appears to be considerable variation in the social structure of Cercopithecus, but data compiled by Cords (1988) suggest that permanent groups generally comprise a single dominant male, who may maintain his position for some years, and a number of adult females. Other males in the vicinity may sometimes move into the group and even mate with the females.",
    "Although one troop of about 200 C. ascanius has been reported, Struhsaker and Leland (1988) stated that this species typically is found in social groups of 30-35 individuals. There is a single adult male, who usually has a rather short tenure, while the females and their young form the core of the group and are the most active defenders of the territory; one large group was observed to gradually divide into two new permanent groups.",
    "A group of 17-23 C. ascanius studied by Galat-Luong (1975) in the Ivory Coast had 4 adult males, 1 of whom was much larger than the others. The group often split into subgroups composed of either adult pairs and their young, females, or juveniles.",
    "Rudran (1978) found that groups of C. mitis in Uganda averaged 20.8 (13-27) individuals, and that the groups tended to include only 1 adult male but 4-12 adult females and 7-16 immatures. Apparently, most males dispersed from the groups upon reaching maturity and then lived alone.",
    "Tsingalia and Rowell (1984), however, observed 16 adult males in association with a troop of C. mitis during a six-month period. Although there was a dominant male, most of the others participated in mating with the group's females.",
    "A group of C. campbelli in the Ivory Coast studied by Bourliere, Hunkeler, and Bertrand (1970) had 9 members, including a single adult male. This male had a central role in the group and was the only member to emit loud calls, but it was not strongly dominant over the other animals. Younger males seemed to leave the group willingly at about 3-4 years and to take females of the same age with them.",
    "Wahome, Rowell, and Tsingalia (1993) found three troops of C. neglectus in Kenya to number 11, 13, and 16 individuals; each had a single adult male and at least 3 adult females.",
    "Guenons apparently are territorial but generally avoid serious conflicts. DeVos and Omar (1971) reported C. mitis to have territories of 13.2-16.0 ha. Rudran (1978) stat-"
  ), collapse = "\n"),
  reproduction = paste(c(
    "ed that aggressive interaction in this species was rare as home ranges did not greatly overlap. Different species of guenons may travel together. In fact, guenons and monkeys of the genera Cercocebus and Colobus may associate. Baboons and chimpanzees, however, do not seem to mix with these smaller monkeys, though they may feed in the same area. Gautier (1988) identified 22 different vocalizations in Cercopithecus, including a variety of low- and high-pitched sounds for maintaining group cohesion, whistles and chirps for warning, and loud whoops and booms by adult males.",
    "Data compiled by Butynski (1988) show all guenon populations have peak mating and birth seasons but that breeding may occur year-round in areas of high rainfall. Most populations have synchronized mating seasons centered on July, August, or September and birth seasons centered on December, January, or February. Interbirth interval has been about a year in some of the populations studied but up to five years in others. A study of C. mitis in Kenya (Omar and DeVos 1971) indicated conception occurred from July to November and births were confined to a dry period from November to March. Most births took place at the end of the dry season, thereby allowing lactation to proceed when rainfall was high. Rudran (1978) also found seasonality for Uganda, with births occurring from December to May. In the Ivory Coast C. campbelli was observed to give birth only from November to January, at the end of the rains or the beginning of the dry season, following a gestation period of about 6 months (Bourliere, Hunkeler, and Bertrand 1970). Gestation lasted approximately 5.6 months in most of the other species investigated but only 4.7 months in C. mitis and up to 7.0 months in C. badius (Butynski 1988). Twins are born occasionally, but a single young is usual. Birth weight is around 400 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993). A young guenon clings to the fur of the underparts of the mother and entwines its tail with its mother's as they travel. Females generally produce their first young at about 4-5 years (Cords 1988). Several specimens of Cercopithecus are thought to have lived in captivity for more than 30 years, including one C. campbelli that may have reached an age of 38 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "These guenons generally are less adaptable than Chlorocebus and have proved more vulnerable to human disruption of forests. The IUCN assigns the following specific and subspecific classifications: C. mitis kandti (Uganda, Rwanda, eastern Zaire), endangered; C. erythrogaster, vulnerable; C. sclateri, endangered; C. erythrotis (in general), vulnerable; C. erythrotis erythrotis (island of Bioko), endangered; C. pogonias pogonias (Cameroon, Equatorial Guinea), vulnerable; C. diana diana (Sierra Leone, eastern Guinea, Liberia), vulnerable; C. diana roloway (Ivory Coast, Ghana), endangered; C. hamlyni, near threatened; C. lhoesti, near threatened; C. solatus, vulnerable; and C. preussi, endangered.",
    "The C. diana, C. erythrotis, C. erythrogaster, and C. lhoesti (including C. preussi) are listed as endangered by the USDI. C. diana is on appendix 1 of the CITES and all other species are on appendix 2. All of the species classified by the IUCN are thought to be declining because of destruction of forest habitat through agricultural expansion and logging and/or excessive hunting for meat by people (Lee, Thornback, and Bennett 1988).",
    "For the same reasons, Brennan (1985) regarded C. neglectus to be seriously endangered in Kenya, though Muriuki and Tsingalia (1990) reported that the species was somewhat more widely distributed in that country than had been previously thought. C. solatus, which was not described until 1988, and C. sclateri, a wild population of which was not found until same year, both occupy highly restricted ranges that are undergoing severe disturbance (Gautier et al. 1992; Oates and Anadu 1989; Oates et al. 1992). C. mona was introduced on the island of Grenada in the West Indies, but Fedigan and Fedigan (1988) indicated that it did not adapt as well to the region as Chlorocebus sabaeus and may now have disappeared."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Cercopithecus account, pp. 573-575",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Cercopithecus_snapshot.csv")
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
