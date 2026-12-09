## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Zilles, K., Armstrong, E., Schleicher, A., & Kretschmann, H.-J. (1988).
## The human pattern of gyrification in the cerebral cortex. Anatomy and
## Embryology, 179(2), 173-179. https://doi.org/10.1007/BF00304699
##
## TABLE 1 (printed p. 174): "Sex (1, male; 2, female), body-weight (kg),
## body-length (cm), brain-weight (g), volumes of the right and left
## hemispheres (ccm) and gyrification indices of the right (GIR) and left
## (GIL) hemispheres of 61 human brains" -- one printed row per individual
## brain (25 males, 36 females), nine printed columns. SOURCE: the Springer
## publisher PDF in this folder ('Zilles-1988-The human pattern of.pdf',
## 7 pp. = printed pp. 173-179, complete). The snapshot was transcribed by
## hand from the rendered page image (300 dpi); no OCR/text layer was used
## as numerical authority.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the snapshot
## transcribes the whole of Table 1 and the analysis CSV builds the whole
## table -- all 61 individuals and all eight numeric columns (Age,
## Body-weight, Body-length, Brain-weight, Right and Left hemisphere
## volumes, GIR, GIL), one row per individual x measure (488 rows). Sex is
## a qualifier column (1 = male, 2 = female, as printed), not a measure.
##
## PROVENANCE (author provenance at data-point level). The gyrification
## indices (GIR, GIL) and the Age column are primary: the GI values were
## measured for this study on coronal sections (GI = length of the complete
## contour / length of the outer contour, Fig. 1; the mean GI of each
## hemisphere is the ratio of the summed total to the summed superficially
## exposed contour lengths) and are first published here. The other five
## columns are SECONDARY: the Methods (printed p. 175) state "The values
## for body weight, body length, brain weight and the volume of the
## prosencephalon and the cortex (gray matter) are from Zilles (1972)",
## and that the volumes "had been calculated earlier by using a planimeter
## on tracings of serial sections (Zilles 1972)" -- Zilles, K. (1972),
## Biometrische Analyse der Frischvolumina verschiedener prosencephaler
## Hirnregionen von 78 menschlichen, adulten Gehirnen, Gegenbaurs Morphol
## Jahrb 118:234-273. Caveat, documented in the item README: the 1972
## paper analysed 78 brains and this paper 61, and the paper does not
## state whether the 61 are a subset of the 78; the secondary flag records
## the paper's own attribution, not a verified per-brain match.
##
## NOT BUILT. The text's group means (mean GI 2.55 +/- 0.02 right and
## 2.57 +/- 0.02 left for all 61 brains; sex-split means; the superior
## plane of the temporal lobe means, about 1.15-1.17) are statistics
## computed from this table's own values or from separate measurements;
## they are NOT built as data rows (the Lange Table 2 / Phillips
## conduction-time precedent: derived statistics are verified by
## in-reader recomputation, not built). The rostro-caudal GI profiles
## (Figs. 3, 5, 6, 7, 8) are graphical only and are NOT digitised (the
## Wong 2013 Fig. 5 precedent). The text means for the whole-hemisphere
## GI reproduce from the tabled values below (check 3); the temporal-lobe
## plane means cannot be recomputed from Table 1 and are quoted in the
## item README only.
##
## OVERLAP. The compiled dataset (4 Dec 2026 build) carries a human GI of
## 2.56 sourced to Lewitus_etal_2014_TableS1 and TableS8 and marked
## secondary -- the candidates sheet's check note ("the human value in
## Lewitus 2014 probably descends from this paper") is confirmed: 2.56 is
## the mean of this paper's two printed hemisphere means (2.55, 2.57) and
## of all 122 tabled GI values (2.559). This item is the primary source
## that value resolves to. No Zilles_etal_1988 rows exist in the compiled
## dataset, and no Zilles_etal_1988 or Zilles_1972 item is registered.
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

num <- function(x) {
  x <- trimws(x)
  x[x == "–" | x == "-"] <- NA_character_
  x <- gsub("[, ]", "", x)
  suppressWarnings(as.numeric(x))
}

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
names(raw) <- c("Sex", "Age", "BodyWt", "BodyLen", "BrainWt", "RHem", "LHem", "GIR", "GIL")
stopifnot(nrow(raw) == 61L)
dat <- data.frame(
  individual_id = seq_len(nrow(raw)),
  sex = ifelse(raw$Sex == "1", "male", "female"),
  Age = num(raw$Age), BodyWt = num(raw$BodyWt), BodyLen = num(raw$BodyLen),
  BrainWt = num(raw$BrainWt), RHem = num(raw$RHem), LHem = num(raw$LHem),
  GIR = num(raw$GIR), GIL = num(raw$GIL), stringsAsFactors = FALSE)
