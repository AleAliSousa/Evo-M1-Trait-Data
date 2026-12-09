# Nowak_1999_Mandrillus_snapshot.R
#
# Snapshot for item Nowak_1999_Mandrillus: the genus MANDRILLUS account
# in Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition,
# Johns Hopkins University Press, printed pp. 591-592 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Mandrillus_pp591-592.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own paragraph structure and printed positions -- "heading" (the
# order/family line, the genus heading, the common name, the
# two-species list and the systematics paragraph, all p. 591),
# "description" (p. 591: the measurements paragraph), "pelage"
# (p. 591: the ridges, grooves and coloration paragraph), "ecology"
# (p. 591: the beard, habitat, diet, movement, home-range and social
# unit paragraph, ending mid-word at the foot of p. 591 with "During
# the dry sea-"), "ecology_592" (p. 592: the continuation "son,
# however, ...", the Hoshino and Dixson studies and the Gartlan
# leucophaeus sentence), "reproduction" (p. 592: seasonal
# reproduction, the Carman and Feistner gestation figures, the
# interbirth interval, female maturity, the Hadidian and Bernstein
# estrous medians and the Hill gestation and longevity statements,
# ending "... adapt readily to captivity."), "status" (p. 592: the
# closing status paragraph) and "plate_592" (the photo caption block,
# which stands at the end of the account text as reported, at the
# foot of p. 592).
#
# Printed forms kept exactly as printed:
# - Ranges in this account stand in the transcription with plain
#   hyphens ("610-764 mm", "13-14 months"), and the hyphens stand as
#   transcribed; the sphinx gestation stands in its compressed
#   printed form "168-76 days"; see the reader for how it is carried.
# - The ecology paragraph breaks across the pp. 591-592 page turn
#   mid-word ("dry sea-" / "son"); the fragments stand in their own
#   blocks at their printed positions, and the caption block stands
#   after the account text at its reported position.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, description, pelage, ecology, ecology_592,
#                 reproduction, status, plate_592
#   locator       "Nowak 1999, Mandrillus account, pp. 591-592" on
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
    "PRIMATES; CERCOPITHECIDAE;",
    "Genus MANDRILLUS Ritgen, 1824",
    "Drill and Mandrill",
    "There are two species (Dandelot in Meester and Setzer 1977; Grubb 1973; Wolfheim 1983): M. sphinx (mandrill), south of Sanaga River in Cameroon, Equatorial Guinea, Gabon, Congo; M. leucophaeus (drill), from Cross River in southeastern Nigeria to Sanaga River in Cameroon, island of Bioko (Fernando Poo).",
    "Mandrillus was regarded as a subgenus of Papio by Dandelot (in Meester and Setzer 1977) and Wolfheim (1983) but as a distinct genus by Corbet and Hill (1991), Groves (1989), Grubb (1973), Hill (1970), and Napier and Napier (1985). Recent molecular and chromosomal analyses suggest that Mandrillus is less closely related to Papio than is Theropithecus (Disotell 1994)."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is about 610-764 mm and tail length is about 52-76 mm. Weight is usually about 25 kg in males and 11.5 kg in females (Napier and Napier 1985). M. sphinx, the heavier of the two species, is the largest of all monkeys, having a shoulder height of about 508 mm and a weight of up to 54 kg."
  ), collapse = "\n"),
  pelage = paste(c(
    "Both species have prominent ridges on each side of the nasal bones; these are outgrowths of ridged and grooved bone. There are usually six grooves in each main ridge on the mandrill's face. In the adult male mandrill the skin is purple in the grooves and blue on the small ridges. The median tract between the outgrowths is brilliant scarlet. The scarlet extends forward to the muzzle and on the area around the nostrils. Female and young male mandrills have less pronounced ridges and lack the purple color in the grooves, and their noses are black, not scarlet. In the drill the face is black, lacking bright coloration, and each outgrowth has only two grooves. In both species the buttock pads and the skin around them have a lilac tinge, which becomes reddish purple at the edges. The red color of the skin is the result of the distribution and richness of blood vessels. The bright color of the skin of these animals becomes more pronounced when they are excited. Jouventin (1975b) suggested that the rear coloration serves as a signal facilitating group movement through thick vegetation."
  ), collapse = "\n"),
  ecology = paste(c(
    "Both species have a beard, a crest, and a mane. The hair on the upper parts of the mandrill is tawny greenish, and that on the underparts is yellowish. The pelage of the drill is brownish. The drill and mandrill usually are found in thick rain-forest. In a study of M. sphinx in Gabon, Jouventin (1975a) generally encountered the large adults on the ground and smaller females and juveniles at midlevel in the trees. These animals were observed to begin activity at dawn, rest at midday, and enter sleeping trees at 1700-1800 hours. On the average they foraged over about 8 km per day. In Cameroon, Hoshino (1985) determined that M. sphinx moved 2.5-4.5 km per day. Both M. sphinx and M. leucophaeus feed mainly on the ground, searching for fruits, nuts, other plant material, mushrooms, invertebrates, and occasionally small vertebrates. They turn over stones and debris when seeking food. Kudo and Mitani (1985) observed a pair of mandrills attacking and killing a duiker (Cephalophus). In a study in Gabon, Jouventin (1975a) found M. sphinx to use very large home ranges, two such areas being estimated at 40 and 50 sq km. The basic social unit comprises 1 large adult male, 5-10 adult females with or without infants, and approximately 10 juveniles. During the dry sea-"
  ), collapse = "\n"),
  ecology_592 = paste(c(
    "son, however, 6-7 such harems occasionally associate to form troops of 200 or more individuals. Excess males live alone. When a group is quietly foraging, the adult male keeps to the rear, but in the event of danger he moves out to the front. Three vocalizations were identified: a contact call by the females and young, an alarm call by females and subadults, and the rallying call of the male leader. Studies of the same species in Cameroon (Hoshino et al. 1984) indicated a generally similar social structure, with an average of 13.9 individuals per adult male, sometimes larger aggregations with several adult males and some solitary males. Observations of a group of M. sphinx in a large enclosure in Gabon (Dixson, Bossi, and Wickings 1993) revealed a multimale organization with a strict dominance hierarchy. The highest-ranking males had the most prominent facial coloration and the heaviest rumps, and they associated almost exclusively with the females and sired young. Other males tended to be peripheral and solitary. Gartlan (1970) observed troops of 14-170 M. leucophaeus in western Cameroon but suggested that the larger groups were temporary aggregations and that social structure in this species is much like that of M. sphinx."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Jouventin (1975a) reported apparent seasonal reproduction for M. sphinx in Gabon, with most births occurring from January to April. Sabater Pi (1972) stated that young less than 3 months old had been taken in Equatorial Guinea in December, February, March, and June. Carman (1979) reported gestation periods of 168-76 days for captive M. sphinx. Based on observations of a captive group of M. sphinx in an enclosure of 5.3 ha., Feistner (1992) calculated an average gestation period of 176 days, an interbirth interval of 13-14 months for multiparous females, and age of sexual maturity in females as about 3.5 years. Hadidian and Bernstein (1979) listed the median estrous cycle as 33.5 days in M. sphinx and 35 days in M. leucophaeus. According to Hill (1970), mating in M. leucophaeus takes place throughout the year and the gestation period is 7.5 months. He also reported that record longevity for Mandrillus is 46 years. Both Hill (1970) and Sabater Pi (1972) indicated that despite their formidable appearance and reputation for ferocity, specimens of Mandrillus are gentle and adapt readily to captivity."
  ), collapse = "\n"),
  status = paste(c(
    "In the wild both M. sphinx and M. leucophaeus occupy relatively small ranges and are declining because of habitat loss and excessive hunting by people for food. Recent surveys indicate that hunting is mainly commercial, the meat being resold in urban centers (Blom et al. 1992). Numbers of M. leucophaeus are estimated to be fewer than 10,000 (Cox and Boer in Bowdoin et al. 1994). Considering both degree of threat and taxonomic distinctiveness, Oates (1996) ranked M. leucophaeus the African primate species most in need of conservation action. Both species are listed as endangered by the USDI and are on appendix 1 of the CITES. The IUCN classifies M. leucophaeus, the more narrowly distributed and seriously jeopardized of the two, as endangered and M. sphinx as near threatened. Blom et al. (1992) indicated that the range of M. sphinx is now more restricted in Gabon than previously reported but that there had been recent unconfirmed reports of M. leucophaeus in the country."
  ), collapse = "\n"),
  plate_592 = paste(c(
    "A. Mandrills (Mandrillus sphinx), female with baby riding in usual position, photo from Cheyenne Mountain Zoo. B. Mandrill (M. sphinx), male, photo by Bernhard Grzimek. C. Drill (M. leucophaeus), photo from Zoological Society of London."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Mandrillus account, pp. 591-592",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Mandrillus_snapshot.csv")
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
