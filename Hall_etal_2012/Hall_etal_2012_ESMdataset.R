## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Hall, M. I., Kamilar, J. M., & Kirk, E. C. (2012). Eye shape and the
## nocturnal bottleneck of mammals. Proceedings of the Royal Society B,
## 279(1749), 4962-4968. https://doi.org/10.1098/rspb.2012.2258
##
## SOURCE: the article's electronic supplementary material S1 ("Raw
## Data"), file rspb20122258supp1.pdf (6 pp., Excel-generated; supplied
## by the owner 2026-12-09 and held in this folder, with the article
## PDF). S1 lists 266 mammal taxa with activity pattern and three eye
## diameters (axial, cornea, transverse). The article itself prints no
## species-level trait table (its Tables 1-3 are analysis outputs), so
## S1 is the dataset this candidate (M01) exists to capture.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the
## snapshot transcribes the whole of S1 -- all 266 printed rows with
## every printed column -- and the analysis CSV builds the whole of S1:
## all three diameters for all 266 taxa (798 rows), plus activity
## pattern rows where they add information (42 rows; see below).
##
## WHY THE WHOLE COMPILATION IS BUILT, AND HOW THE ROWS ARE FLAGGED.
## S1 is a compilation, not new measurement: the article's Methods
## S2(a) states that all eye measurements were taken from the published
## literature (Kirk 2006; Ross & Kirk 2007; Heard-Booth & Kirk 2012;
## Rowe 2000), and S1 carries no per-row source column, so no
## individual value can be assigned to one of the four sources from
## the ESM. The coverage comparison (hall2012/esm/COVERAGE_COMPARISON.md,
## 2026-12-09) established, by value-matching against the built
## Ross & Kirk 2007 Appendix 1 item, that 228 of the 266 species'
## axial and cornea values duplicate Ross & Kirk 2007 within rounding.
## The owner decided (2026-12-09) to build the whole dataset anyway --
## "keep the duplicate data to use as a check; but then you can flag
## them out downstream since they are not primary/new" -- so every row
## is data_role = secondary and every row's provenance begins with one
## of four fixed flag strings, so the merge step can filter on the
## prefix:
##
##   "CHECK VALUE -- DUPLICATE OF ROSS & KIRK 2007 -- EXCLUDE AT
##    MERGE."  Axial/cornea rows of the 228 species whose values agree
##    with Ross & Kirk 2007 Appendix 1 within rounding (456 rows).
##    These are Ross & Kirk's primary measurements re-reported; they
##    are retained only as check values against the original item.
##   "CHECK VALUE -- DIFFERS FROM ROSS & KIRK 2007 -- DO NOT
##    SUBSTITUTE FOR THE PRIMARY ROW."  Axial/cornea rows of the 3
##    primate species whose values differ from Ross & Kirk's printed
##    appendix beyond rounding (6 rows): Erythrocebus patas,
##    Galagoides demidoff, Saimiri sciureus. Hall's extra precision
##    (e.g. Saimiri boliviensis at 14.475 / 7.6625, which rounds to
##    Ross & Kirk's printed values) shows these are means recomputed
##    from Kirk (2006) specimen-level data, not transcriptions of the
##    printed appendix. Still secondary; audit values only.
##   "NEW VALUE (secondary compilation)."  The item's genuinely new
##    data: transverse diameter for all 266 taxa (the measure is
##    carried by neither Ross & Kirk 2007 nor Veilleux & Kirk 2014),
##    axial/cornea for the 35 taxa with no Ross & Kirk 2007
##    counterpart, and the activity codes of those 35 taxa
##    (336 diameter rows + 35 activity rows).
##   "CHECK VALUE -- ACTIVITY CODING DIFFERS FROM ROSS & KIRK 2007."
##    Activity rows for the 7 species Hall codes differently from
##    Ross & Kirk 2007 (7 rows; both codes are named in the
##    provenance). Neither code is a measurement.
##
## ACTIVITY PATTERN TREATMENT (per the coverage comparison, S6 point
## 4): activity codes are built only where they add information --
## the 35 taxa absent from Ross & Kirk 2007 (new) and the 7 species
## whose coding differs from Ross & Kirk's (check values). The other
## 224 species' codes agree with Ross & Kirk 2007's own activity
## column (210 of 217 exact-name matches in the comparison's first
## pass, the 7 exceptions being the re-coded set) and are not built;
## they remain available in the frozen snapshot.
##
## NAMES. S1 prints taxon names underscore-joined (e.g.
## Abrothrix_jelskii); species_as_published keeps the printed form
## exactly, and species carries the same name with a space. Ten
## records are genus-level ("Genus_sp"). Four names are spelling
## bridges to Ross & Kirk 2007 (Equus_burchellii, Graphiurus_hueti,
## Lutra_annectens, Lutra_maculicollis) and two are synonym pairs
## (Hemiechinus_auritus, Neotetracus_sinensis); all are documented in
## reference_tables/Hall_etal_2012_ESMdataset_species_key_proposed.csv.
## Names and values were read from the rendered page images of
## rspb20122258supp1.pdf (all six pages) and checked against the
## frozen snapshot; the ESM's text layer was not used as authority.
##
## UNITS AND SAMPLE. Diameters are in mm (the article's unit; S1
## prints no unit heading). S1 prints no per-species specimen counts,
## sexes or ages: the values are the compiled species values as
## printed, so n_specimens, sex and age_class are blank.
##
## OVERLAP. Ross & Kirk 2007 Appendix 1 is built (item
## Ross_Kirk_2007_Appendix1) and is the primary source for the 228
## duplicate species; the flag scheme above is what keeps this item
## from double-counting them. Veilleux & Kirk 2014 (registered) shares
## 34 species (axial only): its values come from its own cited sources,
## not from Hall, and for three of the 35 new taxa (Artibeus
## jamaicensis, Desmodus rotundus, Tachyglossus aculeatus) it prints
## different axial values from other sources -- noted on those rows'
## provenance. Kirk 2006, Heard-Booth & Kirk 2012 and Rowe 2000 have
## no items in the dataset.
options(scipen = 999)
.sp <- local({
  for (fr in rev(sys.frames())) {
    p <- fr$ofile; if (is.null(p)) p <- fr$file
    if (is.character(p) && length(p) == 1L && grepl("\\.R$", p) && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1L])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run the saved item script with Rscript, source(), or RStudio Source.")
})
folder <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))
base <- folder
while (dirname(base) != base && !file.exists(file.path(base, "__ReadMe.xlsx"))) base <- dirname(base)

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
names(raw) <- c("Taxon", "ActivityPattern", "Axial", "Cornea", "Transverse")
stopifnot(nrow(raw) == 266L, !anyDuplicated(raw$Taxon),
          all(raw$ActivityPattern %in% c("nocturnal", "diurnal", "cathemeral")),
          all(!is.na(suppressWarnings(as.numeric(c(raw$Axial, raw$Cornea, raw$Transverse))))))

