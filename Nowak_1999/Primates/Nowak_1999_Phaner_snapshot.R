# Nowak_1999_Phaner_snapshot.R
#
# Snapshot for item Nowak_1999_Phaner: the genus PHANER account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 510-511 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Phaner_pp510-511.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 510: the
# order/family/genus line and the common name), "taxonomy" (p. 510:
# the single-species paragraph), "description" (p. 510: the
# measurements and colour paragraph), "ecology" (p. 510: the forest
# paragraph -- habitat, resting, activity, leaping, foraging heights
# and diet), "reproduction" (p. 510: the final data paragraph -- the
# densities, the territories and vocalizations, the territory size,
# the birth timing, the single young and the longevity),
# "status_510" (p. 510: the closing paragraph's first fragment,
# ending mid-sentence at the page turn with "Of the"), "plate_511"
# (the p. 511 photo caption, printed between the fragments) and
# "status_511" (p. 511: the closing paragraph's continuation). The
# account begins in the lower part of p. 510, after the end of the
# ALLOCEBUS account, and ends on p. 511 immediately before the
# Lemuridae family heading; the HAPALEMUR account follows on p. 512.
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("227\u201385 mm",
#   "285\u2013370 mm", "300\u2013500 grams", "40\u2013870/sq km",
#   "4\u20135 meters", "8\u201310 meters",
#   "1,000\u201310,000 individuals"), and the dashes stand as
#   transcribed; the head-body range stands in its compressed printed
#   form "227\u201385" (see the reader for its expansion to 227-285).
# - The territory sentence is printed "territory size averages 4 ha.
#   and that breeding occurs during the austral spring": the full
#   stop after "ha.", where a comma might be expected, stands as
#   printed.
# - The heading calls the animal the "Fork-marked Dwarf Lemur",
#   while the p. 511 photo caption calls it the "Fork-marked mouse
#   lemur"; both stand as printed.
# - One break crosses the pp. 510-511 turn: the closing paragraph
#   breaks mid-sentence ("... individuals. Of the" / "four, the
#   IUCN classifies ..."), with the p. 511 photo caption between
#   the fragments. The fragments stand in their own blocks at their
#   printed positions.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology,
#                 reproduction, status_510, plate_511, status_511
#   locator       "Nowak 1999, Phaner account, pp. 510-511" on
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
    "PRIMATES; CHEIROGALEIDAE; Genus PHANER Gray, 1870",
    "Fork-marked Dwarf Lemur"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, P. furcifer, occupies scattered areas across northern Madagascar, a section of the west-central part of the island, and a small area in the far southeast; four distinctive subspecies now are recognized (Groves and Tattersall 1991; Mittermeier et al. 1994)."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is about 227\u201385 mm, tail length is 285\u2013370 mm, and weight is 300\u2013500 grams. The thickly furred body is reddish gray or brownish gray; the color is brightest on the head and neck. Black streaks extend from the eyes to the top of the head, where they converge in a middorsal stripe to about the hips. This particular color pattern on the top of the head results in the vernacular name. The throat and underparts are pale rufous or yellowish. The hands and feet are dark brown, and the bushy tail is dark reddish brown with a black or white tip. Phaner differs from other members of the Cheirogaleidae in chromosomal features, cranial and dental characters, the presence of distinctive dermatoglyphs and a specific marking gland on the surface of the neck, and its unique behavior (Petter and Petter-Rousseaux 1979). The second upper premolar tooth is uniquely long, resembling a second canine, and the first upper incisor is long, procumbent, and separated from the second by a gap (Groves 1989)."
  ), collapse = "\n"),
  ecology = paste(c(
    "Phaner is primarily a forest inhabitant but also frequents narrow lines of trees that project into or through savannahs. During the day some individuals use nests made by Mirza coquereli, but most rest in holes in tree trunks or branches. Phaner is active from evening to early morning. It runs quadrupedally along branches and jumps from one to another. It is capable of horizontal leaps of 4\u20135 meters but can cover 10 meters with some loss of height (Petter, Schilling, and Pariente 1975). In a study in an area of dry forest it was found to forage at heights of 8\u201310 meters and often in the treetops (Hladik, Charles-Dominique, and Petter 1980). Apparently, it neither accumulates fat reserves nor estivates (Petter 1978). It is a specialized gum eater. In October\u2013November it sometimes feeds on nectar, but its diet consists primarily of vegetable resins and insect secretions. Its keeled nails allow it to descend along smooth tree trunks to favored feeding places; there it scrapes off the bark with its incisor teeth and laps up sap (Hladik 1979; Petter, Schilling, and Pariente 1975)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Population densities of 40\u2013870/sq km have been reported (Hladik, Charles-Dominique, and Petter 1980; Pollock 1979). According to Petter and Charles-Dominique (1979), females occupy well-defined territories that may overlap to some extent. The males have individual territories, separate from those of other males but including the territories of one or more females. An associated male and female often move around together by night, with the female taking the lead. Territorial encounters are purely vocal and do not involve urine marking. Small groups of animals regularly assemble in encounter zones, all calling at once, then return to normal foraging activity. Identified vocalizations include a mild \"hong\" sound emitted every few seconds by an adult in motion; a series of \"tia\" calls exchanged by an associated pair, which may stimulate a territorial encounter with other individuals; a powerful call emitted by males for territorial purposes; and a series of staccato calls and grunts expressing agitation. Charles-Dominique and Petter (1980) stated that territory size averages 4 ha. and that breeding occurs during the austral spring. Petter, Schilling, and Pariente (1975) wrote that according to local informants, Phaner gives birth about 15 November, around the time of the first rains. The single young is initially sheltered in a tree hole, then clings to the belly of the mother, and finally rides on her back. Several individuals reportedly have lived about 12 years in captivity (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status_510 = paste(c(
    "The fork-marked dwarf lemur is declining because of loss of its forest habitat to human logging and agricultural activity. It is listed as endangered by the USDI and is on appendix 1 of the CITES. Each of the four recognized subspecies of P. furcifer was given a high-priority rating for conservation action by Mittermeier et al. (1992), and each was estimated to number 1,000\u201310,000 individuals. Of the"
  ), collapse = "\n"),
  plate_511 = paste(c(
    "Fork-marked mouse lemur (Phaner furcifer), photos by Russell A. Mittermeier."
  ), collapse = "\n"),
  status_511 = paste(c(
    "four, the IUCN classifies P. f. furcifer, of northeastern Madagascar, as near threatened and P. f. electromontis, of the extreme north, P. f. parienti, of the northwest (south of Ambanja), and P. f. pallescens, of the west and possibly the southeast, as vulnerable."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Phaner account, pp. 510-511",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Phaner_snapshot.csv")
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
