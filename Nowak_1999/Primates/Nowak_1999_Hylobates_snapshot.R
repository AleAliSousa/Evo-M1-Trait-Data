# Nowak_1999_Hylobates_snapshot.R
#
# Snapshot for item Nowak_1999_Hylobates: the genus HYLOBATES account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 608-613 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Hylobates_pp608-613.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own structure -- "heading" (the order/family line, the genus heading,
# the common name, and the 11-species list in the four printed
# subgenera, all p. 608), "systematics" (p. 608: the three-genera
# paragraph, the allopatry paragraph, and the interbreeding
# paragraph), "description" (p. 608: the syndactylus and pooled
# other-species measurements with the diagnostic-features paragraph,
# the Prouty et al. subgenus characterisation, the Pongidae comparison,
# and the brachiation paragraph), "plate_609", "plate_610" and
# "plate_611" (the three plate captions at their printed positions),
# "ecology" (p. 611: the habitat paragraph, the social-structure
# paragraph, the group-density paragraph, the syndactylus groups
# paragraph, the day-range and diet paragraph, and the calls
# paragraph), "plate_612" (the siamang plate caption) and "status"
# (pp. 612-613: the census and conservation paragraph, split across
# the pp. 612-613 page turn mid-sentence, the two fragments standing
# as separate lines at their printed positions).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with en dashes
#   ("750\u2013900 mm", "440\u2013635 mm", "0.7 to 6.5 groups per sq km"), and the
#   en dashes stand as printed; comma thousands separators
#   ("228,000", "3,950,000") likewise.
# - Five spots in the p. 608 diagnostic-features paragraph were
#   unreadable in the page image and stand as "[illegible]" (colour
#   words only; no number is affected): one in the agilis features,
#   one in the lar features, and three in the leucogenys sentence.
#   They stand as transcribed and are not guessed at.
# - This account has NO reproduction paragraph: it prints no
#   gestation, litter-size, weaning, maturity or longevity figure
#   anywhere. Nothing of the kind stands in the blocks, and the
#   reader extracts none.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, systematics, description, plate_609,
#                 plate_610, plate_611, ecology, plate_612, status
#   locator       "Nowak 1999, Hylobates account, pp. 608-613" on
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
    "PRIMATES; Family HYLOBATIDAE; Genus",
    "HYLOBATES",
    "Illiger, 1811",
    "Gibbons, or Lesser Apes",
    "The single living genus, Hylobates, contains 4 subgenera and 11 species (Chivers 1977; Chivers and Gittins 1978; Corbet and Hill 1992; Geissmann 1994; Groves 1972b, 1984, 1993; Groves and Wang 1990; Haimoff et al. 1982; Ma and Wang 1986; Marshall 1981a; Marshall and Sugardjito 1986; Prouty et al. 1983):",
    "subgenus Nomascus Miller, 1933",
    "H. concolor (crested gibbon), southeastern China, Hainan, extreme northwestern corner of Laos east of Mekong River, northern Viet Nam northeast of Song Bo and Song Ma rivers; H. leucogenys, extreme southern Yunnan (southern China), northern Laos, northern Viet Nam southwest of the Song Bo and Song Ma rivers; H. gabriellae, southern Laos, eastern Cambodia, central and southern Viet Nam;",
    "subgenus Symphalangus (Gloger, 1841)",
    "H. syndactylus (siamang), Malay Peninsula, Sumatra;",
    "subgenus Bunopithecus Matthew and Granger, 1923",
    "H. hoolock (white-browed gibbon), eastern India, Bangladesh, Burma, Yunnan (southern China);",
    "subgenus Hylobates Illiger, 1811",
    "H. lar (white-handed gibbon), Malay Peninsula, southern Thailand, southern Burma, southwest Yunnan (southern China), northern and western Sumatra; H. pileatus (capped gibbon), southeastern Thailand, Cambodia, southwestern Laos; H. agilis (dark-handed gibbon), Malay Peninsula, Sumatra; H. moloch (silvery gibbon), Java; H. muelleri (gray gibbon), Borneo except southwest; H. klossii (Kloss's gibbon), Siberut, Sipura, Pagai, and other Mentawai Islands off western Sumatra."
  ), collapse = "\n"),
  systematics = paste(c(
    "This family often has been considered to include three genera: Hylobates, with 10 species; Symphalangus, with 1 species, syndactylus; and Nomascus, with 1 species, concolor. The classification given here, however, follows Creel and Preuschoft (1976) and Groves (1972) in considering all gibbons to constitute a single genus with 4 subgenera and 11 species. The subgeneric arrangement given here follows Groves (1972) except that klossii is separated from lar (in subgenus Hylobates). Creel and Preuschoft (1976) considered all gibbons to be in 1 genus and 1 subgenus. Groves (1989) placed Hylobates in two subgenera, Hylobates and Symphalangus, the former comprising Nomascus and Hylobates as here, and the latter containing only syndactylus. Chivers (1977) recognized 2 subgenera, Hylobates and Symphalangus, and 8 species, merging leucogenys, gabriellae, muelleri, and agilis into other species. Prouty et al. (1983) separated Bunopithecus as a distinct genus. Wilson and Reeder (1993) recognized 8 species, including concolor but not leucogenys, gabriellae, muelleri, or agilis.",
    "All of the above species are usually considered allopatric, although H. agilis and H. lar overlap in southern Thailand (Marshall and Sugardjito 1986) and H. agilis and H. muelleri may occur together in northwestern Borneo (Chivers 1977). Hybridization between species has been recorded in captivity, and there may be some hybrid zones between some of these species in the wild, though there is no evidence of massive introgression (Brockelman and Gittins 1984; Marshall and Sugardjito 1986).",
    "Species of subgenus Hylobates readily interbreed in captivity and produce fertile hybrids. Interspecific matings between members of different subgenera have also produced offspring, but those animals may be infertile. These observations are significant in considering the evolutionary relationships of the gibbons (Geissmann 1984)."
  ), collapse = "\n"),
  description = paste(c(
    "H. syndactylus is by far the largest species, with an arm-spread of as much as 1.5 meters. Its head and body length is 750\u2013900 mm, there is no tail, and weight is 8\u201313 kg. The coat is longer and less dense than in other species. The body and limbs are black, and there is a large gray or pink throat sac that is inflated during calls. This species also is distinguished from most other gibbons by a webbing uniting the second and third toes. In the other species head and body length is 440\u2013635 mm, there is no tail, and weight is usually 4\u20138 kg. Chivers and Gittins (1978) listed the following diagnostic features: H. concolor, spidery form, conical shape to crown, males black, females golden or gray brown; H. hoolock, longer hair than in species of subgenus Hylobates, males black with white eyebrows; H. klossii, both sexes completely black, like H. syndactylus, and sometimes with interdigital webbing, but much smaller, with shorter and denser hair; H. pileatus, males black with white hands and feet, females ash blond with black cap and chest; H. muelleri, coloration varied, from mouse gray to brown, chest darker; H. moloch, both sexes blue gray, chest darker; H. agilis, coloration varied, from very dark brown to light buff, often with reddish tinge, brows and cheeks, females [illegible] eyebrows; H. lar, coloration varied, from [illegible] to light buff, feet white. Groves and Wang (1990) added that in H. leucogenys the pelage is longer and coarser than in concolor, the [illegible] being some silvery hairs intermixed, [illegible] patches on the cheeks, the [illegible] tending to be more richly colored than those of H. concolor and having no conical tuft on the crown. Corbet and Hill (1992) indicated that the pelage of gabriellae is fine, like that of concolor, but the males have pinkish cheeks; the females have only a short crown patch. Many gibbons are almost white at birth and do not attain their final color until two to four years old.",
    "Prouty et al. (1983) characterized the four subgenera as follows: Nomascus, diploid chromosome number 52, late maturation color change in female, nasal bones flat, prominent laryngeal sac not in both sexes, male component of the \"great call\" vocalization concentrated at end; Symphalangus, diploid number 50, no late color change in female, nasal bones flat, prominent laryngeal sac in both sexes, male and female parts of great call interspersed; Bunopithecus, diploid number 38, late color change in female, nasal bones convex, no prominent laryngeal sac, male and female parts of great call interspersed; and Hylobates, diploid number 44, no late color change in female, nasal bones flat, no prominent laryngeal sac, male component of great call concentrated at end (unless call is solo).",
    "Gibbons resemble the Pongidae in lacking a tail, in having the same dental formula, but differ in their much smaller size, more slender form, relatively longer arms, longer canine teeth, and the presence of buttock pads. Gibbons do not have the pronounced sexual dimorphism in size of body, skull, or teeth found in the great apes, but, as noted above, several species of gibbons are sexually dichromatic. The thumb of Hylobates is unique among higher primates in having the basal part freed from the palm and extending from near the wrist, allowing a wide range of movement (Lekagul and McNeely 1977).",
    "Hylobates means \"dweller in the trees,\" and gibbons fully justify the name. They exceed all other animals in agility. They move primarily by brachiation, in which the long arms are extended above the head to suspend and propel the body. Gibbons do most of their traveling through the trees by swinging alternately from branch to branch, using the hands like hooks, not grasping the limb, and often making long swings, like leaps, in which neither arm supports them. By this method of rapid locomotion gibbons may cover 3 meters in a single swing. When traveling on a large limb or on the ground they usually walk upright, with their arms held high for balance. Gibbons can leap from branch to branch for a distance of 9 meters or more. Roonwal and Mohnot (1977) reported that hoolock can swim well, but Marshall and Sugardjito (1986) stated that gibbons do not swim, avoid open water, and do not walk long distances on the ground. These characteristics were factors in the speciation and largely allopatric distribution of gibbons."
  ), collapse = "\n"),
  plate_609 = paste(c(
    "Gibbon (Hylobates sp.), photo by Bernhard Grzimek. Inset: Hylobates agilis, photo from West Berlin Zoo (Gerhard Budich)."
  ), collapse = "\n"),
  plate_610 = paste(c(
    "White-handed gibbon (Hylobates lar), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  plate_611 = paste(c(
    "Crested gibbon (Hylobates concolor), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  ecology = paste(c(
    "Gibbons occur throughout the rainforests of southeastern Asia, the Malay Peninsula, and the East Indian Archipelago. Some species occur in deciduous and semi-deciduous monsoon forest, and some reach altitudes of 2,000 meters. Within their forest habitat they are highly selective, preferring the upper canopy, the tallest and most floristically diverse stands with large emergent trees, where they can use their highly specialized suspensory mode of locomotion (Chivers 1977; Gittins 1982; Marshall 1981a; Marshall and Sugardjito 1986). At night they sleep in the tree tops in a sitting position, huddled together in a family group (Lekagul and McNeely 1977; Roonwal and Mohnot 1977). Gibbons are active in the daytime and are largely frugivorous, but are also known to eat leaves, flowers, and insects, and to steal eggs and nestlings from nests (Chivers 1977; Lekagul and McNeely 1977; Marshall and Sugardjito 1986).",
    "The following account of social structure is based on the studies of Chivers (1972, 1974, 1977, 1984), Ellefson (1974), Tilson (1981), and Whitten (1982). All species of gibbons are monogamous. A mated adult pair and their offspring occupy a small, stable home range, most or all of which is defended as a territory. The usual group size observed is three or four individuals, but solitary animals are often seen. Apparently, the lone individuals are subadults that have been forced out of the family group and have not yet established a territory of their own.",
    "There is a density of 0.8 groups of H. syndactylus per sq km, and reported densities of the smaller species range from about 0.7 to 6.5 groups per sq km. Surprisingly, densities are highest in the drier and more seasonal forests of the northern part of the range of Hylobates, where there are usually at least 4 groups per sq km; on Sumatra, Java, and Borneo there tends to be only 2 per sq km, and where species are sympatric, as on the Malay Peninsula, there may be only 1 group of each species per sq km.",
    "Groups of H. syndactylus include up to three immature animals separated in age by two or three years. These groups are very cohesive, with the animals being an average of only eight meters apart during the day. Social bonds are reinforced by considerable mutual grooming. Departure of young siamangs from the group after they reach adolescence at around five or six years is brought about both by their motivation to mate and by the increasing intolerance of the adult pair. Young of both sexes begin to call and move separately from their parents and siblings after several years searching for a mate. Social behavior in H. lar is much the same, except that groups seem somewhat less cohesive and may include up to three offspring; subadult H. klossii may assist their offspring to obtain territories by accompanying them into unoccupied areas and intimidating potential rivals or by forcefully usurping land belonging to other families.",
    "At around 1600\u20131800 hours groups settle in a regularly used sleeping tree for the night (Chivers 1972, 1974, 1977). H. lar generally is seen higher in the trees than the siamang and moves faster and farther during the day. Srikosamatara (1984) listed the following mean distances (in meters) traveled per day: H. lar, 1,490; H. agilis, 1,150; H. muelleri, 890; H. klossii, 1,514; and H. pileatus, 833. About 50 percent of the diet of H. syndactylus consists of leaves, 40 percent is fruits, and the remainder consists of flowers, buds, and insects (Chivers 1977). The other species are mostly frugivorous but also eat leaves, other vegetable matter, a variety of insects, and perhaps eggs and small vertebrates. Raemaekers (1984) suggested that the difference in dietary requirements between H. syndactylus and the smaller gibbons has allowed sympatry but that the members of the latter group exclude one another geographically through resource competition.",
    "The calls or songs of gibbons have been the subject of considerable study, and pertinent information was summarized by Chivers and Gittins (1978). The vocalizations vary from one species to another, being valuable in identification, and also usually differ markedly between sexes. In some species males alone give a morning chorus, but group calls generally are composed of a duet between the male and female, with some accompaniment from their offspring. The female emits the longest and most distinctive sounds. The call of H. klossii is the most spectacular, with a long series of slowly ascending pure notes leading into a bubbling trill. In H. syndactylus there are alternate booms and barks, made louder by resonance across the greatly inflated throat sac. Cowlishaw (1992) hypothesized that the male-female duets are unrelated to pair bonding but are mainly for intimidation of neighbors, the female's song is associated strongly with territorial defense, the male's with keeping potential rivals away."
  ), collapse = "\n"),
  plate_612 = paste(c(
    "Siamang gibbon (Hylobates syndactylus), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  status = paste(c(
    "In his excellent summary, based on a variety of sources, Chivers (1977) listed the following estimated numbers: H. concolor (including H. leucogenys and H. gabriellae),",
    "228,000; H. syndactylus, 167,000; H. hoolock, 532,000; H. klossii, 84,000; H. pileatus, 100,000; H. muelleri, 1,825,000; H. agilis, 744,000; H. lar, 250,000; total, 3,950,000. He observed that while some species might remain numerous, present levels of logging and agriculture and of taking for food and commerce would lead within 15\u201320 years to the overall destruction of 80\u201390 percent of the then current gibbon populations, with the extinction of H. pileatus and possibly of H. klossii, and H. concolor. Brockelman and Chivers (1984) reported that the anticipated declines were being realized as forests were destroyed and opened to human access and that probably all species were headed eventually for relict status. Indeed, Kool (1992) thought that the habitat of H. moloch, of Java, had been reduced by 96 percent and that only 4,800 individuals survived, 1,800 of which were in protected areas. In peninsular Malaysia alone deforestation is resulting in an annual loss of 31,000 H. agilis and H. lar and 3,400 H. syndactylus (Chivers 1986). MacKinnon and MacKinnon (1987) provided the following revised estimates for some other species: H. concolor (including H. leucogenys and H. gabriellae), 131,000; H. syndactylus, 169,134; and H. pileatus, 33,600. More recently, however, Eames and Robson (1993) calculated that the total world population of H. concolor (including H. leucogenys and H. gabriellae) could be as low as 10,500\u201314,000. All species of Hylobates are listed as endangered by the USDI and are on appendix 1 of the CITES. The IUCN now classifies H. moloch as critically endangered and H. concolor (including H. leucogenys and H. gabriellae) as endangered and estimates the surviving number of mature individuals at fewer than 250 for the former and 2,500 for the latter. The IUCN also designates H. pileatus and H. klossii as vulnerable and H. lar, H. agilis, and H. muelleri as near threatened. Fossil evidence suggests that the Hylobatidae diverged from the Pongidae prior to the separation of the Pongidae and the Hominidae. Gibbonlike remains are known from the Oligocene and Miocene of Africa, the Miocene of Europe, and the Miocene, upper Pliocene, and Pleistocene of Asia. Possibly, however, the similarity of the earlier material represents parallel development rather than direct relationship (Chivers 1977; Fleagle 1984; Lekagul and McNeely 1977). The family Pliopithecidae of the Oligocene and Miocene sometimes is considered to have given rise to the Hylobatidae. Both Groves (1989) and Tyler (1991b) rejected that view but indicated that there are fossil genera from the same period in India and China that appear to be ancestral hylobatids."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Hylobates account, pp. 608-613",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Hylobates_snapshot.csv")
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
