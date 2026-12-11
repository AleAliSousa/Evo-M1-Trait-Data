## Brodmann K (1913) Verhandlungen der Gesellschaft Deutscher Naturforscher
## und Ärzte 85(1):200-240; held source Tabelle 3 on p.219 (PDF p.25).
## Tabelle 3 — frontal lobe surface (Regio praefrontalis + Regio praecentralis)
## and its percentage of total cortical surface across mammals.
## Build: frozen snapshot -> analysis CSV (+ public TSV).  See __HOWTO_build_a_dataset_file.md
##
## Scanned 1913 Fraktur: OCR is unreliable, so the snapshot was TRANSCRIBED from a rendered
## image of p.219 (§0a invariant 1 — the frozen source is the hand-verified snapshot).
## qmm = mm2; surfaces are per ONE hemisphere (the Europäer I total, 135470 qmm, matches
## Tabelle 1's one-hemisphere value for the same specimen). Printed percentages use
## decimal commas; the snapshot preserves them and this script converts to decimal points.
## The three Mittelwert human rows print dashes for the split regions and give only the
## Lobus frontalis total. Footnote 1: Henneberg's praecentralis measurement covered only
## the vordere Zentralwindung, not the whole Regio praecentralis. Footnote 2: the
## individual Europäer values are in Tabelle 2, columns V and VI.

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder       <- dirname(.sp)
item_name    <- "Brodmann__1913_Tabelle3"                 # registry Item name (double underscore)
dataset_root <- local({ d<-folder
  while (dirname(d)!=d && !file.exists(file.path(d,"__ReadMe.xlsx"))) d<-dirname(d)
  if (file.exists(file.path(d,"__ReadMe.xlsx"))) d else NA_character_ })
setwd(folder)
snapshot_xlsx  <- file.path(folder, paste0(item_name, "_snapshot.xlsx"))
final_csv      <- file.path(folder, paste0(item_name, ".csv"))
readme_xlsx    <- file.path(dataset_root, "__ReadMe.xlsx")
addon_xlsx     <- file.path(dataset_root, "__ReadMeAddON.xlsx")
public_tsv_dir <- file.path(dataset_root, "__Public", "comparative-data")

library(readxl)
snap <- as.data.frame(read_excel(snapshot_xlsx, sheet="Tabelle3", .name_repair="minimal"), check.names=FALSE)
ord <- as.character(snap$Ordnung)
for (i in seq_along(ord)) if (is.na(ord[i]) && i > 1L) ord[i] <- ord[i-1L]

split_eq <- function(v) {  # "30254 = 27,9" -> c(30254, 27.9); "—" -> c(NA, NA)
  v <- as.character(v)
  abs_ <- suppressWarnings(as.numeric(sub("\\s*=.*$", "", v)))
  pct  <- suppressWarnings(as.numeric(sub(",", ".", sub("^.*=\\s*", "", v), fixed=FALSE)))
  pct[!grepl("=", v)] <- NA_real_
  list(abs=abs_, pct=pct)
}
prae <- split_eq(snap$`Regio praefrontalis (in qmm = %)`)
prec <- split_eq(snap$`Regio praecentralis (in qmm = %)`)
lob  <- split_eq(snap$`Lobus frontalis (in qmm = %)`)

genus <- ifelse(grepl("^Europäer|^6 Primitive|^3 Idioten", snap$Name), "Homo", NA_character_)

acc <- c(  # printed name -> best-effort accepted binomial (genus-level where undetermined)
 "Europäer III (Henneberg)"="Homo sapiens","Europäer I (Mihi)"="Homo sapiens",
 "Europäer I—V (Mittelwert)"="Homo sapiens","6 Primitive (Mittel)"="Homo sapiens",
 "3 Idioten (Mittel)"="Homo sapiens","Schimpanse"="Pan troglodytes",
 "Gibbon"="Hylobates sp.","Mandrill"="Mandrillus sphinx",
 "Mantelpavian"="Papio hamadryas","Babuin"="Papio sp.","Makak"="Macaca sp.",
 "Meerkatze"="Cercopithecus sp.","Kapuzineraffe"="Cebus sp.","Hapale"="Callithrix sp.",
 "Mohrenmaki"="Eulemur macaco","Zwergmaki"="Cheirogaleus sp.",
 "Fliegender Hund"="Pteropus sp.","Hund (Foxterrier)"="Canis familiaris",
 "Katze"="Felis catus","Kaninchen"="Oryctolagus cuniculus",
 "Igel"="Erinaceus europaeus","Gürteltier"="Dasypus sp.","Beutelratte"="Didelphis sp.")

out <- data.frame(
  Species = unname(acc[snap$Name]),
  Species_Brodmann1913 = snap$Name,
  Genus_printed = genus,
  Order_printed = ord,
  `TotalCorticalSurface.mm2` = suppressWarnings(as.numeric(snap$`Gesamtrindenfläche in qmm`)),
  `PrefrontalSurface.mm2` = prae$abs,
  Prefrontal_pct    = prae$pct,
  `PrecentralSurface.mm2` = prec$abs,
  Precentral_pct    = prec$pct,
  `FrontalLobeSurface.mm2` = lob$abs,
  FrontalLobe_pct   = lob$pct,
  stringsAsFactors=FALSE, check.names=FALSE)

## Internal check printed in the table: the two regions sum to the Lobus frontalis.
both <- !is.na(out$PrefrontalSurface.mm2) & !is.na(out$PrecentralSurface.mm2)
stopifnot(all(out$PrefrontalSurface.mm2[both] + out$PrecentralSurface.mm2[both] == out$FrontalLobeSurface.mm2[both]))
stopifnot(!anyNA(out$Species), nrow(out) == 23L)

options(scipen=999); write.csv(out, final_csv, row.names=FALSE, na="")
## Registry lookup: Sheet1 first, then the AddON register (new lines live there).
ie <- NA_character_
for (book in c(readme_xlsx, addon_xlsx)) {
  if (is.na(ie) && file.exists(book)) {
    fc <- read_excel(book, sheet="Sheet1")
    hit <- fc$`Item encoded`[match(item_name, fc$`Item name`)]
    if (length(hit) && !is.na(hit)) ie <- hit
  }
}
if (is.na(ie)) stop("No Item encoded for ", item_name, " (register the held Brodmann 1913 Verhandlungen Tabelle 3)")
dir.create(public_tsv_dir, recursive=TRUE, showWarnings=FALSE)
write.table(out, file.path(public_tsv_dir, paste0(ie, ".tsv")), sep="\t", row.names=FALSE, na="")
message("Wrote ", nrow(out), " taxa -> ", ie, ".tsv")
