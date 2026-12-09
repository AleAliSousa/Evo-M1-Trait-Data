# Nowak_1999_Cacajao_snapshot.R
#
# Snapshot for item Nowak_1999_Cacajao: the genus CACAJAO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 547-548 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Cacajao_pp547-548.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own structure and printed positions -- "heading" (p. 547: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 547: the two-species paragraph and list),
# "plate_547" (the p. 547 photo caption), "description" (p. 548: the
# measurements and head paragraph), "coloration" (p. 548: the
# subspecies colour paragraph), "ecology" (p. 548: the long closing
# paragraph's habitat, activity, diet, group-size and colony-hierarchy
# matter, through "... without apparent injury."), "reproduction"
# (the same paragraph's breeding matter, from "The breeding season
# ..." through the Jones longevity record) and "status" (the same
# paragraph's conservation matter, from "Both species of Cacajao are
# listed ..." to the end of the account). The closing passage is one
# printed paragraph; it stands in three blocks split at sentence
# boundaries, so no token is gained or lost (the Brachyteles
# closing-paragraph precedent).
#
# Printed forms kept exactly as printed:
# - Ranges stand in the transcription with en dashes ("300\u2013570 mm",
#   "125\u2013210 mm", "2.7\u20133.5 kg", "30\u201350", "14\u201348 days"),
#   and the dashes stand as transcribed.
# - Spellings stand as printed, including "vermillion", "ouakary",
#   "ucayali" and "novaesi"; "appendix 1 of the CITES" stands with
#   the printed Arabic numeral.
# - The account begins mid-page on p. 547, in the right-hand column,
#   after the end of the Chiropotes account, and ends on p. 548; the
#   following genus is XENOTHRIX. No word or number in the account
#   needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, plate_547, description,
#                 coloration, ecology, reproduction, status
#   locator       "Nowak 1999, Cacajao account, pp. 547-548" on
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
    "PRIMATES; CEBIDAE; Genus CACAJAO",
    "Lesson, 1840",
    "Uakaris, or Uacaris"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "There are two species (Barnett and Da Cunha 1991; Boubli 1993; Cabrera 1957; Hernandez-Camacho and Cooper 1976; Hershkovitz 1972, 1987c):",
    "C. melanocephalus, southeastern Colombia, southern Venezuela, northwestern Brazil;",
    "C. calvus, upper Amazonian region of western Brazil, eastern Peru, and southern Colombia."
  ), collapse = "\n"),
  plate_547 = paste(c(
    "Red uakaris (Cacajao calvus rubicundus), photo from New York Zoological Society."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 300\u2013570 mm, tail length is 125\u2013210 mm, and weight is about 2.7\u20133.5 kg (Hershkovitz 1987c). Uakaris are the only short-tailed American monkeys, the tail being less than half the length of the head and body, often much less. The face and cheeks are almost naked, but the jaws and throat are moderately haired, sometimes with a well-developed beard. In this genus the ears are large and may resemble those of Homo. In C. calvus the top of the head may appear nearly bald, having only a few scattered silky hairs, and the ears are exposed. In C. melanocephalus the top of the head is fully haired and the ears are concealed by fur."
  ), collapse = "\n"),
  coloration = paste(c(
    "There are several rather distinctive patterns of coloration (Hershkovitz 1987c). The subspecies C. calvus calvus of northwestern Brazil, known as the \"white uakari,\" is whitish, yellowish, or buffy in color, except for the face, which is scarlet. The subspecies C. calvus ucayali of eastern Peru and immediately adjacent Brazil is entirely reddish orange or golden. C. calvus rubicundus of the Brazil-Colombia border region, sometimes called the \"red uakari,\" is bright reddish brown to chestnut brown throughout, except for the strikingly paler nape of the neck, the hands, feet, and ears, which are brown, and the face and forehead, which are almost vermillion red. The subspecies C. calvus novaesi, found farther to the east, has the same general appearance, but the pale color of the nape extends down the middle of the back. C. melanocephalus melanocephalus of southern Venezuela and adjacent Brazil, the \"black-headed uakari,\" is chestnut brown, except for the face, shoulders, arms, hands, feet, and lower surface of the tail, which are black. C. melanocephalus ouakary of northwestern Brazil and adjacent Colombia looks about the same, but the middle of the back is a contrasting pale orange, golden, or buffy."
  ), collapse = "\n"),
  ecology = paste(c(
    "Uakaris are more restricted in habitat than most South American primates; they seem to be found mostly along small rivers and lakes within forests and to avoid the margins of large rivers (Mittermeier and Coimbra-Filho 1977). They frequent the tops of large trees and rarely descend to the ground, at least during the part of the year when the forest floor is flooded. They are most active during the daytime and progress quite rapidly and nimbly on all fours but do not leap. Uakaris subsist chiefly on fruits but probably also eat leaves, insects, and other small animals. In Brazil, Mittermeier and Coimbra-Filho (1977) observed groups of 10 to more than 30 individuals and heard reports that groups of 30\u201350 were not rare and that some troops contained as many as 100 animals. Fontaine and DuMond (1977) reported that the members of a captive colony of C. calvus rubicundus in Florida established a linear dominance hierarchy through noisy fighting but without apparent injury."
  ), collapse = "\n"),
  reproduction = paste(c(
    "The breeding season in this and other captive groups in the Northern Hemisphere lasts from May to October. Females in the Florida colony were able to breed at 3 years, and one produced viable young until 11 years. Males became proven breeders at 6 years. Females gave birth to one young at a time, at intervals of about 2 years. One female appeared to be about 12 years old when brought into the colony and then lived for 11 more years. Hayssen, Van Tienhoven, and Van Tienhoven (1993) listed an estrous cycle of 14\u201348 days and a lactation period of about 21 months. According to Marvin L. Jones (Zoological Society of San Diego, pers. comm., 1995), a captive specimen of C. calvus rubicundus lived to at least 31 years."
  ), collapse = "\n"),
  status = paste(c(
    "Both species of Cacajao are listed as endangered by the USDI and are on appendix 1 of the CITES. The IUCN classifies the subspecies C. calvus ucayali as vulnerable and the subspecies C. c. calvus, C. c. rubicundus, and C. c. novaesi as endangered. All are declining because of human disruption of their limited habitat. C. melanocephalus is not now classified by the IUCN. C. melanocephalus ouakary of northwestern Brazil and adjacent Colombia is the most widely distributed subspecies. Barnett and Da Cunha (1991) reported that it still is common, even in the vicinity of long-established villages, but that it is subject to heavy hunting pressure and is declining in those areas now being settled and disrupted. C. calvus has become rare in Peru because of excessive hunting and collection for use as a pet. The subspecies C. calvus calvus is naturally restricted to a very small area surrounded by rivers in northwestern Brazil. Although it is not often hunted at present, increased access to its range could lead to greater pressure by people and rapid extermination. Ayres and Johns (1987) reported the principal threat to C. c. calvus to be the growth of the timber industry."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Cacajao account, pp. 547-548",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Cacajao_snapshot.csv")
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
