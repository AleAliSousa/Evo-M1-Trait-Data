# Nowak_1999_Nasalis_snapshot.R
#
# Snapshot for item Nowak_1999_Nasalis: the genus NASALIS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 595-596 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Nasalis_pp595-596.md and this script
# embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: FOURTEEN section blocks following the
# account's own structure and printed positions -- "heading"
# (p. 595: the order/family/genus line with the author line, and the
# common name), "taxonomy" (p. 595: the single-species paragraph),
# "description" (p. 595: the measurements paragraph), "ecology"
# (p. 595: the habitat, activity and diet paragraph),
# "density_home_range" (p. 595: the Kern densities and home ranges,
# the Kawabe and Mano troops and the Macdonald group sizes),
# "social" (p. 595: the calls and the Bennett and Sebastian harems
# paragraph, ending mid-sentence at the page turn -- "... a single
# adult male"), "plate_595" (the p. 595 photo caption, printed
# between the fragments of the split sentence), "plate_596" (the
# p. 596 photo caption, printed at the head of p. 596 before the
# split sentence's completion), "social_596" (p. 596: the split
# sentence's completion and the female-transfer sentences),
# "yeager" (p. 596: the Yeager averages paragraph),
# "social_organization" (p. 596: the bands and one-male groups
# paragraph), "reproduction" (p. 596: the breeding-season,
# gestation and weaning sentences), "captivity" (p. 596: the
# captive-keeping paragraph with the Jones longevity record) and
# "status" (p. 596: the closing paragraph). The captions stand at
# their printed positions, so no token is gained or lost (the
# Arctocebus / Indri / Lemur split-sentence precedents).
#
# Printed forms kept exactly as printed:
# - Ranges in this account stand in the transcription with HYPHENS,
#   as printed ("660-762 mm", "533-609 mm", "16.0-22.5 kg",
#   "7-11 kg", "559-762 mm", "12-27", "11-32", "2-63", "6-16",
#   "2-7", "3-23", "1-9"), and the hyphens stand as transcribed --
#   unlike the en dashes of some neighbouring accounts.
# - The quotation marks are the straight marks of the transcription
#   ("honk", "kee-honk", "bands", "all-male", "one-male").
# - The account runs from p. 595 to p. 596; the following genus is
#   SIMIAS, whose account begins on p. 596. No word or number in
#   the account needed to be marked [illegible].
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, description, ecology,
#                 density_home_range, social, plate_595, plate_596,
#                 social_596, yeager, social_organization,
#                 reproduction, captivity, status
#   locator       "Nowak 1999, Nasalis account, pp. 595-596" on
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
    "PRIMATES; CERCOPITHECIDAE; Genus NASALIS E. Geoffroy St.-Hilaire, 1812",
    "Proboscis Monkey"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "The single species, N. larvatus, occurs on Borneo (Groves 1970a). Simias (see account thereof) sometimes is considered part of Nasalis."
  ), collapse = "\n"),
  description = paste(c(
    "Males have a head and body length of 660-762 mm and weigh 16.0-22.5 kg; females have a head and body length of 533-609 mm and weigh 7-11 kg. Tail length is 559-762 mm. The upper parts vary from chestnut brown to cinnamon rufous, and the lighter underparts are usually creamy, creamy buff, or grayish. The skin of the face is entirely rufous. The outstanding feature of the genus is the protruding nose, which becomes long and pendulous in old males; it is less developed in females. In young animals the nose is turned upward as in Simias. The large nostrils open downward. Bennett (1987) suggested that the nose may be involved with attracting females or radiating excess body heat. She stated also that the feet are partially webbed, thereby facilitating swimming and perhaps walking on mangrove mud."
  ), collapse = "\n"),
  ecology = paste(c(
    "The proboscis monkey is usually found near fresh water in lowland rainforest or mangrove swamp. Kawabe and Mano (1972) noted that it seemed to depend on mangrove trees for resting and sleeping. Salter et al. (1985) found it to sleep primarily along the edge of a river by night and to move an average of 1,312 meters during the day. Kern (1964) reported it to be active throughout the day, with a peak extending from late afternoon to dark. He observed it swimming both on the surface and underwater and considered it the best swimmer among primates. A dive of an entire group from a height of about 16 meters was witnessed. Kern found that 95 percent of the diet consisted of leaves, pedada leaves being favored. Fruits and flowers were also eaten. In contrast, Yeager (1989) recorded leaves being eaten in 52 percent of observations and fruits in 40 percent, and seed-eating was a specialization."
  ), collapse = "\n"),
  density_home_range = paste(c(
    "Kern (1964) reported a population density of about 9/sq km. Three troops each had a home range of about 2 sq km, and they moved through these areas randomly, with the animals spread out over about 0.5 km. At night each individual slept alone in a tree. Group size averaged 20 (12-27) animals. Kawabe and Mano (1972) reported troops to contain 11-32 monkeys, of which several were adult males and considerably more were adult females and young. The adult males would confront intruders while others departed. Macdonald (1982) observed group sizes of 2-63 animals and suggested that larger parties were temporary foraging aggregations."
  ), collapse = "\n"),
  social = paste(c(
    "The call of the male is a drawn-out, resonant \"honk\" or \"kee-honk\"; that of the female \"has a milder, petulant, rather resounding cry faintly suggestive of a goose.\" In forests along the Samunsam River in Sarawak, Bennett and Sebastian (1988) found a population density of 5.93/sq km. Most of the animals were organized into groups that generally stayed within 600 meters of the river and had a daily average movement of 483 meters. The basic social unit was a relatively stable harem that used an average length of 6.4 km of river and had an average size of 9 (6-16) individuals. Each harem had a single adult male"
  ), collapse = "\n"),
  plate_595 = paste(c(
    "Proboscis monkeys (Nasalis larvatus), photo by Hilmi Oesman."
  ), collapse = "\n"),
  plate_596 = paste(c(
    "Proboscis monkey (Nasalis larvatus), photo by Bernhard Grzimek."
  ), collapse = "\n"),
  social_596 = paste(c(
    "and 2-7 adult females. Different groups frequently joined together by day to forage and often spent the night in close proximity. The harems were never observed to split into subgroups. Young females commonly transferred from one group to another, either before or after reaching reproductive age. Juvenile males regularly left their natal groups and moved about alone for a while in order to form bachelor bands."
  ), collapse = "\n"),
  yeager = paste(c(
    "Based on a year of observations in the Indonesian portion of Borneo, Yeager (1989, 1990, 1991, 1992) reported an average population density of 63/sq km, an average group home range of 130.3 ha, and an average group size of 12 (3-23) animals."
  ), collapse = "\n"),
  social_organization = paste(c(
    "Social organization was found to closely resemble that of Theropithecus, there being \"bands\" comprising a number of associated groups that moved and rested in proximity and both \"all-male\" and \"one-male\" groups. The latter units, aside from the single male, contained 1-9 females and their young. Female bonding was the most important factor in holding the groups together, with young females remaining in their mother's unit and young males leaving to join an all-male group. Although agonistic displays were common, serious fighting was rare and bands tended to avoid one another. The females of a one-male unit seemed to initiate movement, and the male sometimes acted to stop agonistic behavior between other group members."
  ), collapse = "\n"),
  reproduction = paste(c(
    "There appears to be no restricted breeding season; a single young is the rule, after a gestation period of about 166 days (Schultz 1942). Weaning is complete at 7 months (Hayssen, Van Tienhoven, and Van Tienhoven 1993)."
  ), collapse = "\n"),
  captivity = paste(c(
    "For many years the proboscis monkey was considered difficult or impossible to maintain in captivity, but according to Olney, Ellis, and Fisken (1994), zoos held 16 specimens, of which 14 had been born in captivity. One captive individual lived for about 23 years (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "N. larvatus is classified as vulnerable by the IUCN and as endangered by the USDI and is on appendix 1 of the CITES. This species was long considered safe from severe human disturbance because of its prime habitat in inaccessible mangrove swamps. Now, however, improved technology is allowing the economical clear-cutting of mangroves, and the proboscis monkey is declining. MacKinnon (1986) estimated that suitable habitat has fallen from 19,622 to 10,438 sq km and that the latter area is occupied by 260,950 individuals."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Nasalis account, pp. 595-596",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Nasalis_snapshot.csv")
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
