# Nowak_1999_Xenuromys_snapshot.R
#
# Snapshot for item Nowak_1999_Xenuromys: the genus XENUROMYS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1551-1552 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGE only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Xenuromys_pp1551-1552.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: SEVEN section blocks. The account is a
# single-species genus account (X. barbatus) with no per-species
# sections; the blocks follow the account's own paragraph structure --
# "heading" (order/family line, genus heading and common name),
# "occurrence" (the single-species statement and the specimen
# localities paragraph), "description" (the measurements and pelage
# paragraph), "tate_quote" (the Tate 1951b quotation paragraph),
# "habitat" (the Flannery 1985 distribution, habits and diet paragraph,
# which ends mid-sentence at the foot of p. 1551), "plate_1551" (the
# photo caption, which stands at the foot of p. 1551 at that
# mid-sentence position) and "status" (the p. 1552 continuation and
# close: the dentary sentence completed, the rarity and IUCN sentence).
#
# Printed oddities kept exactly as printed:
# - The tail length "220-84 mm" is a REVERSED range, evidently a
#   misprint (presumably for 220-284); it stands verbatim and the
#   reader carries it with no numeric bounds.
# - The weight is printed in GRAMS ("900-1,100 grams"); the reader
#   converts it to kilograms under AdultBodyMass_kg with the gram
#   wording preserved (the Sus birth-weight precedent).
# - All three measurements rest on small samples of MALE specimens,
#   with the sample sizes printed in the sentence itself (head-body
#   of five, tail of four, weight of three); the sex and the sample
#   size stand in each row's qualifier.
# - Ranges keep the transcription's en dashes and comma thousands
#   separators, as printed.
# - The printed account gives NO author/year for the single species:
#   only the genus heading ("XENUROMYS Tate and Archbold, 1941")
#   carries author/year.
# - The heading prints the family as MURIDAE, as in 1999.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, occurrence, description, tate_quote,
#                 habitat, plate_1551, status
#   locator       "Nowak 1999, Xenuromys account, pp. 1551-1552" on
#                 every row
#   section_text  the section's account text, verbatim, "\n" between
#                 lines
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-08, from the BookReader
# page image, per the method note above.
# Human visual check of snapshot: Pending human RA.

sections <- list(
  heading = paste(c(
    "RODENTIA; MURIDAE; Genus XENUROMYS",
    "Tate and Archbold, 1941",
    "White-tailed New Guinea Rat"
  ), collapse = "\n"),
  occurrence = paste(c(
    "The single species, X. barbatus, is known only by 13 specimens from New Guinea (Flannery 1985; Menzies and Dennis 1979). One was collected in about 1900 in the southeastern part of the island; one was taken in 1939 in a heavy forest at an elevation of 75 meters near the Idenburg River in the northwestern part; one was taken in the mountains along the upper Sepik River in the north-central part; three are from Mount Dayman in the extreme southeastern part; and seven were collected in 1984 in the Yapsiei area of extreme western Papua."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length of five male specimens is 275\u2013340 mm, tail length of four is 220\u201384 mm, and weight of three was 900\u20131,100 grams (Flannery 1990b). One male is reddish brown above and buffy below; another is gray above and white below. The hands and feet are so scantily haired that they appear naked. The tail is white for at least half its length. The tail is coarsely scaled, and the unkeeled scales are arranged annularly instead of spirally."
  ), collapse = "\n"),
  tate_quote = paste(c(
    "According to Tate (1951b:284\u201385), Xenuromys comprises \u201clarge rats having the general appearance of Uromys, but with the normal overlapping scales of Rattus. . . . Unique or unusual habits may be implied by its rarity, but its feet and tail show no structural feature to indicate whether it is particularly arboreal or fossorial, nor does the pelage suggest aquatic habits.\u201d"
  ), collapse = "\n"),
  habitat = paste(c(
    "According to Flannery (1985), Xenuromys seems to be widely distributed at elevations from 75 to 1,200 meters. The single live specimen that he collected was located during the afternoon in a lair in a cleft stone in a dense rainforest. This individual attempted to escape by running along the ground rather than by climbing a tree. Xenuromys apparently feeds on soft fruits, seeds, and insects. It,"
  ), collapse = "\n"),
  plate_1551 = paste(c(
    "White-tailed New Guinea rat (Xenuromys barbatus), photos from American Museum of Natural History."
  ), collapse = "\n"),
  status = paste(c(
    "along with other large murids of New Guinea, is killed by local people who value its dentary for use as an engraving tool. It seems to be extremely rare and is now designated as near threatened by the IUCN."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Xenuromys account, pp. 1551-1552",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Xenuromys_snapshot.csv")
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
