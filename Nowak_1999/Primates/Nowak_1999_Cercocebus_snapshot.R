# Nowak_1999_Cercocebus_snapshot.R
#
# Snapshot for item Nowak_1999_Cercocebus: the genus CERCOCEBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 577-579 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Cercocebus_pp577-579.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 577: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 577: the three-species paragraph and the
# Dandelot/Groves/atys paragraph), "description" (p. 577: the
# measurements and colour paragraph), "morphology" (p. 577: the
# comparison-with-guenons paragraph), "ecology_577" (p. 577: the
# torquatus habitat paragraph of Lee, Thornback, and Bennett 1988 and
# Jones and Sabater Pi 1968, ending mid-sentence at the page turn,
# "... to prefer the"), "ecology_578" (p. 578: the same paragraph's
# continuation, the Quris 1975 agilis matter through the presumed
# birth season), "galeritus" (p. 578: the Homewood 1975 Tana River
# paragraph), "plate_578" (the p. 578 photo caption, which covers
# Lophocebus plates as well as Cercocebus ones), "reproduction"
# (p. 579: the litter, gestation and Yerkes sentences) and "status"
# (p. 579: the conservation matter, from "All species of mangabeys
# are losing forest habitat ..." to the end of the account). The
# p. 579 reproduction and status matter is one printed paragraph; it
# stands in two blocks split at a sentence boundary, so no token is
# gained or lost (the Brachyteles / Cacajao closing-paragraph
# precedent). The ecology paragraph split across the pp. 577-578 page
# turn stands in two blocks split at the turn itself, mid-sentence,
# exactly as printed.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("382\u2013888 mm",
#   "434\u2013764 mm", "3\u201320 kg", "14\u201323", "8\u20139 to 17\u201318",
#   "13\u201336", "40\u201350", "December\u2013February"), and the dashes
#   stand as transcribed.
# - The genus measurements (head-body about 382-888 mm, weight about
#   3-20 kg) look unusually large for mangabeys but are what is
#   printed, checked in an enlarged crop; they stand as printed.
# - The Tana River density phrase "fewer than 1/2 ha.," stands as
#   printed (with the space after 1/2 and no second "/ha.").
# - The account begins mid-page on p. 577, after the end of the
#   ALLENOPITHECUS account (the Allen's monkey photograph at the top
#   of p. 577 belongs to that account and is not part of this one),
#   and ends mid-page on p. 579; the following genus is LOPHOCEBUS.
#   No word or number in the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, morphology,
#                 ecology_577, ecology_578, galeritus, plate_578,
#                 reproduction, status
#   locator       "Nowak 1999, Cercocebus account, pp. 577-579" on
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
    "PRIMATES; CERCOPITHECIDAE; Genus CERCOCEBUS E. Geoffroy St.-Hilaire, 1812",
    "Mangabeys"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "There are three species (Dandelot in Meester and Setzer 1977; Groves 1978a, 1989, and in Wilson and Reeder 1993; Homewood and Rodgers 1981; Struhsaker 1971): C. agilis, Cameroon, Equatorial Guinea, Gabon, Congo, Central African Republic, Zaire, southern Tanzania; C. galeritus, lower Tana River in eastern Kenya; C. torquatus, Senegal to Congo.",
    "Dandelot (in Meester and Setzer 1977) considered these species to form the superspecies torquatus and considered the two species here placed in Lophocebus (see account thereof) to form another superspecies of Cercocebus. Groves (1989) is followed here in recognizing C. agilis as a species separate from C. galeritus, though the two frequently are treated as conspecific. C. atys (sooty mangabey), found from Senegal to Benin, sometimes is regarded as a species distinct from C. torquatus (Lee, Thornback, and Bennett 1988)."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is about 382\u2013888 mm, tail length is about 434\u2013764 mm, and weight is about 3\u201320 kg. The height when seated is 35\u201340 cm. In C. galeritus the upperparts are golden brown speckled with black or dark grayish brown speckled with gold yellow; the underparts are ochraceous orange or whitish. There is neither a crown patch nor a dorsal line. This species has a whorl, or parting of the hair, on top of the head. In C. agilis this whorl is less developed and the pelage is strongly agouti-banded (Groves 1989). In C. torquatus the upper parts are slaty gray or grayish brown or dark brown and the underparts are generally grayish. There usually is no speckling in the pelage. The top of the head usually has a conspicuous patch of mixed olive and black, blackish brown, or chestnut red, and the individual hairs are tipped with black. There is no whorl on top of the head. The crown patch is surrounded by a black or white band that is continued behind into a neck patch. This gradually leads into a black line along the middle of the back that extends to the tail. The tip of the tail of C. torquatus is paler than the rest of the tail. A conspicuous cheek beard is present."
  ), collapse = "\n"),
  morphology = paste(c(
    "Mangabeys, though similar in most respects, are longer, taller, and of more slender proportions than are guenons (Cercopithecus). They also differ in that they have pale upper eyelids, the buttock pads are fused in the males, and the third lower molar has five tubercles (as in Macaca) rather than four (as in Cercopithecus). Mangabeys have an oval-shaped head with a fairly long muzzle. Large cheek pouches are present and constantly used. There are webs between the fingers; the second and third toes are united by a web for most of their length, and the fourth is united to the third and fifth as far as the middle joints."
  ), collapse = "\n"),
  ecology_577 = paste(c(
    "According to Lee, Thornback, and Bennett (1988), C. torquatus is found mostly in high-canopy primary forest but also in mangrove, gallery, and inland forests, as well as in young secondary forests and around cultivated areas. In a study in Equatorial Guinea, Jones and Sabater Pi (1968) found C. torquatus occupying a broad range of habitats, including swamp and agricultural areas, and to be partly terrestrial. Groups had 14\u201323 individuals, of which several were large males. This species is mainly frugivorous but may eat significant amounts of animal matter. In Gabon, Quris (1975) found C. agilis apparently to be restricted to periodically flooded areas and to prefer the"
  ), collapse = "\n"),
  ecology_578 = paste(c(
    "lower forest strata. Fruit was the favorite food, and leaves, grass, and mushrooms were also eaten. Population density in the study area was 6.7\u201312.5/sq km, and one troop had a home range of 1.98 sq km. The number of individuals in a troop ranged from 8\u20139 to 17\u201318, but there was frequent division into subgroups. Each of three observed groups contained only a single adult male, who functioned as leader and defender. The loud calls of the adult males could be heard by people up to 1,000 meters away and perhaps played a role in regulation of group spacing. However, groups sometimes met one another with no apparent antagonism and temporarily united. Exchange of members between troops sometimes occurred. The presumed season of birth in the area was December\u2013February."
  ), collapse = "\n"),
  galeritus = paste(c(
    "In a study of the Tana River mangabey, C. galeritus, in eastern Kenya, Homewood (1975) found population density to vary from about 3/ha., with a home range of as little as 15 ha., in optimal diverse evergreen forest to fewer than 1/2 ha., with a home range of 50\u2013100 ha., on poor, low-diversity deciduous woodland. These mangabeys seemed equally at home 30 meters up in trees and down on the ground, where they traveled between adjacent forest patches and spent much of the day foraging in leaf litter. The diet consisted mainly of fruits, seeds, and insects. Group size was 13\u201336 individuals, usually including at least 2 adult males and about twice as many adult females. Some males lived alone. During the dry season, when food was limited, the groups maintained discrete territories, with spacing maintained by the long-range vocalizations, displays, and occasional active combat between the dominant males. During the rains, however, when food was abundant, territories seemed to break down and groups became more tolerant of one another, sometimes joining in temporary associations of 40\u201350 mangabeys."
  ), collapse = "\n"),
  plate_578 = paste(c(
    "Gray-cheeked mangabey baby (Lophocebus albigena), photo from New York Zoological Society. A. Red-crowned mangabey (Cercocebus torquatus); B. Sooty mangabey (Cercocebus torquatus atys); C. Black-crested mangabey (Lophocebus aterrimus), photos by Ernest P. Walker."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Apparently, a single young is born at a time. The gestation periods in three births of C. torquatus were 164, 173, and 175 days (Stevenson 1973). At the Yerkes Regional Primate Center, Atlanta, Georgia, births of captive C. torquatus atys occurred in all months of the year but predominantly from March to August. Females first gave birth at an average age of 56.5 months and then had an average interbirth interval of 16.6 months. Females more than 22 years old were still reproductively active (Gust, Busse, and Gordon 1990)."
  ), collapse = "\n"),
  status = paste(c(
    "All species of mangabeys are losing forest habitat to logging and other human activity (Wolfheim 1983). All are on appendix 2 of the CITES, except for the isolated Tana River mangabey (C. galeritus), which is on appendix 1. C. galeritus (not including C. agilis) is designated as endangered by the IUCN and the USDI. It is restricted to a forested area of about 730 ha. along the Tana River in eastern Kenya. Suitable habitat has been reduced and severely modified through agriculture, logging, and construction of hydroelectric dams upstream. Recent population estimates for this species have ranged from about 600 to 1,200 individuals (Butynski and Mwangi 1995; Medley 1993). A subspecies of agilis discovered in the Uzungwa Mountains of Tanzania and not yet formally described also is classified as endangered by IUCN (under the name galeritus) because of hunting and habitat loss (Lee, Thornback, and Bennett 1988). IUCN designates the entire species C. agilis (under the name galeritus) as near threatened. The species torquatus is listed as endangered by the USDI because large-scale logging apparently has greatly reduced its range in West Africa. Schlitter, Phillips, and Kemp (1973), however, stated that this species is adaptable and could survive in areas of cutover forest and agriculture. The IUCN recognizes torquatus and atys as separate species (see above) but designates both generally as near threatened. It singles out as vulnerable the subspecies C. atys lunulatus, Ivory Coast and Ghana, which is threatened by habitat loss, hunting, and conflicts resulting from raids on fruit plantations (Lee, Thornback, and Bennett 1988)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Cercocebus account, pp. 577-579",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Cercocebus_snapshot.csv")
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
