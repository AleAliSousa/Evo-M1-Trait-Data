# Nowak_1999_Muntiacus_snapshot.R
#
# Snapshot for item Nowak_1999_Muntiacus: the genus MUNTIACUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1094-1096 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Muntiacus_pp1094-1096.md and this
# script embeds it verbatim. Line-break hyphenations were joined by
# the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: SIX section blocks. The account is a SINGLE
# genus-level account with NO per-species sections (as in Sus): the
# blocks follow the account's own paragraph structure -- "heading"
# (the genus heading and the six-species list), "taxonomy" (the
# Megamuntiacus / synonymy discussion), "morphology" (the measurement
# and antler paragraph), "ecology" (the habitat, density, home-range
# and barking paragraphs), "reproduction" (the p. 1096 breeding
# paragraph) and "status" (the hunting and conservation paragraph of
# p. 1096). Photo captions stand as their own lines at their printed
# positions: the p. 1095 plate caption (a Tufted deer, Elaphodus
# cephalophus, plate -- a different genus whose plate page falls
# inside this account's page span) stands between the two fragments
# of the taxonomy paragraph, which is split across pp. 1094-1095
# mid-sentence ("a synonym of M." / "muntjak, but ..."), and the
# p. 1096 muntjac caption stands between the two fragments of the
# habitat paragraph, split across pp. 1095-1096 mid-sentence
# ("Barking deer are" / "dainty little creatures; ...").
#
# Printed oddities kept exactly as printed:
# - The antler length "rarely exceed 125-52 mm" is a DESCENDING
#   range, evidently a misprint; it stands verbatim and the reader
#   carries it with no numeric bounds.
# - The reevesi gestation "approximately 209-20 days" is likewise a
#   descending range as printed; kept verbatim, no numeric bounds.
# - Home ranges are printed in hectares, with a full stop after the
#   abbreviation ("about 20 ha. for adult males"); the reader
#   carries them under HomeRange_male_ha / HomeRange_female_ha, the
#   as-printed unit (the Sus / Bubalus precedent), with no
#   conversion.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators, as printed.
# - The printed list gives NO author/year per species: only the
#   genus heading ("MUNTIACUS Rafinesque, 1815") carries author/year.
# - The heading line prints a colon after CERVIDAE
#   ("ARTIODACTYLA; CERVIDAE: Genus MUNTIACUS"), where the Sus
#   heading prints a semicolon; kept as printed.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, morphology, ecology,
#                 reproduction, status
#   locator       "Nowak 1999, Muntiacus account, pp. 1094-1096" on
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
    "ARTIODACTYLA; CERVIDAE: Genus MUNTIACUS",
    "Rafinesque, 1815",
    "Muntjacs, or Barking Deer",
    "There are six species (Corbet and Hill 1992; Groves and Grubb 1990; Ma, Wang, and Shi 1990; Ohtaishi and Gao 1990; Wirth and Groves 1988):",
    "M. atherodes, Borneo;",
    "M. reevesi, southern China, Taiwan;",
    "M. feae, Yunnan (south-central China), Laos, eastern and peninsular Burma (Tenasserim) and adjacent parts of Thailand;",
    "M. gongshanensis, northwestern Yunnan and adjacent Tibet;",
    "M. crinifrons, originally in southeastern China from the lower Yangtze River to Guangdong and eastern Yunnan;",
    "M. muntjak, northeastern Pakistan, India and Nepal to southern China and Viet Nam, Malay Peninsula and some nearby islands, Riau Archipelago, Sri Lanka, Hainan, Sumatra and Nias Island to the west, Bangka, Belitung Island, Java, Bali, Borneo."
  ), collapse = "\n"),
  taxonomy = paste(c(
    "Schaller and Vrba (1996) suggested that Megamuntiacus (see account thereof) should be included in Muntiacus. They also indicated the presence of a small, undescribed species of Muntiacus in southwestern Laos. Ma, Wang, and Xu (1986) considered M. atherodes to be a synonym of M.",
    "Tufted deer (Elaphodus cephalophus), photos from Zoological Society of San Diego.",
    "muntjak, but Groves and Grubb (1982, 1987) emphasized that the two are widely sympatric on Borneo and very distinctive. Corbet and Hill (1991, 1992) listed M. rooseveltorum, of northern Laos and perhaps some adjacent areas, as a separate species, but Groves and Grubb (1990) and Grubb (in Wilson and Reeder 1993) considered it a synonym of M. feae."
  ), collapse = "\n"),
  morphology = paste(c(
    "Head and body length is 640\u20131,350 mm, tail length is 65\u2013240 mm, shoulder height is 406\u2013780 mm, and weight is 14\u201333 kg. The body is covered with short, soft hairs, except for the ears, which are sparsely haired. Coloration varies from deep brown to yellowish or grayish brown with creamy or whitish markings. In M. crinifrons the head is decidedly lighter than the body. Antlers are carried only by males and are shed annually in most species. They rarely exceed 125\u201352 mm in length and usually are carried on long, bony, hair-covered pedicels. In M. atherodes the antlers are only 16.0\u201342.5 mm long, lack associated frontal tufts of hair, and normally are never shed (Groves and Grubb 1982, 1987). The upper canine teeth of the males are elongated into tusks that curve strongly outward from the lips; they are thus capable of inflicting serious injuries to dogs and other animals. The females have small bony knobs and tufts of hair where the antlers occur in the males."
  ), collapse = "\n"),
  ecology = paste(c(
    "Muntjacs usually are found in forests and areas of dense vegetation from sea level to medium elevations in hilly country. They generally do not occur far from water. Both diurnal and nocturnal activity have been reported in the wild, and observations in captivity indicate that M. reevesi is mainly crepuscular (Yahner 1980a). Barking deer are",
    "Muntjac (Muntiacus muntjak), photo from East Berlin Zoo.",
    "dainty little creatures; they are always on the alert and lift their feet high when walking. Their diet includes grasses, low-growing leaves, and tender shoots. In a study of M. muntjak in Sri Lanka, Barrette (1977) found fallen fruit to be a major food item. Population density in the study area was 2.5/sq km when the animals were concentrated during a drought but may have been 1.5/sq km when the animals were evenly distributed. Most sightings were of lone individuals, and no group of more than 4 was seen.",
    "Miura (1984a) found that a group of 15 captive male M. reevesi interacted aggressively and established a dominance hierarchy; the 4 highest-ranking individuals partitioned the enclosure into nonoverlapping areas that were defended and scent-marked. Chapman et al. (1993) reported that home range size in the introduced population of M. reevesi in England is about 20 ha. for adult males and 12 ha. for females. The male ranges are largely exclusive of one another but overlap those of one or more females. The female ranges overlap extensively but do have separate core areas.",
    "Muntjacs emit a deep, barklike sound; if they sense a predator in the area, they will \u201cbark\u201d for an hour or more. Yahner (1980b) found that barking occurs most often when visibility is reduced because of environmental conditions. His investigations indicate that barking is not, as sometimes claimed, a means of communication during the mating season but may serve to identify individuals at any time of the year and also seems to be a mechanism that causes a predator to reveal itself or realize that it has been detected and thence move elsewhere."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Females are polyestrous, the estrous cycle lasts 14\u201321 days, and estrus is about 2 days long (Sadleir 1987). Medway (1978) stated that there was no evidence of a specific breeding season on the Malay Peninsula, but Lekagul and McNeely (1977) wrote that mating in Thailand occurs in December and January, and births in June or July. Sheng and Lu (1980) reported that newborn M. crinifrons are seen in April. Chaplin and Dangerfield (1973) reported that births of captive M. reevesi in England occurred mostly from March to August and that gestation was approximately 209\u201320 days. Reproduction in Sri Lanka occurred throughout the year and the gestation period was about 210 days (Barrette 1977). Young muntjacs are usually born in dense jungle growth, where they remain hidden until they can move about with their mother. In M. muntjak and M. reevesi there is usually a single young weighing about 1 kg at birth (Hayssen, Van Tienhoven, and Van Tienhoven 1993). Females reach sexual maturity within their first year (Sadleir 1987). A specimen of M. reevesi lived 19 years and 8 months in captivity (Jones 1993)."
  ), collapse = "\n"),
  status = paste(c(
    "Barking deer are hunted for their meat and skins. They thrive in captivity and are found in many zoos. They are considered to be a nuisance in some areas because they destroy trees by ripping off the bark. M. feae, restricted to a small area and subject to uncontrolled hunting, is listed as endangered by the USDI. M. crinifrons, long known by only three specimens, was found living in four provinces of east-central China in the 1970s (Sheng and Lu 1980). It now is classified as vulnerable by the IUCN and is on appendix 1 of the CITES. It generally is declining because of heavy hunting and habitat destruction; there are an estimated 10,000 individuals in an overall range of 76,500 sq km (Lu and Sheng 1984). There are thought to be about 140,000\u2013150,000 M. muntjak and 650,000 M. reevesi in China (Clutton-Brock 1987). Deliberate and accidental introduction by human agency starting in 1901 has resulted in the establishment of wild populations of M. reevesi almost throughout England and Wales; M. muntjak also was introduced in England but evidently had died out by 1930 (Chapman and Chapman 1982; Chapman, Harris, and Stanford 1994). M. reevesi was brought to France and is maintained there on some private estates but has not become established in the wild (Lever 1985). M. muntjak also occurs through introduction in the Andaman Islands, on Lombok, and in Texas (Corbet and Hill 1992)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Muntiacus account, pp. 1094-1096",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Muntiacus_snapshot.csv")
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
