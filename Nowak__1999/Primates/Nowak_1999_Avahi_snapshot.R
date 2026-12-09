# Nowak_1999_Avahi_snapshot.R
#
# Snapshot for item Nowak_1999_Avahi: the genus AVAHI account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 525-526 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Avahi_pp525-526.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 525: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 525: the single-species paragraph), "description_525"
# (p. 525: the first fragment of the measurements sentence),
# "plate_526" (the p. 526 photo caption, printed between the
# fragments), "description_526" (p. 526: the measurements sentence's
# continuation and the fur and head paragraph), "ecology" (p. 526: the
# rainforest paragraph -- habitat, behaviour and diet), "reproduction"
# (p. 526: the final data paragraph -- the densities and home ranges,
# the social structure and group size, the gestation and the litter)
# and "status" (p. 526: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("300\u2013450 mm",
#   "600\u20131,200 grams"), and the dashes stand as transcribed.
# - The gestation and the litter stand in spelled-out words ("four to
#   five months"; "a single young per birth"); the reader carries the
#   numerals, the words standing in value_as_printed.
# - One break crosses the pp. 525-526 turn: the measurements sentence
#   breaks mid-sentence ("... tail length is" / "about 325\u2013400 mm,
#   and weight is ...") with the p. 526 photo caption between the
#   fragments. The fragments stand in their own blocks at their
#   printed positions (the Arctocebus page-turn precedent).
# - In the caption, "R. D Martin" stands as printed as far as it can
#   be read (no full stop after "D" is legible in the page image).
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description_525, plate_526,
#                 description_526, ecology, reproduction, status
#   locator       "Nowak 1999, Avahi account, pp. 525-526" on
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
    "PRIMATES; INDRIIDAE; Genus AVAHI",
    "Jourdan, 1834",
    "Avahi, or Woolly Lemur"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "Groves (1989 and in Wilson and Reeder 1993), Harcourt and Thornback (1990), Mittermeier et al. (1992), Petter and Petter-Rousseaux (1979), and Tattersall (1982) recognized a single species, A. laniger, with two subspecies: A. l. laniger, in the eastern forests of Madagascar from near the northern tip of the island to the extreme southeast and, based on subfossil remains, formerly in central Madagascar at least as far west as Analavory; and A. l. occidentalis, now in northwestern Madagascar to the north and east of the Betsiboka River but possibly once found as far south as Morondava. Based on karyological analysis by Rumpler et al. (1990), Mittermeier et al. (1994) recognized these two taxa as separate species. Rakotoarison, Mutschler, and Thalmann (1993) reported the discovery of an isolated population of Avahi, probably referable to occidentalis, still living in west-central Madagascar, not far north of Morondava."
  ), collapse = "\n"),
  description_525 = paste(c(
    "Head and body length is 300\u2013450 mm, tail length is"
  ), collapse = "\n"),
  plate_526 = paste(c(
    "Avahi (Avahi laniger); Top, photo by R. D Martin; Bottom, photo by Chris Raxworthy."
  ), collapse = "\n"),
  description_526 = paste(c(
    "about 325\u2013400 mm, and weight is about 600\u20131,200 grams. The fur is thick and woolly, not silky as in Indri and Propithecus. The face is covered with short hairs, and the small ears are concealed by the fur on the head. The most common coloration is brown gray with a lighter rump. The legs, forearms, hands, and feet are white and the tail is reddish orange. There is considerable color variation in this genus, however, some individuals being almost white and others reddish. The head is almost spherical in shape, the snout is short, and the eyes are large."
  ), collapse = "\n"),
  ecology = paste(c(
    "The avahi is found in rainforests. It spends most of its time in trees but sometimes descends to the ground. In trees it maintains a nearly vertical position and clings to upright limbs and trunks. It is nocturnal, spending the daylight hours sleeping in hollow trees or thick vegetation. On the ground it stands upright and leaps like an indri or sifaka, in a vertical position with arms held upward and legs close together. The diet in the wild seems to be exclusively vegetarian, consisting chiefly of leaves and also including buds, bark, and fruit."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Harcourt and Thornback (1990) cited estimated population densities of 72\u2013100/sq km and home range sizes of up to 4 ha. They noted also that the ranges of the subspecies A. l. occidentalis are larger than those of A. l. laniger and overlap more and that occidentalis shows less territorial aggression. Ganzhorn, Abraham, and Razanahoera-Rakotomalala (1985) reported that 10 groups of A. l. laniger occupied nonoverlapping home ranges of 1\u20132 ha. each and that a baby was born to four of these groups in August or September. There is some question regarding social structure. Groups consist of up to five individuals, and it has been suggested that these represent either a mated pair and young or an adult female with several generations of offspring (Klopfer and Boskoff 1979; Pollock 1979). Based on a radio-tracking study and other observations, Harcourt (1991) concluded that Avahi is monogamous, being usually found in male-female pairs that sleep and forage together. The various vocalizations include a high-pitched whistle for distant communication and perhaps territorial expression (Petter and Charles-Dominique 1979). The gestation period is four to five months, and there is normally a single young per birth. The young are born in the dry season, August\u2013November (Hayssen, Van Tienhoven, and Van Tienhoven 1993), and are transported on the back of the mother for several months."
  ), collapse = "\n"),
  status = paste(c(
    "The avahi is classified as endangered by the USDI and is on appendix 1 of the CITES. It is declining through loss of forest habitat, especially because of clearing and burning to create pastures and cropland. Unlike many primates, the avahi is extremely difficult to keep in captivity, none currently known to be held. The number of individuals in the wild may be more than 100,000 for A. l. laniger and 10,000\u2013100,000 for A. l. occidentalis (Mittermeier et al. 1994). The IUCN recognizes the latter as a separate species and classifies it as vulnerable."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Avahi account, pp. 525-526",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Avahi_snapshot.csv")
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
