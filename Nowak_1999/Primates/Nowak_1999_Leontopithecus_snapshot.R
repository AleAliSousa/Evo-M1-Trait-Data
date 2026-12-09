# Nowak_1999_Leontopithecus_snapshot.R
#
# Snapshot for item Nowak_1999_Leontopithecus: the genus
# LEONTOPITHECUS account in Nowak, R. M. (1999) Walker's Mammals of
# the World, 6th edition, Johns Hopkins University Press, printed
# pp. 567-569 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Leontopithecus_pp567-569.md and this
# script embeds it verbatim. Running heads are not part of the blocks.
#
# Layout of this snapshot: THIRTEEN section blocks following the
# account's own structure and printed positions -- "heading" (p. 567:
# the order/family/genus line and author line, and the common name),
# "taxonomy" (p. 567: the four-species paragraph), "taxonomy_note"
# (p. 567: the Leontideus / Hershkovitz paragraph), "description"
# (p. 567: the measurements and pelage paragraph), "habitat" (p. 567:
# the forest-preference paragraph, ending mid-word at the page turn),
# "plate_568" (the p. 568 photo caption, printed between the
# fragments), "habitat_568" (p. 568: the paragraph's continuation),
# "ecology" (p. 568: the long paragraph carrying the densities, home
# ranges, territory sizes, group sizes and the whole reproduction
# set), "status" (p. 568: the endangered paragraph), "rosalia"
# (p. 568: the L. rosalia paragraph, ending mid-word at the page
# turn), "rosalia_569" (p. 569: the paragraph's continuation),
# "chrysomelas" (p. 569: the L. chrysomelas paragraph) and "caissara"
# (p. 569: the closing L. caissara paragraph).
#
# Printed forms kept exactly as printed:
# - Place names stand unaccented as printed (Sao Paulo, Parana,
#   Sao Joao); no diacritic is supplied.
# - Two breaks cross page turns mid-word: the habitat paragraph
#   breaks at pp. 567-568 ("... They are primarily in-" /
#   "sectivorous and frugivorous ...") with the p. 568 photo caption
#   between the fragments, and the rosalia paragraph breaks at
#   pp. 568-569 ("The total wild popula-" / "tion of L. rosalia
#   ..."). The fragments stand in their own blocks at their printed
#   positions (the Callimico / Avahi / Arctocebus page-turn
#   precedent).
# - The home-range and territory figures print their unit with the
#   book's full stop ("up to 200 ha.", "average 75 ha."); the stops
#   stand in the snapshot text.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, taxonomy, taxonomy_note, description,
#                 habitat, plate_568, habitat_568, ecology, status,
#                 rosalia, rosalia_569, chrysomelas, caissara
#   locator       "Nowak 1999, Leontopithecus account, pp. 567-569"
#                 on every row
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
    "PRIMATES; CALLITRICHIDAE; Genus LEONTOPITHECUS",
    "Lesson, 1840",
    "Lion Tamarins"
  ), collapse = "\n"),
  taxonomy = paste(c(
    "There are four species, all in the lowland rainforests of southeastern Brazil (Coimbra-Filho and Mittermeier 1977a; Lorini and Persson 1990; Pinto and Tavares 1994; Rosenberger and Coimbra-Filho 1984; Rylands, Coimbra-Filho, and Mittermeier 1993): L. chrysopygus (black lion tamarin), state of Sao Paulo; L. caissara (black-headed lion tamarin), Superagui Island and nearby mainland of states of Parana and Sao Paulo; L. chrysomelas (golden-headed lion tamarin), state of Bahia and extreme northeastern Minas Gerais; L. rosalia (golden lion tamarin), state of Rio de Janeiro."
  ), collapse = "\n"),
  taxonomy_note = paste(c(
    "The name Leontideus Cabrera, 1956, often has been used for this genus. Hershkovitz (1977) considered the species to be color grades of an otherwise morphologically uniform species, L. rosalia, but Rosenberger and Coimbra-Filho (1984) showed that they are distinct in cranial and dental characters as well as in color."
  ), collapse = "\n"),
  description = paste(c(
    "Head and body length is about 200\u2013336 mm, tail length is 315\u2013400 mm, and adult weight is 600\u2013800 grams (Kleiman 1981). The pelage is long and silky; the common name \"lion\" refers to the mane on the shoulders. L. chrysopygus is mostly black with a gold rump and thighs; L. caissara is mostly gold with black head, hands, feet, and tail; L. chrysomelas also is mostly black but has a golden mane; and L. rosalia is entirely gold, reddish, or buffy to white (Hershkovitz 1977; Lorini and Persson 1990)."
  ), collapse = "\n"),
  habitat = paste(c(
    "Lion tamarins prefer primary tropical forest but have been reported in secondary forest and areas under partial cultivation. They are usually found at a height of 3\u201310 meters in the trees, where interlacing branches, vines, and epiphytes provide optimum shelter and an abundance of insect and small vertebrate prey. They are diurnal, sleeping at night in tree holes or occasionally in vines or epiphytes (Coimbra-Filho and Mittermeier 1977a; Hershkovitz 1977). Groups forage along a path of about 1,300\u20132,600 meters each day (Rylands 1993a). The animals leap from branch to branch with great agility. They are primarily in-"
  ), collapse = "\n"),
  plate_568 = paste(c(
    "Golden lion tamarin (Leontopithecus rosalia), photo from New York Zoological Society."
  ), collapse = "\n"),
  habitat_568 = paste(c(
    "sectivorous and frugivorous but also eat spiders, snails, small lizards, birds' eggs, small birds, and plant exudates."
  ), collapse = "\n"),
  ecology = paste(c(
    "Leontopithecus occurs at population densities of about 1\u201317/sq km and groups occupy home ranges of up to 200 ha. (Rylands 1993a). A portion of the home range appears to be a territory that is defended from other groups (Peres 1989). Territory size has been found to average 75 ha. for L. chrysomelas and 42 ha. for L. rosalia (Dietz, De Sousa, and Da Silva 1994). Groups consist of 2\u201311, usually 3\u20137, related individuals, but temporary associations of 15\u201316 have been observed. The basic group is thought to consist of a mated pair plus their young of one or more years. Although adults of the same sex have been reported to be extremely aggressive toward one another, even fighting to the death if kept together, numerous observations now indicate that natural groups frequently contain more than one adult of each sex. The dominant adult male and female of a group form a permanent pair bond, are equal in rank, and share responsibility for raising the young. In the rate of dispersal of subordinate adults, groups of Leontopithecus probably are comparable to those of Saguinus rather than to the more stable groups of Callithrix (Coimbra-Filho and Mittermeier 1973a, 1977a; Rylands 1993a; Snyder 1974). McLanahan and Green (1977) identified 17 types of vocalization, grouped into several classes with such associations as trills (for solo activity), clucks (for foraging), long calls (for vigilance), and whines (for contact). The dominant female of a group may inhibit reproductive activity in other females, but unlike the process discussed in the account of Callithrix, this one seems to be strictly behavioral and does not involve physiological mechanisms. This results in a more flexible mating system, perhaps associated with resource availability, and in some groups there is mating by more than one female (Dietz and Baker 1993; Rylands 1993a). Leontopithecus apparently is a seasonal breeder. In Brazil births occur from September to March, the warmest and wettest period of the year (Coimbra-Filho and Mittermeier 1973a). In captivity in the Northern Hemisphere most litters are born from January to June. The estrous cycle averages about 2\u20133 weeks and gestation averages 128 days, ranging from 125 to 132 days. Of the recorded births in the National Zoo in Washington, D.C., 116 were of twins, 41 were single, and 8 were of triplets (Kleiman 1977b). The young are born fully furred with their eyes open and weigh an average of 60.6 grams (Kleiman 1981). Within a few days after a birth the father begins to carry the infant at times, and he is the principal carrier after the third week. Juvenile members of the family also carry and care for the newborn (Kleiman 1981). Weaning is complete at 12 weeks (Hayssen, Van Tienhoven, and Van Tienhoven 1993). Sexual maturity is reached by males at about 24 months and by females at 18 months (Eisenberg 1977). Life span in captivity, when the animals are well cared for, can be 15 years or longer. One specimen of L. rosalia was still living in December 1995 at an age of 28 years and 2 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995)."
  ), collapse = "\n"),
  status = paste(c(
    "Lion tamarins are among the world's most critically endangered mammals. They are classified as endangered by the USDI and are on appendix 1 of the CITES. The IUCN now designates L. chrysomelas as endangered and the other three species as critically endangered. They are found in the part of Brazil that has the densest human population. They have declined largely because of destruction of their forest habitat for lumber, agriculture, pasture, and housing. Until the 1960s they also were subject to considerable exportation for use in zoos, laboratories, and the pet trade."
  ), collapse = "\n"),
  rosalia = paste(c(
    "In the nineteenth century the species L. rosalia occurred across most of the present state of Rio de Janeiro. Attempts to establish reserves for L. rosalia failed in the 1960s, and two prime sites were deforested in 1971 when money could not be found for purchase (Coimbra-Filho and Mittermeier 1977a). L. rosalia now is restricted to the Sao Joao Basin in Rio de Janeiro, where the habitat it currently occupies totals about 105 sq km and is continuing to decline. A 5,500-ha. reserve for L. rosalia was established in the mid-1970s and is now the site of a reintroduction program. Intensive efforts to establish a captive breeding pool for L. rosalia were begun in the 1960s. By 1983 the captive population of that species contained about 370 animals and was increasing at a rate of 20\u201325 percent annually. Efforts to reintroduce some of these captives were initiated in Brazil in 1984 and eventually achieved a high degree of success, including substantial reproduction in the wild (Beck et al. 1991; Kleiman et al. 1986). The captive population has now leveled off at just over 500 and is being intensively managed for genetic viability (Rylands 1994). The total wild popula-"
  ), collapse = "\n"),
  rosalia_569 = paste(c(
    "tion of L. rosalia is now estimated at 560 individuals, including about 39 surviving reintroduced animals and 53 of their offspring (Mallinson 1994)."
  ), collapse = "\n"),
  chrysomelas = paste(c(
    "L. chrysomelas has always been restricted to a small coastal area of the state of Bahia and extreme northeastern Minas Gerais, but its range is now fragmented. A reserve of about 11,400 ha. was authorized for its protection, but only about 7,000 ha. has been purchased and much of that has been taken over by squatters (Mittermeier et al. 1986; Oliver and Santos 1991; Rylands 1994). The species also is able to use some of the cocoa plantations within its range since cocoa is grown in the shade and many large forest trees are left standing for this purpose. The great majority of wild individuals thus do not live in officially protected areas. Although the total remaining range is about 37,500 sq km, suitable habitat is fragmented and declining precipitously. During the 1980s a substantial number of L. chrysomelas were exported illegally from Brazil to various other countries. An international project to recover these animals was largely successful and contributed to the start of a captive breeding pool of L. chrysomelas (Mallinson 1987). Although once thought to number only about 200 individuals, a recent study has estimated the total population of L. chrysomelas to be 4,500\u20138,500 (Santos, Rylands, and Mittermeier, unpubl.). There are now about 130 animals in captivity (Mallinson 1994)."
  ), collapse = "\n"),
  caissara = paste(c(
    "L. caissara is restricted to Superagui Island and to an adjacent small area on the coast of the state of Parana. Most of its habitat is within a national park that contains about 21,500 ha. of forest. A reserve of 3,000 ha. was created for its protection. There are about 1,000 in the wild and another 80 in captivity (Lorini and Persson 1990). A captive population of L. caissara was established with animals captured for translocation after the discovery that their natural habitat on Superagui Island was being cleared (Lorini and Persson 1990)."
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Leontopithecus account, pp. 567-569",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Leontopithecus_snapshot.csv")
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
