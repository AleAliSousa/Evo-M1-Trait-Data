# Nowak_1999_Hystrix_snapshot.R
#
# Snapshot for item Nowak_1999_Hystrix: the genus HYSTRIX account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1645-1649 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-08), because this
# scan's text layer is not trusted for names or figures; the filed
# transcription is transcriptions/Hystrix_pp1645-1649.md and this script
# embeds it verbatim. Words hyphenated across line breaks were joined
# by the transcriber. Running heads are not part of the blocks.
#
# Layout of this snapshot: EIGHT section blocks following the account's
# own paragraph structure -- "heading" (the order/family line, the genus
# heading, the common name and the three-subgenus, eight-species list,
# p. 1645), "thecurus" (the Thecurus paragraph, p. 1646), "acanthion"
# (the Acanthion paragraph, p. 1646), "hystrix_subgenus" (the subgenus
# Hystrix paragraph, split across pp. 1646-1647 mid-word
# ("espe-" / "cially") with the p. 1647 Sumatran porcupine plate caption
# standing between the fragments at its printed position, and closing
# with the H. cristata mammae sentence), "ecology" (the habitat and
# burrow, diet, and call and behaviour paragraphs, p. 1647),
# "reproduction" (the breeding paragraph, p. 1647), "status_europe"
# (the H. cristata-in-Europe controversy, split across the p. 1648
# plate page: the p. 1647 fragment, the p. 1648 plate captions at their
# printed position, and the p. 1649 continuation) and "status" (the
# closing status paragraph, p. 1649, ending "near threatened," -- the
# account end; the next genus, Petromus, begins on p. 1649).
#
# Page furniture: p. 1646 also carries an Atherurus plate above the
# Hystrix text; its caption was not part of the filed transcription and
# so does not stand here. The captions that DO stand in the blocks are
# the account's own Hystrix plate captions (pp. 1647-1648), at their
# printed positions; no statements are taken from captions.
#
# Printed forms kept exactly as printed:
# - Ranges in this account are printed with plain hyphens
#   ("420-665 mm", "9-16 months"), and the hyphens stand as printed;
#   comma thousands separators ("3,500 meters") likewise.
# - The subgenus Hystrix paragraph breaks across the page turn
#   mid-word ("espe-" / "cially"); the fragments stand as separate
#   lines with the plate caption between them, as printed.
# - The mammae sentence cites "Weir 1974b" while the reproduction
#   paragraph cites "Weir (1974)"; each stands as printed.
# - The account's final sentence ends "near threatened," with a
#   trailing comma, as transcribed; that is the account end.
#
# The frozen snapshot is a CSV with one row per section:
#   section       heading, thecurus, acanthion, hystrix_subgenus,
#                 ecology, reproduction, status_europe, status
#   locator       "Nowak 1999, Hystrix account, pp. 1645-1649" on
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
    "RODENTIA; HYSTRICIDAE",
    "Genus HYSTRIX Linnaeus, 1758",
    "Old World Porcupines",
    "There are three subgenera and eight species (Corbet 1978; Woods, in Wilson and Reeder 1993; Van Weers 1978; see also Corbet and Hill 1992):",
    "subgenus Thecurus Lyon, 1907",
    "H. pumila, Palawan, Busuanga, and Balabac islands (Philippines);",
    "H. sumatrae, Sumatra;",
    "H. crassispinis, Borneo;",
    "subgenus Acanthion Cuvier, 1822",
    "H. brachyura, Nepal to southeastern China and Malay Peninsula, Hainan, Sumatra, Borneo;",
    "H. javanica, Java, Madura, Bali, Lombok, Sumbawa, Flores and nearby island of Tanah Djampa, Rintja, southwestern Sulawesi (presumably through human introduction);",
    "subgenus Hystrix Linnaeus, 1758 (crested porcupines)",
    "H. indica, Asia Minor and Arabian Peninsula to Kazakhstan and India, Sri Lanka;",
    "H. cristata, Italy, Sicily, possibly the Balkans (see below), Mediterranean coast of Africa to northern Zaire and Tanzania;",
    "H. africaeaustralis, southern half of Africa."
  ), collapse = "\n"),
  thecurus = paste(c(
    "Thecurus often has been treated as a distinct genus. Head and body length is 420-665 mm, tail length is 25-190 mm, and weight is 3.8-5.4 kg (Grzimek 1975; Van Weers 1978). Its body is densely covered with flattened spines, each of which is deeply grooved longitudinally and increases in rigidity toward the tip. The spines are smaller along the tail and more flexible on the underparts. Coarse, bristlelike hairs cover the feet. The back is dark brown to black, the sides are paler, and the underparts are buffy white. Thecurus resembles the other subgenera of Hystrix in having a relatively short tail with rattle quills. It resembles the subgenus Acanthion in that it lacks a well-developed crest and its quills have only one black band."
  ), collapse = "\n"),
  acanthion = paste(c(
    "In the subgenus Acanthion head and body length is 455-735 mm, tail length is 60-115 mm, and weight is about 8 kg (Lekagul and McNeely 1977; Medway 1978; Van Weers 1979). Its quill structure and arrangement generally resemble those of the subgenus Thecurus. In the species H. brachyura, according to Lekagul and McNeely (1977), the front half of the body is covered with short, dark brown spines and the hindquarters have long, pointed, whitish quills that usually have one distinct blackish ring. There is a short whitish crest on the neck and upper back. The short tail has both long, pointed quills and rattle quills."
  ), collapse = "\n"),
  hystrix_subgenus = paste(c(
    "In the subgenus Hystrix head and body length is 600-930 mm, tail length is 80-170 mm, and weight is about 10-30 kg. The head, neck, shoulders, limbs, and underside of the body are covered with coarse, dark brown or black bristles. There are long quills along the head, nape, and back, and these quills can be raised into a crest. The sides and back half of the body are covered with stout, cylindrical quills as long as 350 mm and mostly marked with alternating light and dark bands. There may be some longer, more slender, and more flexible quills, usually all white. The rattle quills of the short tail are better developed than those in other subgenera. Hystrix is distinguished externally from the other genera of Old World porcupines by its relatively shorter tail and the presence of rattle quills. These quills are located at the end of the tail. They are slender for most of their length but are of much greater diameter for about the terminal fifth. The expanded portion is hollow and thin-walled, so several quills vibrating together produce a hisslike rattle. The broad forefoot of Hystrix has four well-developed digits, each armed with a thick claw, and the hind foot has five digits. The eyes and external ears are very small. The facial region of the skull is inflated by pneumatic cavities, and the nasal bones are enlarged; these characters are espe-",
    "Sumatran porcupine (Hystrix sumatrae), photo by Ernest P. Walker.",
    "cially pronounced in the subgenus Hystrix. Female H. cristata have two or three pairs of lateral thoracic mammae (Weir 1974b)."
  ), collapse = "\n"),
  ecology = paste(c(
    "These porcupines are highly adaptable, being found in all types of forests, plantations, rocky areas, mountain steppes, and sandhill deserts; elevational range is from sea level to 3,500 meters (Kingdon 1974b; Medway 1978; Roberts 1977). They shelter in caves, rock crevices, aardvark holes, or burrows they dig themselves. These burrows often have several entrances, are sometimes used for many years, and can become quite extensive. One burrow was 18 meters long, terminated in a chamber 1.5 meters below the surface, and had three escape holes. Hystrix is nocturnal and terrestrial. It does not usually climb trees but does swim well. Its movement was described by Grzimek (1975) as \u201ceasy and graceful.\u201d Kingdon (1974b), however, wrote that normal gait is a ponderous, plantigrade walk but that animal trots or gallops when alarmed. It tends to follow paths and may cover as much as 15 km per night in search of food. According to Grzimek (1975), European animals sometimes remain in their holes through winter but do not truly hibernate.",
    "The diet of Hystrix includes bark, roots, tubers, rhizomes, bulbs, fallen fruits, and cultivated crops. Insects and small vertebrates are occasionally taken. Carrion feeding has been reported but is not common. Bones are frequently found in and around burrows, probably having been carried there and gnawed to obtain calcium and to hone incisor teeth.",
    "Piping calls and a piglike grunt have been reported for Hystrix. Kingdon (1974b) stated that there is considerable grunting and quill rattling as porcupines shuffle around at night. At least on encounter with another animal they raise and fan their quills, more than doubling their apparent size. If still bothered, they stamp their feet, whirr their quills, and finally charge backward, attempting to drive the thicker, shorter quills of the rump into the enemy. Lions, leopards, hyenas, and even humans are sometimes injured or killed in this manner. Small family groups commonly share a burrow, but the female may establish a separate den in which to bear its young, and animals generally forage alone except when parents are accompanying their young (Kingdon 1974b; Roberts 1977; Van Aarde 1987a)."
  ), collapse = "\n"),
  reproduction = paste(c(
    "Breeding has been reported year-round at London Zoo (Asdell 1964), from March to December in Indian zoos (Prakash 1975), and from July to December in Central Africa (Kingdon 1974b). In South Africa captive females produced litters year-round, mainly from August to March, with a peak during the summer month of January (Van Aarde 1985). In this last region there is only one litter per year, though two have been reported on occasion elsewhere. Weir (1974) listed an estrous cycle of about 35 days and a gestation period of 112 days in Africa, but Van Aarde (1985) found South African female H. africaeaustralis to have a mean cycle of 31 days and a mean gestation of 93.5 days. Overall litter size in the genus is one to four, but there seem usually to be one or two offspring. They are born in a grass-lined chamber within a burrow and are well developed at birth. Young H. africaeaustralis weigh a mean 351 grams at birth, are suckled for a mean 101 days, and attain full size at about 1 year (Van Aarde 1985, 1987b). Females of this species reach sexual maturity at 9-16 months (Van Aarde 1985), males at 8-18 months (Van Aarde and Skinner 1986b). Old World porcupines have a remarkably long life span; some individuals probably survive 12-15 years in the wild. A captive H. pumila lived 9 years and 6 months, and a captive H. brachyura lived 27 years and 3 months (Jones 1982). The latter specimen apparently holds the longevity record for the order Rodentia."
  ), collapse = "\n"),
  status_europe = paste(c(
    "There is controversy regarding status of H. cristata in Europe. Both Corbet (1978) and Woods (in Wilson and Reeder 1993) gave range there as Italy, Sicily, Albania, and northern Greece and noted that species had perhaps been introduced to Europe. Smit and Van Wijngaarden (1981) stated that most authorities think that H. cristata was introduced to Italy and Sicily by Romans, but",
    "A. African porcupines (Hystrix cristata), mother and 51-day-old young, photo by Ernest P. Walker. B. Malayan porcupine (H. brachyura), photo by Lim Boo Liat.",
    "they concluded that it probably does not occur in the Balkans. They noted that the species is rare and decreasing in numbers in the Mediterranean region because it is killed by persons who consider it to be an agricultural pest or who use it for food. Pucek (1989), however, reported that its numbers increased in Italy following protection in 1976. Based on the presence of fossil Hystrix in southern and central Europe dating from the late Pleistocene, the presence of subfossil material in Italy, and historical records showing the genus already to have been widespread in early Roman times, Amori and Angelici (1992) concluded that it is a natural inhabitant of Europe. In contrast, Pigozzi (1992) found no evidence that the Pleistocene populations had survived or that Hystrix subsequently returned to Italy by natural migration and supported the view that it had been introduced by the Romans. Both Amori and Angelici and Pigozzi stated that there are no reliable records of its current existence in the Balkans, though possibly it may recently have been extirpated there. They noted that since early twentieth century its range had extended to include nearly all of peninsular Italy and Sicily but it is endangered by habitat destruction and widespread illegal hunting."
  ), collapse = "\n"),
  status = paste(c(
    "Osborn and Helmy (1980) wrote that in Egypt H. cristata is probably now found only around the cliffs north of Salum if it has not already disappeared. Farther south in Africa and in parts of Asia Hystrix reportedly does much damage by gnawing the bark of trees on rubber plantations and by eating corn, pumpkins, sweet potatoes, cassava, and young cotton plants. Because of this factor, and because its quills are used as ornaments and talismans, Hystrix has been exterminated in heavily settled parts of Uganda (Kingdon 1974b). It may also have disappeared from Singapore (Medway 1978). Nader (1989) stated that the subspecies H. indica indica, of Arabia, is rare and is killed on sight by farmers. Wang, Zheng, and Kobayashi (1989) regarded H. brachyura yunnanensis, of Yunnan, as vulnerable. IUCN now classifies the entire species H. brachyura as vulnerable, noting that its numbers have declined by at least 20 percent in the past decade because of hunting. H. cristata and H. crassispinis are designated as near threatened,"
  ), collapse = "\n")
)

frozen_source <- data.frame(
  section = names(sections),
  locator = "Nowak 1999, Hystrix account, pp. 1645-1649",
  section_text = vapply(sections, function(x) x, character(1)),
  stringsAsFactors = FALSE
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

out <- file.path(item_dir, "Nowak_1999_Hystrix_snapshot.csv")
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