## ---- the comparison's species classes (COVERAGE_COMPARISON.md S3-S4) -------
## 35 taxa with no Ross & Kirk 2007 Appendix 1 counterpart.
new_species <- c(
  "Acerodon_jubatus", "Artibeus_jamaicensis", "Asellia_tridens", "Atelerix_frontalis",
  "Caenolestes_sp", "Cheiromeles_torquatus", "Cynopterus_brachyotis", "Desmodus_rotundus",
  "Echinops_telfairi", "Echinosorex_gymnura", "Eumops_perotis", "Glossophaga_soricina",
  "Hemicentetes_semispinosus", "Hipposideros_armiger", "Lavia_frons", "Lestoros_inca",
  "Manis_tetradactyla", "Megaloglossus_woermanni", "Mesomys_sp", "Microgale_talazaci",
  "Molossus_molossus", "Noctilio_albiventris", "Nycteris_thebaica", "Phyllostomus_elongatus",
  "Pteronotus_rubiginosus", "Rhinolophus_blasii", "Rhinopoma_hardwickii", "Scotophilus_nigrita",
  "Setifer_setosus", "Solenodon_cubanus", "Solenodon_paradoxus", "Suncus_murinus",
  "Tachyglossus_aculeatus", "Taphozous_nudiventris", "Tenrec_ecaudatus")
## 3 species whose axial/cornea values differ from Ross & Kirk 2007 beyond
## rounding, with Ross & Kirk's printed values (Appendix 1).
diff_species <- c("Erythrocebus_patas", "Galagoides_demidoff", "Saimiri_sciureus")
rk_diff <- list("Erythrocebus_patas"  = c(axial = 22.5, cornea = 11.1),
                "Galagoides_demidoff" = c(axial = 11.0, cornea = 9.4),
                "Saimiri_sciureus"    = c(axial = 15.5, cornea = 7.8))
