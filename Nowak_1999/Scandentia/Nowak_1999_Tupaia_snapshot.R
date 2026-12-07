# Nowak_1999_Tupaia_snapshot.R
#
# Snapshot for item Nowak_1999_Tupaia: the genus TUPAIA account in Nowak,
# R. M. (1999) Walker's Mammals of the World, 6th edition, Johns Hopkins
# University Press, printed pp. 244-246 (volume 1).
#
# Method (HOWTO method 5, hand transcription): the book was read in the
# Internet Archive BookReader from a borrowed copy (loan on the Sousa
# archive.org account, December 2026). This account was transcribed from
# the PAGE IMAGES only (enlarged one-page view, column by column), because
# this scan's BookReader text layer is corrupted: it drops small words and
# duplicates paragraphs from other accounts into these pages, and several
# figures in it (head-body 120-260 mm, T. minor 40-70 g, per-species home
# ranges in hectares) do not appear on the printed pages at all. An earlier
# text-layer harvest draft of this account is superseded by this
# transcription in full. Line-break hyphenations were joined by the
# transcriber. Running heads and the photo caption on p. 245 are not part
# of the block. The account begins near the bottom of p. 244 and ends in
# the middle of p. 246, before the ANATHANA heading.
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
  "244" = paste(c(
    "SCANDENTIA; TUPAIIDAE; Genus TUPAIA Raffles, 1821",
    "Tree Shrews",
    "Corbet and Hill (1992) recognized the following 11 species: T. glis, Malay Peninsula below the Isthmus of Kra, Singapore, Sumatra, Bangka, Java, Borneo, and many"
  ), collapse = "\n"),
  "245" = paste(c(
    "small nearby islands, Philippines (Palawan, Balabac, Culion, Busuanga, and Cuyo islands); T. belangeri, eastern Nepal and Bangladesh to southeastern China, Indochina, and the Malay Peninsula above the Isthmus of Kra, Hainan; T. nicobarica, Nicobar Islands (Bay of Bengal); T. splendidula, southern Borneo, Natuna Islands, Karimata Island; T. montana, northwestern Borneo; T. javanica, Sumatra, Nias Island, Java, Bali; T. minor, Malay Peninsula, Sumatra, Borneo, and some nearby islands; T. gracilis, Borneo and some nearby islands, Bangka Island; T. picta, Borneo; T. tana, Sumatra, Borneo, and some nearby islands; T. dorsalis, Borneo.",
    "Wilson (in Wilson and Reeder 1993) also recognized T. chrysogaster of the Mentawai Islands off southwestern Sumatra, T. longipes of Borneo, and T. palawanensis of the Philippines as species distinct from T. glis. Certain of the above species are sometimes placed in the separate genus or subgenus Lyonogale Conisbee, 1953, but there is disagreement about its status. Lyonogale was considered a full genus by Butler (1980), Luckett (1980b), and R. D. Martin (1984) but was included within Tupaia by Corbet and Hill (1991, 1992), Wilson (in Wilson and Reeder 1993), and Yates (1984). Moreover, R. D. Martin (1984) considered Lyonogale to comprise the species T. tana and T. dorsalis, but Dene, Goodman, and Prychodko (1978) recognized it as a subgenus comprising T. montana, T. minor, T. tana, and T. palawanensis. These last authorities also regarded T. chinensis of Thailand and southern China to be a species distinct from T. belangeri.",
    "Head and body length is about 140\u2013230 mm and tail length varies from slightly less to a little more than head and body length. The weight is about 100\u2013300 grams. Compared with other tree shrew genera, Tupaia is scantily haired. The upper parts are ochraceous, reddish, olive, or shades of brown and gray to almost black. The underparts are whitish or buff to dark brown. A light shoulder stripe may be present. According to R. D. Martin (1984), the species T. tana and T. dorsalis are distinguished by a conspicuous black dorsal stripe, well-developed canine teeth, robust claws, and large size. The generic name is derived from tupai, a Malay word for squirrels. Tupaia resembles a squirrel externally but can easily be distinguished by the longer nose and the absence of long black whiskers. Tupaia is distinguished from the other genera of tree shrews by the following features: the lower lobe of the ear is smaller than the upper part; the naked area on top of the nose is cut squarely across instead of being slightly prolonged backward in the midline; and the tail is covered by long hairs. Studies by Dr. Heinrich Spranckel, of Frankfurt, Germany, on the skin glands of various mammals have demonstrated the presence of a throat gland in T. glis comparable to the glands in certain insectivores and different from the glands in other primates.",
    "These tree shrews are diurnal. A few forms seem to be mainly arboreal and shelter in nests some distance above the ground, but most members of this genus actually spend most of their time on the ground and in low bushes, nesting in roots and fallen timber. They seem to be constantly on the move, searching for food in all possible crevices. The diet consists mainly of insects but also includes other animal food, fruits, seeds, and leaves. Observations by Emmons (1991a) indicate that frugivory may be more significant than usually thought. Tree shrews may hold food between their forepaws and sit on their haunches while eating. They are fond of water for both drinking and bathing.",
    "The natural population density of T. glis has been reported to be about 6\u201312/ha. in Thailand and 2\u20135/ha. in peninsular Malaysia. Territoriality has been demonstrated in some species and is probable in others (Langham 1982; Lekagul and McNeely 1977; Sorenson 1974). There is no convincing evidence that under natural conditions groups contain more than one pair of sexually mature individuals, but the pair bond between male and female seems pronounced (Martin 1968). In a study of T. glis on Singapore, Kawamichi and Kawamichi (1979, 1982) found males to pair with 1\u20133 females. In this area there was little overlap between the home ranges of adult residents of the same"
  ), collapse = "\n"),
  "246" = paste(c(
    "sex, but those of opposite sexes overlapped completely, and a male's range sometimes included the ranges of more than one female. Aggressive chases were directed only against individuals of the same sex. Home range size in the study area averaged 10,174 sq meters for males and 8,809 sq meters for females. Groups changed composition mainly through loss of juveniles, with young males departing sooner than females.",
    "Captive studies have shown that the males of most species, as well as the females of some, establish linear dominance hierarchies based mainly on aggressive interaction (Hasler and Sorenson 1974; Sorenson 1970, 1974). Among captive groups of T. glis, however, one male despot harasses and dominates all other males. Only this dominant male mates with the females present. T. montana is a more sociable species, there being two top-ranking, mutually tolerant males in a captive group. Eight distinct vocalizations have been identified in Tupaia (Binz and Zimmermann 1989). These include loud \u201csqueals\u201d of aggression, modulating \u201cscreams\u201d to indicate immediate danger, \u201cchatters\u201d in response to disturbance, and rhythmic \u201cclucking\u201d and \u201cwhistles\u201d associated with courtship and mating.",
    "In some wild populations breeding apparently takes place year-round; nests are built in holes in fallen trees, hollow bamboos, or other suitable sites (Lekagul and McNeely 1977).",
    "In peninsular Malaysia, Langham (1982) found the main reproductive season to extend from February to June. In Singapore, Kawamichi and Kawamichi (1982) reported that T. glis probably is reproductively inactive from August through November and then has estrus in December, births in February followed by a postpartum estrus, and more births in April.",
    "Tree shrews are relatively easy to keep in captivity, and extensive observations have been made on reproductive activity therein. Females of T. montana exhibit a 9- to 12-day estrous cycle, a 23- to 29-day pseudopregnancy cycle, and a 49- to 51-day gestation period (Sorenson and Conway 1968). In T. glis the estrous cycle is 8\u201339 days, reported gestation is 40\u201352 days, and litter size is one to three (Gensch 1963a; Hasler and Sorenson 1974; Mallinson 1974). Birth weight is about 10\u201312 grams (Hayssen, Van Tienhoven, and Van Tienhoven 1993).",
    "In a laboratory investigation of T. glis Martin (1968) found that there was usually a fertile postpartum estrus and that there was strong evidence for delayed implantation, with the blastocyst implanting about halfway through the interbirth interval. He observed the young to be born and reared in a separate \u201cjuvenile nest,\u201d while the parents slept in a \u201cparental nest.\u201d The young apparently were visited and suckled by the female only once every 48 hours. The young emerged and moved to the parental nest to sleep at about 36 days, by which time they were weaned. Sexual maturity was attained at about 3 months in both sexes, and females produced their first young at 4.5 months. Emmons and Biun (1991) demonstrated basically the same \u201cabsentee\u201d system of maternal care in wild T. tana on Borneo and suggested that it serves to protect the young from predation. The mother gave birth to a litter in a nest within a tree hole and then usually visited the young every other morning. The young emerged from the nest at about 34 days and the mother subsequently spent much more time with them; the male had no contact with the young.",
    "Record longevity for Tupaia is held by a captive T. glis that lived 12 years and 5 months (Jones 1982).",
    "All species of Tupaia are on appendix 2 of the CITES. This designation may stem in part from the original general addition of the entire order Primates to the appendixes of the CITES in 1975, when that order commonly was thought to include the Tupaiidae. No detailed information is available on the status of any of the species, but it is likely that at least some are declining in association with destruction of tropical forest habitat. The IUCN recognizes T. longipes, T. chrysogaster, and T. palawanensis as distinct species (see above) and classifies the first as endangered, the other two as vulnerable; T. nicobarica also is designated as endangered."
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

out <- file.path(item_dir, "Nowak_1999_Tupaia_snapshot.csv")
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
