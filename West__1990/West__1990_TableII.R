## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## West, M. J. (1990). Stereological studies of the hippocampus: A comparison of the
## hippocampal subdivisions of diverse species including hedgehogs, laboratory rodents,
## wild mice and men. In J. Storm-Mathisen, J. Zimmer, & O. P. Ottersen (Eds.),
## Progress in Brain Research (Vol. 83, pp. 13-36). Elsevier.
## https://doi.org/10.1016/S0079-6123(08)61238-8
##
## TABLE II (printed p. 25): "Mean volumes of the hippocampal subdivisions in mm3
## (bilateral values)" -- group mean volumes of Total hippocampus, Fascia dentata,
## Hilus, Ammon's horn, Regio inferior, Regio superior, Subiculum and Telencephalon,
## with the coefficient of variation (CV = S.D./mean) beside each estimate, the number
## of specimens (N) and the group mean body weight, for 9 species/groups.
## SOURCE: the Elsevier publisher PDF in this folder
## ('West-1990-Stereological studie.pdf'). The snapshot was transcribed by hand from
## the rendered page image (300 dpi); no OCR/text layer was used as numerical
## authority. Printed-form quirks kept in the snapshot and parsed here: the Homo
## sapiens body weight is printed "70.000" (period as thousands separator) while the
## telencephalon volume is printed "1,040,000" (comma); unavailable cells are printed
## as dashes; the Body CV of Erinaceus, Tupaia and Callithrix is printed "(*)" -- the
## footnote's marker that those species' subdivisions were body-size-standardized
## (after West & Schwerdtfeger, 1985).
##
## Provenance (chapter Table I, printed p. 18; author provenance at data-point level):
## Erinaceus, Tupaia and Callithrix re-report West & Schwerdtfeger (1985);
## Apodemus re-reports Slomianka & West (1989); Wistar volumes are from Slomianka
## et al. (1989); Fisher 344 from Coleman et al. (1987); Homo sapiens from West &
## Gundersen (1990). Micromys and DBA/2J have no earlier source named and are first
## published here. Re-reported rows are flagged data_role = "secondary" so the values
## are counted once, at their primary source.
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

## Printed numbers: strip comma thousands separators; a period followed by exactly
## three digits at the end of a bare integer is the printed thousands separator in
## the Homo body weight ("70.000" = 70000 g). Dashes are unavailable cells.
num <- function(x) {
  x <- trimws(x)
  x[x == "–" | x == "-"] <- NA_character_
  x <- gsub(",", "", x, fixed = TRUE)
  x <- ifelse(grepl("^[0-9]+\\.[0-9]{3}$", x), gsub(".", "", x, fixed = TRUE), x)
  as.numeric(x)
}

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
structs <- c("Hippo.", "FD", "Hilus", "AH", "RI", "RS", "Sub.", "Telen.")
names(raw) <- c("Species", "N", as.vector(rbind(structs, paste0(structs, "_CV"))), "Body", "Body_CV")
raw <- raw[!is.na(suppressWarnings(as.integer(raw$N))), , drop = FALSE]  # drop the footnote row
stopifnot(nrow(raw) == 9L)

## Per-species material and provenance, from the chapter's Table I (printed p. 18).
meta <- list(
  "Erinaceus europaeus"  = list(species = "Erinaceus europaeus", strain = "", sex = "male",
    age_class = "adult", data_role = "secondary",
    provenance = "West & Schwerdtfeger 1985 (material also in West et al. 1984); subdivisions body-size-standardized, per the Table II footnote"),
  "Micromys minutus"     = list(species = "Micromys minutus", strain = "", sex = "male",
    age_class = "adult", data_role = "primary",
    provenance = "no earlier source named in Table I; first published in this chapter"),
  "DBA/2J mouse"         = list(species = "Mus musculus", strain = "DBA/2J", sex = "male",
    age_class = "adult", data_role = "primary",
    provenance = "no earlier source named in Table I; first published in this chapter"),
  "Apodemus flavicollis" = list(species = "Apodemus flavicollis", strain = "", sex = "male",
    age_class = "adult", data_role = "secondary",
    provenance = "Slomianka & West 1989"),
  "Wistar rat"           = list(species = "Rattus norvegicus", strain = "Wistar", sex = "male",
    age_class = "28 days", data_role = "secondary",
    provenance = "Slomianka et al. 1989"),
  "Fisher 344 rat"       = list(species = "Rattus norvegicus", strain = "Fisher 344", sex = "male",
    age_class = "365 days", data_role = "secondary",
    provenance = "Coleman et al. 1987"),
  "Tupaia glis"          = list(species = "Tupaia glis", strain = "", sex = "male",
    age_class = "adult", data_role = "secondary",
    provenance = "West & Schwerdtfeger 1985; subdivisions body-size-standardized, per the Table II footnote"),
  "Callithrix jacchus"   = list(species = "Callithrix jacchus", strain = "", sex = "male",
    age_class = "adult", data_role = "secondary",
    provenance = "West & Schwerdtfeger 1985; subdivisions body-size-standardized, per the Table II footnote"),
  "Homo sapiens"         = list(species = "Homo sapiens", strain = "", sex = "male",
    age_class = "adult (47-85 years)", data_role = "secondary",
    provenance = "West & Gundersen 1990"))
