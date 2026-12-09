# Nowak_1999_Theropithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Theropithecus: the genus
# THEROPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 593-594 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Theropithecus_pp593-594.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TWELVE section blocks following the
# account's own structure and printed positions -- "heading" (p. 593:
# the order/family/genus line with the author line and the common
# name), "taxonomy" (p. 593: the single-living-species paragraph),
# "description" (p. 593: the measurements and morphology paragraph),
# "skeleton" (p. 593: the Jablonski skeletal-characters paragraph),
# "ecology" (p. 593: the gorge habitat, activity and diet paragraph,
# ending mid-sentence at the page turn with "Small groups may
# average as"), "plate_593" (the p. 593 photo caption, printed at
# the foot of p. 593 between the ecology fragments), "plate_594"
# (the p. 594 photo caption, printed at the top of p. 594 before
# the text resumes), "ecology_594" (p. 594: the continuation,
# "little as 600 meters a day, ...", with the Dunbar densities),
# "social" (p. 594: the bands, home range and social-units
# paragraph), "males" (p. 594: the role-of-the-males paragraph),
# "reproduction" (p. 594: the birth peaks, Dunbar and Dunbar
# interbirth interval, Hayssen estrous / estrus / lactation figures,
# Mallinson gestations, adulthood ages and the Jones longevity
# paragraph) and "status" (p. 594: the Dunbar population estimate
# and closing status paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes
#   ("500\u2013725 mm", "1.5\u20132.0 sq km"), and the dashes stand
#   as transcribed.
# - The ecology paragraph breaks across the pp. 593-594 page turn
#   mid-sentence ("Small groups may average as" / "little as 600
#   meters a day, ..."); the two photo captions stand between and
#   around the fragments at their printed positions (foot of
#   p. 593; top of p. 594). The fragments stand in their own blocks
#   at their printed positions.
# - The gestation stands as three printed values, "147, 171, and
#   192 days"; see the reader for how they are carried.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, skeleton, ecology,
#                 plate_593, plate_594, ecology_594, social, males,
#                 reproduction, status
#   locator       "Nowak 1999, Theropithecus account, pp. 593-594" on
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
    "PRIMATES; CERCOPITHECIDAE; Genus THEROPITHECUS I. Geoffroy St.-Hilaire, 1843",
    "Gelada"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single living species, T. gelada, is restricted to the mountains of central Ethiopia (Yalden, Largen, and Kock 1977). A previously unknown population about 300 km south of the others was discovered in 1989 (Mori and Belay 1990). During the Pliocene and Pleistocene various extinct species occurred across much of Africa and south-western Asia (Pickford 1993). Theropithecus is sometimes considered a subgenus of Papio."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is about 500\u2013725 mm and tail length, including the tuft, is about 700\u2013800 mm. Napier and Napier (1967) recorded weights of 20.5 kg for a male and 13.6 kg for a female. The whiskers are long, the head is crested, a mane is present on the shoulders, and the tail is long and tufted. Coloration is brown and black, but there is a bare red area on the chest that is conspicuous when movements of the animal bring it into full view. The underparts are lighter than the upper parts, usually being grayish or grayish white. The legs are grayish, or pale yellowish from the knees to the ankles. The buttock pads are black, not red as in Papio hamadryas. The gelada also may be distinguished from all other baboons by its nostrils, which open on the side of the nose, not terminally as in the other species. The body form is massive."
  ), collapse = "\n"),
  skeleton = paste(c(
    "Jablonski (1993a) pointed out that Theropithecus is distinguished by a large number of skeletal characters associated mostly with adaptation to a terrestrial, grazing lifestyle and stresses of mastication. These features include a skull with large infratemporal fossa, marked post-orbital constriction, deep posterior maxilla, and deep mandibular body and symphysis; cheek teeth high-crowned with steep sides and increased relief and showing a distinctive pattern of wear with exposure of completely curved infoldings of enamel and dentinal lakes as cusps become worn; and in the postcranial skeleton relative elongation of the forearm, greater flexibility of the elbow and wrist joints, relative elongation of the thumb, and relative shortening of the index finger."
  ), collapse = "\n"),
  ecology = paste(c(
    "The gelada is strictly associated with rocky gorges and precipices at altitudes between about 1,700 meters and the montane moorland zone at 4,400 meters (Iwamoto 1993; Yalden, Largen, and Kock 1977). It is dependent on the gorge systems for sleeping sites and refuge from predators and is never found more than 2 km from the rim of a gorge. About an hour after dawn groups climb out of the gorges to the plateaus above. They spend about two hours in social activity, and then around 0900\u20131000 hours they move out to feed. By 1600 hours they are back at the sleeping cliffs. Theropithecus is the only true grazing primate. One study showed that 90\u201395 percent of its diet consists of the leaves, roots, and seeds of grasses; the remainder includes other vegetable matter and occasionally insects. Specialization in eating grass means that the gelada does not have to disperse very far to find food. Small groups may average as"
  ), collapse = "\n"),
  plate_593 = paste(c(
    "Gelada baboons (Theropithecus gelada), females, photo from Los Angeles Zoo."
  ), collapse = "\n"),
  plate_594 = paste(c(
    "Gelada baboon (Theropithecus gelada), male, photo by P. R. McCann."
  ), collapse = "\n"),
  ecology_594 = paste(c(
    "little as 600 meters a day, and even large herds of 300\u2013400 animals rarely travel more than 2 km per day. This situation has resulted in population densities as great as 75\u201380/sq km in undisturbed areas (Dunbar 1977a, 1977b)."
  ), collapse = "\n"),
  social = paste(c(
    "The complex social structure of Theropithecus has been the subject of several recent major studies, the results of which do not entirely coincide (Dunbar 1983a, 1983b, 1993b; Dunbar and Dunbar 1975; Kawai 1979; Ohsawa and Kawai 1975). Some of the differences were resolved by Kawai et al. (1983). The overall gelada population seems to be divided into \"bands\" of about 30\u2013350 animals. Each band utilizes a home range of about 1.5\u20132.0 sq km, which overlaps to some extent with the ranges of neighboring bands. When grazing conditions are good, several bands may join in temporary aggregations of as many as 670 individuals. Bands are relatively stable, socially cohesive entities, but they are divided into several \"reproductive units\" and \"all-male units\" that may act independently. All-male units, averaging about eight individuals each, contain mainly young animals, though an older male may also be present. Most reproductive units have only a single adult male, but about 25 percent have two or three. These units usually have about three to six adult females and their young. There seems to be general agreement that the main factor in keeping a reproductive unit together is the strength of bonds between the females rather than male dominance or herding, as is the case in Papio hamadryas. Through this female relationship and its descent from mother to daughter the reproductive unit persists generation after generation even if males are not present at times. Since there also is movement of females between groups, some or most of these animals may not be related. There may be little or no social interaction, particularly grooming, between unrelated individuals. The females take at least partial responsibility for group defense, and they may unite in aggression against the male. If the unit has more than one adult male, the females sometimes fight amongst themselves regarding which of the males is to be allowed to mate."
  ), collapse = "\n"),
  males = paste(c(
    "There is some disagreement regarding the role of the males, but it seems likely that at least certain males are capable of controlling group movements. This may be especially true if the females are young and have not yet developed strong bonds. In established groups, however, the male may have only a peripheral role. He does not necessarily interact with all of the females but has a single predominant social partner who, in turn, is likely to be an individual without female relatives in the unit. Males of reproductive units fight younger males attempting to move in from all-male units. Sometimes, however, a second or third male attaches itself to a reproductive unit. Such \"follower\" males may be tolerated and may even cooperate with the first male, but they appear to be merely waiting for the opportunity to obtain the females for themselves. A follower male may eventually try to take over the entire reproductive unit, which usually involves fierce combat with the first male, or he may gradually develop a relationship with one or two of the younger females, ultimately departing with them to form a new unit. If combat occurs, the actual issue to be decided is which male will have interaction with the females, but it is the latter who may choose the winner. If the first male is defeated, he sometimes remains in the unit as a follower. Theropithecus has a large number of visual signals and calls for communication; about 25 different vocalizations have been recognized."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Dunbar and Dunbar (1975) found birth peaks in January and June in their study area but noted that such peaks differed in other areas. They also stated that there was an evident interbirth interval of 24 months. Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed estrous cycle lengths of 30\u201339 days, estrus lengths of 7\u201310 days, lactation periods of 12\u201318 months. Mallinson (1974) reported gestation periods of 147, 171, and 192 days. Males are considered to be adults at 8 years, females, at 3.5 years. An individual in the San Antonio Zoo in December 1994 was probably well over 30 years old (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "Dunbar (1977b) estimated the total gelada population at about 600,000 animals but warned that suitable natural habitat was being lost to agriculture. Population densities had been reduced to only about 15\u201320/sq km in areas disturbed by cultivation and topsoil erosion. In addition, in the southern part of the range of the species natives intensively hunt adult male geladas to obtain their manes for use in headdresses and capes. Such hunting was thought to reduce average life expectancy of males and to upset the social structure of reproductive units, though Dunbar (1993a) suggested that it has little or no impact on overall numbers. Dunbar and Dunbar (1974a) stated that human activity had resulted in a breakdown of the natural ecological separation of Theropithecus and Papio anubis and that hybridization between the two species might have occurred. Lee, Thornback, and Bennett (1988) stated that numbers may have fallen during the droughts of the 1980s, though Dunbar (1993a) considered any marked reduction to be unlikely. The gelada is listed as near threatened by the IUCN and as threatened by the USDI and is on appendix 2 of the CITES."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Theropithecus account, pp. 593-594",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Theropithecus_snapshot.csv")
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
