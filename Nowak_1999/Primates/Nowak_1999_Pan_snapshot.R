# Nowak_1999_Pan_snapshot.R
#
# Snapshot for item Nowak_1999_Pan: the genus PAN account in Nowak,
# R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 622-626 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Pan_pp622-626.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FIFTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 622:
# the order/family/genus line, the common name, the two-species list,
# the generic-name controversy paragraph and the Napier and Napier
# 1967 diagnostic paragraph, which carries the "no tail" statement),
# "troglodytes_description" (p. 622: the species heading and the
# measurements paragraph, ending mid-sentence at the page turn with
# "(Dandelot in"), "plate_623" (the p. 623 photo caption),
# "troglodytes_ecology" (p. 623: the continuation "Meester and Setzer
# 1977). ...", the tool-use paragraph and the diurnal/diet
# paragraph), "troglodytes_community" (p. 624: the densities,
# communities and home-range paragraph), "plate_624" (the p. 624
# photo caption), "troglodytes_social" (p. 624: the inter-community
# and fusion-fission paragraph and the promiscuity paragraph, the
# latter ending mid-sentence at the page turn with "prevent
# lower-"), "troglodytes_social_625" (p. 625: the
# continuation "ranking males from mating with her. ..."),
# "troglodytes_reproduction" (p. 625: the Goodall / Van
# Lawick-Goodall reproduction and life-history paragraph),
# "troglodytes_status" (p. 625: the troglodytes status paragraph),
# "paniscus" (p. 625: the species heading and the description
# paragraph), "plate_625" (the paniscus photo caption),
# "paniscus_social" (p. 626: the Kano and Mulavwa community
# paragraph), "paniscus_reproduction" (p. 626: the Neugebauer
# reproduction paragraph) and "paniscus_status" (p. 626: the closing
# status paragraph). The two species-section headings stand at the
# heads of their blocks, as printed.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("635\u2013940 mm",
#   "0.05\u201326.00/sq km"), and the dashes stand as transcribed;
#   the two gestation figures stand in their compressed printed forms
#   "202\u201361 days" (troglodytes) and "220\u201330 days" (paniscus);
#   see the reader for how they are carried.
# - Two sentences break across page turns: the troglodytes
#   description breaks mid-sentence at the pp. 622-623 turn ("(Dandelot
#   in" / "Meester and Setzer 1977). ...", with the p. 623 caption
#   between the fragments), and the social paragraph breaks
#   mid-sentence at the pp. 624-625 turn ("prevent lower-" /
#   "ranking males ..."). The fragments stand in their own blocks at
#   their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, troglodytes_description, plate_623,
#                 troglodytes_ecology, troglodytes_community,
#                 plate_624, troglodytes_social, troglodytes_social_625,
#                 troglodytes_reproduction, troglodytes_status,
#                 paniscus, plate_625, paniscus_social,
#                 paniscus_reproduction, paniscus_status
#   locator       "Nowak 1999, Pan account, pp. 622-626" on every row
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
    "PRIMATES; PONGIDAE; Genus PAN Oken, 1816",
    "Chimpanzees",
    "There are two species (Dandelot in Meester and Setzer 1977; Kano 1992; Lee, Thornback, and Bennett 1988):",
    "P. troglodytes (chimpanzee), originally found in the forest zone from Gambia to Uganda, and south to Lake Tanganyika, but not including the central forests of Zaire south and west of the Congo\u2014Lualaba River;",
    "P. paniscus (pygmy chimpanzee, bonobo), central Zaire to the south and west of the Congo\u2014Lualaba River and north of the Kasai\u2013Sankuru River.",
    "There has been considerable controversy regarding the technically proper generic name for the chimpanzees. Pan is used here because of its familiarity and in the hope of promoting nomenclatural stability. Van Gelder (Bull. Zool. Nomencl. 32 [1975]: 69\u201373) presented a detailed argument in favor of using the name Chimpansee Voigt, 1831. P. paniscus is sometimes considered a subspecies of P. troglodytes (see, e.g., Horn 1979), but recent evidence suggests not only that the two are distinct but that P. paniscus bears some resemblance to the ancestral stock that gave rise to the Pongidae and Hominidae (see, e.g., papers in Susman 1984b). Three other subspecies of P. troglodytes usually are recognized: P. t. verus, found from Gambia to the Niger River in central Nigeria; P. t. troglodytes, from the Niger River to the Congo\u2014Ubangi River along the eastern border of Congo; and P. t. schweinfurthi, from the northwestern corner of Zaire to western Uganda and Tanzania (Lee, Thornback, and Bennett 1988; Shea, Leigh, and Groves 1993). Tuttle (1986) followed some older authorities in listing a fourth, P. t. koolokamba, a large, \u201cgorilla-like\u201d animal. Shea (1984), however, explained that koolokamba is based in part on local folklore and that purported specimens thereof have generally turned out to be either large male chimpanzees or small female gorillas. Recent analyses of DNA (Morell 1994a; Morin et al. 1994) have suggested such a great genetic distance between P. t. verus, on the one hand, and P. t. troglodytes and P. t. schweinfurthi, on the other, that verus may warrant elevation to full species rank. This work also indicates the following times of divergence: between P. t. troglodytes and P. t. schweinfurthi, 440,000 years ago; between P. t. verus and the other two subspecies, 1,580,000 years ago; between the species P. troglodytes and P. paniscus, 2,500,000 years ago; and between the genera Pan and Homo, 4,700,000 years ago.",
    "According to Napier and Napier (1967), Pan is characterized by prominent ears, protrusive lips, arms that are longer than the legs, a long hand but short thumb, and no tail. The facial skeleton is moderately prognathic. The orbits are frontally directed and surmounted by prominent supraorbital crests. A small sagittal crest is seen only occasionally in large males and females, and there is no nuchal crest. The molar teeth decrease in size toward the rear. Additional information is provided separately for each species, and the account of P. troglodytes was prepared with the assistance of Geza Teleki, of the Committee for the Conservation and Care of Chimpanzees."
  ), collapse = "\n"),
  troglodytes_description = paste(c(
    "Pan troglodytes (chimpanzee)",
    "Head and body length about 635\u2013940 mm, and the height when erect about 1.0\u20131.7 meters. The arms, which extend below the knees when the animal is standing, have a spread that is about 50 percent greater than the animal\u2019s height. Weight in the wild 34\u201370 kg for males and 26\u201350 kg for females (Jungers and Susman 1984), and respective figures for captives are as much as 80 kg and 68 kg. The face is usually bare and generally black in color. Younger animals have flesh-colored ears, nose, hands, and feet and a white patch near the rump. At maturity the overall skin color is dark and the pelage varies from deep black to light brown. The hair on the head may grow in any direction, and both sexes are prone to partial baldness early in maturity. The distribution of Pan troglodytes is centered in tropical rainforest and also extends into forest-savannah mosaic and montane forest up to 3,000 meters (Dandelot in"
  ), collapse = "\n"),
  plate_623 = paste(c(
    "Chimpanzees (Pan troglodytes): A. Mother and baby, photo from San Diego Zoological Garden; B. Young chimpanzee, photo by Ernest P. Walker. Inset: photo from Bull. Amer. Mus. Nat. Hist."
  ), collapse = "\n"),
  troglodytes_ecology = paste(c(
    "Meester and Setzer 1977). During daylight hours most time is spent in trees, and chimpanzees, especially young individuals, sometimes brachiate from branch to branch. Movement through the trees, however, seldom proceeds very far, and most travel takes place on the ground (Reynolds and Reynolds 1965; Van Lawick\u2013Goodall 1968). The most common means of locomotion is a quadrupedal walk with the hind legs slightly flexed, the body inclined forward, and the arms straight. The soles of the feet and the backs of the middle phalanges of the fingers are placed on the ground. In this position they may proceed at a rapid gallop. They also are capable of a bipedal walk, but with the toes turned inward, they may proceed for more than 1 km in this manner. The hands are used to eat and may also be used to throw objects at enemies. For sleeping at night, each individual, except infants, constructs a nest of vegetation in a tree, usually at a height of 9\u201312 meters. Nests normally are occupied for only one night but occasionally are reused. Nests also may be constructed for rest during daytime in the rainy season (Van Lawick\u2013Goodall 1968).",
    "The chimpanzee has achieved some renown for its manufacture and utilization of tools. It frequently feeds by carefully poking a stick or vine, which it may have modified for the purpose, into an entrance of a termite nest then withdrawing the tool, which has become covered with the insects (McGrew and Collins 1985). Sticks also have been used as hooks to pull down fruit-laden branches, as weapons in inter- and intraspecific fighting, and for various other purposes (Goodall 1986). Stones are used as hammers and anvils to crack nuts (Kortlandt and Holzhaus 1987). The spread of this nut-cracking ability through a group, with one animal after another learning, was documented by Hannah and McGrew (1987). Chimpanzees also have been observed to use leaves as sponges to soak up drinking water and as tissues for cleaning the body. Apparently, tool use and nest construction are not instinctive skills but are culturally acquired by younger animals observing more experienced ones (Van Lawick\u2013Goodall 1968). Tool use has been found in all populations of P. troglodytes, but there are regional differences; it is especially extensive in far West Africa and nut-cracking seems to be confined mainly to that region (Boesch and Boesch 1990; McGrew 1992).",
    "Chimpanzees are largely diurnal but sometimes move about by night. During the day they feed for 6\u20138 hours and forage over a distance of 1.5\u201315.0 km. Peaks of activity occur in the early morning and at around 1530\u20131830 hours (Van Lawick\u2013Goodall 1968). They may shift their activity seasonally depending on the fruiting times of various kinds of plants (Izawa 1970). The diet includes fruits, leaves, blossoms, seeds, stems, bark, resin, honey, insects, eggs, and meat. Food intake varies by season, consisting on an annual basis of about 60 percent fruits, 30 percent other vegetation, and 10 percent animal matter. Termites are the most important insect. Chimpanzees occasionally stalk, kill, and eat young artiodactyls, baboons, and other monkeys. Individuals can hunt some prey successfully, but cooperative hunting seems essential in taking baboons and the large young of bush pigs. Cannibalism on infant chimpanzees has been observed, and there have been a few reports of the carrying off of young human children (J. Goodall 1977, 1986; Nishida, Uehara, and Nyundo 1979; Sugiyama 1973; Suzuki 1971; Van Lawick\u2013Goodall 1968)."
  ), collapse = "\n"),
  troglodytes_community = paste(c(
    "Population densities have been reported to vary from 0.05\u201326.00/sq km, usually about 1\u201310/sq km (IUCN 1972; Jones and Sabater Pi 1971). Populations are divided into \u201ccommunities,\u201d loose, flexible associations of males and females with a shared home range (Tutin, McGrew, and Baldwin 1983). Subgroups of a community vary from solitary individuals to large, mixed parties with all ages of both sexes. Only rarely, if ever, do all members of a community congregate in one place. Subgroups are generally unstable, except for females with immature offspring. There is little difference in community range size between forest and woodland; eight studies in such habitats have produced estimates of 5\u201340 sq km, with an average of 12 sq km. Savannah ranges are much larger, size estimates being 120\u2013560 sq km. Communities of 50 individuals each have been reported in all three kinds of habitat, but overall size range is around 15\u201380. A community of 28 animals investigated by Tutin, McGrew, and Baldwin (1983) occurred in dry savannah, and this marginal habitat apparently resulted in a large home range of 228 sq km and the formation of large, relatively long-lasting traveling parties. Izawa (1970) investigated two communities of 40 animals each. Both groups used a nomadic home range of 120 sq km, but there was only a 20 percent overlap in these ranges and the groups avoided one another. Sugiyama (1973) reported that a group of 70\u201380 animals maintained itself in a home range of 7\u20138 sq km for several years. He added that another group of 50\u201360 had a total range of 7\u20138 sq km and that a group of 60\u201380 used 17 sq km. The chimpanzee is thought to be territorial, and inter-community relationships sometimes appear to resemble those between enemy human tribes (Goodall 1986). Borders are patrolled, and outsiders may be attacked and killed."
  ), collapse = "\n"),
  plate_624 = paste(c(
    "Chimpanzee (Pan troglodytes), photo from West Berlin Zoo."
  ), collapse = "\n"),
  troglodytes_social = paste(c(
    "Males even have been seen to attack nonestrous females of another community. Long-term studies have revealed that an entire community may be destroyed as its range is gradually occupied by a stronger neighboring group and its members systematically killed or driven away. Manson and Wrangham (1991) noted that \u201clethal raiding,\u201d in which several individuals make unprovoked aggressive invasions of the range of another group, where they deliberately seem to hunt and kill members of that group, is unknown in primates except for Pan and Homo. According to Goodall (1986:534), \u201cThe chimpanzee, as a result of a unique combination of strong affiliative bonds between adult males on the one hand and an unusually hostile and violently aggressive attitude toward nongroup individuals on the other, has clearly reached a stage where he stands at the very threshold of human achievement in destruction, cruelty, and planned intergroup conflict.\u201d Goodall (1986) described the chimpanzee community as a \u201cfusion-fission\u201d society. Individuals of either sex have almost complete freedom to come and go as they wish. They associate with one another for various lengths of time, depending on the intensity of the relationship, reproductive status, and resource distribution. Each animal has its own network of social contacts. A community has a dominant male leader, but there also are power-wielding coalitions among both males and females. The ability of a male to enlist support during conflict is perhaps the most crucial factor in attaining and maintaining his rank. Subgroups of a community are temporary and may change in composition within a matter of hours or days. They can include any category of animals\u2014all adult males, all adult females, both sexes, adults and young, or all young. Friendly relationships, even between adult males, appear to predominate within these groupings, though animals can suddenly turn violent. When two parties meet at a fruiting tree there is considerable greeting behavior, and large adult males sometimes embrace and groom one another (Sugiyama 1973). Wrangham (1977) observed that when an adult male arrived at a major food source, it would give a \u201cfood call\u201d that tended to attract other individuals of both sexes. Of 498 parties seen by Van Lawick\u2013Goodall (1968), 44 percent had 2\u20134 animals each, and only 1 percent had more than 20. However, there was a recognized dominance hierarchy, and the highest-ranking individual present would lead the party. Because associations were continuously changing, most mature and adolescent animals had an opportunity to be dominant. Rank depended partly on size and age but also on relationship. A young animal might show dominance over an older one if its mother was high-ranking and present. Aggressive behavior within communities was frequent but seldom violent, and even serious fights resulted in no evident injury. Communication was complex and involved constantly varying facial expression, numerous gestures, and 24 identified vocalizations. The most common adult call is the \u201cpant-hoot,\u201d which is given in many different situations and often seems to identify the caller and solicit information from other animals, and Mitani and Nishida (1993) suggested that pant-hooting serves to space potential rivals and bring together allies. Grooming, particularly the removal of external parasites from one individual by another, is an important factor in maintaining friendly relationships but also can be used as a means of exchange to gain favors from other individuals (Goodall 1986).",
    "The chimpanzee once was thought to be largely promiscuous, with several males, showing little aggression toward one another, following and mating with a female in estrus. Such activity does occur, but a male may enter a short-term relationship with a receptive female and prevent lower-"
  ), collapse = "\n"),
  troglodytes_social_625 = paste(c(
    "ranking males from mating with her. An adult pair may also establish a temporary consortship, leaving the vicinity of other animals or even moving beyond the community range and mating exclusively with one another (Tutin and McGinnis 1981). Consortships may last up to three months. Older females are more popular with the males of their community than are younger females. Females, especially those that have not reached full adulthood, may leave their natal community either temporarily or permanently and mate with the males of neighboring communities. According to Goodall (1986), the presence or absence of an estrous female is the single most significant factor in the overall patterning of a chimpanzee community. Such an individual, unless involved in a consortship, may be surrounded by most or all of the community males and many of the females."
  ), collapse = "\n"),
  troglodytes_reproduction = paste(c(
    "The following information on reproduction and life history was taken in part from Goodall (1986) and Van Lawick\u2013Goodall (1968, 1973). Breeding occurs throughout the year. The estrous cycle lasts about 36 days, and females are receptive for about 6.5 days during the period of maximum genital swelling. There is a minimum interbirth interval of 3 years in the wild, but the period usually is 5\u20136 years if the first young survives. A female can give birth every year if the young is removed when only a few months old. The gestation period is 202\u201361 days, averaging about 230 days. The normal number of young is one; twins are rare, though perhaps more common than in Homo sapiens. Average birth weight is about 1.9 kg. For the first 3 months of life the infant is cradled by the mother when she is sitting. Until around 6 months the young clings ventrally when the female moves. For the next several years the young rides on the mother\u2019s back. Weaning takes place at 3.5\u20134.5 years, but the young remains dependent on the mother for a longer period and may still travel with her at 10 years. Bonds between young, especially females, and the mother sometimes persist throughout life. Puberty in both sexes occurs at about 7 years, but females do not usually give birth until 13\u201314 years and are not fully integrated into the social hierarchy until 15\u201316 years. Reproductive capability in the female apparently lasts until at least age 40, and maximum life span in the wild may be 60 years. According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a female died in 1992 at the Yerkes Primate Center at the age of about 59 years, another female was still living in 1976 at the Mysore Zoo in India at the age of 53 years, and a male (\u201cCheeta\u201d of the Tarzan movies) was still living in 1990 at 56 years."
  ), collapse = "\n"),
  troglodytes_status = paste(c(
    "There may have been several million P. troglodytes in the early twentieth century, but current estimates generally range from 150,000 to 235,000, and the species has disappeared entirely from large areas (Lee, Thornback, and Bennett 1988; Luoma 1989). The largest numbers remaining are found in the Central African forests of Cameroon, Gabon, Congo, and Zaire. A survey during the early 1980s suggested the presence of about 64,000 chimpanzees in Gabon alone (Tutin and Fernandez 1984). More recently, however, Blom et al. (1992) indicated that numbers may be declining in Gabon, and J. Goodall (1994) warned that alarming declines were occurring even in Central Africa. Populations have been reduced and fragmented through loss of forest habitat to agriculture and logging, hunting by people for food and to protect crops, and commercial exportation for the animal trade. In 1976 the USDI classified P. troglodytes as threatened, and consequent regulations reduced legal importation to the United States, though illicit trade continued. Recently there has been widespread concern that demand for animals for biomedical research, especially involving work related to Acquired Immune Deficiency Syndrome, or AIDS, would lead to large-scale collection of young animals in the wild and consequent devastation of remaining populations. There are several thousand animals in captivity, many of them in colonies that are being managed with the objective of their becoming self-sustaining. In 1990 the USDI reclassified P. troglodytes as endangered in the wild and also strengthened regulations covering animals in captivity. P. troglodytes is on appendix 1 of the CITES. The IUCN also now classifies the species as endangered."
  ), collapse = "\n"),
  paniscus = paste(c(
    "Pan paniscus (pygmy chimpanzee, bonobo)",
    "Despite the common name, P. paniscus is often equal in size to P. troglodytes. Head and body length is 700\u2013828 mm and weight is 37\u201361 kg for males and 27\u201338 kg for females (Jungers and Susman 1984). Coloration of P. paniscus is about the same as in P. troglodytes. The pygmy chimpanzee has, on average, a smaller head, a narrower face, a relatively longer trunk, smaller ears, and slimmer limbs than does P. troglodytes. The face and ears are more heavily pigmented than in P. troglodytes. The hair, which is more evenly distributed on the body, is less dense on the trunk and more dense on the limbs. The pygmy chimpanzee may be more arboreal than P. troglodytes, and it may use more quadrupedalism than P. troglodytes."
  ), collapse = "\n"),
  plate_625 = paste(c(
    "Pygmy chimpanzee (Pan paniscus), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  paniscus_social = paste(c(
    "Very little is known about the social behavior of P. paniscus. Its social organization is similar to that of P. troglodytes but seems to be more gregarious. In a study in Zaire, in which 24 animals were observed, the size of communities ranged from 40\u2013120 individuals, and the size of home ranges was 22\u201368 sq km, with population density approximately 2/sq km (Kano and Mulavwa 1984). The home ranges of females may be more stable than those of males, and females may move more freely between communities than is the case in P. troglodytes. The community usually breaks into small subgroups of 2\u201315 animals, but there can be as many as 40 in a group. There is no apparent dominance hierarchy. Aggression is rare. Sexual contact between adult females is common, and it may be that the female is the dominant sex in P. paniscus."
  ), collapse = "\n"),
  paniscus_reproduction = paste(c(
    "Reproductive seasonality in P. paniscus has not been reported. The estrous cycle is about 46 days long, and the period of receptivity is about twice as long as in P. troglodytes. In captivity the gestation period is 220\u201330 days, birth weight is 1\u20132 kg, females reach sexual maturity at about 9 years (Neugebauer 1980). As far as is known, the female reproductive process in P. paniscus is similar to that in P. troglodytes. The oldest individual known to have been kept in captivity lived to about 43 years, but the life expectancy is about 30 years (Neugebauer 1980)."
  ), collapse = "\n"),
  paniscus_status = paste(c(
    "There may be as many as 15,000 pygmy chimpanzees in the wild, but there may be fewer than 5,000 (Thompson-Handler, Malenky, and Reinartz 1995). Kano and Mulavwa (1984) estimated the number of pygmy chimpanzees remaining at about 10,000, but they acknowledged that this figure was a rough estimate. More than 100,000 people live in the region occupied by pygmy chimpanzees. P. paniscus is on appendix 2 of the CITES. The species also is classified as endangered by the USDI and the IUCN. Both authorities emphasized the need for more intensive and careful field surveys."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Pan account, pp. 622-626",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Pan_snapshot.csv")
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
