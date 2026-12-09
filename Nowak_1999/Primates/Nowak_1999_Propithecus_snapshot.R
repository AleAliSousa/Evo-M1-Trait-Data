# Nowak_1999_Propithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Propithecus: the genus PROPITHECUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 526-529
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in
# the Internet Archive BookReader from a borrowed copy (loan on the
# Sousa archive.org account, December 2026; item
# walkersmammalsof0000nowa). This account was transcribed from the
# PAGE IMAGES only, by a verification-grade browser transcription
# (2026-12-08), because this scan's text layer is not trusted for
# names or figures; the filed transcription is
# transcriptions/Propithecus_pp526-529.md and this script embeds it
# verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHTEEN section blocks following the
# account's own structure and printed positions -- "heading"
# (p. 526: the order/family/genus line with the author line, and
# the common name), "taxonomy" (p. 526: the three-species
# paragraph), "description" (p. 526: the measurements sentence as
# its own paragraph), "morphology" (p. 526: the fur and head
# paragraph), "ecology_526" (p. 526: the habitat paragraph's first
# fragment, ending mid-sentence at the page turn -- "Sifakas
# inhabit deciduous and evergreen forests and are"),
# "plate_527_verreauxi" (the p. 527 photo caption, printed at the
# top of p. 527 BEFORE the paragraph's continuation),
# "ecology" (p. 527: the continuation, from "diurnal." through the
# density sentence and the remainder-of-account sentence),
# "ranging" (p. 527: the Jolly activity paragraph and the Richard
# paragraph, with the daily distances and the 6.75-8.50 ha group
# home range), "home_ranges" (p. 527: the Jolly 2.2-2.6 ha ranges
# and the diadema and tattersalli ranges), "social" (p. 527: the
# territorial and group paragraph, ending mid-word at the page
# turn -- "... with adult males under-"), "plate_527_tattersalli"
# (the p. 527 photo caption, printed between the social fragments),
# "plate_528_verreauxi" (the p. 528 photo caption, printed at the
# top of p. 528 before the continuation), "social_528" (p. 528:
# the continuation, from "going "roaming" behavior ..." through
# the Richard 1985 sentence), "reproduction" (p. 528: the mating
# season, gestation, birth, weaning, maturity and Jones longevity
# paragraph), "status" (p. 528: the two closing-matter paragraphs
# -- the classifications with the Mittermeier et al. 1992
# population estimates, and the threat paragraph), "captivity"
# (p. 528: the captivity paragraph's first fragment, ending
# mid-sentence with a semicolon), "plate_528_diadema" (the p. 528
# photo caption, printed between the captivity fragments) and
# "captivity_529" (p. 529: the continuation and end of the
# account). The fragments stand in their own blocks at their
# printed positions, so no token is gained or lost (the
# Arctocebus / Indri split-paragraph precedents). The Avahi photo
# caption at the top of p. 526 precedes the PROPITHECUS heading
# and is NOT part of this account; it stands in no block. The
# following genus is MESOPROPITHECUS.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes
#   ("450\u2013550 mm", "50\u2013500/sq km", "6.75\u20138.50 ha.",
#   "1,000\u201310,000"), and the dashes stand as transcribed.
# - The gestation is printed as TWO values joined by "and"
#   ("Gestation periods of 130 and 141 days"), NOT as a range;
#   the reader carries two point rows and no 130-141 range stands.
# - The birth weight is printed "about 40 grams" -- legibly,
#   however low the figure; it stands exactly as printed.
# - "ha." is printed with a full stop after "ha" in the home-range
#   figures ("6.75\u20138.50 ha.", "2.2\u20132.6 ha.",
#   "20 ha. to more than 250 ha.", "9\u201312 ha."), and the full
#   stops stand.
# - Two breaks cross page turns mid-sentence: the habitat
#   paragraph at pp. 526-527 ("... forests and are" / "diurnal.
#   ...") and the captivity paragraph at pp. 528-529 ("... have
#   failed (J.-J. Petter 1975);" / "a few individuals ..."); a
#   third break crosses the pp. 527-528 turn mid-word ("under-" /
#   "going"). The photo captions stand between the fragments at
#   their printed positions.
# - No word or number in the account needed to be marked
#   [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, morphology,
#                 ecology_526, plate_527_verreauxi, ecology,
#                 ranging, home_ranges, social,
#                 plate_527_tattersalli, plate_528_verreauxi,
#                 social_528, reproduction, status, captivity,
#                 plate_528_diadema, captivity_529
#   locator       "Nowak 1999, Propithecus account, pp. 526-529"
#                 on every row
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
    "PRIMATES; INDRIIDAE; Genus PROPITHECUS Bennett, 1832",
    "Sifakas"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "There are three species (Petter and Petter-Rousseaux 1979; Simons 1988): P. verreauxi, western and southern Madagascar; P. diadema, eastern Madagascar; P. tattersalli, extreme northeastern Madagascar."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 450\u2013550 mm, tail length is 432\u2013560 mm, and weight is 3\u20137 kg."
  ), collapse = "\n"),
  morphology = paste(c(
    "The fur is rather long and soft with woolly hair above but is sparse below. Coloration varies greatly within each species, from white, often tinged with yellowish, to black, gray, or reddish brown, arranged in various patterns. Face is hairless and black. The short arms are limited in their movement by small gliding membranes; the thumbs are scarcely opposable to the fingers; and the hind limbs are large and strong. Propithecus is distinguished from Indri by its long tail and smaller ears, which are largely concealed by hair."
  ), collapse = "\n"),
  ecology_526 = paste(c(
    "Sifakas inhabit deciduous and evergreen forests and are"
  ), collapse = "\n"),
  plate_527_verreauxi = paste(c(
    "Sifaka (Propithecus verreauxi), photo from San Diego Zoological Society."
  ), collapse = "\n"),
  ecology = paste(c(
    "diurnal. They stay mainly in large trees and sleep at a height of about 13 meters. They can make leaps of about 10 meters tree to tree using the strength of the hind legs. On the ground they stand on their hind feet and progress by bipedal leaps, throwing their arms above their heads for balance. When picking up food from the ground they usually stoop and seize the food with the mouth, seldom using their hands. The diet consists mainly of leaves, flowers, bark, and fruits. In a study of P. verreauxi, Richard (1977) found that in the wet season there was an increase in the take of flowers and fruits, whereas in the dry season there was an increase in the amount of leaves eaten. Reported estimates of population density are up to 20/sq km for P. diadema, 50\u2013500/sq km for P. verreauxi, and 60\u201370/sq km for P. tattersalli (Harcourt and Thornback 1990; Mittermeier et al. 1994). Comparatively little is known of P. diadema and P. tattersalli, but P. verreauxi is one of the most intensively investigated of the Malagasy prosimians, and the remainder of this account, except as noted, deals with the latter species."
  ), collapse = "\n"),
  ranging = paste(c(
    "Jolly (1966) reported that P. verreauxi woke up at about dawn, fed until 0800\u20130900 hours, moved to a sunning site for a while, and then fed again. In warm weather the sifakas slept at noon, had a second period of activity, and then settled for sleep at dusk. Richard (1977, 1978) found peak feeding activity during the wet season at 0700\u20130900 and 1300\u20131400 hours. She studied sifakas in both the northern and the southern parts of their range. The mean distance moved in a day in the north was 1,100 meters in the wet season and 750 meters in the dry season. In the south the respective distances were 1,000 and 550 meters. Group home range in these studies was 6.75\u20138.50 ha., and the entire range was visited by the troop about every 10\u201320 days."
  ), collapse = "\n"),
  home_ranges = paste(c(
    "Jolly (1966) reported home ranges of only 2.2\u20132.6 ha., through which the troop moved in a 7- to 10-day period. Estimated home ranges of 20 ha. to more than 250 ha. have been reported for P. diadema (Harcourt and Thornback 1990) and of 9\u201312 ha. for P. tattersalli (Mittermeier et al. 1994). Harcourt and Thornback (1990) compiled additional available information on P. diadema and P. tattersalli but suggested that their social behavior may be much like that of P. verreauxi."
  ), collapse = "\n"),
  social = paste(c(
    "Groups of the latter species are territorial in at least some areas. Jolly (1966) reported that there was an area of 0.6\u20131.8 ha. within the home range of each troop that other troops did not enter. Richard (1977) stated that each group had exclusive use of 24\u201351 percent of its home range. Adult males mark territories with urine and with a scent gland located on the front of the throat. Territorial confrontations between two troops may involve growling, scent marking, and ritualistic leaping toward the enemy territory but not direct physical contact. In addition to growls at other troops, vocalizations include barks at aerial predators, a resonant bark for distant communication and spacing, and the sound \"sifaka,\" which is made when there are intruders on the ground (Jolly 1966; Petter and Charles-Dominique 1979). Groups include 2\u201313 individuals, there usually being 2\u20133 adult males, 2\u20133 adult females, and several young (Pollock 1979). Groups are compact, with the various individuals generally keeping sight of one another (Jolly 1972). According to Jolly (1966), intragroup social life is peaceful, with the young solicitously cared for and the adults playing together and grooming one another. During the breeding season, however, there are fights and sometimes serious injuries. Richard (1974) observed that at this time there is a breakdown in group structure, with adult males under-"
  ), collapse = "\n"),
  plate_527_tattersalli = paste(c(
    "Sifaka (Propithecus tattersalli), photo by David Haring."
  ), collapse = "\n"),
  plate_528_verreauxi = paste(c(
    "Sifaka (Propithecus verreauxi), photo by Martin E. Nicoll."
  ), collapse = "\n"),
  social_528 = paste(c(
    "going \"roaming\" behavior and there being competition for females, food, and resting places. The dominance hierarchy that existed in the nonmating season may change. A formerly subordinate male may take over his own group or leave his group and attain dominant status in another group. Females permit mating only by males that retain or achieve dominance during the mating season. Based on such behavior, Richard (1985) suggested that groups are primarily foraging units of closely related females and a varying number of males."
  ), collapse = "\n"),
  reproduction = paste(c(
    "The mating season extends from January to March. Females in a given group enter estrus only once a year and for a relatively short time (Van Horn and Eaton 1979). Gestation periods of 130 and 141 days have been reported (Doyle 1979; Jolly 1966). The single young usually is born during June\u2013September and weighs about 40 grams (Kolar in Grzimek 1990; Mittermeier et al. 1994). Jolly (1966) wrote that young born in July were carried on the belly of the mother until October, rode on her back until December\u2013January, and reached full size at 21 months. Doyle (1979) reported that weaning occurred at 180 days, and sexual maturity at 913 days. A captive P. verreauxi was still living at 23 years and 4 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "All three species are listed as endangered by the USDI and are on appendix 1 of the CITES. The IUCN also classifies all species and subspecies. Those classifications, together with population estimates by Mittermeier et al. (1992), are: P. diadema diadema (found in eastern Madagascar from the Antanambalana to the Mangoro River), endangered, 1,000\u201310,000; P. d. edwardsi (in the east, south of the Mangoro River), endangered, 1,000\u201310,000; P. d. candidus (to the north and east of the Antanambalana River), critically endangered, 100\u20131,000; P. d. perrieri (extreme north), critically endangered, 2,000; P. verreauxi verreauxi (in the south and west, as far north as the Tsiribihina River), vulnerable, more than 100,000; P. v. coquereli (in the northwest, to the east and north of the Betsiboka River), endangered, 1,000\u201310,000; P. v. coronatus (in the northwest, between the Betsiboka and the Mahavavy du Sud River), critically endangered, 100\u20131,000; P. v. deckeni (in the west, from the Mahavavy du Sud to the Tsiribihina River), vulnerable, 1,000\u201310,000; and P. tattersalli, critically endangered, 8,000.",
    "The primary threat to all of these taxa is destruction and fragmentation of natural forest habitat because of slash-and-burn agriculture, commercial logging, charcoal production, fires to stimulate growth of pasture, and overgrazing by domestic livestock. Enforcement of protective laws is often ineffective, even in parks and reserves, and hunting for use as food also jeopardizes certain populations (Harcourt and Thornback 1990). All of these problems are especially severe for the very narrowly restricted P. diadema perrieri, P. d. candidus, P. verreauxi, and P. tattersalli, which are considered to be among the most critically endangered primates."
  ), collapse = "\n"),
  captivity = paste(c(
    "Although P. verreauxi has been successfully maintained and bred in captivity, most attempts to keep P. diadema have failed (J.-J. Petter 1975);"
  ), collapse = "\n"),
  plate_528_diadema = paste(c(
    "Sifaka (Propithecus diadema), photo by Gustav Peters."
  ), collapse = "\n"),
  captivity_529 = paste(c(
    "a few individuals of P. d. diadema and P. tattersalli are currently maintained at the Duke University Primate Center (Mittermeier et al. 1994)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Propithecus account, pp. 526-529",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Propithecus_snapshot.csv")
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
