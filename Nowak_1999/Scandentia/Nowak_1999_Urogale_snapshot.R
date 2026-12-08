# Nowak_1999_Urogale_snapshot.R
#
# Snapshot for item Nowak_1999_Urogale: the genus UROGALE account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed p. 248 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0000nowa).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer is not trusted for names or figures. Line-break
# hyphenations were joined by the transcriber. Running heads are not
# part of the block. The whole account stands on p. 248: it begins in
# the left-hand column, after the Dendrogale account, and ends in the
# right-hand column, before the Genus PTILOCERCUS heading. A
# photograph of the genus stands on the page and interrupts the
# morphology paragraph mid-sentence in print ("Males tend ..." /
# "... to be more inquisitive than females in captivity"); the
# sentence is joined here as the transcriber read it, and the caption
# is transcribed as its own line immediately after the paragraph it
# interrupts. No statements are extracted from the caption.
#
# The account prints NO species list and NO species author/year: it
# states only "The single species, U. everetti, ...".
#
# Printed anomaly kept exactly as printed: the tail length reads
# "115-75 mm" -- as printed the bounds run high-to-low, the upper
# bound presumably truncated (presumably 115-175 mm). The figure is
# NOT corrected here.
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
  "248" = paste(c(
    "SCANDENTIA; TUPAIIDAE; Genus UROGALE Mearns, 1905",
    "Philippine Tree Shrew",
    "The single species, U. everetti, is widely distributed on Mindanao and also has been recently collected on Dinagat and Siargao islands in the Philippines (Heaney and Rabor 1982).",
    "Head and body length is 170\u2013220 mm and tail length is 115\u201375 mm. A full-grown male weighs about 350 grams. A blackish and tawny mixture on the upper parts produces a brownish color; the underparts are orangish to orangish-red, being brightest on the chest region. There often is an indistinct orangish shoulder stripe. The specimens from Dinagat are relatively light in color with a metallic golden sheen dorsally; those from Siargao are much darker, with the dorsum nearly black. This tree shrew is distinguished externally by the elongated snout and the even-haired, rounded tail. The second pair of upper incisors is enlarged and caninelike. Several calls are uttered: a whimpering, a snorting, chirping squeals, and a protracted distress call. Males tend to be more inquisitive than females in captivity. Natives say that Urogale nests in the ground and in cliffs. It usually sleeps curled up in a tight ball, sometimes with the top of its head under its body. The Philippine tree shrew is a good climber and swift runner. Urogale is omnivorous. In captivity it feeds on such items as meat, insects, fruits and vegetables, mice, lizards, and earthworms. Eggs are opened with a skill suggesting that it eats them in the wild. The Mindanao tree shrew has a large appetite; it will consume several bananas or several two-ounce pieces of raw beef daily. In the wild it feeds mainly in the morning. Water is readily lapped up.",
    "Mindanao tree shrew (Urogale everetti), photo by Ernest P. Walker.",
    "Urogale has bred in several zoos. The gestation period is probably 54\u201356 days; the number of young is one or two, and the female is receptive to the male soon after giving birth. On one occasion the female would not allow the male to come near the nest for several days before a birth. One young male had a complete body covering of hair and opened its eyes 19 days after it was born. It climbed about the cage with considerable agility and shared its mother's meals in the fifth week. It weighed 123 grams at 6 weeks of age, 145 grams at 7 weeks, and 185 grams at 12 weeks. A captive specimen lived 11 years and 6 months (Jones 1982).",
    "Urogale is on appendix 2 of the CITES and is classified as vulnerable by the IUCN. Its habitat, like that of many other mammals of the Philippines, is rapidly being destroyed by human activity."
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

out <- file.path(item_dir, "Nowak_1999_Urogale_snapshot.csv")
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
