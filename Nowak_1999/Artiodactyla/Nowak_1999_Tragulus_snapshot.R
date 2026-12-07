# Nowak_1999_Tragulus_snapshot.R
#
# Snapshot for item Nowak_1999_Tragulus: the genus TRAGULUS account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 1082-1084 (volume 2).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026; item walkersmammalsof0002nowa_d2q4).
# This account was transcribed from the PAGE IMAGES only, by a
# verification-grade browser transcription (2026-12-07), because this
# scan's text layer splits the "rn" glyph pair and is not trusted for
# names or figures. Line-break hyphenations were joined by the
# transcriber. Running heads are not part of the block. The account
# begins at the foot of p. 1082 (lower right column, after Moschiola)
# and ends on p. 1084, before the family GIRAFFIDAE heading. p. 1083 is
# a photo plate with no body text; its caption is transcribed here for
# completeness and no statements are extracted from it. One sentence
# spans the plate: "They are present in large numbers but are" (end of
# p. 1082) continues "seldom seen, as they are shy, retiring, and
# nocturnal." (p. 1084); each page keeps its own fragment verbatim.
# The genus authority is kept as printed ("Brisson, 1762").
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
  "1082" = paste(c(
    "ARTIODACTYLA; TRAGULIDAE; Genus TRAGULUS Brisson, 1762",
    "Asiatic Chevrotains, or Asiatic Mouse Deer",
    "There are two species (Corbet and Hill 1992):",
    "T. javanicus, southern Yunnan, Thailand, Indochina, Malay Peninsula and many small nearby islands, Sumatra, Bangka, Karimata, Java, Borneo, North Natuna Islands;",
    "T. napu, southern Thailand and Indochina, Malay Peninsula and several small nearby islands, Sumatra, Borneo, North and South Natuna islands, Balabac Island (extreme southwestern Philippines).",
    "Khan (1984) indicated that T. javanicus formerly occurred throughout Bangladesh but had been extirpated recently by human hunting. Moschiola (see account thereof) sometimes is treated as a subgenus of Tragulus.",
    "These are the smallest artiodactyls, and T. javanicus is the smallest species. Head and body length is 400\u2013750 mm, tail length is 25\u2013125 mm, shoulder height is 200\u2013350 mm, and weight is 0.7\u20138.0 kg. The hair, which is short, even, and close, is shortest on the head and underparts. Both species are colored some shade of brown and have whitish underparts. The white expanse of the chin and throat is variously, though symmetrically, cut by patches of brown. There are longitudinal rows of spots or stripes of white or buff on the neck and chest. There are no antlers or horns, but there are canine teeth in both jaws. The upper canines are especially well developed and are enlarged into tusks in males. Females have four mammae.",
    "These mouse deer generally live amidst undergrowth on the edges of heavy lowland forests. They are seldom found far from water. They are present in large numbers but are"
  ), collapse = "\n"),
  "1083" = paste(c(
    "Asiatic chevrotain: Top, Moschiola meminna, photo by Cyrille Barrette; Bottom, Tragulus napu, photo from New York Zoological Society."
  ), collapse = "\n"),
  "1084" = paste(c(
    "seldom seen, as they are shy, retiring, and nocturnal. They customarily traverse tiny tunnel-like jungle trails. Lekagul and McNeely (1977) noted that T. javanicus may shelter in a rock crevice, a hollow tree, or dense vegetation. The diet consists chiefly of grass, the leaves of low bushes, and fallen jungle fruit and berries.",
    "Tragulus has been reported to be solitary except during the breeding season. However, observations by Davison (1980) suggest that T. javanicus may live in monogamous pairs and that males defend territories, marking the areas and their females with an intermandibular scent gland located under the chin. They chase and fight one another for prolonged periods, slashing with the elongated canine teeth. Mating occurs throughout the year in some areas. In Viet Nam T. javanicus mates in November\u2013December and gives birth in April\u2013May. T. napu has an estrous cycle of 14 days. Females may mate within 48 hours of giving birth and thus can bear young several times annually. Gestation periods of 140\u201377 days have been reported. There is usually a single offspring, occasionally two. At birth the young weighs about 375 grams and is fully formed and active; it is able to stand in 30 minutes. Sexual and physical maturity are attained by 5 months (Hayssen, Van Tienhoven, and Van Tienhoven 1993; Lekagul and McNeely 1977; Medway 1978). A specimen of T. napu lived 16 years and 4 months in captivity (Jones 1993).",
    "These animals are preyed upon by a large number of carnivorous mammals and snakes and also are widely sought by native people for use as food. They tame readily and make good pets but are very delicate creatures. The mouse deer plays the same role in Malay folklore as the red fox does in European folklore. The IUCN classifies the subspecies T. napu nigricans, of Balabac Island, southwestern Philippines, as endangered. Oliver (1993a) reported it likely to be seriously threatened because of extensive deforestation and intense hunting pressure."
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

out <- file.path(item_dir, "Nowak_1999_Tragulus_snapshot.csv")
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
