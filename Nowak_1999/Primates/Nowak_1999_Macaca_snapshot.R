# Nowak_1999_Macaca_snapshot.R
#
# Snapshot for item Nowak_1999_Macaca: the genus MACACA account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 580-588 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Macaca_pp580-588.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber, except where a word is split across a page turn
# with plate pages intervening (see below). Running heads are not part
# of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own paragraph structure -- "heading" (the order/family line, the
# genus heading, the common name, the 20-species list in five species
# groups, the systematics paragraph, and the smallest-species paragraph
# that breaks off mid-sentence at the foot of p. 580), "plate_581" (the
# p. 581 plate caption), "description" (p. 582: the tail-length
# paragraph, the Barbary ape caption, the pelage paragraph, the
# distribution paragraph, and the urban paragraph that breaks off
# mid-word at the foot of p. 582), "ecology" (p. 583: the continuation
# of the urban paragraph, the tonkeana caption, the troop and
# home-range paragraph, the population-density paragraph, and the
# reproduction paragraph that breaks off mid-sentence at the foot of
# p. 583), "plates_584_585" (the two plate captions of pp. 584-585),
# "reproduction" (p. 586: the Koford caption, the continuation of the
# reproduction paragraph, the sexual-maturity paragraph, the life-span
# paragraph, and the displaced "performing monkey" sentence that
# follows it) and "status" (pp. 587-588: medical research, food and
# pests, the Gibraltar population, the two threatened-status
# paragraphs, and the closing introductions paragraph, split across
# the pp. 587-588 page turn mid-sentence).
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("367-528 mm", "0.2-22.0 sq km", "28-34 days"), and the hyphens
#   stand as printed; comma thousands separators ("4,000 meters",
#   "25,000-35,000") likewise.
# - Two sentences break across page turns: the smallest-species
#   paragraph ends p. 580 with "Males generally about" and resumes on
#   p. 582 with "50 percent heavier than females."; and the urban
#   paragraph ends p. 582 mid-word ("and M. fascic-") and resumes on
#   p. 583 ("ularis--are rare or absent..."), the em dash standing as
#   transcribed. The fragments stand in their own blocks at their
#   printed positions, with the plate blocks between them.
# - The reproduction paragraph likewise breaks at the foot of p. 583
#   ("receptivity being signaled") and resumes on p. 586 ("by swelling
#   and reddening..."), across the two plate pages; and the medical
#   research paragraph breaks mid-word across the pp. 587-588 page
#   turn ("de-" / "velopment"), the fragments standing as separate
#   lines within the status block, as transcribed.
# - The displaced sentence on p. 586 ("The performing monkey of
#   southern India, group size is about 7-76, and home range size is
#   about 0.2-5.2 sq km (Fooden 1988).") stands at its printed
#   position, immediately after the life-span paragraph; it names no
#   species. See the reader and README for how it is carried.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, plate_581, description, ecology,
#                 plates_584_585, reproduction, status
#   locator       "Nowak 1999, Macaca account, pp. 580-588" on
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
    "PRIMATES; CERCOPITHECIDAE; Genus MACACA Lac\u00e9p\u00e8de, 1799",
    "Macaques",
    "There are 20 species in 5 species groups (Corbet 1978; Corbet and Hill 1992; Cronin, Cann, and Sarich 1980; Delson 1980; Ellerman and Morrison-Scott 1966; Eudey 1987; Fa 1989; Fooden 1969, 1971, 1975, 1976b, 1988, 1989, 1990, 1991b; Fooden, Mahabal, and Saha 1981; Fooden et al. 1985, 1994; Groves 1980c; Lekagul and McNeely 1977; MacKinnon 1986; Tan 1985):",
    "sylvanus group",
    "M. sylvanus (Barbary ape), northern Africa, possibly introduced population at Gibraltar, extreme southern Spain;",
    "silenus group",
    "M. silenus (liontail macaque), southwestern peninsular India; M. nemestrina (pigtail macaque), Assam, Burma, southern Yunnan, Thailand, Indochina, Malay Peninsula, Sumatra, Bangka, Borneo and some small nearby islands; M. pagensis, Mentawai Islands off western Sumatra; M. tonkeana, central Sulawesi and nearby Togian Islands; M. hecki, western part of northern peninsula of Sulawesi; M. maura, southwestern peninsula of Sulawesi; M. ochreata, southeastern peninsula of Sulawesi; M. brunnescens, Muna and Butung islands off southeastern peninsula of Sulawesi; M. nigra (Celebes ape), eastern part of northeastern peninsula of Sulawesi; M. nigrescens, central part of northeastern peninsula of Sulawesi;",
    "fascicularis group",
    "M. fascicularis (crab-eating macaque), southeastern Burma, southern Thailand and Indochina, Malay Peninsula, Nicobar Islands, Sumatra, Java, Borneo, throughout the Philippines, Lesser Sunda Islands as far east as Timor, but not Sulawesi; M. mulatta (rhesus monkey), eastern Afghanistan and possibly formerly southeastern Pakistan, through much of India and Nepal, to northeastern China, Indochina, and Hainan; M. cyclopis, Taiwan; M. fuscata (Japanese macaque), Honshu, Shikoku, Kyushu, Yakushima;",
    "sinica group",
    "M. sinica (toque macaque), Sri Lanka; M. radiata (bonnet macaque), peninsular India; M. assamensis, mountainous areas from Nepal and Bangladesh to northern Indochina and western Thailand; M. thibetana (P\u00e8re David's stump-tailed macaque), Sichuan to Fujian and Guangxi provinces in southeastern China;",
    "arctoides group",
    "M. arctoides (stump-tailed macaque), Brahmaputra River of northeastern India to Guangxi (southeastern China), Viet Nam, and northern Malay Peninsula.",
    "Fooden (1976b) combined the sylvanus and silenus groups, and Delson (1980) thought that M. arctoides belonged in the sinica group. Bernstein and Gordon (1980) and Fa (1989) reported that many species of Macaca are capable of interbreeding and producing offspring no less fertile than the parents. Groves (in Wilson and Reeder 1993) and Corbet and Hill (1992) included M. pagensis in M. nemestrina, though the latter authorities noted its distinctiveness and thought that it might warrant specific status. There is substantial disagreement regarding the systematic situation on Sulawesi, with some authorities recognizing a single intergrading species and others dividing the various species into groups or subgenera (Fa 1989). Most recent workers have followed either Fooden (1976b), who recognized the seven Sulawesian species listed above, or Groves (1980c), who on the basis of evident interbreeding between certain populations considered M. nigrescens a subspecies of M. nigra, M. hecki a subspecies of M. tonkeana, and M. brunnescens a subspecies of M. ochreata. A recent series of more detailed investigations have suggested that although there is gene flow between the species of Sulawesi along most lines where their ranges meet, such interaction is more indicative of sporadic hybridization between normally separate species than of total intergradation between subspecies (Camperio Ciani et al. 1989; Watanabe, Lapasere, and Tantu 1991; Watanabe and Matsumura 1991; Watanabe et al. 1991).",
    "The smallest species, M. sinica, has a head and body length of 367-528 mm and weighs about 2.5-6.1 kg (Fooden 1979). Other species reach up to 764 mm in head and body length and 18 kg in weight. Males generally about"
  ), collapse = "\n"),
  plate_581 = paste(c(
    "A. Rhesus macaque (Macaca mulatta); B. Pigtail macaque (M. nemestrina); C. Barbary ape (M. sylvanus); D. Crab-eating macaque (M. fascicularis) with left cheek pouch filled; E. Liontail macaque (M. silenus), photos by Ernest P. Walker. F. Japanese macaques (M. fuscata), photo from U.S. National Zoological Park."
  ), collapse = "\n"),
  description = paste(c(
    "50 percent heavier than females. In M. sylvanus there is no tail, and in the following species the tail length ranges from only about 10 mm to approximately 20 percent of the head and body length: M. arctoides, M. maura, M. nigra, M. nigrescens, M. ochreata, M. pagensis, M. thibetana, and M. tonkeana. In the remaining species the tail length is equal to at least 25 percent of the head and body length. In M. sinica the tail generally is longer than the head and body (Fooden 1976b, 1979).",
    "Barbary ape (Macaca sylvanus), photo by Russell A. Mittermeier.",
    "The pelage generally is medium to long, but the color and pattern of markings vary. In M. fuscata the face is red, and in M. nigra it is black. In M. cyclopis the tail is carried erect and curled over the back (Fooden 1979). Adult males have large canine teeth. All species have cheek pouches, and males have paired scrotal sacs.",
    "Macaques occur from Morocco and Algeria in the west, through most of central and southern Asia, to Japan and the Philippines in the east and to Sulawesi and Timor in the southeast. Most species occur in tropical or subtropical regions, but M. sylvanus occurs in temperate North Africa, M. fuscata in snowy northern Japan, and M. mulatta and M. thibetana at elevations as high as 4,000 meters in the Himalayas (Fooden 1976b). The macaques inhabit a variety of tropical and subtropical forests, woodlands, and rocky country, but now have been restricted in distribution by heavy loss of habitat and by intensive human activity. In spite of the fact that these monkeys were once widespread in India, Southwick and Siddiqi (1977) noted that the distributions of many Indian species are now rather localized and spotty. M. mulatta is the most widely distributed species in India, and M. fascicularis in Southeast Asia.",
    "All macaques are primarily diurnal. The species for which information is available feed on the ground and in trees and are omnivorous. The diet includes leaves, fruits, seeds, and flowers, and some insects and other invertebrates and small vertebrates. M. fuscata, however, spends about 75 percent of its time on the ground (Fooden 1976b), and M. nigra spends less than 1 percent of its time in trees (Sugiyama and Koman 1992). M. sylvanus spends more than 97 percent of its time on the ground (Deag 1977).",
    "M. sylvanus is the only macaque that is active at night to any extent, and it is also unique in not having a tail and in having a prolonged period of infant dependency (Taub 1984). More than half of the rhesus monkeys in the northern Indian state of Uttar Pradesh actually live in cities, spending much of their time on rooftops and in streets, where they are fed by the people (Southwick and Siddiqi 1977). Similarly, M. fascicularis is common in cities and in residential, agricultural, and commercial areas in Thailand (Fooden 1995). About 600-700 M. sinica live in the center of the city of Colombo in Sri Lanka (Dittus 1977a). At least 11 troops of M. mulatta, comprising more than 700 animals, occupy an area of less than 4 ha. within urban Calcutta (Southwick and Siddiqi 1977). M. fuscata in Japan is often near people and is regularly fed by visitors, and the species uses hot springs.",
    "The other three mainland species\u2014M. mulatta, M. radiata, and M. fascic-"
  ), collapse = "\n"),
  ecology = paste(c(
    "ularis\u2014are rare or absent in broad-leaved evergreen forest but widely distributed in secondary, deciduous, coniferous, riverine, and mangrove forests and disturbed habitats. They are not sympatric, M. mulatta being subtropical and the other two tropical.",
    "Macaque (Macaca tonkeana), photo by Russell A. Mittermeier.",
    "Macaques are gregarious and live in troops whose size varies from about 10 to 100 individuals. Home ranges are known for several species: M. fuscata, 0.2-22.0 sq km (Furuya 1969); M. mulatta, 0.1-5.6 sq km (Lindburg 1971); M. radiata, 0.4-5.2 sq km (Sugiyama 1971); M. sinica, 0.2-3.6 sq km (Dittus 1977b); M. arctoides, 0.5-3.9 sq km (Fooden 1988); and M. silenus, 0.2-2.3 sq km (Green and Minkowski 1977). These troops contain about 7-76 adult females, but the number of adult males is considerably smaller. The social organization of M. mulatta has been studied in detail. The adult males in a troop of M. mulatta may number about 5-15, though only 2-4 are \"high-ranking,\" with the rest being subordinates. Generally, the dominant males form a stable hierarchy that is maintained by mutual displays and physical interaction. In M. fuscata, in contrast, the hierarchy is a rather loose one that may change with the age of the animal (Lindburg 1971). In a troop of M. fuscata in Japan, dominant individuals changed 9 times in 14 years (Furuya 1969). Although members of a troop do not necessarily occupy the same area, it is not unusual for troops to have a 300-ha. core area that they use exclusively (Fooden 1976b). A troop has a definite place within a neighboring troop's territory (Hausfater 1974). In M. fuscata the home range tends to be larger at higher altitudes (Furuya 1969). Macaques in a troop generally communicate vocally, and many calls and postures have been described. In M. radiata, for example, there are at least 21 distinct vocal patterns, 8 facial expressions, and 7 postures (Sugiyama 1971). Communication in M. mulatta was studied in detail by Hinde and Rowell (1962) and Rowell and Hinde (1962).",
    "The population densities of several species in India were estimated by Southwick and Siddiqi (1977): M. mulatta, 24,100 individuals in 35,200 sq km, density 0.7/sq km; M. radiata, 33,100 individuals in 25,600 sq km, density 1.3/sq km; M. nemestrina, 895,700 individuals in 179,140 sq km, density 5/sq km; M. fascicularis, 2,000,000 individuals in 1,000,000 sq km, density 2/sq km; and M. sinica, 3,600 individuals in 6,400 sq km, density 0.6/sq km (Southwick and Siddiqi 1977). These figures were based on a survey of only part of the range of each species, and the total populations are probably much larger.",
    "Reproduction occurs throughout the year in most macaques, but birth peaks generally occur during the wet season and in the period of maximum food supply. M. radiata and M. silenus, for example, usually produce young in March and April in India (Green and Minkowski 1977). M. mulatta breeds throughout the year in India (Lindburg 1971), though births in M. sylvanus in North Africa occur mainly in May and June (Fa 1989). M. fuscata reproduces seasonally, with 80 percent of births occurring in May and June (Fooden 1979). Females of most species may show a distinct swelling and reddening of the genital area at estrus, and receptivity being signaled"
  ), collapse = "\n"),
  plates_584_585 = paste(c(
    "Moor macaque (Macaca maura), photo by Ernest P. Walker.",
    "Celebes ape (Macaca nigra), photo by Osman Hill."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Japanese macaques (Macaca fuscata), photo by Carl B. Koford.",
    "by swelling and reddening of the genital region and vaginal discharge. (Green and Minkowski 1977). Most reproductive activity in M. mulatta occurs at night (Lindburg 1971). The estrus cycle is 28-34 days (Hafez 1971). The gestation period is about 165 days and usually only 1 young is produced at a time (Rowell, Hinde, and Spencer-Booth 1964). Twin births are rare, occurring in only 1 percent of births in M. mulatta, 0.6 percent in M. fuscata, and 0.2 percent in M. fascicularis (Lindburg 1971). The female usually has a single pair of nipples. The young nurse for up to 1 year, though solid food is first taken at the age of about 4 months. Some females are reported to continue suckling their young for up to 2 years (Lindburg 1971). Young are carried ventrally and ride on their mothers' backs at about the age of 4 months (Hafez 1971). They are independent at the age of about 1 year (Fooden 1979).",
    "The age of sexual maturity in females varies by species. In M. fascicularis it usually is about 5.5 years, in M. mulatta about 3.5 years, and in M. fuscata about 5.0 years (Lindburg 1971). Sexual maturity in males is at about 4.5 years in M. mulatta (Lindburg 1971), 4.5-6.5 years in M. fuscata (Kawai 1965), and 4.5 years in M. fascicularis (Fooden 1979).",
    "The life span of macaques in captivity is generally about 20-30 years (Lindburg 1971). The record is about 39 years for M. mulatta (Jones 1982).",
    "The performing monkey of southern India, group size is about 7-76, and home range size is about 0.2-5.2 sq km (Fooden 1988)."
  ), collapse = "\n"),
  status = paste(c(
    "Macaques have long been important in medical research, especially M. mulatta, which was used in the de-",
    "velopment of vaccines against poliomyelitis and other diseases and in other medical experiments and for the production of sera (Lindburg 1971). M. mulatta was used by the thousands in India, and the species was exported in large numbers for use in research in the United States and elsewhere. In 1978, India banned the export of M. mulatta, and the species is now in short supply in the United States (Lindburg 1971). M. fascicularis is also used in medical research, and the species is now the most commonly used primate in research in the United States (Fooden 1995).",
    "Macaques are also important as a source of food and as pests. In many parts of Asia, macaques are hunted for food, and in some areas they are serious agricultural pests, raiding crops and gardens. M. mulatta, for example, is a serious pest in India, and M. fascicularis is a pest in Thailand and Malaysia (Fooden 1995).",
    "The only macaque to occur naturally outside Asia is M. sylvanus in northern Africa. A small number of M. sylvanus also occupy the Rock of Gibraltar, at the southern tip of Spain. According to Fa (1989), the Gibraltar population was established in the eighteenth century, but it is possible that the species occurred there naturally in the past. The population on Gibraltar is now maintained by the British government, and the animals are fed and protected.",
    "Several species of Macaca are threatened. M. silenus, M. pagensis, and M. nigra are endangered, and M. tonkeana, M. maura, M. ochreata, M. brunnescens, M. nigrescens, M. hecki, M. thibetana, M. arctoides, and M. sylvanus are vulnerable (IUCN 1996). M. silenus, M. pagensis, and M. nigra are on appendix 1 of CITES, and the other species are on appendix 2 (IUCN 1996).",
    "M. fuscata is the only macaque that is not threatened, and M. mulatta, M. fascicularis, M. radiata, M. sinica, M. assamensis, M. cyclopis, and M. nemestrina are not threatened (IUCN 1996).",
    "In Japan, M. fuscata is a serious pest, raiding crops, and Maruhashi, Sprague, and Matsubayashi (1992) reported that about 5,000 M. fuscata were being removed annually",
    "in response to claims of crop damage (Maruhashi, Sprague, and Matsubayashi 1992). M. fascicularis apparently was brought to Mauritius in the Indian Ocean by Dutch or Portuguese sailors in the early sixteenth century, and the monkey population on the 1,865-sq-km island now numbers 25,000-35,000 (Sussman and Tattersall 1986). M. mulatta has been established in Puerto Rico and on an island near Rio de Janeiro, Brazil (Hausfater 1974; Roonwal and Mohnot 1977). A feral population of M. mulatta in central Florida, probably established originally as a tourist attraction, has existed since the 1930s (Wolfe and Peters 1987). M. cyclopis has been introduced on the Izu Islands, south of Tokyo (Corbet 1978), M. nemestrina on Singapore and the Natuna Islands (Corbet and Hill 1992), and M. nigra on Bacan Island in the Moluccas (Flannery 1995)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Macaca account, pp. 580-588",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Macaca_snapshot.csv")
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