stopifnot(all(!is.na(dat[, c("Age", "BodyWt", "BodyLen", "BrainWt", "RHem", "LHem", "GIR", "GIL")])),
          all(dat$Age > 0), all(dat$BodyWt > 0), all(dat$BodyLen > 0),
          all(dat$BrainWt > 0), all(dat$RHem > 0), all(dat$LHem > 0),
          all(dat$GIR >= 1 & dat$GIR < 4), all(dat$GIL >= 1 & dat$GIL < 4))

## One row per individual x measure (61 x 8 = 488). Sex is a qualifier.
## Provenance split, per the header: GI and Age primary; the five
## covariate columns secondary to Zilles (1972), as the Methods state.
measures <- list(
  list(col = "Age",     structure = "Individual",                 measure = "Age",                     unit = "yr",    role = "primary",
       prov = "age of the individual brain as printed in Table 1; measured for this study; first published here"),
  list(col = "BodyWt",  structure = "Body",                       measure = "Body weight",             unit = "kg",    role = "secondary",
       prov = "body weight as printed in Table 1; the Methods (printed p. 175) state these values are from Zilles (1972); see README for the 61-vs-78-brain caveat"),
  list(col = "BodyLen", structure = "Body",                       measure = "Body length",             unit = "cm",    role = "secondary",
       prov = "body length as printed in Table 1; the Methods (printed p. 175) state these values are from Zilles (1972); see README for the 61-vs-78-brain caveat"),
  list(col = "BrainWt", structure = "Brain",                      measure = "Brain weight",            unit = "g",     role = "secondary",
       prov = "brain weight (fresh) as printed in Table 1; the Methods (printed p. 175) state these values are from Zilles (1972); see README for the 61-vs-78-brain caveat"),
  list(col = "RHem",    structure = "Right cerebral hemisphere",  measure = "Hemisphere volume",       unit = "ccm",   role = "secondary",
       prov = "volume of the right hemisphere (prosencephalon, ccm) as printed in Table 1; the Methods (printed p. 175) state these values are from Zilles (1972), calculated earlier by planimetry on tracings of serial sections; see README for the 61-vs-78-brain caveat"),
  list(col = "LHem",    structure = "Left cerebral hemisphere",   measure = "Hemisphere volume",       unit = "ccm",   role = "secondary",
       prov = "volume of the left hemisphere (prosencephalon, ccm) as printed in Table 1; the Methods (printed p. 175) state these values are from Zilles (1972), calculated earlier by planimetry on tracings of serial sections; see README for the 61-vs-78-brain caveat"),
  list(col = "GIR",     structure = "Right cerebral hemisphere",  measure = "Gyrification index (GI)", unit = "ratio", role = "primary",
       prov = "mean gyrification index of the right hemisphere, measured for this study on coronal sections (complete contour / outer contour, Fig. 1); first published here"),
  list(col = "GIL",     structure = "Left cerebral hemisphere",   measure = "Gyrification index (GI)", unit = "ratio", role = "primary",
       prov = "mean gyrification index of the left hemisphere, measured for this study on coronal sections (complete contour / outer contour, Fig. 1); first published here"))
