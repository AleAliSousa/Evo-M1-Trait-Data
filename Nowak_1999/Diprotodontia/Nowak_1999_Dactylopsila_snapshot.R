# Nowak_1999_Dactylopsila_snapshot.R
#
# Snapshot for item Nowak_1999_Dactylopsila: the genus DACTYLOPSILA
# account in Nowak, R. M. (1999) Walker's Mammals of the World, 6th
# edition, Johns Hopkins University Press, printed pp. 142-143
# (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures. Line-break
# hyphenations were joined by the transcriber. Running heads are not
# part of the block (the p. 143 running head already belongs to the
# Tarsipedidae). The account begins in the lower half of p. 142, after
# the Gymnobelideus account, and ends about halfway down p. 143, before
# the Genus TARSIPES heading. A photograph interrupts the text on
# p. 142; its caption is transcribed here at its printed position and
# no statements are extracted from it.
#
# Printed anomaly kept as printed: the species-list sentence cites
# "Colins 1973", an evident misprint for Collins.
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
  "142" = paste(c(
    "DIPROTODONTIA; PETAURIDAE; Genus DACTYLOPSILA Gray, 1858",
    "Striped Possums",
    "There are two subgenera and four species (Colins 1973; Flannery 1990b; Kirsch and Calaby 1977; Ride 1970):",
    "subgenus Dactylopsila Gray, 1858",
    "D. trivirgata, New Guinea and certain nearby islands, northeastern Queensland;",
    "D. tatei, Fergusson Island off southeastern Papua New Guinea;",
    "D. megalura, central and western New Guinea;",
    "subgenus Dactylonax Thomas, 1910",
    "D. palpator, central and eastern New Guinea.",
    "Dactylonax was considered a full genus by McKay (in Bannister et al. 1988). Ziegler (1977) did not consider D. tatei and D. megalura to be specifically distinct from D. trivirgata. However, the above arrangement was followed by Corbet and Hill (1991) and Groves (in Wilson and Reeder 1993).",
    "Head and body length is 170\u2013320 mm and tail length is 165\u2013400 mm. D. trivirgata weighs 246\u2013470 grams; a male D. palpator weighed 550 grams, a female 320 grams (Flannery 1990b; Van Dyck in Strahan 1983). In the subgenus Dactylopsila the fur is thick, close, woolly, and rather harsh; in Dactylonax it is silky and dense. All species have three parallel, dark stripes on the back; in the subgenus Dactylopsila these stripes are black on a basal color of white or gray, and in Dactylonax they are smoky brown on a basal color of grayish tawny. In D. trivirgata and D. megalura there is a black chin spot. The bushy tail is well haired except at the undersurface of the tip and is mostly dark-colored except that the tip is usually whitish. Females have two mammae and a well-developed pouch. Flannery (1990b) noted that the pouch of D. palpator is divided into two subunits, each with a single nipple.",
    "This genus is characterized by large first incisor teeth and a slender, elongated fourth digit with a hooked nail on the forefoot. Both features are more pronounced in the subgenus Dactylonax and are shared by the aye aye (Daubentonia), a primate found in Madagascar. The claw of the fourth front digit of Dactylonax is much smaller than those of the other digits.",
    "Striped possums live in rainforest or sclerophyll forest and are nocturnal and arboreal. The members of the subgenus Dactylopsila, at least, are superb climbers that seldom if ever descend to the ground. They shelter by day in dry leaf nests in hollows, where they lie curled into a ball, flat and not rolled up in a sitting position like most possums. The subgenus Dactylonax, however, seems less adept at climbing, may spend considerable time hunting insects in rotting logs on the forest floor, and nests on the ground among tree roots as well as in tree hollows (Flannery 1990b). The extremely unpleasant and penetrating odor of striped possums is of glandular origin, but it cannot be ejected in \"skunklike\" manner. Nonetheless, the odor, together with the black and white markings, provide a striking case of convergence with North American skunks (Flannery and Schouten 1994). When angered, these marsupials utter a loud and prolonged \"throaty gurgling shriek.\"",
    "Striped possum (Dactylopsila tatei), photo by Pavel German.",
    "A captive striped possum cleaned itself elaborately upon emerging at night and then began to hunt for food with long-legged striding movements, so that it seemed to flow rather than jump from branch to branch. Striped possums sniff loudly around likely food sources, use their incisors to tear wood and gnaw out wood-boring grubs, and use their long finger to hook grubs from deep and narrow holes. They also tap their forefeet rapidly on loose bark, presumably to disturb insects beneath it."
  ), collapse = "\n"),
  "143" = paste(c(
    "Their natural diet consists mainly of insects but also includes fruits and leaves. A captive occasionally attacked and consumed mice. Smith (1982) reported that D. trivirgata evidently feeds mainly on ants and other social insects, which it obtains by breaking into nests with its incisors.",
    "Flannery (1990b) reported that D. trivirgata and D. palpator have been found in small female groups but that males of the latter species have always been found alone. Females with single young have been collected in New Guinea throughout much of the year. According to Van Dyck (in Strahan 1983), mating in D. trivirgata may occur in Australia from February to August, and up to two young are born. One specimen of D. trivirgata lived in captivity for 9 years and 7 months (Marvin L. Jones, Zoological Society of San Diego, pers. comm., 1995).",
    "Both D. tatei and D. megalura are found in restricted areas of vulnerable habitat (Kennedy 1992). They are classified by the IUCN as endangered and vulnerable, respectively. D. tatei long was known only by nine specimens collected in 1935 and could not be located by several expeditions from the 1950s to the 1980s, but another specimen was taken in 1992 (Flannery and Schouten 1994)."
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

out <- file.path(item_dir, "Nowak_1999_Dactylopsila_snapshot.csv")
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
