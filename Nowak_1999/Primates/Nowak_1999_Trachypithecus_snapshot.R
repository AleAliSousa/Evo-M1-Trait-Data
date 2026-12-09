# Nowak_1999_Trachypithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Trachypithecus: the genus
# TRACHYPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 602-604 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Trachypithecus_pp602-604.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TWENTY-ONE section blocks following the
# account's own structure and printed positions -- "heading" (p. 602:
# the order/family/genus line, the common name, the nine-species list
# in its two subgenera), "taxonomy" (p. 602: the subgenus/synonym
# paragraph, with the Brandon-Jones 1984 views and the senex synonym),
# "description" (p. 602: the measurements paragraph, Brandon-Jones
# 1984), "johnii_ecology" (p. 602), "pileatus_ecology" (p. 602: the
# Stanford 1992 Bangladesh study), "phayrei_ecology" (p. 602),
# "densities" (p. 602: the vetulus densities and the MacKinnon 1986
# cristatus density), "home_ranges" (p. 602: the johnii and vetulus
# home ranges), "vetulus_groups" (p. 602: the vetulus group size, the
# male-takeover passage and the Chivers 1973 obscurus territories),
# "johnii_groups" (p. 602: the johnii group-size paragraph, ending
# mid-sentence at the page turn with "(Bennett"), "plate_603" (the
# p. 603 photo caption), "johnii_groups_603" (p. 603: the continuation
# "and Davies 1994; ..."), "reproduction" (p. 603: the seasonality,
# estrous, interbirth, gestation, litter, birth-weight, maturity and
# cristatus-longevity paragraph), "status" (p. 603: the USDI / IUCN /
# CITES paragraph), "johnii_status" (p. 603), "declines" (p. 603: the
# Khan 1978 peninsular Malaysia declines), "delacouri_status"
# (p. 603), "poliocephalus_status" (p. 603), "leucocephalus_status"
# (p. 603: the Tan 1985 paragraph fragment, ending mid-sentence at the
# page turn with "of Guangxi"), "plate_604" (the p. 604 photo caption)
# and "leucocephalus_status_604" (p. 604: the continuation "Province,
# southeastern China, ...").
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("400\u2013760 mm",
#   "116\u2013327/sq km"), and the dashes stand as transcribed; the
#   obscurus gestation stands in its compressed printed form
#   "140\u201350 days"; see the reader for how it is carried.
# - Two sentences break across page turns: the johnii group-size
#   paragraph breaks mid-sentence at the pp. 602-603 turn ("(Bennett" /
#   "and Davies 1994; ...", with the p. 603 caption between the
#   fragments), and the Tan 1985 paragraph breaks mid-sentence at the
#   pp. 603-604 turn ("of Guangxi" / "Province, southeastern China,
#   ...", with the p. 604 caption between the fragments). The fragments
#   stand in their own blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, johnii_ecology,
#                 pileatus_ecology, phayrei_ecology, densities,
#                 home_ranges, vetulus_groups, johnii_groups, plate_603,
#                 johnii_groups_603, reproduction, status, johnii_status,
#                 declines, delacouri_status, poliocephalus_status,
#                 leucocephalus_status, plate_604,
#                 leucocephalus_status_604
#   locator       "Nowak 1999, Trachypithecus account, pp. 602-604" on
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
    "PRIMATES; CERCOPITHECIDAE; Genus TRACHYPITHECUS Reichenbach, 1862",
    "Brow-ridged Langurs, or Leaf Monkeys",
    "There are two subgenera and nine species (Chasen 1940; Corbet and Hill 1992; Ellerman and Morrison-Scott 1966; Eudey 1987; Fooden 1976a; Lekagul and McNeely 1977; Medway 1977; Morris 1991; Weitzel and Groves 1985):",
    "subgenus Kasi Reichenbach, 1862",
    "T. vetulus, Sri Lanka;",
    "T. johnii, southwestern India;",
    "subgenus Trachypithecus Reichenbach, 1862",
    "T. geei, Nepal, Bhutan, northeastern India;",
    "T. pileatus, Assam, Bangladesh, western and northern Burma;",
    "T. phayrei, eastern Assam and Bangladesh, Burma, Thailand, Laos, northern Viet Nam, extreme western Yunnan (southern China);",
    "T. francoisi, southern Guangxi (southeastern China), northern Viet Nam, west-central Laos;",
    "T. cristatus, eastern Assam, parts of southeastern Burma and southern Thailand north of Malay Peninsula, southern Indochina, western mainland Malaysia, Riau and Lingga archipelagoes, Sumatra, Bangka, Java, Bali, Borneo, Belitung Island, South Natuna Islands;",
    "T. auratus, Java, Bali, Lombok;",
    "T. obscurus, Malay Peninsula (including extreme southern Burma and Thailand) and nearby islands."
  ), collapse = "\n"),
  taxonomy = paste(c(
    "Trachypithecus often is considered a subgenus or synonym of Presbytis (or of Semnopithecus) but was recognized as a separate genus by Eudey (1987), Groves (1989 and in Wilson and Reeder 1993), Oates, Davies, and Delson (1994), and Weitzel (1992). Corbet and Hill (1992) included Trachypithecus in Semnopithecus. All of those authorities accepted the species listed above and did not accept the following views set forth by Brandon-Jones (1984): that T. leucocephalus of southwestern Guangxi and T. delacouri of northern Viet Nam are species distinct from T. francoisi; that populations of T. cristatus and T. phayrei in southern China and northern Burma and Indochina actually represent another species, T. barbei; and that the remaining populations of T. phayrei are referable to T. cristatus. The species T. vetulus sometimes has been called T. senex."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 400\u2013760 mm, tail length is 570\u20131,100 mm, and weight is 4.2\u201314.0 kg (Brandon-Jones 1984). The overall coloration is usually brown, dark gray, or black. Most species have various white, yellowish, or black markings on the head, shoulders, rump, limbs, or tail. T. obscurus and T. phayrei have conspicuous white circles around the eyes. Some species have a pointed crest on top of the head. The coat of the newborn is bright yellow or orange-red. From Presbytis, Trachypithecus is distinguished by its prominent brow ridges, which resemble raised eyebrows (Brandon-Jones 1984). The postcranial morphology is like that of Presbytis, but the thumb is particularly short (Napier and Napier 1985) and the hindlimbs are relatively shorter (Oates, Davies, and Delson 1994)."
  ), collapse = "\n"),
  johnii_ecology = paste(c(
    "The well-studied species T. johnii inhabits upland forests and is more arboreal than Semnopithecus entellus. It may shift its range in the course of a year in response to the fruiting and flowering seasons of various plants. It is also known to raid potato and cauliflower crops and occasionally to feed on insects (Poirier 1970; Roonwal and Mohnot 1977)."
  ), collapse = "\n"),
  pileatus_ecology = paste(c(
    "The species T. pileatus is considered entirely arboreal and apparently never leaves the trees except when forced to find water during the dry season (Mohnot 1977). In a study of that species in Bangladesh, Stanford (1992) found groups to move an average of 325 meters per day in moist deciduous forest habitat and 485 meters in wet semievergreen forest; the respective population densities were 53/sq km and 13/sq km, and the diet consisted mostly of leaves and fruit."
  ), collapse = "\n"),
  phayrei_ecology = paste(c(
    "T. phayrei feeds almost entirely on leaves and also eats some flowers and fruits but never was observed to invade cultivated fields (Mukherjee 1982). Bennett and Davies (1994) reported that foliage amounts to about 60 percent of the diet for Trachypithecus."
  ), collapse = "\n"),
  densities = paste(c(
    "Population densities of 116\u2013327/sq km have been reported for T. vetulus, of Sri Lanka. According to MacKinnon (1986), about 2 million T. cristatus occur in 133,167 sq km of suitable habitat in Indonesia, at a density of 15/sq km."
  ), collapse = "\n"),
  home_ranges = paste(c(
    "Group home range averages smaller in T. johnii than in Semnopithecus, about 5\u201350 ha., but territories are maintained through the vigilance, loud vocalizations, and visual displays of the adult males (Bennett and Davies 1994; Poirier 1970). No intergroup aggression has been noted in T. geei, but T. vetulus is highly territorial and adult males defend the entire home range of just 1\u201310 ha. through powerful calls and spectacular displays of running and leaping (Roonwal and Mohnot 1977)."
  ), collapse = "\n"),
  vetulus_groups = paste(c(
    "T. vetulus usually lives in cohesive groups of about 8 individuals, including a single adult male, but on average an outside male takes over the group every three years; at such times there is much violent behavior, with the new male driving out or killing all the young in the group (Bennett and Davies 1994). On the Malay Peninsula, Chivers (1973) found group territories of 5\u201312 ha. for T. obscurus."
  ), collapse = "\n"),
  johnii_groups = paste(c(
    "In T. johnii reported heterosexual group size is 6\u201330 and most units contain only a single adult male. Additional males live alone or in small groups. There is a strong, stable dominance hierarchy among the females, who appear to be responsible for most group socialization. Intragroup relations are generally peaceful, but the leading male has frequent territorial encounters with the males of other groups and may eventually be ousted by an outside male (Bennett and Davies 1994; Poirier 1970; Roonwal and Mohnot 1977). Observations of most other species of Trachypithecus suggest comparable group size and social structure (Bennett"
  ), collapse = "\n"),
  plate_603 = paste(c(
    "Brow-ridged langurs (Trachypithecus obscurus), photo from Amsterdam Zoo."
  ), collapse = "\n"),
  johnii_groups_603 = paste(c(
    "and Davies 1994; Chivers 1973; Medway 1970; Mukherjee 1982; Roonwal and Mohnot 1977; Stanford 1992)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "No seasonality has been reported for T. johnii or T. geei. For T. vetulus Rudran (1973) reported that in one area of Sri Lanka high rainfall and abundant food stimulated a peak mating period in October\u2013January that resulted in a peak birth season in May\u2013August. In another area, where rainfall and food supplies were high all year, no reproductive peaks were observed. Lekagul and McNeely (1977) stated that births in wild T. obscurus usually occur from January to March and that the estrous cycle lasts about 3 weeks. The normal interbirth interval is 2 years. Gestation is 200\u2013220 days in T. vetulus (Rudran 1973) and 140\u201350 days in T. obscurus (Lekagul and McNeely 1977). Litter size is usually 1 in the genus, but twins are born occasionally. Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed a birth weight of 113 grams for T. obscurus and an age at sexual maturity of around 3\u20134 years for T. vetulus. A captive T. cristatus lived to 31 years 1 month (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "Some species of Trachypithecus are of serious concern from a conservation standpoint. The USDI lists T. geei, T. pileatus, T. francoisi as endangered and T. vetulus as threatened. The IUCN classifies T. delacouri (recognized as a species distinct from T. francoisi; see above) as critically endangered, T. poliocephalus (recognized as a species distinct from T. francoisi; see below) as endangered, T. vetulus, T. johnii, T. pileatus, T. francoisi, T. auratus as vulnerable, and T. cristatus as near threatened. In addition, T. geei and T. pileatus are on appendix 1 of the CITES and all other species are on appendix 2."
  ), collapse = "\n"),
  johnii_status = paste(c(
    "T. johnii is restricted to a small part of southern India, where its range continues to shrink through deforestation and other environmental disturbances. Most other species of Trachypithecus also are suffering to some extent because of habitat loss (Wolfheim 1983)."
  ), collapse = "\n"),
  declines = paste(c(
    "Khan (1978) estimated that populations in peninsular Malaysia declined from 1958 to 1975 as follows: T. cristatus, from 6,000 to 4,000 individuals, and T. obscurus, from 305,000 to 155,000."
  ), collapse = "\n"),
  delacouri_status = paste(c(
    "Eudey (1987) designated T. francoisi as endangered and noted that the subspecies T. f. delacouri of central Viet Nam may be the most endangered monkey in Asia. Fewer than 250 mature individuals are thought to survive."
  ), collapse = "\n"),
  poliocephalus_status = paste(c(
    "Weitzel (1992) noted that T. f. poliocephalus is now restricted to Cat Ba Island, just off Haiphong, Viet Nam. Campbell (1994) estimated that fewer than 200 individuals survived in a protected national park on the island."
  ), collapse = "\n"),
  leucocephalus_status = paste(c(
    "Tan (1985) reported that the total population of T. francoisi leucocephalus of Guangxi"
  ), collapse = "\n"),
  plate_604 = paste(c(
    "Brow-ridged langur (Trachypithecus cristatus), photo from New York Zoological Society."
  ), collapse = "\n"),
  leucocephalus_status_604 = paste(c(
    "Province, southeastern China, had fallen to only about 400, at least in part because of hunting by people who believe its parts have medicinal value."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Trachypithecus account, pp. 602-604",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Trachypithecus_snapshot.csv")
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
