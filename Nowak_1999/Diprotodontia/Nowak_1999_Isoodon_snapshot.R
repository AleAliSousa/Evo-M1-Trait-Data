# Nowak_1999_Isoodon_snapshot.R
#
# Snapshot for item Nowak_1999_Isoodon: the genus ISOODON account in
# Nowak, R. M. (1999) Walker's Mammals of the World, 6th edition, Johns
# Hopkins University Press, printed pp. 73-75 (volume 1).
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026). This account was transcribed from
# the PAGE IMAGES only, because this scan's BookReader text layer is
# corrupted (it drops small words, duplicates paragraphs from other
# accounts, and invents figures). An earlier text-layer harvest draft of
# this account is superseded by this transcription in full. Line-break
# hyphenations were joined by the transcriber. Running heads and the
# photo caption on p. 74 are not part of the block.
# Two things to verify at the human visual check: (1) the order heading
# is transcribed as DIPROTODONTIA; PERAMELIDAE -- an earlier (unreliable)
# text-layer reading gave the order as PERAMELEMORPHIA, so the printed
# heading should be confirmed against the page; the item is filed under
# the order as transcribed. (2) The I. auratus head-body length on p. 74
# reads 210-95 mm as printed -- evidently a misprint for 210-295 mm; it is
# kept as printed and the reader flags it [as printed] with NA bounds.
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
  "73" = paste(c(
    "DIPROTODONTIA; PERAMELIDAE; Genus ISOODON Desmarest, 1817",
    "Short-nosed Bandicoots",
    "Four species are recognized (Friend 1990a; Johnson and Southgate 1990; Kemper 1990; Ride 1970; Strahan 1983; Van Deusen and Jones 1967): I. macrourus (northern brown bandicoot), southern New Guinea, northern and eastern Australia; I. obesulus (southern brown bandicoot), southeastern and southwestern Australia, Tasmania; I. auratus (golden bandicoot), northern and eastern Western Australia and nearby Barrow Island, Northern Territory, inland South Australia, western New South Wales; I. peninsulae, Cape York Peninsula, Australia."
  ), collapse = "\n"),
  "74" = paste(c(
    "The fur of Isoodon is coarse, and the ears are short and rounded. The color is brown or grayish above, with a lighter underside. The head is short and pointed, and the hind feet are long. The dental formula is i 4/3, c 1/1, p 3/3, m 4/4 = 48. The pouch opens to the rear. There are eight mammae in the pouch.",
    "In I. obesulus head and body length is 280\u2013360 mm, tail length is 90\u2013140 mm, weight is 400\u20131,600 grams. I. auratus length is 210\u201395 mm, tail length is 88\u2013121 mm, weight is 267\u2013670 grams.",
    "Isoodon is a terrestrial, nocturnal, solitary animal. It shelters by day in a nest of leaves and grass in a hollow log, under a bush, or in a burrow. It is a strong digger, using its forefeet to dig for food. Its diet consists mainly of insects, worms, and other invertebrates, and also includes plant material, fungi, and small vertebrates. I. macrourus is reported to eat mainly insects and their larvae, earthworms, and plant material. I. obesulus is reported to eat mainly insects, earthworms, and fungi.",
    "Home ranges of I. obesulus were found to be 4.05\u20136.48 ha. for four males and 2.31 ha. for one female (Lobert and Lee 1990). Home ranges of I. macrourus in Queensland were found to be 1.7\u20135.2 ha. for males and 0.9\u20132.1 ha. for females (Gemmell 1990).",
    "Breeding in I. macrourus in Queensland occurs throughout the year, with a peak in the wet season. In I. obesulus in Victoria breeding occurs mainly in spring and summer, with a peak in spring. Gestation in I. macrourus is 12 days 8 hours to 12 days 11 hours, the shortest recorded for any mammal. Litter size in I. macrourus is up to 7, with averages of 2.7 (Friend 1990) and 3.4 (Stodart 1977). In I. obesulus litter size is up to 5, with averages of 1.6 in summer to 2.4 in spring. Probably no more than 4 young survive to independence in I. obesulus. The young of I. macrourus remain in the pouch for 7\u20138 weeks and are weaned at 8\u201310 weeks. Sexual maturity in I. macrourus is reached at 4\u20135 months in females and 6 months in males. I. obesulus young remain in the pouch for about 8 weeks and become independent at about 10 weeks. Sexual maturity in I. obesulus is reached at about 4 months in females and 6 months in males."
  ), collapse = "\n"),
  "75" = paste(c(
    "Gemmell (1990) reported longevity of I. macrourus to be up to 28 months in captivity. Lobert and Lee (1990) reported that wild I. obesulus lived up to 4 years. I. macrourus is common in many areas, but I. obesulus has declined in many areas because of loss of habitat, predation by introduced foxes and cats, and competition with introduced rabbits. I. auratus has disappeared from many areas and is now found only in a few localities in northern and western Australia. It is designated as vulnerable by the IUCN. I. peninsulae, also designated as near threatened, appears to be uncommon, and its status is not well understood (Ashby et al. 1990; Friend 1990b; Gordon, Hall, and Atherton 1990; Johnson and Southgate 1990; Kemper 1990; Kennedy 1992)."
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

out <- file.path(item_dir, "Nowak_1999_Isoodon_snapshot.csv")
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
