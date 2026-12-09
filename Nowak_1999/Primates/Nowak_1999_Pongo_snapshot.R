# Nowak_1999_Pongo_snapshot.R
#
# Snapshot for item Nowak_1999_Pongo: the genus PONGO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 615-618 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Pongo_pp615-618.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIXTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 615:
# the order/family/genus line with the author line, and the common
# name), "taxonomy" (p. 615: the single-species paragraph),
# "description" (p. 615: the measurements, weights and morphology
# paragraph), "ecology" (p. 615: the field-studies, habitat and
# nesting paragraph), "tool_use" (p. 615: the tool-use paragraph),
# "locomotion" (p. 615: the movement paragraph), "feeding" (p. 615:
# the diet paragraph), "plate_616" (p. 616: the full-page plate's
# caption), "social_borneo" (p. 617: the Borneo social-organization
# paragraph, which OPENS MID-SENTENCE -- see below), "social_sumatra"
# (p. 617: the Sumatra social paragraph), "vocalizations" (p. 617:
# the vocalization paragraph), "reproduction" (p. 617: the
# reproductive-information and longevity paragraph), "status"
# (p. 617: the range-decline paragraph's first fragment, ending
# mid-word at the page turn with "envi-"), "plate_617" (the p. 617
# foot caption), "plate_618" (the p. 618 photo caption) and
# "status_618" (p. 618: the status paragraph's continuation,
# "ronmental disruption by people. ...", and the three closing
# paragraphs). The fragments stand in their own blocks at their
# printed positions, so no token is gained or lost (the Brachyteles
# split-paragraph precedent).
#
# Printed forms kept exactly as printed:
# - The Borneo social paragraph begins mid-sentence on p. 617
#   ("that the number of orangutans seen together averaged about
#   1.8. ..."): the beginning of that sentence does not stand on
#   p. 615 in the copy as viewed (the plate page intervenes), and
#   the fragment stands here exactly as printed, its opening
#   lowercase "that" untouched.
# - The head-body length is printed in METRES ("about 1.25-1.50
#   meters"); the reader converts to millimetres and documents the
#   conversion.
# - The gestation is printed "averages 245 (227-75) days": an
#   average with a compressed parenthetical range.
# - Ranges stand in the transcription with en dashes
#   ("1.25\u20131.50 meters", "30\u201350 kg", "2\u20136 sq km",
#   "227\u201375"), and the dashes stand as transcribed.
# - The nest caption at the top of p. 615 belongs to the preceding
#   Hominidae discussion and is NOT part of this account; it stands
#   in no block. No word or number in the account needed to be
#   marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology, tool_use,
#                 locomotion, feeding, plate_616, social_borneo,
#                 social_sumatra, vocalizations, reproduction,
#                 status, plate_617, plate_618, status_618
#   locator       "Nowak 1999, Pongo account, pp. 615-618" on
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
    "PRIMATES; PONGIDAE; Genus PONGO Lac\u00e9p\u00e8de, 1799",
    "Orangutan"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, P. pygmaeus, is now found only on the islands of Sumatra and Borneo. The two subspecies, P. p. abelii, of Sumatra, and P. p. pygmaeus, of Borneo, have many morphological and behavioral differences (Courtenay, Groves, and Andrews 1988; Groves 1986a; Groves and Holthius 1985). The population in southwestern Borneo may also warrant subspecific designation (Groves, Westwood, and Shea 1992). Pleistocene fossils from southern China, northern Viet Nam, Laos, and Java indicate that the genus once had a much greater distribution. Additional remains discovered in northern Viet Nam, as well as traditional beliefs in peninsular Malaysia, suggest that the orangutan still occurred on the mainland of Southeast Asia in early Recent times (Groves 1986; Groves and Holthius 1985; Kahlke 1973)."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is about 1.25\u20131.50 meters (according to D. P. Erdbrink, an unusually large male measured 1.80 meters) and the sitting height is about 0.70\u20130.90 meters. The arms, which reach to the ankles when the animal is erect, have a spread of about 2.25 meters. Rijksen (1978) estimated adult weight at 30\u201350 kg for females and 50\u201390 kg for males. Most of those that have survived in captivity have become fatter and heavier than those in the wild. Fooden and Izor (1983) reported full adult weight in captivity to average 65 kg for females and 144 kg for males and indicated that several of the latter had reached about 200 kg. Coloration is dark rufous or reddish brown. The hairy coat is rather thin and shaggy. The forehead is high, and the snout is bulging. The skull profile is more sloping than that of Pan and Gorilla, and the skull exhibits little of the brow ridging so prominent in those genera. Cheek pads are present in adults, especially in old males. These represent localized deposits of subcutaneous fat bound by connective tissue and covered by unmodified skin with scant and irregularly distributed hairs. The mouth projects and the lips are thin. The small ears are devoid of hair. The legs are short and relatively weak, but the hands and arms are powerful. According to Courtenay, Groves, and Andrews (1988), adult males from Sumatra are characterized by cheek pads that lie flat against the face, giving it a very wide appearance; the pads are thickly covered with hair, and there also is a pronounced beard. In males from Borneo the pads bulge outward and have little or no hair and the beard is short and scruffy."
  ), collapse = "\n"),
  ecology = paste(c(
    "A number of recent field studies have helped to clarify our understanding of Pongo (Horr 1975; MacKinnon 1971, 1973, 1974; Rijksen 1978; Rodman 1973, 1977, 1988). The orangutan appears to be well adapted to several different types of primary forest, ranging from swamps and other areas near sea level to mountainous forests at around 1,500 meters. The species is primarily arboreal and diurnal. It uses vegetation to construct a large platform nest in a tree, in which it sleeps at night. Usually a new nest is made for each night, but occasionally the same one is reused. Smaller nests may be made for rests during the day. The orangutan also shelters itself from rain and sun by holding leafy branches over its head or draping large leaves around its head and neck."
  ), collapse = "\n"),
  tool_use = paste(c(
    "According to van Schaik and van Hooff (1983), the use of tools is less developed in the orangutan than in the chimpanzee. Nevertheless, the orangutan does use sticks to remove insects from cracks and to open fruit, leaves as napkins and to keep its hands dry, and branches as umbrellas."
  ), collapse = "\n"),
  locomotion = paste(c(
    "Normal movements are slow, deliberate, and quadrupedal, the body being held in an almost horizontal position as the animal grasps branches with both hands and feet. The orangutan can also move in an erect posture along a branch, using the arms for balance. Brachiation is less common than in the gibbons. Although the orangutan frequently comes to the ground, it does not move on the ground as often as do chimpanzees and gorillas. According to Rijksen (1978), there is much variability among individuals in the mode and rate of locomotion."
  ), collapse = "\n"),
  feeding = paste(c(
    "The orangutan feeds mostly on fruit, but it is omnivorous. It also eats leaves, shoots, bark, insects, eggs, and small vertebrates. The amount of time spent feeding is about 6 hours per day, and the daily intake of food ranges from an estimated minimum of 200 grams to an estimated maximum of more than 3 kg per day. During periods of fruit shortage, the animal may travel long distances in search of food. The only reported killing and eating of another mammal was made when Sugardjito and Nurhuda (1981) observed a wild individual to consume a gibbon carcass."
  ), collapse = "\n"),
  plate_616 = paste(c(
    "Orangutan (Pongo pygmaeus), photo from New York Zoological Society. A. Adult male showing great width of face produced by deposits of tissue beneath the skin and heavy beard and mustache, photo by Bernhard Grzimek. B. Photo from San Diego Zoological Garden. C. Photo by Bernhard Grzimek."
  ), collapse = "\n"),
  social_borneo = paste(c(
    "that the number of orangutans seen together averaged about 1.8. Adult females, usually with dependent young, occupied overlapping home ranges of 0.65 sq km or less. Adult males were generally alone and used home ranges of about 2\u20136 sq km that overlapped the ranges of several other adult females. In Sabah (Malaysian Borneo) male home ranges also were reported to overlap one another, but in Kalimantan (Indonesian Borneo) these ranges were considered discrete. Although infrequent, contact between mature males invariably involved aggression or marked avoidance. Adult females, however, frequently paired and traveled and fed for up to three days. Several immature animals sometimes associated with one another or with an adult of either sex. Adults of opposite sex came together only for a brief period of courtship. For purposes of mating, males preferred fully adult females and females preferred dominant males. Choice of sexual partners was very much a prerogative of females, who could not be monopolized by a particular male, though \"rapes\" did occur."
  ), collapse = "\n"),
  social_sumatra = paste(c(
    "For Sumatra, MacKinnon (1973, 1974) reported a closer relationship than in Borneo among the various orangutans in a particular area. Although he thus recognized dispersed groups of up to 17 individuals apparently centered on the leadership of an adult male, he again found the number of animals seen together to average fewer than 2; adult males, however, were sometimes observed in the presence of females with young. Rijksen (1978), also working in Sumatra, determined group size to average only 1.47; adult females were usually accompanied by offspring, and adult males were usually solitary. Both sexes lived in home ranges of 2\u201310 sq km that overlapped considerably. Upon reaching adolescence, at about four or five years of age, young animals became increasingly independent of their mothers and formed small groups of their own. There also was temporary association of adults of either sex with immature individuals."
  ), collapse = "\n"),
  vocalizations = paste(c(
    "Rijksen (1978) described 13 vocalizations, and MacKinnon (1971) listed 15. The orangutan is generally quieter than other higher primates. The most notable sound is the long call of the adult male, a series of groans that may be heard up to 1 km away by a human, which probably serves as a spacing mechanism."
  ), collapse = "\n"),
  reproduction = paste(c(
    "The following reproductive information was taken largely from Graham (1988), MacKinnon (1971, 1974), Nadler (1988), Rijksen (1978), and Rodman (1988). The oestrous cycle of Pongo averages about 28 days, receptivity usually lasts 5\u20136 days, gestation averages 245 (227\u201375) days, and a single young is normal, but twins occur rarely. Mean birth weight is 1.56 kg for females and 1.93 kg for males when born singly (Fooden and Izor 1983). The young clings to the ventral surface of the female until it is nearly 1 year old and may still ride on the mother at 2.5 years. Weaning is completed at about 3.5 years. The interbirth interval is generally about 3\u20134 years but has been reported to be 8 years in an area subject to considerable human disturbance. Young individuals become increasingly independent of the mother after a second young is born but may still seek protection from the female until about 7\u20138 years. Physiological sexual maturity occurs at around 7 years in females and shortly thereafter in males; females, however, do not give birth in the wild until at least 12 years, and males do not attain full physical and social maturity, and hence reproductive capability, until 13\u201315 years or more. Young females generally remain in the vicinity of their birth, but males emigrate to other areas. According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a pair that died in 1976 and 1977, after 48 and 49 years, respectively, in captivity, were estimated to have been 58 and 59 years old. These two animals hold the known record longevity for nonhuman primates."
  ), collapse = "\n"),
  status = paste(c(
    "The range of the orangutan has been shrinking since the Pleistocene, largely because of excessive hunting and envi-"
  ), collapse = "\n"),
  plate_617 = paste(c(
    "Orangutan (Pongo pygmaeus), photo by Polly McCann."
  ), collapse = "\n"),
  plate_618 = paste(c(
    "Orangutan (Pongo pygmaeus), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  status_618 = paste(c(
    "ronmental disruption by people. Distribution in Sumatra has declined by 20\u201330 percent since 1935\u201338, and the species is now found only in the northern part of that island. Both MacKinnon (1971) and Rijksen (1978) suggested that the orangutan's arboreal mode of life and dispersed social organization were an adaptation to a solitary existence in the trees, where it could avoid predators and competitors. Other large primates (Papio, Mandrillus, Gorilla, Pan, Homo) are mainly terrestrial; their large size and terrestrial habits may have enabled them to survive in areas where orangutans could not. Pleistocene remains from China and Sumatra suggest some orangutans were considerably larger than those of today, possibly even exceeding gorillas in size. Galdikas (1988), however, considered the solitary nature of Pongo to result mainly from association of its large size and frugivorous diet and consequent competition at opportunistic food sources; she doubted Pleistocene orangutans had been terrestrial.",
    "The killing of the orangutan may have been stimulated in part by its resemblance to humans and may have served as an alternative to headhunting.",
    "Through much of the twentieth century a major threat to the orangutan was the collection of young animals, inevitably requiring the killing of the mother, for exhibition in zoos and circuses. The species has long been protected by laws, but it is still sometimes taken and exported illegally. Indeed, in the late 1980s as many as 1,000 young orangutans were being smuggled from Indonesia to Taiwan (Eudey 1991).",
    "By far the greatest current problem is the logging of the forests upon which the orangutan depends. Reports had circulated that fewer than 5,000 individuals survived, but apparently there are still more than that. MacKinnon (1986) calculated that there could be as many as 179,000 in the Indonesian portion of the range. Rijksen (1986), after considering the large amounts of unsuitable and destroyed habitat, estimated populations to number about 6,000 on Sumatra and 37,000 on Borneo. More recent and precise estimates are that Sumatra has about 11,700 sq km of remaining habitat with 9,200 orangutans and that Borneo has about 22,400 sq km of habitat with 10,282\u201315,546 animals; there are another 901 in captivity (Perkins 1993; Tilson and Eudey 1993). The orangutan is classified as vulnerable by the IUCN and as endangered by the USDI and is on appendix 1 of the CITES. Recent conservation efforts have included the live capture of individuals isolated by logging and their relocation to more suitable areas of forest (Andau, Hiong, and Sale 1994)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Pongo account, pp. 615-618",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Pongo_snapshot.csv")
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