## 7 species whose activity code Hall changed relative to Ross & Kirk 2007:
## Hall's code (as in the snapshot) and Ross & Kirk's code.
recode <- list("Melursus_ursinus"          = c(hall = "cathemeral", rk = "nocturnal"),
               "Okapia_johnstoni"          = c(hall = "cathemeral", rk = "diurnal"),
               "Panthera_onca"             = c(hall = "cathemeral", rk = "nocturnal"),
               "Paracynictis_selousi"      = c(hall = "nocturnal",  rk = "cathemeral"),
               "Pardofelis_marmorata"      = c(hall = "cathemeral", rk = "nocturnal"),
               "Petrodromus_tetradactylus" = c(hall = "cathemeral", rk = "diurnal"),
               "Urocyon_cinereoargenteus"  = c(hall = "nocturnal",  rk = "cathemeral"))
recode_species <- names(recode)
## 3 of the 35 new taxa for which Veilleux & Kirk 2014 print a different
## axial diameter from other sources (their axial values, mm).
vk_diff <- list("Artibeus_jamaicensis" = 3.9, "Desmodus_rotundus" = 2.5,
                "Tachyglossus_aculeatus" = 8.0)

stopifnot(all(new_species %in% raw$Taxon), all(diff_species %in% raw$Taxon),
          all(recode_species %in% raw$Taxon),
          length(intersect(new_species, diff_species)) == 0L,
          length(intersect(recode_species, c(new_species, diff_species))) == 0L)
dup_species <- setdiff(raw$Taxon, c(new_species, diff_species))
stopifnot(length(dup_species) == 228L)

tail_prov <- paste0(
  "Hall, Kamilar & Kirk (2012), ESM S1 (Raw Data): a compilation of published eye ",
  "measurements -- Methods S2(a) states that all measurements were taken from the ",
  "published literature (Kirk 2006; Ross & Kirk 2007; Heard-Booth & Kirk 2012; ",
  "Rowe 2000) -- and S1 carries no per-row source column, so the ultimate source ",
  "of this individual value cannot be assigned from the ESM.")
prov_dup <- function(measure, species) paste0(
  "CHECK VALUE -- DUPLICATE OF ROSS & KIRK 2007 -- EXCLUDE AT MERGE. This ", measure,
  " for ", species, " agrees with Ross & Kirk 2007, Appendix 1 within rounding; it is ",
  "that study's primary measurement re-reported in Hall et al.'s compilation, retained ",
  "here only so the compilation can be checked against the original item ",
  "(Ross_Kirk_2007_Appendix1). It is NOT primary and NOT new data. ", tail_prov)
prov_diff <- function(measure, species) {
  rk <- rk_diff[[species]]
  paste0(
    "CHECK VALUE -- DIFFERS FROM ROSS & KIRK 2007 -- DO NOT SUBSTITUTE FOR THE PRIMARY ",
    "ROW. Ross & Kirk 2007, Appendix 1 print axial / cornea diameters of ",
    rk[["axial"]], " / ", rk[["cornea"]], " mm for ", species, "; Hall et al.'s values ",
    "differ beyond rounding and appear to be means recomputed from Kirk (2006) ",
    "specimen-level data rather than transcriptions of Ross & Kirk's printed appendix ",
    "(the mechanism is visible at Saimiri boliviensis, whose four-decimal Hall values ",
    "round to Ross & Kirk's printed ones). Secondary compilation value; not primary. ",
    tail_prov)
}
prov_new_measure <- function(measure, species) {
  extra <- ""
  if (species %in% names(vk_diff) && measure == "Axial Diameter")
    extra <- paste0(" Veilleux & Kirk 2014 print a different axial diameter (",
                    vk_diff[[species]], " mm) for this species, taken from other ",
                    "sources; Hall et al.'s value is an addition, not a duplicate.")
  paste0(
    "NEW VALUE (secondary compilation). No Ross & Kirk 2007 counterpart: this species ",
    "is absent from Ross & Kirk 2007, Appendix 1 (the groups concerned were excluded ",
    "from that study by design or not sampled), so this ", measure, " is genuinely ",
    "new to the dataset.", extra, " It remains secondary: Hall et al. compiled it ",
    "from Kirk (2006), Heard-Booth & Kirk (2012) or Rowe (2000); which one, the ESM ",
    "does not say. ", tail_prov)
}
prov_transverse <- paste0(
  "NEW VALUE (secondary compilation). Transverse diameter is printed by Hall et al. ",
  "for all 266 taxa and is carried by neither comparator: Ross & Kirk 2007, ",
  "Appendix 1 print no transverse diameter for any species, and Veilleux & Kirk ",
  "2014 print none either. The measure is genuinely new to the dataset for every ",
  "species, including those whose axial and cornea diameters duplicate or differ ",
  "from Ross & Kirk 2007. ", tail_prov)
