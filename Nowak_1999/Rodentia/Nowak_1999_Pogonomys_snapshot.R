# Nowak_1999_Pogonomys_snapshot.R
#
# Snapshot for item Nowak_1999_Pogonomys: the genus POGONOMYS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1540-1542 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGE only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Pogonomys_pp1540-1542.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: TEN section blocks. The account text stands
# entirely on p. 1540; pp. 1541-1542 carry plate captions only, which
# stand in the snapshot at their printed positions as their own blocks
# and carry no statements. The p. 1540 blocks follow the account's own
# paragraph structure -- "heading" (order/family line, genus heading and
# common name), "species_list" (the four-species list), "cape_york" (the
# Cape York discovery paragraph), "chiruromys" (the Chiruromys
# paragraph), "description" (the measurements and pelage paragraph),
# "anatomy" (the climbing-adaptation and mammae paragraph), "habitat"
# (the forest, burrow and diet paragraph) and "social_reproduction" (the
# colonial nesting, litter-size and longevity paragraph).
#
# Printed details kept exactly as printed:
# - The weights are printed in GRAMS ("28-128 grams"; loriae "about
#   95 grams"); the reader converts them to kilograms under
#   AdultBodyMass_kg with the gram wording preserved (the Sus
#   birth-weight precedent).
# - Ranges keep the transcription's en dashes, as printed.
# - The species list gives NO author/year for any species: only the
#   genus heading ("POGONOMYS Milne-Edwards, 1877") carries author/year.
# - P. mollipilosus is named only as a synonym of P. macrourus (in the
#   "cape_york" block); it is not a listed species of the account.
# - Chiruromys, long a subgenus of Pogonomys, is treated in the account
#   as a separate genus and has no statements here.
# - The heading prints the family as MURIDAE, as in 1999.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, species_list, cape_york, chiruromys,
#                 description, anatomy, habitat, social_reproduction,
#                 plate_1541, plate_1542
#   locator       "Nowak 1999, Pogonomys account, pp. 1540-1542" on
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
    "RODENTIA; MURIDAE",
    "Genus POGONOMYS Milne-Edwards, 1877",
    "Prehensile-tailed Rats"
  ), collapse = "\n"),
  species_list = paste(c(
    "There are four species (Dennis and Menzies 1979; Flannery 1988, 1990b):",
    "P. macrourus, New Guinea and Yapen Island to the northwest, New Britain Island in the Bismarck Archipelago;",
    "P. championi, highlands of western Papua New Guinea;",
    "P. sylvestris, highlands of New Guinea;",
    "P. loriae, New Guinea and nearby Goodenough, Fergusson, and Normanby islands in the D'Entrecasteaux Archipelago."
  ), collapse = "\n"),
  cape_york = paste(c(
    "Pogonomys also recently was discovered on the Cape York Peninsula of northern Queensland. The specimens were referred to P. loriae Corbet and Hill (1991) and Musser and Carleton (in Wilson and Reeder 1993) and to P. mollipilosus (a synonym of P. macrourus) Mahoney and Richardson (in Bannister et al. 1988) and J. W. Winter (in Strahan 1983)."
  ), collapse = "\n"),
  chiruromys = paste(c(
    "Chiruromys, long considered a subgenus of Pogonomys, was regarded as a separate genus by Dennis and Menzies (1979), and that position is followed here."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is 92\u2013150 mm, tail length is 135\u2013254 mm, and weight is 28\u2013128 grams; P. loriae, with an average weight of about 95 grams, is the largest species (Flannery 1990b). The pelage is dense, woolly, and quite soft with few guard hairs. The numerous whiskers are long, dark, and conspicuous. The general coloration of the upper parts ranges from grayish through rufous and reddish-brown to dark brown or almost black; the paler-colored underparts are white, buffy, or grayish. The long, scantily haired, prehensile tail is coarsely scaled and mostly brown in color. In most species, however, the terminal 10\u201320 mm of the upper surface of the tail are flesh-colored, naked, and smooth. P. championi is unique in that its tail lightens with age, beginning from the distal end. Unlike most prehensile tails, the tail of Pogonomys curls backward or up, rather than downward, at the tip."
  ), collapse = "\n"),
  anatomy = paste(c(
    "Pogonomys has a short head and large eyes. The hands and feet are short, broad, and modified for climbing. There is a slightly opposable hallux with a fully developed claw. The molar teeth have a complex folded pattern. Females have six mammae."
  ), collapse = "\n"),
  habitat = paste(c(
    "Prehensile-tailed rats are found in forests from sea level to elevations of about 3,000 meters. Menzies and Dennis (1979) reported that they are nocturnal and only partly arboreal, foraging in low vegetation or on the ground and nesting in underground burrows. The nests of P. loriae are said to have several entrance tunnels that may be many meters in length. The diet consists largely of young leaves and shoots of grass and bamboo."
  ), collapse = "\n"),
  social_reproduction = paste(c(
    "Menzies and Dennis (1979) stated that these rats are colonial. A single nest may contain as many as 15 individuals of all ages and both sexes, though usually there are only 3\u20135 animals per colony. In a study in eastern Papua New Guinea, Dwyer (1975b) found that breeding apparently ceases during the dry season, from July to September, but is otherwise continuous. The usual litter size is 2\u20133 in both P. loriae and P. sylvestris and 3\u20134 in P. macrourus (McPhee 1988). According to Jones (1982), a captive P. macrourus lived two years and five months. P. championi is known only from two localities, and its limited habitat is expected to decline. The IUCN classifies it as vulnerable."
  ), collapse = "\n"),
  plate_1541 = paste(c(
    "Prehensile-tailed rat (Pogonomys sylvestris), photo by P. A. Woolley and D. Walsh."
  ), collapse = "\n"),
  plate_1542 = paste(c(
    "Prehensile-tailed rat (Pogonomys loriae), photo by P. A. Woolley and D. Walsh."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Pogonomys account, pp. 1540-1542",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Pogonomys_snapshot.csv")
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
