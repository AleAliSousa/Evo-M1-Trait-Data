# Nowak_1999_Arctocebus_snapshot.R
#
# Snapshot for item Nowak_1999_Arctocebus: the genus ARCTOCEBUS
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 495-496
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Arctocebus_pp495-496.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 495: the
# order/family/genus line and author line, the common name, and the
# taxonomy paragraph), "description" (p. 495: the measurements and
# colour paragraph), "ecology" (p. 495: the habitat and population
# density paragraph), "reproduction" (p. 495: the solitary-habits
# paragraph -- the estrous cycle, the gestation, the birth weight, the
# litter, the weaning, the maturity age and the Jones longevity
# record), "status" (p. 495: the closing paragraph's first fragment,
# which ends mid-sentence at the page turn with "It is"), "plate_495"
# (the p. 495 photo caption, printed between the fragments) and
# "status_496" (p. 496: the continuation of the closing paragraph).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("229\u2013305 mm",
#   "266\u2013465 grams"), and the dashes stand as transcribed; the
#   gestation stands in its compressed printed form "131\u201336 days"
#   (see the reader for its expansion to 131-136).
# - The tail prints no measurement: "the tail is only a slight
#   protuberance" stands in the description block, and no tail figure
#   is carried anywhere (see the reader).
# - One break crosses the pp. 495-496 turn: the closing paragraph
#   breaks mid-sentence ("It is" / "on appendix 2 of the CITES ...")
#   with the p. 495 caption between the fragments. The fragments stand
#   in their own blocks at their printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, ecology, reproduction, status,
#                 plate_495, status_496
#   locator       "Nowak 1999, Arctocebus account, pp. 495-496" on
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
    "PRIMATES; LORISIDAE; Genus ARCTOCEBUS",
    "Gray, 1863",
    "Golden Potto, or Angwantibo",
    "Petter and Petter-Rousseaux (1979) recognized a single species, A. calabarensis, occurring in the tropical forest belt from southeastern Nigeria to southern Congo and western Zaire. Groves (1989 and in Wilson and Reeder 1993) accepted the distinction of a second, allopatric species, A. aureus, occupying that part of the range of the genus to the south of the Sanaga River, which runs through central Cameroon."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 229\u2013305 mm and the tail is only a slight protuberance. Napier and Napier (1967) gave the weight as 266\u2013465 grams. The fur has a golden sheen and is thick, long, and wool-like over the body, but the hands and feet are thinly haired. The species or subspecies aureus is generally bright golden red above and grayish beneath; the species or subspecies calabarensis is yellowish brown to fawn above and paler, almost whitish, on the underparts. The face is darker than the back, and the sides of the face are light. There is a white line from the brow to the nose. Arctocebus resembles Perodicticus, and the two are frequently confused. Arctocebus is slightly smaller and has a relatively longer face. The index finger is reduced to a mere stub. The feet of Arctocebus are well suited for grasping for long periods of time with little or no change of position."
  ), collapse = "\n"),
  ecology = paste(c(
    "Although found within the overall tropical forest region, the golden potto seems to prefer clearings where trees have been felled by storms or areas of young secondary growth with dense and intricate vegetation. In primary forest it has never been observed at a height above 15 meters, and it is generally found below 5 meters in the undergrowth. It is nocturnal, sleeping by day in thick foliage. It moves with a stealthy, slow climb in which three extremities are involved in gripping supports at any one time. If threatened, it will remain firmly attached to a branch with its body rolled into a ball, and it may reach out under an arm to bite. The diet consists largely of insects, mostly caterpillars in some areas, and also includes fruits. Insects may be located under leaves by smell, and this primate also may rear on its hind legs to catch moths in flight. Population density has been estimated at 2/sq km in primary forest and 7/sq km in clearings and secondary forest (Charles-Dominique 1977; Charles-Dominique and Bearder 1979; Hladik 1979; Walker 1979)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "The golden potto appears to be a generally solitary species. Several vocalizations have been reported, including a deep, hoarse growl in agonistic encounters and a fairly powerful call for distant communication (Petter and Charles-Dominique 1979). Estrous cycles of 36\u201345 days have been recorded in a captive female (Van Horn and Eaton 1979). Females apparently can breed more than once a year, and in Gabon births have been observed throughout the year, but with a minimum number from June to August. The gestation period is 131\u201336 days, and weight at birth is 24\u201330 grams. There is one young per birth. It clings to the belly of the female for about 3\u20134 months, after which time it is weaned and begins to follow the mother or ride dorsally. Adult weight and sexual maturity are attained at 8\u201310 months (Charles-Dominique 1977). Record longevity is 13 years (Jones 1982)."
  ), collapse = "\n"),
  status = paste(c(
    "Arctocebus is threatened by loss of forest habitat to logging and cultivation and by being hunted for its meat. Its ability to inhabit secondary forests, however, may give it a chance to survive (Lee, Thornback, and Bennett 1988). It is"
  ), collapse = "\n"),
  plate_495 = paste(c(
    "Golden potto (Arctocebus calabarensis), photo from Zoological Society of London. A. Left hand spread; B. Left foot in natural position as seen from above; C. The same as seen from below, photos from Proc. Zool. Soc. London."
  ), collapse = "\n"),
  status_496 = paste(c(
    "on appendix 2 of the CITES. The IUCN distinguishes A. aureus and A. calabarensis as separate species and designates both as near threatened."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Arctocebus account, pp. 495-496",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Arctocebus_snapshot.csv")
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
