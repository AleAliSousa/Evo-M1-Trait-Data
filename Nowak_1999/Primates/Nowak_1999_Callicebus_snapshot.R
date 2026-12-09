# Nowak_1999_Callicebus_snapshot.R
#
# Snapshot for item Nowak_1999_Callicebus: the genus CALLICEBUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 549-551 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Callicebus_pp549-551.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 549: the
# order/family/genus line and author line, and the common name),
# "taxonomy_549" (p. 549: the thirteen-species head line and the list
# through C. personatus), "taxonomy_550" (p. 550: the list's last entry,
# C. torquatus, and the Hershkovitz (1963c) three-species paragraph),
# "description" (p. 550: the measurements, weights and diagnostic
# paragraph), "plate_550" (the p. 550 photo caption), "ecology" (p. 550:
# the arboreal-habits paragraph and the first fragment of the
# daily-rhythm paragraph), "ecology_551" (p. 551: that paragraph's
# continuation -- the diet and the captive C. personatus), "ranges"
# (p. 551: the densities, daily movement and home-range paragraph),
# "reproduction" (p. 551: the groups paragraph, with the litter size,
# the birth weight, the Hayssen set and the Jones longevity) and
# "status" (p. 551: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("230\u2013460 mm",
#   "260\u2013560 mm", "510\u2013730 grams", "2\u201331/sq km",
#   "315\u2013570 meters", "5\u20136 months", "12\u201316 weeks"), and
#   the dashes stand as transcribed.
# - "Solimoes" stands without the tilde, as printed (the page image
#   shows no diacritic on the "o"), while "Tapaj\u00f3s", "Pur\u00fas",
#   "Esp\u00edrito" and "S\u00e3o" keep their printed accents.
# - Two breaks cross page turns, and the fragments stand in their own
#   blocks at their printed positions (the Avahi page-turn precedent):
#   the species list breaks between C. personatus (foot of p. 549) and
#   C. torquatus (head of p. 550), and the daily-rhythm paragraph
#   breaks mid-word across the pp. 550-551 turn, hyphenated in print
#   ("... in the early morn-" / "ing, a major resting period ...").
#   The hyphen stands as printed; the joined word is "morning".
# - The account starts at the foot of p. 549 and ends in the left-hand
#   column of p. 551; the following genus is AOTUS. No word or number
#   in the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy_549, taxonomy_550, description,
#                 plate_550, ecology, ecology_551, ranges, reproduction,
#                 status
#   locator       "Nowak 1999, Callicebus account, pp. 549-551" on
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
    "PRIMATES; CEBIDAE; Genus CALLICEBUS",
    "Thomas, 1903",
    "Titi Monkeys"
  ), collapse = "\n"),
  taxonomy_549 = paste(c(
    "Hershkovitz (1988a, 1990c) recognized 13 species:",
    "C. modestus, upper Beni River Basin in western Bolivia; C. donacophilus, central and southern Bolivia, northern and western Paraguay; C. olallae, upper Beni River Basin in western Bolivia; C. oenanthe, upper Mayo River Valley in north-central Peru; C. cinerascens, Madeira River Basin in central Brazil; C. hoffmannsi, south of the Amazon and between the Canuma and Tapaj\u00f3s rivers in central Brazil; C. moloch, south of the Amazon and between the Tapaj\u00f3s and Tocantins-Araguaia rivers in central Brazil; C. brunneus, upper Madeira and upper Pur\u00fas river basins in western Brazil and eastern Peru; C. cupreus, upper Amazon and Orinoco basins in central and southern Colombia, eastern Ecuador, eastern Peru, and western Brazil; C. caligatus, south of the Solimoes and between the Ucayali and Madeira rivers in western Brazil, eastern Peru, and extreme northern Bolivia; C. dubius, south of the Amazon and between the lower Pur\u00fas and Madeira rivers in central Brazil; C. personatus, states of Bahia, Esp\u00edrito Santo, Minas Gerais, Rio de Janeiro, and S\u00e3o Paulo in southeastern Brazil;"
  ), collapse = "\n"),
  taxonomy_550 = paste(c(
    "C. torquatus, upper Amazon and southern Orinoco basins in Venezuela, southern Colombia, eastern Ecuador, northeastern Peru, and northwestern Brazil.",
    "In an earlier assessment of the genus, Hershkovitz (1963c) recognized only three species, C. personatus and C. torquatus, distributed largely as given above, and C. moloch, which essentially comprised the ranges of all the other species listed above."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 230\u2013460 mm and tail length is 260\u2013560 mm. Jones and Anderson (1978) stated that the weight range of C. moloch is 510\u2013730 grams, and Hershkovitz (1990c) indicated that the genus can weigh up to 2,000 grams. The nonprehensile tail is well haired and sometimes tufted at the tip. The pelage consists of long, soft hairs. Coloration is variable; it ranges from reddish gray or yellowish through reddish brown to black on the upper parts and is usually paler on the underparts. A light-colored collar band is present on some species. Titi monkeys may have a black or white band on the forehead. These monkeys, with their harmonious colors and thick, soft fur, are attractive animals. They have a small, rounded head and a somewhat flattened, high face. Among the diagnostic characters pointed out by Hershkovitz (1990c) are: supraorbital ridges well defined, frontal bone above and between ridges depressed or flattened; interorbital septum broad, pneumatized, not perforated; dental (palatal) arcade more nearly V-shaped than U-shaped; mandibular angle greatly expanded; first upper incisor tooth with cutting edge bluntly pointed; second upper incisor staggered behind first; and molars heavy and brachyodont, their cusps high and sharp, buccal and secondary lingual cingula usually well developed. In general form and behavior titi monkeys bear some resemblance to Aotus."
  ), collapse = "\n"),
  plate_550 = paste(c(
    "Dusky titi monkey (Callicebus moloch), photo from New York Zoological Society."
  ), collapse = "\n"),
  ecology = paste(c(
    "Titis are arboreal and diurnal forest dwellers. In Venezuela, Handley (1976) found all specimens of C. torquatus in trees near streams or in other moist parts of evergreen forest. Jones and Anderson (1978) stated that C. moloch inhabits low and dense tropical forests, especially near riverbanks, and frequently occurs in understory vegetation. Hernandez-Camacho and Cooper (1976) reported C. moloch to occur mostly at heights of 3\u20138 meters, but it is said to descend to the ground occasionally. When progressing on all four limbs Callicebus hunches its body, and the hind limbs are rotated outward. In the characteristic resting position the body is hunched and all four limbs are brought together on the branch, with the tail hanging vertically down. From this position a titi monkey can jump by rapid extension of the hind limbs while it stretches its arms outward to enable the hands to grasp another branch. In the usual sleeping position the body is extended, the side of the head resting on the folded hands. The hands are used to convey food to the mouth.",
    "There is an intensive feeding period in the early morn-"
  ), collapse = "\n"),
  ecology_551 = paste(c(
    "ing, a major resting period at midday, considerable additional feeding after 1500 hours, and selection of a sleeping tree before dark (Jones and Anderson 1978). The diet consists mostly of fruits but also includes leaves, other vegetation, insects, other small invertebrates, birds' eggs, and small vertebrates (Kinzey 1977; Mittermeier and Coimbra-Filho 1977). A captive specimen of C. personatus exhibited considerable ingenuity; it was fond of cockroaches, and if these hid in a crevice, it used pieces of straw to pry them out. This individual also deliberately moved his sleeping box, presumably to obtain cockroaches that accumulated beneath."
  ), collapse = "\n"),
  ranges = paste(c(
    "Population densities of 2\u201331/sq km have been recorded (Wolfheim 1983). Mason (1968) reported a daily movement of 315\u2013570 meters for C. moloch, and home ranges of three groups were 3,201, 5,093, and 4,762 sq meters. There was seldom more than 20 percent overlap between the ranges of different groups. Mason (1971) noted that each group of C. moloch occupied a small, well-defined, stable home range. There were regular territorial confrontations between groups where their ranges overlapped. These engagements involved displays, vocalizations, and vigorous chasing, but physical fighting was rare and never severe. Kinzey et al. (1977) reported that C. torquatus, like C. moloch, was territorial but that C. torquatus had a much larger group home range, about 20 ha."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Titi groups consist of two to seven individuals, including a strongly bonded pair of adults and their offspring (Jones and Anderson 1978; Kinzey 1977; Mittermeier and Coimbra-Filho 1977). The adult male searches for food, leads group movements, and also usually carries the infant when it is not being nursed by the female. There is a wide range of visual signals and vocalizations for communication. The intertwining of tails occurs frequently when two or more animals of the same group sit side by side. Litter size in this genus is one. Births in wild C. moloch occur from December to April. Birth weight is about 70 grams, and adult weight is attained at around 10 months. Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed a gestation period of 5\u20136 months, a lactation period of 12\u201316 weeks, and an interbirth interval of 1 year. According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a specimen of C. moloch was still living in captivity at an age of at least 25 years."
  ), collapse = "\n"),
  status = paste(c(
    "All species of Callicebus are probably declining (Wolfheim 1983) and are on appendix 2 of the CITES. The IUCN gives an overall classification of vulnerable to the species C. personatus and singles out the subspecies C. p. barbarabrownae as critically endangered. C. personatus is restricted to the Atlantic coastal forests of eastern Brazil, at least 95 percent of which have been cut down for lumber and charcoal production and to make way for agriculture and pasture. The monkeys occur at low densities in widely scattered forest fragments that continue to decline as human settlement and activity proceeds (Mittermeier et al. 1986; Oliver and Santos 1991). The IUCN also now classifies C. dubius, C. oenanthe, C. cupreus ornatus of central Colombia, and C. torquatus medemi of southern Colombia as vulnerable. Each of these taxa occupies a relatively small area and is immediately jeopardized by human activity."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Callicebus account, pp. 549-551",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Callicebus_snapshot.csv")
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
