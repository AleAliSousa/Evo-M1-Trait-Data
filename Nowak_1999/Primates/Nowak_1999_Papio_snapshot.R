# Nowak_1999_Papio_snapshot.R
#
# Snapshot for item Nowak_1999_Papio: the genus PAPIO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 588-591 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Papio_pp588-591.md and this script
# embeds it verbatim. The account's prose runs pp. 588-590; a final
# Papio illustration caption stands at the top of p. 591, immediately
# above the Mandrillus account, and is included at its printed
# position. Words hyphenated across line breaks were joined by the
# transcriber, except where a word is split across a page or column
# turn (see below). Running heads are not part of the blocks.
#
# Layout of this snapshot: FOURTEEN section blocks following the
# account's own paragraph structure -- "heading" (the order/family/
# genus line, the common name, and the five-species list),
# "systematics" (the authority and systematics paragraph),
# "description" (the measurements paragraph: hamadryas, then the
# pooled set for the other four species), "ecology" (habitat and
# diet), "ranging" (the Wolfheim densities, the group home range,
# and the hamadryas social-organization paragraph that breaks off
# mid-sentence at the foot of p. 588), "plate_589" (the p. 589 photo
# caption), "society_589a" (the continuation of the social paragraph,
# the single-male-units paragraph, and the grooming paragraph that
# breaks off mid-sentence), "society_589b" (the continuation, the
# Sigg clan paragraph, and the three-species social-structure
# paragraph that breaks off mid-sentence), "plate_590" (the p. 590
# photo caption), "behaviour_590" (the continuation and the
# hybrid-zone paragraph), "reproduction_hamadryas" (the Kummer /
# Hayssen / Jones paragraph), "reproduction_other" (the
# other-species reproduction paragraph), "status" (the closing
# paragraph) and "plate_591" (the final caption at the top of
# p. 591).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes ("610\u2013762 mm",
#   "1.12\u201363.00/sq km", "170\u201373 days"), and the en dashes stand as
#   printed; comma thousands separators ("508\u20131,143 mm") likewise.
# - The gestation of P. hamadryas is printed in the compressed form
#   "170\u201373 days"; the expansion to 170-173 is the reader's, recorded
#   there and in the README -- the snapshot keeps the printed form.
# - Three sentences break across page or column turns and stand as
#   fragments at their printed positions: the social-organization
#   paragraph ends p. 588 with "...the older male bringing up" and
#   resumes on p. 589 with "the rear and accepting or rejecting the
#   indicated direction.", across the plate caption; the grooming
#   paragraph ends "...move along at a fast pace; males" and resumes
#   "usually lag behind..."; the social-structure paragraph ends
#   p. 589 with "A young or" and resumes on p. 590 with "subadult
#   male moves well ahead of the column...", across the plate
#   caption; and the other-species reproduction paragraph breaks
#   mid-word within p. 590 ("from Oc-" / "tober to December."), the
#   fragments standing as separate lines within the block, as
#   transcribed.
# - Quotes stand as straight ASCII, per the filed transcription.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, systematics, description, ecology,
#                 ranging, plate_589, society_589a, society_589b,
#                 plate_590, behaviour_590, reproduction_hamadryas,
#                 reproduction_other, status, plate_591
#   locator       "Nowak 1999, Papio account, pp. 588-591" on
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
    "PRIMATES; CERCOPITHECIDAE; Genus PAPIO Erxleben, 1777",
    "Baboons",
    "There are five species (Corbet 1978; Dandelot in Meester and Setzer 1977; Harrison and Bates 1991; Yalden, Largen, and Kock 1977): P. hamadryas (hamadryas baboon), upper Egypt, northeastern Sudan, eastern Ethiopia, northern Somalia, western Arabian Peninsula north to about 24\u00b0 N; P. anubis (olive baboon), savannah zone from Mali to Ethiopia and northern Tanzania, several mountainous areas in the Sahara Desert; P. papio (western baboon), Senegal, Gambia, Guinea; P. cynocephalus (yellow baboon), Angola, southern Zaire, Tanzania, Zambia, Malawi, northern Mozambique, Kenya, Somalia; P. ursinus (chacma baboon), southwestern Angola, southern Zambia, southern Mozambique, Namibia, Botswana, Zimbabwe, South Africa, Swaziland, Lesotho."
  ), collapse = "\n"),
  systematics = paste(c(
    "The authority for the name Papio sometimes is given as M\u00fcller, 1773. Mandrillus (see account thereof) sometimes is regarded as a subgenus of Papio. The ranges of the above five species are largely, if not entirely, allopatric, and it may be that all intergrade and are no more than subspecies of a single widespread species (De Vore and Hall 1965; Jolly 1993; Maples 1972; Thorington and Groves 1970). Groves (1989) indicated that the five taxa are strongly differentiated and that at least some might be specifically distinct, but subsequently (in Wilson and Reeder 1993) he recognized only the species P. hamadryas, with the other four included therein. Corbet and Hill (1991), Meester et al. (1986), and Napier and Napier (1985) treated all five as separate species. P. anubis and P. hamadryas have formed an apparently stable hybrid zone where their ranges meet in Ethiopia (Gabow 1975; Kummer, Goetz, and Angst 1970; Nagel 1971). Limited hybridization also evidently occurs between P. anubis and P. cynocephalus and between P. cynocephalus and P. ursinus, but a recent odontomorphometric analysis by Hayes, Freedman, and Oxnard (1990) indicates that all are valid species. In contrast, Jolly (1993) concluded that the degree of gene flow between the various populations implies that they should be called a single species. Jolly also questioned whether P. hamadryas ever occurred naturally in Egypt and suggested that the population in Arabia is the result of introduction by human agency within the last 4,000 years."
  ), collapse = "\n"),
  description = paste(c(
    "In P. hamadryas head and body length is 610\u2013762 mm and tail length is 382\u2013610 mm. One individual weighed 18 kg. Young animals are brown, becoming ashy gray with age; females retain the brown coat longer than the males. The heavy mane around the neck and shoulders of the older males is lacking in the younger males and in the females. In the other four species head and body length is 508\u20131,143 mm, tail length is 456\u2013711 mm, and weight is 14\u201341 kg. As with other baboons, the males are usually considerably larger than the females. The hair is rather coarse. The face and neck are thinly haired, but long hairs develop around the neck and shoulders in males. General coloration is olive brown in P. anubis, olive rufous in P. papio, yellowish in P. cynocephalus, and dark olive brown in P. ursinus. These four species lack the heavy mane of the hamadryas baboon and are not as brilliantly colored as Mandrillus."
  ), collapse = "\n"),
  ecology = paste(c(
    "Baboons inhabit open woodland, savannahs, grassland, and rocky hill country. All species are primarily diurnal and terrestrial but capable of climbing. If available, trees may be used for sleeping, but populations in Ethiopia and South Africa generally spend the night on the faces of cliffs (Davidge 1978; De Vore and Hall 1965; Kummer 1968). The mean daily distance traveled by P. cynocephalus, P. ursinus, and P. anubis is about 3\u20134 km (Altmann and Altmann 1970). They walk with an awkward swaggering gait and run in a \"rocking horse\" gallop. They are said to be good swimmers and to have excellent vision. All five species are omnivorous, taking a variety of vegetable matter but seeming to concentrate on whatever is easily available at a given time (De Vore and Hall 1965). During the dry season in Kenya, grass may make up 90 percent of the diet. On the coast of South Africa, mollusks, crabs, and other marine creatures are regularly eaten. Altmann and Altmann (1970) observed P. cynocephalus chasing and capturing hares (Lepus capensis) and digging out small fossorial mammals. Hamilton, Buskirk, and Buskirk (1978) found that when there were massive outbreaks of grasshoppers or scale insects P. ursinus ignored other food sources."
  ), collapse = "\n"),
  ranging = paste(c(
    "Wolfheim (1983) listed the following recorded population densities: P. anubis, 1.12\u201363.00/sq km; P. papio, 2\u201315/sq km; P. cynocephalus, 9.65\u201360.00/sq km; and P. ursinus, 2.31\u201343.2/sq km. These species reportedly have definite home ranges from which it is difficult to drive them. Group home range size is 2\u201340 sq km, though there may be smaller core areas where most time is spent. There is extensive or total overlap between the ranges of different groups and little evidence of territorial defense (Altmann and Altmann 1970; Chalmers 1973; Davidge 1978; De Vore and Hall 1965). P. hamadryas generally occurs at low densities, recorded at 1.8\u20133.4/sq km, and groups move across a considerable distance, 6.5\u201319.6 km, each day (Wolfheim 1983). The detailed studies of Kummer (1968) in Ethiopia demonstrate that P. hamadryas has developed a trilevel social organization enabling the species to adapt to an environment with (1) sparse food resources, thereby favoring dispersed, small groups; and (2) scarce sleeping sites, thereby favoring group concentration. The largest social unit is the \"troop,\" which comprises all the animals sleeping at a particular cliff. Troop size generally is 100 or more individuals, and one sleeping party of 750 animals was observed. In the morning the troops assemble above the cliffs and then move out in separate foraging \"bands\" of about 30\u201390 animals. The largest moving group seen had 494 baboons. Each band is composed of several single-male units, containing an adult male and 1\u20139 (usually 2\u20135) adult females with their young. Often the male leaders of two units will cooperate as a team, the younger individual initiating movement for both units and the older male bringing up"
  ), collapse = "\n"),
  plate_589 = paste(c(
    "Chacma baboon (Papio ursinus), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  society_589a = paste(c(
    "the rear and accepting or rejecting the indicated direction.",
    "All females live in single-male units, and young males or adult males with no unit to lead may either maintain a loose association with a unit or live alone. Of the various social groupings, the single-male unit has the most stable membership. In six such units studied from one to six months there was no change in the male leader. He consistently defends the same set of females from the advances of other males. If a female strays from a unit, the adult male will drive her back, though if she is in estrus, the male may force the entire unit to follow her.",
    "Of all the intragroup social activities, grooming takes up most of the adults' time. If two females simultaneously try to groom the adult male, they will soon begin to scream and fight until one withdraws. Aggressive displays by females seem always to be associated with winning the attention of the unit leader and are never directed against females of other units. Adult males sometimes fight one another for possession of females. Such fighting involves rapid fencing with open jaws and hitting out with hands, but there is almost never actual physical contact. Although the adult males of a given band seem to tolerate one another, there may be general conflicts between the males of different bands. When danger threatens, female P. hamadryas gather up their young and move along at a fast pace; males"
  ), collapse = "\n"),
  society_589b = paste(c(
    "usually lag behind, often turning around in threatening poses and uttering grunts and deep-throated sounds.",
    "Sigg et al. (1982) reported a significant fourth level of organization, the \"clan,\" between the band and the single-male unit. A clan is an association of interacting single-male units. Although young males may leave their natal unit, they always remain within their original clan. Females also usually transfer to a unit within the clan, though sometimes they switch clans and even bands. Age of departure from the natal unit is about 2 years in males and 3.5 years in females.",
    "Studies of P. cynocephalus, P. anubis, and P. ursinus in eastern and southern Africa indicate a somewhat different social structure (Altmann and Altmann 1970; De Vore and Hall 1965; Hall and De Vore 1965). Group size is about 8\u2013198, usually 30\u201360. These groups often contain several adults of each sex, though usually more females than males. There is no division into single-male units; rather, all the males compete for estrous females. The males form a dominance hierarchy, with the position of each animal depending on how well he fights and on his ability to form alliances with other males. Females have a less evident hierarchy, but several may sometimes join in aggression against others. Group movement is directed by the adult males, though females may walk in front. A young or"
  ), collapse = "\n"),
  plate_590 = paste(c(
    "Hamadryas baboons (Papio hamadryas), photo by Erik Parbst through Zoologisk Have, Copenhagen."
  ), collapse = "\n"),
  behaviour_590 = paste(c(
    "subadult male moves well ahead of the column and sounds an alarm bark in case of danger, whereupon an adult male will move forward to investigate. Numerous other vocalizations have been identified in these baboons.",
    "The differences in the social life of P. anubis and P. hamadryas have stimulated special interest in a zone of hybrids formed by these two species where their ranges meet along the Awash River in Ethiopia (Gabow 1975; Kummer, Goetz, and Angst 1970; Nagel 1971, 1973; Phillips-Conroy, Jolly, and Brett 1991). Since male P. anubis lack the ability to herd females, they are unable to control and mate with female P. hamadryas. Male P. hamadryas, however, can bring female P. anubis under their domination, and this process apparently was responsible for establishment of the hybrid zone. Male P. hamadryas have been observed to enter groups of P. anubis, establish \"harems\" therein, and sire young, though there is no evidence that they actually abduct females. The hybrid young are viable, but the zone has not expanded beyond 20 km, evidently because male offspring do not inherit the herding ability of their fathers. Mori and Belay (1990) reported another zone of extensive hybridization between P. anubis and P. hamadryas along the Wabi-Shebeli River, about 100 km south of the Awash."
  ), collapse = "\n"),
  reproduction_hamadryas = paste(c(
    "The following reproductive data on P. hamadryas were summarized by Kummer (1968): average estrous cycle, 30 days; gestation, 170\u201373 days; average lactation period, 239 days; and normally a single young. Breeding occurs throughout the year, but there are birth peaks in Ethiopia in May\u2013June and November\u2013December. The age of sexual maturity is 5 years in females and 7 years in males. Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed birth weights of 600\u2013900 grams and lactation periods of 6\u201315 months. According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a captive specimen of P. hamadryas lived 37 years and 6 months."
  ), collapse = "\n"),
  reproduction_other = paste(c(
    "In the other species of Papio there seems to be seasonal reproduction in some areas but not in others. In Kenya, births may occur at any time, but most take place from Oc-",
    "tober to December. The interbirth interval is at least 15 months, the gestation period is 6 months, and lactation lasts 6\u20138 months. There is usually a single young, rarely two. At first the young is carried clinging to the mother's breast, but it soon begins to ride on her back. Females have their first estrus at 3.5\u20134.0 years and reach full size and bear their first offspring at 5 years. Males are sexually mature at 5 years but are not fully developed and able to mate successfully until 7\u201310 years (De Vore and Hall 1965; Hall and De Vore 1965). A specimen of P. ursinus lived 45 years in captivity."
  ), collapse = "\n"),
  status = paste(c(
    "P. hamadryas was the sacred baboon of the ancient Egyptians and was often pictured on temples and monoliths as the attendant or representative of Thoth, the god of letters and the scribe of the gods. It was also mummified, entombed, and associated with sun worship. Today P. hamadryas is generally tolerated, and even actively fed, by people in Saudi Arabia, and a number of populations have become commensal in the vicinity of cities and garbage dumps (Biquand et al. 1992a, 1992b). This species reportedly has recently extended its range northward on the Arabian Peninsula in increased numbers, sometimes reaching pest proportions, with troops of up to 1,000 baboons moving freely through settled areas and showing little fear of people (Harrison and Bates 1991). P. hamadryas, however, has been exterminated in Egypt and reduced in numbers in some other areas. Irrigation projects in Ethiopia, home to 90 percent of the hamadryas population, have brought parts of its range under cultivation, led to conflicts with people, and often resulted in baboons' being killed or harassed (Lee, Thornback, and Bennett 1988). The other four species reportedly are more adaptable to human environmental disturbance; nonetheless, they are losing habitat to agricultural expansion in many areas. They become subject to organized extermination efforts when they turn to raiding crops, and they also are hunted for food and sport (Wolfheim 1983). All species are on appendix 2 of the CITES. P. hamadryas and P. papio are designated as near threatened by the IUCN."
  ), collapse = "\n"),
  plate_591 = paste(c(
    "Chacma baboons (Papio ursinus), photos by Ernest P. Walker."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Papio account, pp. 588-591",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Papio_snapshot.csv")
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
