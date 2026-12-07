# Nowak_1999_Zaglossus_snapshot.R
#
# Snapshot for item Nowak_1999_Zaglossus: the genus ZAGLOSSUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 11-12 (volume 1).
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026). This account was transcribed from
# the PAGE IMAGES only, because this scan's BookReader text layer is
# corrupted (it drops small words and genus names and invents figures and
# whole species lists). An earlier text-layer harvest draft of this
# account -- which listed three Zaglossus species on a Flannery and
# Groves (1998) taxonomy and gave a 21-day gestation -- is superseded by
# this transcription in full: the printed account treats Zaglossus as a
# single species, Z. bruijni, and gives no gestation figure. Line-break
# hyphenations were joined by the transcriber. Running heads and the
# photo caption on p. 12 are not part of the block. The account name is
# printed bruijni (single i in the species epithet as set here); the
# snapshot keeps the printed spelling.
#
# The frozen snapshot is a CSV with one row per printed page:
#   source_page  printed book page
#   page_text    the page's account text, verbatim, "\n" between paragraphs
#
# Freeze rule: if the snapshot CSV already exists with different bytes, this
# script stops; a human must reconcile and replace it deliberately.
#
# Who read the values: AI assistant (Buddy), 2026-12-07, from the BookReader
# page images, per the method note above.
# Human visual check of snapshot: Pending human RA.

printed <- list(
  "11" = paste(c(
    "MONOTREMATA; TACHYGLOSSIDAE; Genus ZAGLOSSUS Gill, 1877",
    "Long-nosed Echidna",
    "At one time as many as four species of Zaglossus were recognized, but now these are generally considered to belong to a single species Z. bruijni (Griffiths 1978). This species currently is found throughout New Guinea except the southern lowlands and along the north coast (Flannery 1990b). It also has been recorded with some question from Salawatti and Waigeo islands, just to the west (Flannery 1995). Head and body length is about 450\u2013775 mm, and tail, like Tachyglossus, is only a slight projection."
  ), collapse = "\n"),
  "12" = paste(c(
    "The long-nosed echidna usually weighs 5\u201310 kg; one individual in the London Zoological Gardens weighed more than 16 kg, but it, like many zoo animals, may have been excessively fat. The hairs of Zaglossus are brownish or black and sometimes almost hide the spines on the back; the underparts are usually spineless. The spines range in color from white and light gray to solid black. The head is typically paler than the body and is almost white in one form that has a pale brown body.",
    "In Zaglossus the long snout accounts for two-thirds of the length of the head and is curved downward, producing a pronounced convex profile. The three middle toes of each of the four feet usually have claws, while digits 1 and 5 are covered by a callosity. On the front feet, digits 1 and 5 are mere prominences in external aspect, but on the hind feet these digits are conspicuous.",
    "Zaglossus is larger than Tachyglossus and has spines that are shorter, less numerous, blunter, and with smaller central cavities. The tongue of Zaglossus is longer, and the anterior third has a very deep groove on the dorsal surface; in the groove are three longitudinal rows of backwardly directed, sharp, keratinous \u201cteeth\u201d or spines.",
    "In both Zaglossus and Tachyglossus the mammary glands open into the abdominal pocket of the breeding female. This pocket, or pouch, is not the same as the pouch of marsupials; it is a structure that occurs only temporarily in the female at the time of breeding. Also, in the males of both genera a spur is present on each of the hind legs, on the inner surface near the foot.",
    "The long-nosed echidna generally is found in humid montane forests and may occur in alpine meadows at an elevation of 4,000 meters (Griffiths 1978). Its habits are not well known but probably are comparable to those of Tachyglossus. It is primarily nocturnal and forages on the forest floor. Dawson, Fanning, and Bergin (1978) found that specimens of Zaglossus had a body temperature of approximately 30\u00b0 C. The diet of Zaglossus differs from that of Tachyglossus in that earthworms apparently make up a major portion (Griffiths 1978). In fact, Collins (1973) reported that some captive specimens of Zaglossus would not eat ants at all. Zaglossus ingests earthworms buried in the forest litter by hooking them with the \u201cteeth\u201d within the groove on its tongue; the tongue protrudes only 2\u20133 cm beyond the end of the snout, and the groove opens by muscle flexion (Griffiths, Wells, and Barrie 1991). Griffiths (1978) speculated that the reason Tachyglossus is more widely distributed than Zaglossus may be that its principal foods, ants and termites, are found over a larger area and in many more kinds of habitat than are earthworms. Pleistocene fossils referable to Zaglossus have been found in Australia, but the genus no longer occurs there, possibly because climatic changes were unfavorable to the earthworms on which it preyed.",
    "Data on reproduction in Zaglossus are limited, but they suggest that the breeding season may be centered in July (Griffiths 1978). Zaglossus almost certainly lays eggs, probably carries the small offspring in a pouch, and is said by local hunters to have 4\u20136 young at a time (Flannery 1990b). One captive specimen lived in the London Zoo for 30 years and 8 months, another lived at the Berlin Zoo for 30 years and 7 months, and both animals died within six days of each other in August 1943. An individual at the Taronga Zoo in Sydney that was captured in November 1963 may be still older (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995). The long-nosed echidna is designated as endangered by the IUCN and is on appendix 2 of the CITES. It is avidly hunted for food in New Guinea by natives using trained dogs. Because of such persecution, as well as loss of forest habitat to farming activity, Zaglossus is becoming rare in areas accessible to humans. According to Thornback and Jenkins (1982), the average population density of Zaglossus has been estimated at 1.6/sq km, which would indicate a total of about 300,000 animals in the remaining suitable habitat."
  ), collapse = "\n")
)

args <- commandArgs(trailingOnly = FALSE)
fa <- grep("^--file=", args, value = TRUE)
item_dir <- if (length(fa)) dirname(sub("^--file=", "", fa[1])) else getwd()
item_dir <- normalizePath(item_dir, mustWork = TRUE)

snap <- data.frame(
  source_page = as.integer(names(printed)),
  page_text = unname(unlist(printed)),
  stringsAsFactors = FALSE
)

csv_escape <- function(x) {
  needs <- grepl('["\r\n,]', x)
  x <- gsub('"', '""', x, fixed = TRUE)
  ifelse(needs, paste0('"', x, '"'), x)
}
lines_out <- c(
  "source_page,page_text",
  paste(snap$source_page, csv_escape(snap$page_text), sep = ",")
)
content <- paste0(paste(lines_out, collapse = "\n"), "\n")

out <- file.path(item_dir, "Nowak_1999_Zaglossus_snapshot.csv")
if (file.exists(out)) {
  existing <- readBin(out, "raw", n = file.info(out)$size)
  fresh <- c(as.raw(c(0xEF, 0xBB, 0xBF)), charToRaw(enc2utf8(content)))
  if (!identical(existing, fresh)) {
    stop("Snapshot already exists with different content: ", out,
         " -- reconcile by hand; the frozen snapshot is not overwritten.")
  }
  message("Snapshot unchanged: ", out)
} else {
  con <- file(out, open = "wb")
  writeBin(as.raw(c(0xEF, 0xBB, 0xBF)), con)
  writeBin(charToRaw(enc2utf8(content)), con)
  close(con)
  message("Wrote snapshot: ", out, " (", nrow(snap), " pages)")
}