rows <- list()
for (i in seq_len(nrow(dat))) {
  for (m in measures) {
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = "human", species = "Homo sapiens", common_name = "Human",
      strain = "", sex = dat$sex[i], age_class = "adult", n_specimens = 1L,
      individual_id = dat$individual_id[i], structure = m$structure, measure = m$measure,
      value = dat[[m$col]][i], unit = m$unit, data_role = m$role,
      provenance = paste0(m$prov, "; 61 adult human brains (25 males, 36 females)"),
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn;
## values stay as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 488L,
          sum(final.dataframe$sex == "male") == 25L * 8L,
          sum(final.dataframe$sex == "female") == 36L * 8L,
          all(final.dataframe$value > 0))
getv <- function(col, sex = NULL) {
  x <- dat[[col]]
  if (!is.null(sex)) x <- x[dat$sex == sex]
  x
}
sem <- function(x) stats::sd(x) / sqrt(length(x))

## (1) Sample description against the text (printed pp. 173, 175): 25 males
## aged 32-91 (mean 64 +/- 3, mean +/- SEM) and 36 females aged 16-90
## (mean 67 +/- 3).
for (sx in c("male", "female")) {
  a <- getv("Age", sx)
  message(item_name, ": ages (", sx, "s): n=", length(a), " range ",
          min(a), "-", max(a), " mean ", round(mean(a), 2),
          " SEM ", round(sem(a), 2))
  if (sx == "male" && (min(a) != 32 || max(a) != 91 || abs(mean(a) - 64) > 0.5 || abs(sem(a) - 3) > 0.5))
    warning(item_name, ": male ages disagree with the text (32-91, mean 64 +/- 3)")
  if (sx == "female" && (min(a) != 16 || max(a) != 90 || abs(mean(a) - 67) > 0.5 || abs(sem(a) - 3) > 0.5))
    warning(item_name, ": female ages disagree with the text (16-90, mean 67 +/- 3)")
}

## (2) Hemisphere volumes against brain weight: right + left hemisphere
## volumes are prosencephalon volumes, so their sum is a stable fraction
## of the whole-brain weight (fresh brain density ~1.036 g/ccm, the rest
## being cerebellum and brainstem). A mistyped weight or volume would
## show as an outlier; the printed ratio clusters tightly.
ratio <- (dat$RHem + dat$LHem) / dat$BrainWt
message(item_name, ": (right + left hemisphere volume) / brain weight: range ",
        round(min(ratio), 3), "-", round(max(ratio), 3), " mean ",
        round(mean(ratio), 3), " SD ", round(stats::sd(ratio), 3))
if (any(abs(ratio - mean(ratio)) > 3 * stats::sd(ratio)))
  warning(item_name, ": a hemisphere-volume / brain-weight ratio is an outlier")
if (any(dat$RHem >= dat$BrainWt | dat$LHem >= dat$BrainWt))
  warning(item_name, ": a hemisphere volume equals or exceeds the brain weight")
if (any(abs(dat$RHem - dat$LHem) > 0.1 * (dat$RHem + dat$LHem)))
  warning(item_name, ": right and left hemisphere volumes differ by more than 10% of their sum for some brain")

## (3) The text's mean GI values (printed p. 176) recomputed from the
## tabled GIR/GIL values. The text's +/- values are SEMs (the paper
## writes "mean +/- SEM" for the ages on p. 173). Means are compared
## within 0.011 and SEMs within 0.005: the authors computed from
## unrounded data, so e.g. the male right mean prints 2.56 against
## 2.553 from the 2-dp tabled values.
text_gi <- list(
  list(col = "GIR", sex = NULL,     mean = 2.55, sem = 0.02),
  list(col = "GIL", sex = NULL,     mean = 2.57, sem = 0.02),
  list(col = "GIR", sex = "male",   mean = 2.56, sem = 0.03),
  list(col = "GIL", sex = "male",   mean = 2.59, sem = 0.03),
  list(col = "GIR", sex = "female", mean = 2.55, sem = 0.03),
  list(col = "GIL", sex = "female", mean = 2.56, sem = 0.03))
n_gi_ok <- 0L
for (g in text_gi) {
  x <- getv(g$col, g$sex)
  ok_m <- abs(mean(x) - g$mean) <= 0.011
  ok_s <- abs(sem(x) - g$sem) <= 0.005
  if (ok_m && ok_s) n_gi_ok <- n_gi_ok + 1L
  message(item_name, ": text mean GI ", g$col, " (", ifelse(is.null(g$sex), "all", g$sex),
          "): printed ", g$mean, " +/- ", g$sem, "; recomputed ", round(mean(x), 3),
          " +/- ", round(sem(x), 3))
  if (!ok_m || !ok_s)
    warning(item_name, ": text mean GI ", g$col, " (", ifelse(is.null(g$sex), "all", g$sex),
            ") does not recompute from the tabled values")
}
message(item_name, ": text mean-GI checks reproduced: ", n_gi_ok, "/6")

## (4) The compiled dataset's human GI (2.56, Lewitus_etal_2014, secondary)
## against this table: the mean of all 122 tabled GI values.
gi_all <- mean(c(dat$GIR, dat$GIL))
message(item_name, ": mean of all 122 tabled GI values: ", round(gi_all, 3),
        " (compiled human GI is 2.56, Lewitus_etal_2014, secondary)")
if (abs(round(gi_all, 2) - 2.56) > 0.001)
  warning(item_name, ": mean of the tabled GI values does not round to the compiled human GI of 2.56")
message(item_name, ": table checks done (488 analysis rows from 61 printed rows)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, as in the Lange 1975
## reader): this VM has no readxl installed, so the registry lookup is
## attempted only when the package is present. The built CSV and the checks
## above do not depend on it; when the item is unregistered the outcome is
## the same either way (TSV withheld).
if (requireNamespace("readxl", quietly = TRUE)) {
  for (wb in c("__ReadMe.xlsx", "__ReadMeAddON.xlsx")) {
    f <- file.path(base, wb)
    if (is.na(item_encoded) && file.exists(f)) {
      filecodes <- readxl::read_excel(f, sheet = "Sheet1")
      i <- which(!is.na(filecodes[["Item name"]]) & key(filecodes[["Item name"]]) == key(item_name))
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
