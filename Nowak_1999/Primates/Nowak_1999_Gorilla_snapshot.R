# Nowak_1999_Gorilla_snapshot.R
#
# Snapshot for item Nowak_1999_Gorilla: the genus GORILLA account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 618-622 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Gorilla_pp618-622.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FOURTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 618:
# the order/family/genus line with the author line, and the common
# name), "taxonomy" (p. 618: the single-species paragraph's first
# fragment, ending mid-sentence at the page turn with "... at the"),
# "plate_619" (the p. 619 photo plate caption), "plate_620" (the
# p. 620 photo caption), "taxonomy_620" (p. 620: the taxonomy
# paragraph's continuation, from "mouth of the Congo River." through
# the generic-distinctness discussion), "description" (p. 620: the
# measurements and morphology passage, "When standing on two feet
# ..." through the Napier and Napier skull sentence), "ecology"
# (p. 620: the habitat, locomotion and daily-activity paragraph,
# ending mid-sentence at the page turn with "Goodall and"),
# "ecology_621" (p. 621: the continuation "Groves (1977) stated
# ...", closing the movement and diet matter), "community" (p. 621:
# the densities and home-range passage, through the
# movement-determinant discussion), "social" (p. 621: the
# intragroup-relations, group-size and emigration passage),
# "vocalizations"
# (p. 621: the vocalization and chest-beating passage),
# "reproduction" (p. 621: the breeding-season, reproduction and
# longevity passage, from "According to Schaller (1963), there is
# no evidence ..." through the captive longevity record),
# "status" (p. 621: the captive-breeding and status passage) and
# "status_622" (p. 622: the closing population-estimates paragraph).
# Three printed paragraphs are split at sentence boundaries into
# their subject blocks (the p. 620 taxonomy/description paragraph,
# the p. 621 community/social paragraph, and the p. 621
# vocalizations/reproduction/status paragraph), and two sentences
# break across page turns: the taxonomy sentence at the pp. 618-620
# turn (the p. 619 plate page and the p. 620 caption between the
# fragments) and the ecology sentence at the pp. 620-621 turn. The
# fragments stand in their own blocks at their printed positions, so
# no token is gained or lost (the Brachyteles split-paragraph
# precedent).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes
#   ("1.25\u20131.75 meters", "0.35\u20130.75/sq km",
#   "4\u20138 members"), and the dashes stand as transcribed.
# - The account begins at the foot of p. 618 and ends on p. 622,
#   immediately before the Pan account on the same page (Gorilla
#   precedes Pan in the printed order). Readings checked at the
#   highest magnification in the transcription: the p. 619
#   caption's "not more than 36 hours old" and the chest breadth
#   "508 mm" on p. 620. No word or number in the account needed to
#   be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, plate_619, plate_620,
#                 taxonomy_620, description, ecology, ecology_621,
#                 community, social, vocalizations, reproduction,
#                 status, status_622
#   locator       "Nowak 1999, Gorilla account, pp. 618-622" on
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
    "PRIMATES; PONGIDAE; Genus GORILLA I. Geoffroy St.-Hilaire, 1852",
    "Gorilla"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, G. gorilla, is found mainly in two widely separated regions of equatorial Africa (Dandelot in Meester and Setzer 1977; Goodall and Groves 1977; Groves 1970b, 1971b; Schaller 1963; Vedder 1987). The subspecies G. g. gorilla (western lowland gorilla) occurs in southeastern Nigeria, west-central and southern Cameroon, extreme southwestern Central African Republic, mainland Equatorial Guinea, Gabon, Congo, and the extreme western tip of Zaire, as well as in the Cabinda enclave of Angola at the"
  ), collapse = "\n"),
  plate_619 = paste(c(
    "Gorillas (Gorilla gorilla): A & C. Photos from San Diego Zoological Society; B. Baby, not more than 36 hours old, photo from Zoologischer Garten, Basel, through E. M. Lang."
  ), collapse = "\n"),
  plate_620 = paste(c(
    "Gorilla (Gorilla gorilla), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  taxonomy_620 = paste(c(
    "mouth of the Congo River. An isolated population of this subspecies may also have existed in the Bondo district of north-central Zaire. The subspecies G. g. graueri (eastern lowland gorilla) is separated by about 1,000 km from the western lowland gorilla. G. g. graueri occurs in east-central Zaire to the southeast of Kisangani (Stanleyville), between the Lualaba (Congo) River, Lake Edward, and the northern part of Lake Tanganyika. A third subspecies, G. g. beringei (mountain gorilla) is restricted to the six extinct volcanoes of the Virunga Range straddling the Zaire-Rwanda-Uganda border and may also be represented by a small population in Bwindi (Impenetrable) Forest in southwestern Uganda. However, a recent morphological analysis indicates that this population is subspecifically distinct from that of the Virungas and may be referable either to G. g. graueri or to an undescribed taxon (Sarmiento, Butynski, and Kalina 1995). A population in the Mount Kahuzi vicinity, just west of Lake Kivu, in Zaire, also sometimes has been assigned to G. g. beringei, but Casimir (1975) suggested that this population actually represents G. g. graueri, and most subsequent authorities have agreed. A recent study of mitochondrial DNA indicates a striking divergence between G. g. gorilla, on the one hand, and G. g. graueri and G. g. beringei, on the other, and has raised the possibility that the western and eastern populations may constitute separate species (Morell 1994b). There also have been reports of a pygmy species of Gorilla, but Groves (1985a) showed that such reports were based on a misunderstanding. Goodall and Groves (1977), Tuttle (1986), and some other authors have taken the position that Gorilla is only a subgenus of Pan, but Groves (1986a) diagnosed the two as being generically distinct."
  ), collapse = "\n"),
  description = paste(c(
    "When standing on two feet the gorilla has a height of 1.25\u20131.75 meters; total length is somewhat greater since the animal normally stands with its knees slightly bent. There is no tail. The span of the outstretched arms, about 2.00\u20132.75 meters, is far greater than the standing height. The shoulder breadth of this powerful primate is nearly twice that of the chimpanzee, and the chest is as much as 508 mm across. The circumference of the chest of the male is 1.25\u20131.75 meters. According to Grzimek (1975), the weight is 70\u2013140 kg in females and 135\u2013275 kg in males, but occasionally it reaches 350 kg in individuals that become fat in captivity. The face, ears, hands, and feet are bare, and the chest in old males lacks hair. There is no beard. A pad of skin and connective tissue, relatively dense and fibrous in nature, is present on the crown. According to Groves (1970b), the coloration of both the skin and hair of G. g. beringei and G. g. graueri is jet black, and the adult male develops a silvery white saddle on the back between the shoulders and rump; G. g. beringei can easily be distinguished, however, by its much longer, silkier fur, especially on the arms. In G. g. gorilla hair is short as in graueri but more grayish or brownish, and the male's saddle of whitish hair extends onto the thighs and grades more into the body color. Gorilla has a short muzzle and extremely stocky body. The nostrils are large, the eyes are small, and the small ears lie close to the head. The forearm is much shorter than the upper arm, and the hand is very large. The thumbs are larger than the fingers. The only animal that resembles Gorilla at all is the chimpanzee, which is smaller, usually has large, conspicuous ears, and is quicker in its movements. According to Napier and Napier (1967), the skull is characterized by a markedly prognathic face, rectangular and widely separated orbits, sagittal and nuchal crests in males and sometimes in females, and lower molar teeth, which increase in size toward the rear."
  ), collapse = "\n"),
  ecology = paste(c(
    "Most gorillas inhabit lowland tropical rainforests, but in the Cross River region of southeastern Nigeria and southern Cameroon and in extreme eastern Zaire and adjacent parts of Uganda and Rwanda some populations are found in montane rainforest between 1,500 and 3,500 meters and in bamboo forest from about 2,500 to 3,000 meters. Gorilla is primarily terrestrial but is fully capable of climbing. Goodall and Groves (1977) reported that some animals in the Mount Kahuzi area of Zaire fed in trees at heights of 40 meters and that even the largest male, weighing at least 200 kg, frequently climbed to 20 meters. Surface locomotion is a quadrupedal walk, with the soles of the feet and the middle phalanges of the fingers placed on the ground. A few bipedal steps are often taken, but Schaller (1963) never observed an animal to progress in this manner for more than about 18 meters. The collection and preparation of food is done almost entirely with the hands. The gorilla does not seem to be able to swim and, indeed, is sometimes reluctant to wade across shallow streams; this factor may partially explain the unusual distribution of the species. Every adult and juvenile builds its own crude platform nest in which to sleep at night and occasionally for rest during daylight. Construction time is less than five minutes. In some areas more than 90 percent of nests are made on the ground, but in other areas, apparently because of availability of materials, most nests are built in trees. A nest is not used for more than a single night (Goodall and Groves 1977; Schaller 1963, 1965). According to Schaller (1963), the gorilla is diurnal, with nearly all activity occurring between 0600 and 1800 hours. After awakening, the animals feed intensively for a while, then rest from about 1000 to 1400 hours, and then travel and feed until bedding down for the night. Groups observed by Schaller moved 90\u20131,800 meters per day. Other observations (Casimir and Butenandt 1973; Fossey and Harcourt 1977; Jones and Sabater Pi 1971) suggest that daily movement is usually about 400\u20131,000 meters. Goodall and"
  ), collapse = "\n"),
  ecology_621 = paste(c(
    "Groves (1977) stated that during the wet season (April\u2013June) in eastern Zaire groups moved an average of 596 meters per day but that in the dry months (July\u2013August) they covered 1,240 meters per day. A. G. Goodall (1977) determined that movements in the course of a year were not random but followed an established migratory pattern with respect to availability of food. Casimir and Butenandt (1973) found that one gorilla group in the Mount Kahuzi area spent the October and November months in bamboo forest because of the abundance of young bamboo shoots, and the rest of the year in other kinds of forest. Harcourt and Stewart (1984) determined that the mountain gorilla spends about 45 percent of the day feeding. The gorilla is almost entirely vegetarian in the wild, though captives have been known to eat meat. Fossey and Harcourt (1977) reported that 85.8 percent of the diet of G. g. beringei consisted of leaves, shoots, and stems. Small amounts of wood, roots, flowers, fruits, and grubs also are eaten. Harcourt and Harcourt (1984) noted that many small insects are eaten inadvertently while feeding on plants. Tutin and Fernandez (1983) found that in Gabon the gorilla frequently breaks into termite nests to feed on the insects therein. A. G. Goodall (1977) observed that gorillas had ample opportunity to eat eggs, helpless young birds, and the honey of stingless bees but never did."
  ), collapse = "\n"),
  community = paste(c(
    "Population densities of 0.35\u20130.75/sq km have been recorded in various parts of Africa where gorillas occupy areas of at least 100 sq km; if unfavorable habitat within such areas is not considered, maximum density would be nearly 1/sq km (Harcourt, Fossey, and Sabater Pi 1981). Annual group home range probably varies from 4 sq km to 25 sq km and averages about 8 sq km (Fossey 1974; Fossey and Harcourt 1977). A. G. Goodall (1977), however, reported the home range of a group to be 34 sq km, and Casimir and Butenandt (1973) stated that over a period of years 40\u201350 sq km probably would be used by one group. Schaller (1963) found much overlap of home range in the Virunga region, with several groups frequenting the same parts of the forest. Fossey and Harcourt (1977) reported that groups in the same region had core areas that were not entered by outsiders but that there was no overt territorial defense. A. G. Goodall (1977) stated that some territoriality apparently did exist in the Mount Kahuzi area. When two groups approach, they may ignore each other, temporarily associate, or express hostility through vocalizations and displays (Fossey 1974; Schaller 1963). It is possible that there is a larger community structure beyond the group level and that certain groups interact peacefully among themselves but not with other groups (Goodall and Groves 1977). A group may seemingly go far out of its way to avoid contact with another group. Fossey (1974) thought that the main determinant in overall group movement was the location of other groups. A. G. Goodall (1977), however, considered food availability to be the chief determinant."
  ), collapse = "\n"),
  social = paste(c(
    "Intragroup relations seem to be much more cohesive in the gorilla than in the chimpanzees. Schaller (1963) found the splitting of groups into smaller units to be infrequent and temporary. In his study area in the Virunga Volcanoes region group size ranged from 2 to 30 individuals. On the average there were 16.9 animals, including 1.7 fully adult males (silverbacks), 1.5 subadult males (blackbacks), 6.2 adult or subadult females, 2.9 juveniles (3\u20136 years old), and 4.6 infants (under 3 years). In other regions average group size has varied from 6 to 13 (Goodall and Groves 1977). Median group composition throughout the range of Gorilla is 1 silverback, 1 blackback, 3 adult females, and 2 or 3 immatures (Harcourt, Fossey, and Sabater Pi 1981). The smallest groups, averaging 4\u20138 members, are found in the western lowland subspecies (Dixson 1981). If there is more than a single adult male, one is dominant and is the leader of the group, and only that one normally breeds. There is a general rank order for the group based mainly on size, with silverback males being dominant over all other animals. Groups are highly stable, and the dominant male retains leadership for years. Certain of the other males are only temporarily associated with the group and eventually leave to live alone or to join other groups (Goodall and Groves 1977). The adult males that do remain are probably the sons of the dominant male and eventually will take over leadership (Harcourt 1978; Harcourt, Stewart, and Fossey 1976). Males that leave a group wander alone for a number of years, then sometimes establish a range adjacent to or overlapping that of their former group, and may eventually take one or more females to begin a new group (Caro 1976; Fossey 1974). Unlike the situation in most primates, nearly all female gorillas emigrate from their parental group at maturity. Departure usually seems to be of the female's own volition, and she almost immediately joins with another group or a lone young silverback male (Harcourt 1978, 1979; Harcourt, Fossey, and Sabater Pi 1981; Harcourt, Stewart, and Fossey 1976; Watts 1992). A female may join, and reproduce within, several groups in succession (Watts 1991). However, the long-term female residents of a large group sometimes form cliques that may try to prevent the arrival of, or remain hostile to, immigrant females (Watts 1994)."
  ), collapse = "\n"),
  vocalizations = paste(c(
    "Fossey (1972) identified 16 vocalizations emitted by Gorilla, and Schaller (1963) described 22. These include roars and growls of aggression, grunts and barks for group coordination, and loud hoots that can be heard 1 km away by people and may serve to space different groups. Schaller also described the elaborate chest-beating display, which may be elicited by the presence of outsiders, either other gorillas or humans. It begins with a series of hoots, after which the animal stands on two legs and slaps its chest with slightly cupped hands, first one, then the other, 2\u201320 times. The gorilla then runs about and breaks vegetation."
  ), collapse = "\n"),
  reproduction = paste(c(
    "According to Schaller (1963), there is no evidence of a particular breeding season in the wild. Females give birth every 3.5\u20134.5 years unless the infant dies. The estrous cycle lasts about 27\u201328 days, and estrus 1\u20133 days (Harcourt, Stewart, and Fossey 1981; Watts 1991). Estimates of gestation range from 251 to 295 days, though Dixson (1981) gave the average as precisely 257.6 days. There is normally a single young, but twins occur rarely. The weight at birth is about 2 kg. Young are weaned at 3\u20134 years (Watts 1991). The age of physiological sexual maturity is about 6\u20138 years in females and 10 years in males, but breeding in the wild normally does not begin until females are 9\u201310 and males 15 years old, about the time when emigration occurs. Mortality in stable populations is 42 percent for immatures, mostly in the first year of life, and 5 percent for adults. Females generally give birth to only 2\u20133 surviving young during their reproductive life (Harcourt, Fossey, and Sabater Pi 1981; Watts 1991). Life span in the wild may be up to 50 years. A captive gorilla lived for exactly 54 years (Washington Post, 1 January 1985)."
  ), collapse = "\n"),
  status = paste(c(
    "Although once considered impossible, breeding of Gorilla in captivity now is accomplished regularly; Olney, Ellis, and Fisken (1994) indicated that 362 of the 633 individuals held by the world's zoos had been bred in captivity. The gorilla is classified as endangered by the USDI and is on appendix 1 of the CITES. The IUCN designates the species in general as endangered but designates subspecies G. g. beringei as critically endangered. This subspecies is found in the Virunga Volcanoes region at the point where Zaire, Uganda, and Rwanda come together. Most of this region is included within national parks or reserves, but there have been encroachments for agriculture, grazing, and wood gathering. During the 1970s poaching intensified in the Virunga region, especially to obtain gorilla heads for commercial sale (Harcourt and Curry-Lindahl 1978). The number of gorillas in the area fell from about 450 in 1960 to about 225 two decades later (Harcourt and Fossey 1981). A conservation program implemented in Rwanda in 1978 and funded in part by tourism may have helped to stabilize the population and reduce threats to the habitat (A. H. Harcourt 1986; Weber and Vedder 1983). G. g. beringei also may be represented by the gorilla population in the Bwindi (Impenetrable) Forest in southwestern Uganda. As noted above, however, the recent assessment (Sarmiento, Butynski, and Kalina 1995) indicates that the Bwindi population is referable to G. g. graueri or to an undescribed subspecies. Although the Bwindi area is a reserve, the gorilla population was thought to have been reduced to only about 100 animals because of intense human activity (A. H. Harcourt 1981). Recent surveys indicate, however, that there are approximately 320 gorillas in the Bwindi Forest (Butynski, Werikhe, and Kalina 1990)."
  ), collapse = "\n"),
  status_622 = paste(c(
    "Apparently based on the earlier figure, Vedder (1987) estimated total numbers of G. g. beringei as 370\u2013440. By 1995 there was recognition that the Virunga and Bwindi gorilla populations each had grown to about 320 animals, protection had become more difficult and poaching had increased in association with the terrible social unrest sweeping Rwanda and adjoining areas (Morris 1995). Comparatively little is known about the overall status of G. g. graueri and G. g. gorilla. Schaller (1963) estimated the entire population of eastern gorillas as 5,000\u201315,000 individuals. More recent estimates were only 2,500\u20134,500 (Vedder 1987) and 3,000\u20135,000 (Lee, Thornback, and Bennett 1988). A population just west of Lake Kivu in the vicinity of Mount Kahuzi, Zaire, has been estimated at about 275 animals (Yamagiwa et al. 1993). The western subspecies has been estimated to number 40,000 animals (A. H. Harcourt 1986), of which about 35,000 are located in the nation of Gabon (Tutin and Fernandez 1984). There also may be a large number in Congo (Fay and Agnagna 1992). In contrast, the species had not been recorded at all in Nigeria for 30 years, but a few isolated groups totaling perhaps 150 individuals were located recently by Harcourt, Stewart, and Inahoro (1989). The Nigerian population is classified as critically endangered by the IUCN. Jones and Sabater Pi (1971) considered the western lowland gorilla to be declining because of habitat destruction and killing by people for food and allegedly to protect crops. A small population of G. g. gorilla that once may have existed in the Bondo district of north-central Zaire has not been reported since 1908 (Goodall and Groves 1977)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Gorilla account, pp. 618-622",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Gorilla_snapshot.csv")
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