structure_names <- c("Hippo." = "Total hippocampus", "FD" = "Fascia dentata",
                     "Hilus" = "Hilus", "AH" = "Ammon's horn", "RI" = "Regio inferior",
                     "RS" = "Regio superior", "Sub." = "Subiculum", "Telen." = "Telencephalon")

rows <- list()
for (i in seq_len(nrow(raw))) {
  sp <- raw$Species[i]; m <- meta[[sp]]
  stopifnot(!is.null(m))
  body_cv_printed <- raw$Body_CV[i]
  for (s in structs) {
    v <- num(raw[[s]][i])
    if (is.na(v)) next  # printed dash: volumetric data unavailable for this subdivision
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = sp, species = m$species, strain = m$strain,
      sex = m$sex, age_class = m$age_class, n_specimens = as.integer(raw$N[i]),
      structure = unname(structure_names[s]),
      volume_mean_mm3 = v, volume_CV = num(raw[[paste0(s, "_CV")]][i]),
      body_mass_mean_g = num(raw$Body[i]),
      body_mass_CV = if (identical(body_cv_printed, "(*)")) NA_real_ else num(body_cv_printed),
      body_size_standardized = identical(body_cv_printed, "(*)"),
      hemisphere_scope = "bilateral",
      data_role = m$data_role, provenance = m$provenance,
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values stay
## as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 65L, all(final.dataframe$volume_mean_mm3 > 0),
          all(final.dataframe$n_specimens > 0))
getv <- function(sp, s) {
  v <- final.dataframe$volume_mean_mm3[final.dataframe$species_as_published == sp &
                                       final.dataframe$structure == s]
  if (length(v)) v else NA_real_
}
check_sum <- function(sp, parts, total, label) {
  pv <- sapply(parts, function(p) getv(sp, p)); tv <- getv(sp, total)
  if (anyNA(pv) || is.na(tv)) return(invisible(NULL))
  rel <- abs(sum(pv) - tv) / tv
  if (rel > 0.005)
    warning(item_name, ": ", sp, " ", label, " mismatch as printed: components sum to ",
            round(sum(pv), 2), " vs printed ", tv, " (", round(100 * rel, 2), "%). Kept as printed.")
  else
    message(item_name, ": ", sp, " ", label, " check pass (sum ", round(sum(pv), 2),
            " vs printed ", tv, ")")
}
for (sp in raw$Species) {
  check_sum(sp, c("Fascia dentata", "Hilus", "Ammon's horn", "Subiculum"),
            "Total hippocampus", "Hippo = FD + Hilus + AH + Sub")
  check_sum(sp, c("Regio inferior", "Regio superior"), "Ammon's horn", "AH = RI + RS")
}
message(item_name, ": table checks done (65 analysis rows from 9 species/groups)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
  f <- file.path(base, wb)
  if (is.na(item_encoded) && file.exists(f)) {
    filecodes <- readxl::read_excel(f, sheet = "Sheet1")
    i <- which(!is.na(filecodes[["Item name"]]) & key(filecodes[["Item name"]]) == key(item_name))
    if (length(i) == 1L) item_encoded <- filecodes[["Item encoded"]][i]
  }
}
if (length(item_encoded) == 1L && !is.na(item_encoded) && nzchar(item_encoded) && !grepl("_$", item_encoded)) {
  out <- file.path(base, "__Public", "comparative-data")
  dir.create(out, recursive = TRUE, showWarnings = FALSE)
  utils::write.table(final.dataframe, file.path(out, paste0(item_encoded, ".tsv")),
                     sep = "\t", row.names = FALSE, quote = TRUE, na = "NA")
} else warning("Analysis CSV built; public TSV withheld until owner registration and Item encoded recalculation. No proposed identifier is treated as registry authority.")
message(item_name, ": ", nrow(final.dataframe), " analysis rows")
