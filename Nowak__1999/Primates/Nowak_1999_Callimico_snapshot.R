# Nowak_1999_Callimico_snapshot.R
#
# Snapshot for item Nowak_1999_Callimico: the genus CALLIMICO account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 559-560 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Callimico_pp559-560.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks following the account's
# own structure and printed positions -- "heading" (p. 559: the
# order/family/genus line and author line, and the common name),
# "taxonomy" (p. 559: the single-species paragraph), "description"
# (p. 559: the measurements and pelage paragraph), "morphology"
# (p. 559: the facial-appearance and dental paragraph), "habitat"
# (p. 559: the forest-preference paragraph), "ecology" (p. 559: the
# northwestern Bolivia study paragraph -- home ranges and group sizes),
# "reproduction_559" (p. 559: the births and reproduction paragraph,
# ending mid-word at the page turn), "plate_560" (the p. 560 photo
# caption, printed between the fragments), "reproduction_560" (p. 560:
# the paragraph's continuation -- sexual maturity and the longevity
# record) and "status" (p. 560: the closing paragraph).
#
# Printed forms kept exactly as printed:
# - The compressed ranges stand as printed: head and body length
#   "210\u201334 mm" and the gestation range "139\u201380 days". The
#   reader expands both (the Galagoides / Saguinus compressed-form
#   precedent); the printed forms stand in value_as_printed.
# - One break crosses the pp. 559-560 turn: the reproduction paragraph
#   breaks mid-word ("... Weaning is completed by 12 weeks and sex-" /
#   "ual maturity is attained at 18\u201324 months ...") with the
#   p. 560 photo caption between the fragments. The fragments stand in
#   their own blocks at their printed positions (the Avahi /
#   Arctocebus page-turn precedent).
# - The caption names the animal "Goeldi's marmoset", the heading
#   "Goeldi's Monkey"; both stand as printed.
# - The vocalisation stands as transcribed with its quotation marks
#   ("truuu", three u's).
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, morphology, habitat,
#                 ecology, reproduction_559, plate_560, reproduction_560,
#                 status
#   locator       "Nowak 1999, Callimico account, pp. 559-560" on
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
    "PRIMATES; CALLITRICHIDAE; Genus CALLIMICO",
    "Miranda Ribeiro, 1911",
    "Goeldi's Monkey"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, C. goeldii, occurs in the upper Amazonian rainforests of southern Colombia, eastern Ecuador, eastern Peru, western Brazil, and northern Bolivia. Although here referred to the Callitrichidae, Hershkovitz (1977) observed that it is not a callitrichid or a cebid, nor a link between the two, and thus should be placed in a separate family. A recent analysis of DNA (Montagnon, Crovella, and Rumpler 1993), however, indicates that Callimico is part of the group here designated the family Callitrichidae; most other authorities now seem to agree (see the family account, above)."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 210\u201334 mm, tail length is 255\u2013324 mm, and adult weight is 393\u2013860 grams (Hershkovitz 1977). Adults are brownish black with buffy markings on the back of the neck and two or three light buff-colored rings on the basal part of the tail. Young animals lack the buffy tail rings and sometimes the buff on the back. The head or even the entire dorsal surface may be spotted with white. The hair is thick and soft. There are no ear tufts. A mane drapes from the neck and shoulders, and the elongated hairs of the rump extend skirtlike over the base of the tail."
  ), collapse = "\n"),
  morphology = paste(c(
    "Although the facial appearance, foot structure, and clawlike nails resemble those of other callitrichids, the dental formula and cranial configuration are like those of the Cebidae. Callimico differs from the Cebidae in the structure of the molar teeth, for example, in the absence of external cingula on the lower molars (Hershkovitz 1977)."
  ), collapse = "\n"),
  habitat = paste(c(
    "Information available to Hershkovitz (1977) indicated that Callimico prefers deep, mature forests and is relatively rare in areas generally accessible to people. Mittermeier and Coimbra-Filho (1977) observed that Callimico occurs in bamboo forest, secondary forest, and primary forest but is naturally rare and very sparsely distributed. Hernandez-Camacho and Cooper (1976) stated that this monkey is found most frequently in the understory and on the ground. The diet includes fruits, insects, and some vertebrates."
  ), collapse = "\n"),
  ecology = paste(c(
    "In a study in a seasonally dry rainforest in northwestern Bolivia, Pook and Pook (1981) located only a single group within an area of 4 sq km. Groups were largely isolated from one another, and no interaction was seen. The main study group had a home range of 30\u201360 ha. It traveled about 2 km per day, usually at a height of a few meters, but occasionally came to the ground or climbed to the tops of trees to feed. Leaps of up to 4 meters were made without loss of height. Average group size was 6 individuals, but the main study group had 8, including an adult male and more than 1 breeding female. Members usually remained well within 15 meters of one another and maintained contact by a shrill call. Studies by Masataka (1981a, 1981b) in the same area suggest a similar social structure and support other new evidence that callitrichids are not monogamous. The main study group contained about 6 individuals, including 1 adult male and 2 breeding females, and membership was not exclusive. Also in northern Bolivia, Christen and Geissmann (1994) observed groups of 2\u20135 individuals occupying adjacent home ranges, one of which was 80 ha. Old reports of troops of up to 40 individuals may have been exaggerated or mistaken. Masataka (1982) reported 40 different vocalizations in his wild study group. These sounds included a whistle for long-distance contact, trills for alarm and warning, and a \"truuu\" during agonistic behavior."
  ), collapse = "\n"),
  reproduction_559 = paste(c(
    "Births have taken place throughout the year in captivity (Beck et al. 1982), but in northwestern Bolivia they occur mainly in the early wet season, September\u2013November (Masataka 1981a; Pook and Pook 1981). Females are polyestrous, the estrous cycle is about 22\u201324 days, estrus lasts about 7 days, and gestation averages about 155 days, but the reported range is 139\u201380 days. Twins occur rarely in captivity, but normally there is a single young weighing 30\u201360 grams at birth. It is handled solely by its mother for about the first 10\u201320 days of life, but subsequently there is increasing participation in its care by other members of the group. At 7 weeks the young is able to move about and forage on its own. Weaning is completed by 12 weeks and sex-"
  ), collapse = "\n"),
  plate_560 = paste(c(
    "Goeldi's marmoset (Callimico goeldii), photo by Ernest P. Walker."
  ), collapse = "\n"),
  reproduction_560 = paste(c(
    "ual maturity is attained at 18\u201324 months (Altmann, Warneke, and Ramer 1988; Hayssen, Van Tienhoven, and Van Tienhoven 1993; Heltne, Turner, and Scott 1976; Hershkovitz 1977; Mallinson 1977). Maximum recorded longevity is 17.9 years (Ross 1991)."
  ), collapse = "\n"),
  status = paste(c(
    "Goeldi's monkey is classified as endangered by the USDI and as vulnerable by the IUCN and is on appendix 1 of the CITES. Its natural rarity and apparently specialized habitat make it vulnerable to such adverse factors as habitat destruction and hunting, and parts of its range may soon come under development (Thornback and Jenkins 1982)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Callimico account, pp. 559-560",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Callimico_snapshot.csv")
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