prov_act_new <- paste0(
  "NEW VALUE (secondary compilation). Activity pattern as coded by Hall et al. ",
  "(2012) in ESM S1; the species is absent from Ross & Kirk 2007, so the code is ",
  "new to the dataset. Activity pattern is a compiled literature code, not a ",
  "measurement. ", tail_prov)
prov_act_diff <- function(taxon) {
  rc <- recode[[taxon]]
  paste0(
    "CHECK VALUE -- ACTIVITY CODING DIFFERS FROM ROSS & KIRK 2007. Hall et al. code ",
    gsub("_", " ", taxon, fixed = TRUE), " '", rc[["hall"]],
    "'; Ross & Kirk 2007, Appendix 1 code it '",
    rc[["rk"]], "'. Neither code is a measurement; the discrepancy is retained as ",
    "a check value only. ", tail_prov)
}

rows <- vector("list", 840L); k <- 0L
for (i in seq_len(nrow(raw))) {
  taxon <- raw$Taxon[i]; species <- gsub("_", " ", taxon, fixed = TRUE)
  measures <- list(c("Axial Diameter", raw$Axial[i]),
                   c("Cornea Diameter", raw$Cornea[i]),
                   c("Transverse Diameter", raw$Transverse[i]))
  for (m in measures) {
    prov <- if (m[1] == "Transverse Diameter") prov_transverse
            else if (taxon %in% new_species) prov_new_measure(m[1], species)
            else if (taxon %in% diff_species) prov_diff(m[1], species)
            else prov_dup(m[1], species)
    k <- k + 1L
    rows[[k]] <- data.frame(
      species_as_published = taxon, species = species, common_name = "",
      strain = "", sex = "", age_class = "", n_specimens = "", individual_id = "",
      structure = "Eye", measure = m[1], value = m[2], unit = "mm",
      data_role = "secondary", provenance = prov, source = item_name,
      stringsAsFactors = FALSE)
  }
  if (taxon %in% new_species || taxon %in% recode_species) {
    prov <- if (taxon %in% new_species) prov_act_new else prov_act_diff(taxon)
    k <- k + 1L
    rows[[k]] <- data.frame(
      species_as_published = taxon, species = species, common_name = "",
      strain = "", sex = "", age_class = "", n_specimens = "", individual_id = "",
      structure = "Eye", measure = "Activity Pattern", value = raw$ActivityPattern[i],
      unit = "", data_role = "secondary", provenance = prov, source = item_name,
      stringsAsFactors = FALSE)
  }
}
stopifnot(k == 840L)
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn;
## values stay as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 840L, all(final.dataframe$data_role == "secondary"))
cnt <- table(final.dataframe$measure)
message(item_name, ": rows by measure: ", paste(names(cnt), cnt, sep = " = ", collapse = "; "))
if (!identical(as.integer(cnt[c("Axial Diameter", "Cornea Diameter",
                                "Transverse Diameter", "Activity Pattern")]),
               c(266L, 266L, 266L, 42L)))
  warning(item_name, ": measure counts are not 266 / 266 / 266 / 42")

## (1) Flag-class counts against the coverage comparison: 456 duplicate
## diameter rows, 6 differing diameter rows, 336 new diameter rows,
## 35 new + 7 differing activity rows.
cls <- ifelse(grepl("^CHECK VALUE -- DUPLICATE", final.dataframe$provenance), "duplicate",
       ifelse(grepl("^CHECK VALUE -- DIFFERS", final.dataframe$provenance), "differing",
       ifelse(grepl("^CHECK VALUE -- ACTIVITY", final.dataframe$provenance), "activity_diff",
       ifelse(grepl("^NEW VALUE", final.dataframe$provenance), "new", "UNFLAGGED"))))
cc <- table(cls)
message(item_name, ": rows by flag class: ", paste(names(cc), cc, sep = " = ", collapse = "; "))
expected_cls <- c(duplicate = 456L, differing = 6L, new = 371L, activity_diff = 7L)
if (!identical(as.integer(cc[names(expected_cls)]), as.integer(expected_cls)) ||
    any(cls == "UNFLAGGED"))
  warning(item_name, ": flag-class counts disagree with the coverage comparison (456 / 6 / 371 / 7)")

## (2) Round-trip: every built diameter value equals the snapshot cell.
snap_val <- c(setNames(raw$Axial, raw$Taxon), setNames(raw$Cornea, raw$Taxon),
              setNames(raw$Transverse, raw$Taxon))
