# Nowak_1999_Nycticebus_snapshot.R
#
# Snapshot for item Nowak_1999_Nycticebus: the genus NYCTICEBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 497-498 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Nycticebus_pp497-498.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: NINE section blocks following the account's
# own structure and printed positions -- "heading" (p. 497: the
# order/family/genus line and author line, the common name, and the
# two-species list), "taxonomy" (p. 497: the Mindanao-records paragraph
# and the pygmaeus-as-subspecies paragraph), "description" (p. 497: the
# measurements and colour paragraph, which breaks off mid-word at the
# page turn with "varying"), "plate_497" (the p. 497 photo caption,
# printed at the foot of the page), "plate_498" (the p. 498 photo
# caption, printed at the head of p. 498 before the split paragraph's
# completion), "description_498" (p. 498: the continuation -- "ing from
# almost white ..." -- and the hand and foot paragraph),
# "ecology" (p. 498: the habitat and behaviour paragraph, opening with
# the account's framing sentence that the remainder "is taken from
# Lekagul and McNeely (1977) and applies to N. coucang"),
# "reproduction" (p. 498: the first part of the account's long closing
# paragraph -- social structure, the two captive colonies, the
# Zimmermann observations, litter size, birth weight, weaning, both
# maturity ages and the fathers' hostility at 12-14 months) and
# "status" (p. 498: the rest of that paragraph -- the Jones longevity
# record, the MacKinnon habitat and population estimates, the China
# decline and the closing status sentences). The closing paragraph is
# one paragraph in print; it is split at a sentence boundary so the
# longevity and status matter stands in its own block (the
# Brachyteles split-paragraph precedent), and the captions stand at
# their printed positions, so no token is gained or lost.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("265\u2013380 mm",
#   "375\u20132,000 grams", "180\u2013210 mm", "29\u201345 days",
#   "1\u20135 days", "185\u201397 days", "5\u20137 months",
#   "18\u201324 months", "12\u201314 months"), and the dashes stand as
#   transcribed; the gestation stands in its compressed printed form
#   "185\u201397 days" (see the reader for its expansion to 185-197).
# - The birth weight stands in its literally printed form
#   "30{endash}60 grams": the book prints the characters {endash}
#   where the en dash belongs, a typesetting error in the original.
#   The snapshot keeps the printed form untouched; the reader carries
#   the figures as 30-60 grams and documents the error.
# - The tail prints no measurement: "The tail is vestigial in this
#   genus" stands in the description block, and no tail row is
#   carried by the reader (see the reader).
# - One break crosses the pp. 497-498 turn: the colour paragraph
#   breaks mid-word ("varying" / "ing from almost white ..."), with
#   both photo captions standing between the fragments at their
#   printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, plate_497, plate_498,
#                 description_498, ecology, reproduction, status
#   locator       "Nowak 1999, Nycticebus account, pp. 497-498" on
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
    "PRIMATES; LORISIDAE; Genus NYCTICEBUS",
    "E. Geoffroy St.-Hilaire, 1812",
    "Slow Lorises, or Cu Lan",
    "There are two species (Corbet and Hill 1992; Eudey 1987; Groves 1971b; Petter and Petter-Rousseaux 1979; Wolfheim 1983; Zhang, Chen, and Shi 1993): N. pygmaeus, east of the Mekong River in southern Yunnan, Laos, Viet Nam, and Cambodia; N. coucang, eastern Bangladesh, Assam, Burma, southern Yunnan and Guangxi, Thailand, Indochina, Malay Peninsula and the nearby islands of Penang and Tioman, Riau Archipelago, Sumatra, Bangka, Borneo, Natuna Islands, southwestern part of the Sulu Archipelago in the southern Philippines."
  ), collapse = "\n"),
  taxonomy = paste(c(
    "Groves (1971b) stated that N. coucang also occurred on Mindanao, but perhaps as a result of introduction. Fooden (1991a) concluded that records from Mindanao were completely erroneous; both he and Timm and Birney (1992) showed that the species is found no farther east than the small islands of Tawitawi, Sanga Sanga, Bongao, and Simunul, which politically are part of the Philippines though they are located less than 100 km off northeastern Borneo.",
    "Petter and Petter-Rousseaux (1979) considered N. pygmaeus a subspecies of N. coucang, but the two were regarded as specifically distinct by Corbet and Hill (1991), Eudey (1987), Groves (1971b and in Wilson and Reeder 1993), Napier and Napier (1985), Wolfheim (1983), and Zhang, Chen, and Shi (1993)."
  ), collapse = "\n"),
  description = paste(c(
    "In N. coucang head and body length is 265\u2013380 mm and weight is 375\u20132,000 grams (Roonwal and Mohnot 1977). In N. pygmaeus head and body length is about 180\u2013210 mm. The tail is vestigial in this genus. The fur is short, thick, and woolly. The coloration above ranges from light brownish gray to deep reddish brown, sometimes with a hoary effect produced by the light tips of individual hairs. The coloration beneath is usually somewhat lighter, varying"
  ), collapse = "\n"),
  plate_497 = paste(c(
    "Slow loris (Nycticebus coucang), photo by Lim Boo Liat. Inset photo by Ernest P. Walker."
  ), collapse = "\n"),
  plate_498 = paste(c(
    "Slow loris (Nycticebus coucang), two-day-old baby, photo by Ernest P. Walker."
  ), collapse = "\n"),
  description_498 = paste(c(
    "ing from almost white to buffy or grayish. There is usually a dark midline along the neck and back and a light streak between the dark orbital rings. The thumb is practically perpendicular to the other fingers, and the great toe is perpendicular or even points slightly backward. The muscular arrangement enables an effortless grasp, with the hands and feet rigidly clenched."
  ), collapse = "\n"),
  ecology = paste(c(
    "The remainder of this account, except as noted, is taken from Lekagul and McNeely (1977) and applies to N. coucang. The slow loris is found in primary or secondary forest or in groves of bamboo. It is nocturnal and arboreal, seldom descending to the ground. By day it sleeps curled up in the fork of a tree or in a clump of bamboo. It walks hand over hand along branches, alternately placing a hand, then bringing the foot of the same side up to the hand, then extending the other hand, then bringing the other foot up to the hand, and repeating the process. It generally climbs slowly and deliberately but climbs considerably faster when the day is windy. The diet consists of large mollusks and insects, lizards, birds, small mammals, and fruits. Although it appears to be a slow creature, Nycticebus can strike with amazing speed. It grips a branch with both hind feet, stands erect, throws its body forward, and seizes its prey with both hands."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Little is known of social structure, but pairs and family groups have been collected and successfully maintained in captivity. Births evidently sometimes occur in the open rather than in a nest. The infant is carried by the mother and perhaps also by the father but may be left clinging to a branch for brief periods. Adult males appear to be strongly territorial and will not tolerate the presence of another adult male. The territory is marked with urine. Reported vocalizations include a low buzzing hiss or growl when disturbed, a single high-pitched rising tone for making contact, and a high pure whistle produced by the female when in estrus. There also are whistles for making contact and emitted by either sex during courtship (Daschbach, Schein, and Haines 1981; Zimmermann 1985). Examination of specimens indicates that breeding in the wild continues throughout the year. Such also occurred in one captive colony in North Carolina (Izard, Weisenseel, and Ange 1988), but there was a peak in estrous activity from August to December and a birth peak March to May. In a captive group in Germany (Zimmermann 1989) mating occurred mainly from June to mid-September, and parturition from December to March. Observations of these captives indicated that the estrous cycle is 29\u201345 days, estrus lasts 1\u20135 days, and gestation is 185\u201397 days. Litter size was always one in these two colonies, but occasional twins have been reported elsewhere. The young weigh 30{endash}60 grams at birth and are weaned after 5\u20137 months. Females reach sexual maturity at 18\u201324 months. Males may be physiologically capable of reproduction at 17 months. Fathers become increasingly hostile when their male offspring are 12\u201314 months old and eventually seek to chase them out of the group."
  ), collapse = "\n"),
  status = paste(c(
    "A number of individuals have lived in captivity for more than 20 years and one was still living in December 1994 at an estimated age of more than 26 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995). MacKinnon (1986) estimated that N. coucang once occupied 610,570 sq km of habitat in Indonesia, that this area had been reduced to 227,883 sq km through logging and clearing for agriculture, and that the number of animals remaining was 1,139,415. Hunting and deforestation have reduced the number in southeastern China to a few hundred (Tan 1985). The lesser loris, N. pygmaeus, is listed as vulnerable by the IUCN and as threatened by the USDI and was regarded as highly vulnerable by Eudey (1987). The restricted habitat of this species is said to have been subject to severe environmental disruption through military activity. However, Duckworth (1994) suggested that it still is common in Laos. Both species of Nycticebus are on appendix 2 of the CITES."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Nycticebus account, pp. 497-498",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Nycticebus_snapshot.csv")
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
