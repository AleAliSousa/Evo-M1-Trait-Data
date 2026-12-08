# Nowak_1999_Sus_snapshot.R
#
# Snapshot for item Nowak_1999_Sus: the genus SUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1054-1058 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Sus_pp1054-1058.md and this script
# embeds it verbatim. Line-break hyphenations were joined by the
# transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks. The account is a SINGLE
# genus-level account with NO per-species sections (unlike Bos): the
# blocks follow the account's own paragraph structure -- "heading"
# (the genus heading and the eight-species list), "taxonomy" (the
# Porcula / species-limits discussion), "morphology" (the measurement
# and mammae paragraph), "ecology" (the p. 1055 habitat / movement /
# home-range / density / social paragraph), "reproduction" (the
# p. 1057 breeding paragraph) and "status" (the hunting,
# domestication, feral-population and conservation text of
# pp. 1057-1058). Photo captions stand as their own lines at their
# printed positions: the p. 1055 caption closes the ecology block's
# opening, and the p. 1056 plate caption closes that block. Two
# paragraphs are split by page breaks and their fragments stand
# either side of the break in printed order: the morphology
# paragraph (split across pp. 1054-1055 mid-word, "pos-" / "terior")
# and the pygmy-hog status paragraph (split across pp. 1057-1058
# mid-sentence, inside the status block).
#
# Printed oddities kept exactly as printed:
# - The measurement paragraph gives S. salvanius separately and then
#   pools "the other seven species"; both sets stand verbatim.
# - Home ranges are printed in hectares, with a full stop after the
#   abbreviation in some sentences ("500-1,000 ha. for adult
#   females"); the reader carries them under HomeRange_ha, the
#   as-printed unit (the Bubalus precedent), with no conversion.
# - The birth weight is printed in grams ("about 500-1,500 grams");
#   the reader converts it to NeonateBodyMass_kg (0.5-1.5 kg) with
#   the gram wording preserved in value_as_printed.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators, as printed.
# - The printed list gives NO author/year per species: only the
#   genus heading ("SUS Linnaeus, 1758") carries author/year.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, morphology, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Sus account, pp. 1054-1058" on every row
#   section_text  the section's account text, verbatim, "\n" between lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-07, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "ARTIODACTYLA; SUIDAE; Genus SUS Linnaeus, 1758",
    "Pigs, Hogs, or Boars",
    "Groves and Grubb, Grubb and Groves, and the other authorities in Oliver (1993c) recognized eight species: S. scrofa (wild boar, or pig), originally found from southern Scandinavia to Portugal to southeastern Siberia to Viet Nam, from Morocco to Tunisia, in Britain, Ireland, Sri Lanka, Honshu, Shikoku, Kyushu, the Ryukyu Islands, Taiwan, Hainan, Malay Peninsula and certain nearby islands, Riau Archipelago, Sumatra, Java, Bali, Lombok, Sumbawa, and Komodo (populations of northeastern Africa, Corsica, Sardinia, and Andaman Islands probably resulted from human introduction); S. salvanius (pygmy hog), southern Nepal and Bhutan and adjacent parts of northeastern India, possibly northern Bangladesh; S. bucculentus (Viet Nam warty pig), formerly known only by two specimens collected in late nineteenth century in southern Viet Nam but reported by Schaller and Vrba (1996, citing C. P. Groves et al.) to have been rediscovered in Laos in 1995; S. verrucosus (Javan warty pig), Java and nearby islands of Madura and Bawean; S. barbatus (bearded pig), Malay Peninsula, Riau Archipelago, Sumatra, Bangka, Borneo and Karimata Island to the south, Sibutu and Tawitawi islands in Sulu Archipelago, Balabac and Palawan and Calamian Islands in the western Philippines; S. philippensis (Philippine warty pig), Luzon, Mindoro, Catanduanes, Samar, Biliran, Leyte, Bohol, Mindanao, Basilan, Jolo, and possibly Sibuyan islands in the Philippines; S. cebifrons (Visayan warty pig), apparently occurred originally on Masbate, Panay, Guimaras, Negros, Cebu, and Siquijor islands in the central Philippines; S. celebensis (Sulawesi warty pig), indigenous to Sulawesi and Togian Islands and nearby small islands of Peleng, Buton, Muna, Lembeh, and Salayer."
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The species S. salvanius often has been placed in a separate genus or subgenus, Porcula Hodgson, 1847, and Ghosh (1988) continued to support generic distinction. However, Corbet and Hill (1992) and Groves and Grubb (in Oliver 1993c) indicated that the distinguishing features of S. salvanius are largely correlated with reduction in body size and that cranial, dental, and karyological characters suggest a close relationship to S. scrofa. Corbet and Hill (1992) recognized S. domesticus, the domestic pig, as a species separate from S. scrofa, noting that there is little interbreeding between the two in most of the region where they are sympatric. They also pointed out that numerous populations of S. scrofa probably were involved in the origin of S. domesticus and that in some areas wild and domestic forms can not be distinguished; such a situation generally would indicate conspecificity. Grubb (in Wilson and Reeder 1993) listed two additional species, S. heureni (or S. floresianus), of Flores, and S. timoriensis, of Timor, but Groves and Grubb (in Oliver 1993c) indicated that those and certain other named forms from eastern Indonesia are actually descendants of domesticated S. celebensis, sometimes involving hybridization with S. scrofa. Hybridization and production of fertile offspring also has been reported for captive S. scrofa and S. barbatus, and a wild hybrid of S. scrofa and S. verrucosus was identified recently on Java (Blouch and Groves 1990). Corbet and Hill (1992) included S. heureni in S. celebensis, S. timoriensis in S. scrofa, S. bucculentus in S. verrucosus, and S. philippensis and S. cebifrons in S. barbatus. Recent studies of chromosomes support the arrangement of species as listed above (Bosma, De Haan, and Macdonald 1991; Bosma et al. 1991; Oliver 1992a, 1992b, 1993c). Some questions remain about the precise distribution of the three Philippine species, especially on the central islands."
  ), collapse = "\n"),
  morphology = paste(c(
    "In S. salvanius head-body length is 500\u2013710 mm, tail length is about 30 mm, shoulder height is 250\u2013300 mm, weight is 6.6\u20139.7 kg. In the other seven species head-body length is 900\u20131,800 mm, tail length is about 300 mm, shoulder height is 550\u20131,100 mm, weight is 40\u2013350 kg. Some domestic breeds of S. scrofa may attain a weight of 450 kg (Grzimek 1975). Males usually are larger than females. Coloration of wild forms is dark gray, black or brown. The body is covered with stiff bristles and usually some finer fur, but the pelage often is quite scant and the tail is only lightly covered with short hairs. Many individuals have side whiskers and a mane on the nape. The young are striped. Hogs have four continually growing tusks, two in each jaw. There are three pairs of mammae in female S. salvanius and usually six pairs in females of the other species. Groves and Grubb (in Oliver 1993c) divided Sus into the two \"non-warty\" species S. scrofa and S. salvanius and the six \"warty\" species. In addition to lack of facial warts, S. scrofa and S. salvanius are characterized by the inferior surface of the male's lower canine being narrower than the posterior surface, the female's canines being like small versions of the male's, and the preorbital fossa being shallow with sloping borders. In the six warty species males typically develop three pairs of facial warts, and the inferior surface of the male's lower canine is broader than the pos-",
    "terior surface, the canines of the female are diminutive and tend to point simply down (if the upper tooth) or up (if the lower), the preorbital fossa is always deeply excavated, with overhanging, shelflike borders."
  ), collapse = "\n"),
  ecology = paste(c(
    "European wild hog (Sus scrofa), photo by Ernest P. Walker and William J. Schaldach, Jr.",
    "Pigs live in many kinds of habitat but generally where there is some vegetation for cover. They are most plentiful in oak forests and in the reedbeds of Asia; major limiting factor is thought to be snow depths greater than about 40\u201350 cm, which make travel and searching for food difficult (Groves 1981a). Individuals construct crude shelters by cutting grass and spreading it over a given area. They crawl under the grass and then raise themselves to lift the grass mat, which then attaches to uncut grass and forms a canopy. They wallow in mud for hours when they have the opportunity. They are swift runners and good, strong swimmers. Activity is mainly nocturnal and crepuscular. The omnivorous diet includes fungi, tubers, bulbs, green vegetation, grains, nuts, cultivated crops, invertebrates, small vertebrates, and carrion. On the Malay Peninsula, Sumatra, and Borneo S. barbatus sometimes moves hundreds of kilometers in the course of a year in response to seasonal fruiting within the forests (Caldecott, Blouch, and Macdonald in Oliver 1993c). They may also travel a great distance during a single night in search of food. Radio-tracking studies of S. scrofa in France, as cited by Oliver, Brisbin, and Takahashi (in Oliver 1993c), indicate nightly movement of 2\u201315 km within an area of 20\u2013150 ha. However, estimated home range over a period of 2\u20133 months is 500\u20131,000 ha. for adult females and 1,000\u20132,000 ha. for adult males. In a study of feral S. scrofa in coastal South Carolina, Wood and Brenneman (1980) found a population density of 10\u201320/sq km and an average annual home range of 226 ha. for males and 181 ha. for females. In a nearby area Kurz and Marchinton (1972) determined home range to average about 400 ha. and seldom observed groups of more than 3 individuals. Off the West Coast, on Santa Catalina, Baber and Coblentz (1986) found densities of 21\u201334 feral pigs per sq km and mean home ranges of around 200 ha. for males and 100 ha. for females. Singer (1981) listed densities of about 8\u20139/sq km in Great Smoky Mountains National Park and around 1\u201330/sq km in various parts of Europe. In the Old World S. scrofa has been seen in herds, or \"sounders,\" of more than 100, though average size seems to be about 20 (Lekagul and McNeely 1977). According to Fradrich (1974), in both feral S. scrofa the basic social unit is the female and her litter. After the young are weaned two or more families may come together. This association remains stable until the beginning of the next mating season, when the previously solitary adult males join in fighting over the females. A male usually wins control of 1\u20133 females but sometimes obtains as many as 8. After mating, the males depart. Observations of boars by Dardaillon (1988) indicate that a sounder is basically a nursery unit; a near-term female separates from her group, but within a few weeks of giving birth she reassociates, first with other lactating mothers and then with young of the previous year. Barrette (1986) reported that conflicts between pigs begin with two animals' walking parallel and edging closer and closer until their shoulders touch and shoving begins. They then sometimes rear up, lean against each other, and attempt to knock each other off balance. Finally, if neither yields, they turn and begin to thrust with mouths open and tusks bared. The largest groups of S. verrucosus comprise only 4\u20136 individuals, and apparently families do not band together (Blouch in Oliver 1993c). In S. barbatus, however, bands do form, and sometimes hundreds of individuals join for the annual migrations (Caldecott, Blouch, and Macdonald in Oliver 1993c).",
    "A. European wild boars (Sus scrofa), mother and young, photo by Eric Parbst through Zoologisk Have, Copenhagen. B. Domestic hog (S. scrofa), photo by Roy Pinney."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Breeding occurs throughout the year in the tropics, but births peak shortly before or just after the rains. In temperate regions the young are born in the spring. Females have an estrous cycle of about 21 days, are receptive for 2\u20133 days, and generally produce one litter annually. The gestation period is 100\u2013140 days. Birth weight is about 500\u20131,500 grams. The number of young per litter is 1\u201312, usually 4\u20138. Unlike the young of most ungulates, piglets are born in a nest and remain there following birth. They are weaned after about 3\u20134 months and may leave the mother prior to birth of the next litter, but young females often remain longer. Sexual maturity may be attained by as early as 8\u201310 months, but females usually do not mate until around 18 months. Males generally are not able to compete successfully for mating privileges until they reach full size, at around 5 years (Fradrich 1974; Grzimek 1975; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Henry 1968; Lekagul and McNeely 1977). Average longevity is about 10 years, but some pigs have lived as long as 27 years."
  ), collapse = "\n"),
  status = paste(c(
    "Wild pigs have been extensively hunted by people for use as food, for sport, and because they sometimes are destructive to crops. Their size and sharp tusks make them potentially dangerous antagonists, but they usually do not attack unless molested. Wild S. scrofa was exterminated long ago in many parts of its original range, including the British Isles and Scandinavia, but has been reintroduced in the latter region (Lever 1985). Elsewhere its status varies, though S. scrofa has remained more common than other large game mammals in much of southern and eastern Asia (Oliver, Brisbin, and Takahashi in Oliver 1993c). In the period 1965\u201375 there was a dramatic increase in wild boar populations across Europe, with numbers being taken by hunters approximately doubling and reaching 100,000 per year in Russia; subsequently populations have stabilized (S\u00e1ez-Royuela and Teller\u00eda 1986). Wild boars also have been deliberately released by human agency, mainly for purposes of sport hunting, in certain other parts of the world. It is sometimes difficult, however, to determine whether free-ranging pigs in these areas represent originally wild stock or are descendants of domestic animals (Corbet 1978; Grzimek 1975; Laurie and Hill 1954; Wood and Barrett 1979). An ancient introduction of primitive domestic stock probably is responsible for existing free-ranging pigs on Corsica and Sardinia and for populations that disappeared about 1900 from Egypt and other parts of northeastern Africa (Groves and Grubb in Oliver 1993c). Escaped or deliberately released domestic pigs certainly have formed large feral populations in many regions, including Central and South America, West Indies, Australia, New Zealand, Indonesia, Andaman and Nicobar islands, New Guinea (but see below), Hawaii, Galapagos, and many other oceanic islands (Lever 1985; Oliver 1984; Oliver and Brisbin in Oliver 1993c). The largest numbers, perhaps 5\u201315 million, are in Australia (Hone 1990). Pigs generally are considered detrimental in these areas, especially on islands, where they have been responsible for destruction of many species of native animals and plants through either direct predation or habitat disruption. Pavlov (in Strahan 1983) referred to the feral pig as the most significant mammalian pest of agriculture in Australia and as a reservoir of many diseases.",
    "According to Oliver et al. (in Oliver 1993c), remains of domestic S. scrofa have been found in association with the earliest permanent human settlements, dating from about 8,500 years ago, in Greece and southwestern Asia. Domestication may have occurred even earlier in eastern Asia, though it is doubtful that it took place as long ago as 12,000 years, as sometimes has been suggested. Lekagul and McNeely (1977) noted that pigs are valuable to agricultural economies because they mature sooner than other domestic ungulates, have larger litters, and can feed on human refuse. They thus have contributed to the spread of human populations to New Guinea and the Pacific islands. About 875 million domestic pigs are now maintained throughout the world (FAO 1995). Of the 481 breeds and varieties of pigs known to have been developed, 126 are thought to have become extinct within the last 100 years and another 47 are considered rare (Hall and Ruane 1993). Nearly half of the known breeds, and most of those that are rare or extinct, are European. Several rare British breeds now are the subject of conservation efforts (Hall 1989). Much of the culture of the native peoples of the East Indies and Melanesia was based on the utilization and trading of domestic and feral pigs, though this association is in decline and many of the ancient breeds of the region are disappearing through genetic swamping, overhunting, or habitat destruction (Oliver et al. in Oliver 1993c). Certain feral populations, while resulting from human introduction, are of such ancient origin and have attained such local cultural significance that their current threatened state is of conservation concern. Such include populations of S. scrofa on Andaman and Nicobar islands and a highly modified dwarf form of S. celebensis on Simeulue Island off northwestern Sumatra (Oliver and Brisbin in Oliver 1993c).",
    "The first pigs in the United States were those brought by the Polynesians to Hawaii around A.D. 1000 and those introduced by the Spanish to the Southeast in the early sixteenth century. Several valuable farm breeds of S. scrofa were developed in the United States, but large feral populations also became established. European wild boars were introduced in several places for purposes of sport hunting, and these interbred with feral animals already present. Free-ranging pigs, estimated to number 500,000\u20132,000,000, now occur from Texas to Florida and the Carolinas, in West Virginia and New Hampshire, throughout California, on eight of the major Hawaiian islands, and on Puerto Rico and the Virgin Islands. They are valued as game animals in some areas, and more than 100,000 are taken annually by sport hunters. Many persons, however, consider feral pigs to be detrimental to agriculture, forestry, and native wildlife (Mayer and Brisbin 1991; Singer 1981; Wood and Barrett 1979).",
    "A distinct dwarf population of S. scrofa has existed in isolation for about 400 years on Ossabaw Island, off the coast of Georgia, and Oliver and Brisbin (in Oliver 1993c) expressed interest in its preservation. Groves (1981a) determined that some of the feral and domestic pigs of the East Indies are not S. scrofa but S. celebensis. He hypothesized that S. celebensis was initially domesticated on Sulawesi and then brought to the Moluccas, Flores, Timor, and some nearby small islands. In addition, feral pig populations of New Guinea, Seram, and some small islands in the Moluccas, which are to a large extent genetically continuous with domestic pig populations of the region, appear to have resulted from hybridization between introduced stocks of S. celebensis and S. scrofa. Macdonald (in Oliver 1993c) noted that although such interbreeding is a potentially serious threat to S. celebensis, the species remains abundant through much of its range.",
    "The pygmy hog (S. salvanius) is classified as critically endangered by IUCN, is listed as endangered by the USDI, and is on appendix I of CITES. Its range now appears to be restricted mainly to two protected reserves in northwestern Assam, where an estimated 100\u2013150 individuals survive in remnant tall grasslands. It has declined",
    "mainly because of the modification and usurpation of its limited habitat by people. It is protected by law in India but is illegally hunted there, and even the reserves where it survives have been subject to serious political unrest and disturbance (Oliver and Roy in Oliver 1993c).",
    "The Visayan warty pig (S. cebifrons), also designated as critically endangered by the IUCN and formerly found throughout the central Philippine archipelago, has become uncommon through human destruction of most of its rain-forest habitat and excessive hunting (Cox 1987). It now is known to survive only in a few small, isolated areas on Negros and Panay islands, where intensive hunting continues (Oliver, Cox, and Groves in Oliver 1993c). The same problems are affecting the more widespread S. philippensis, which is designated as near threatened by the IUCN, and were thought to have led to the extinction of the Javan pig (S. verrucosus), which is restricted to a region having one of the world's densest human populations. A recent survey showed that it still survives in several parts of Java but that it is jeopardized not only by human persecution but also by hybridization with the more numerous S. scrofa (Blouch 1988). The population on the large neighboring island of Madura does appear to have been extirpated, though the subspecies blouchi on the small island of Bawean persists (Blouch in Oliver 1993c). IUCN now classifies S. verrucosus as endangered and the related S. bucculentus as extinct, but the latter reportedly was rediscovered in Laos in 1995 (see above). IUCN also now designates S. scrofa riukiuanus, of the Ryukyu Islands, as vulnerable, S. barbatus ahoenobarbus, of Palawan, S. b. oi, of the Malay Peninsula, Riau Archipelago, Sumatra, and Bangka, as near threatened. Oliver (1984) indicated that S. b. oi is jeopardized through illegal importation of pork to Singapore, while the main threat to S. scrofa riukiuanus is excessive hunting for local consumption. He noted that the latter is a true endemic wild pig, not an introduced feral population as sometimes claimed. Oliver, Brisbin, and Takahashi (in Oliver 1993c) reported that this subspecies continues to decline rapidly because of market hunting, government persecution as a supposed agricultural pest, and disease transmitted from and interbreeding with domestic pigs."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Sus account, pp. 1054-1058",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Sus_snapshot.csv")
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