key <- paste(final.dataframe$species_as_published[final.dataframe$measure != "Activity Pattern"],
             final.dataframe$measure[final.dataframe$measure != "Activity Pattern"])
snap_key <- c(paste(raw$Taxon, "Axial Diameter"), paste(raw$Taxon, "Cornea Diameter"),
              paste(raw$Taxon, "Transverse Diameter"))
names(snap_val) <- snap_key
if (!identical(unname(snap_val[key]),
               final.dataframe$value[final.dataframe$measure != "Activity Pattern"]))
  warning(item_name, ": a built diameter value differs from the frozen snapshot")

## (3) The differing class really differs, and the two within-rounding
## species really are within rounding (both stay in the duplicate class).
for (sp in diff_species) {
  h <- raw[raw$Taxon == sp, ]
  if (as.numeric(h$Axial) == rk_diff[[sp]][["axial"]] ||
      as.numeric(h$Cornea) == rk_diff[[sp]][["cornea"]])
    warning(item_name, ": ", sp, " no longer differs from Ross & Kirk 2007 as the comparison records")
}
hb <- raw[raw$Taxon == "Hapalemur_griseus", ]; sb <- raw[raw$Taxon == "Saimiri_boliviensis", ]
message(item_name, ": within-rounding pairs vs Ross & Kirk 2007 -- Hapalemur griseus axial ",
        hb$Axial, " vs 13.8; Saimiri boliviensis axial / cornea ", sb$Axial, " / ", sb$Cornea,
        " vs 14.5 / 7.6")
if (abs(as.numeric(hb$Axial) - 13.8) > 0.1 || abs(as.numeric(sb$Axial) - 14.5) > 0.1 ||
    abs(as.numeric(sb$Cornea) - 7.6) > 0.1)
  warning(item_name, ": a within-rounding pair falls outside 0.1 mm of Ross & Kirk 2007")

## (4) The re-code list matches the snapshot's own codes, and no
## provenance was built with an empty interpolated value.
if (any(grepl("''", final.dataframe$provenance, fixed = TRUE)))
  warning(item_name, ": a provenance contains an empty quoted value (a class-list lookup failed)")
for (sp in recode_species) {
  if (raw$ActivityPattern[raw$Taxon == sp] != recode[[sp]][["hall"]])
    warning(item_name, ": ", sp, " activity code in S1 is not the code the comparison records for Hall")
}

## (5) Spot values and printed oddities, for the record.
tv <- suppressWarnings(as.numeric(raw$Transverse))
message(item_name, ": transverse diameter ranges ", min(tv), "-", max(tv),
        " mm (max at ", raw$Taxon[which.max(tv)], "); genus-level records = ",
        sum(grepl("_sp$", raw$Taxon)))
cd_gt_ad <- raw$Taxon[suppressWarnings(as.numeric(raw$Cornea)) >
                      suppressWarnings(as.numeric(raw$Axial))]
message(item_name, ": taxa whose printed cornea diameter exceeds the axial diameter: ",
        paste(cd_gt_ad, collapse = "; "), " (kept as printed)")
if (!identical(raw$Transverse[raw$Taxon == "Saimiri_boliviensis"], "14.73") ||
    !identical(raw$Axial[raw$Taxon == "Asellia_tridens"], "1.6"))
  warning(item_name, ": a spot value differs from the page-image reading")
message(item_name, ": table checks done (840 analysis rows from the 266 printed S1 rows)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key2 <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, as in the Lange 1975
## and Torigoe 1985 readers): this VM has no readxl installed, so the
## registry lookup is attempted only when the package is present. The built
## CSV and the checks above do not depend on it; when the item is
## unregistered the outcome is the same either way (TSV withheld).
if (requireNamespace("readxl", quietly = TRUE)) {
  for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
    f <- file.path(base, wb)
    if (is.na(item_encoded) && file.exists(f)) {
      filecodes <- readxl::read_excel(f, sheet = "Sheet1")
      i <- which(!is.na(filecodes[["Item name"]]) & key2(filecodes[["Item name"]]) == key2(item_name))
      if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
    }
  }
}
if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) && !grepl("_$", item_encoded)) {
  out <- file.path(base, "__Public", "comparative-data")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  utils::write.table(final.dataframe, file.path(out, paste0(item_encoded, ".tsv")),
                     sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
} else warning("Analysis CSV built; public TSV withheld until owner registration and Item encoded recalculation. No proposed identifier is treated as registry authority.")
message(item_name, ": ", nrow(final.dataframe), " analysis rows")
