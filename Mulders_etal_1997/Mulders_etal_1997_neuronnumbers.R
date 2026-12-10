## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Mulders, W. H. A. M., West, M. J., & Slomianska, L. (1997). Neuron
## numbers in the presubiculum, parasubiculum, and entorhinal area of the
## rat. Journal of Comparative Neurology, 385(1), 83-94.
## https://doi.org/10.1002/(SICI)1096-9861(19970818)385:1<83::AID-CNE5>3.0.CO;2-8
## (PMID 9268118; the DOI is confirmed by the publisher's own download
## stamp printed on every page of the supplied Wiley PDF.)
##
## TABLE 1 (printed p. 90): "Total Number of Neurons in Rat Hippocampal
## Formation and Retrohippocampal Region (Unilateral values in millions)".
## For each of 14 regions the table prints, for five rats (Animals 1-5),
## the optical-fractionator estimate N (in millions, unilateral) and its
## coefficient of error CE, plus a Means block (N, CV, CE). The animals
## are the SAME five 30-day-old female Wistar rats used by West et al.
## (1991); the sections were originally prepared for that study (Materials
## and methods, printed p. 84). SOURCE: the Wiley publisher PDF in this
## folder ('Mulders-1997-Neuron numbers in the presubiculu.pdf', 12 pp. =
## printed pp. 83-94, complete). Both snapshots were transcribed by hand
## from the rendered page image (300 dpi); no OCR/text layer was used as
## numerical authority.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the snapshot
## transcribes the whole of Table 1 (14 regions x 5 animals x (N, CE) plus
## the Means N, CV, CE) and the analysis CSV builds the whole table's N
## values -- 14 regions x (5 animals + 1 printed mean) = 84 rows. Values
## are converted from the printed millions to neuron counts (x 1e6). The
## CE and CV columns are derived precision statistics: they are retained
## in the snapshot and verified by in-reader recomputation (below), not
## built as rows.
##
## PROVENANCE (per row, at data-point level). Table 1 is a composite:
## - The nine retrohippocampal regions (Presubiculum II/III,
##   Parasubiculum II/III, Pre- and parasubiculum V/VI, MEA II/III/V-VI,
##   LEA II/III/V-VI) are THIS paper's new estimates: animal rows are
##   PRIMARY; their printed Means rows are flagged "derived statistic"
##   (author-computed means of the primary estimates, verified by
##   recomputation below).
## - The five hippocampal-formation regions (Granular layer, Hilus,
##   Regio inferior (CA3), Regio superior (CA1), Subiculum) are RE-REPORTED
##   from West et al. (1991) -- Table 1 footnote 1: "Data taken from West
##   et al., 1991", and Results (printed p. 89): the table "also includes
##   the estimates ... in the same rats (West et al., 1991)" to facilitate
##   comparison. Animal rows and Means rows for these regions are flagged
##   SECONDARY. Two qualifications, stated on every affected row: the CEs
##   printed here were RECALCULATED for this paper (Matheron's quadratic
##   approximation with the nugget effect, West et al. 1996) and are
##   slightly higher than in West et al. (1991); and the Subiculum Means N
##   was CORRECTED here (footnote 2: the average printed in West et al.
##   (1991) was miscalculated), so the Subiculum mean row is flagged
##   "derived statistic" (a corrected statistic first published here) over
##   secondary inputs.
##
## TABLE 2 (printed p. 90) is snapshotted whole in
## Mulders_etal_1997_Table2_snapshot.csv but NOT built: it is the raw
## per-section disector counts (Q-) and sampling parameters for ONE animal
## (Rat 4), i.e. the working behind the Animal 4 column of Table 1, not
## neuron-number estimates in their own right. It is verified in-reader
## below (column sums against the printed SUM Q- row; its N row against
## Table 1's Animal 4 column).
##
## NOT BUILT. The transitional/modified entorhinal area contributions
## printed in prose (Results, p. 90: trEA layers II, III, V/VI = 14%, 15%,
## 19% of the LEA layer totals; modEA layers III, V/VI = 16%, 8% of the
## MEA totals) are derived percentages, not neuron numbers; the trEA is
## included in the LEA estimates and the modEA in the MEA estimates, as
## the provenance of those rows states. The Discussion's rat-human
## comparison is not built (it is comparative prose over human data from
## other papers, and is the part of the paper revised by the erratum,
## J. Comp. Neurol. 400:145, 1998; the rat counts of Table 1 stand -- see
## the item README).
##
## OVERLAP. No Mulders_etal_1997 rows exist in the compiled dataset
## (checked 2026-12-09 against the 264,627-row compiled datapoints on
## origin/main: zero hits for the paper in any field), and West et al.
## (1991) is likewise absent from it, so the secondary hippocampal rows
## duplicate nothing held. Piguet et al. (2018) Table 3 relays these rat
## means second-hand (with Merrill et al. 2001) but that table was not
## built in the Piguet_etal_2018 item (only its Table 2 was), so the
## means are held nowhere else. The abstract's nine rounded means agree
## with Table 1's printed Means (checked below).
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

## ---- Table 1 snapshot -------------------------------------------------
raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
names(raw) <- c("Region",
                "A1N", "A1CE", "A2N", "A2CE", "A3N", "A3CE", "A4N", "A4CE", "A5N", "A5CE",
                "MeanN", "MeanCV", "MeanCE")
stopifnot(nrow(raw) == 14L)
regions_printed <- c("Granular layer", "Hilus", "Regio inferior (CA3)", "Regio superior (CA1)",
                     "Subiculum", "Presubiculum II/III", "Parasubiculum II/III",
                     "Pre- and parasubiculum V/VI", "MEA II", "MEA III", "MEA V/VI",
                     "LEA II", "LEA III", "LEA V/VI")
stopifnot(identical(trimws(raw$Region), regions_printed))
hipp <- regions_printed[1:5]           ## West et al. (1991) block
retro <- regions_printed[6:14]         ## this paper's new estimates
for (cl in setdiff(names(raw), "Region")) raw[[cl]] <- num(raw[[cl]])
stopifnot(all(!is.na(raw[, -1])))

animal_N <- as.matrix(raw[, c("A1N", "A2N", "A3N", "A4N", "A5N")])
animal_CE <- as.matrix(raw[, c("A1CE", "A2CE", "A3CE", "A4CE", "A5CE")])

## ---- Build the analysis rows ------------------------------------------
block_of <- function(region) if (region %in% hipp) "hippocampal" else "retrohippocampal"
extra_note <- function(region) {
  if (startsWith(region, "MEA"))
    return(" The modified entorhinal area (modEA) is included in the MEA estimates (Results, printed p. 90).")
  if (startsWith(region, "LEA"))
    return(" The transitional entorhinal area (trEA) is included in the LEA estimates (Results, printed p. 90).")
  ""
}
rows <- list()
for (i in seq_len(nrow(raw))) {
  region <- regions_printed[i]
  blk <- block_of(region)
  for (a in 1:5) {
    printed <- animal_N[i, a]
    role <- if (blk == "retrohippocampal") "primary" else "secondary"
    prov <- if (blk == "retrohippocampal") {
      paste0("total number of neurons (unilateral), printed as ", sprintf("%.3f", printed),
             " million in Table 1; optical fractionator estimate (every 12th section, ssf 1/12) for animal ",
             a, " of the five 30-day-old female Wistar rats; delineations after Haug (1976); measured for this study; first published here.",
             extra_note(region))
    } else {
      paste0("total number of neurons (unilateral), printed as ", sprintf("%.3f", printed),
             " million in Table 1; estimate re-reported here from West et al. (1991), who estimated neuron numbers in the hippocampal formation of the same five 30-day-old female Wistar rats (animal ",
             a, "); Table 1 footnote 1: 'Data taken from West et al., 1991'; the CE printed with it in Table 1 was recalculated for this paper with the nugget effect taken into account (West et al., 1996) and is slightly higher than in West et al. (1991) -- CEs are retained in the snapshot, not built as rows.")
    }
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = "Rat", species = "Rattus norvegicus", common_name = "Rat",
      strain = "Wistar", sex = "female", age_class = "juvenile", n_specimens = 1L,
      individual_id = a, structure = region, measure = "Neuron number",
      value = round(printed * 1e6), unit = "neurons", data_role = role,
      provenance = prov, source = item_name, stringsAsFactors = FALSE)
  }
  printed <- raw$MeanN[i]
  role <- if (region == "Subiculum") "derived statistic"
          else if (blk == "retrohippocampal") "derived statistic" else "secondary"
  prov <- if (region == "Subiculum") {
    paste0("mean total number of neurons (unilateral) over the five rats, printed as ", sprintf("%.3f", printed),
           " million in the Means column of Table 1; CORRECTED here: Table 1 footnote 2 states that the average neuron number in the subiculum printed in West et al. (1991) was miscalculated, so this corrected mean is a derived statistic first published here, over the West et al. (1991) estimates built above as secondary rows.")
  } else if (blk == "retrohippocampal") {
    paste0("mean total number of neurons (unilateral) over the five rats, printed as ", sprintf("%.3f", printed),
           " million in the Means column of Table 1; author-computed mean of this study's five primary estimates built above (verified by in-reader recomputation); the printed CV and the Means CE are retained in the snapshot, not built as rows.",
           extra_note(region))
  } else {
    paste0("mean total number of neurons (unilateral) over the five rats, printed as ", sprintf("%.3f", printed),
           " million in the Means column of Table 1; mean re-reported here from West et al. (1991) (Table 1 footnote 1); the printed CV and the Means CE are retained in the snapshot, not built as rows.")
  }
  rows[[length(rows) + 1L]] <- data.frame(
    species_as_published = "Rat", species = "Rattus norvegicus", common_name = "Rat",
    strain = "Wistar", sex = "female", age_class = "juvenile", n_specimens = 5L,
    individual_id = "mean", structure = region, measure = "Neuron number",
    value = round(printed * 1e6), unit = "neurons", data_role = role,
    provenance = prov, source = item_name, stringsAsFactors = FALSE)
}
final.dataframe <- do.call(rbind, rows)

## ---- In-memory table checks (never written to a file) ------------------
## Mismatches warn; values stay as printed and are explained in the README.
stopifnot(nrow(final.dataframe) == 84L,
          sum(final.dataframe$data_role == "primary") == 45L,
          sum(final.dataframe$data_role == "secondary") == 29L,
          sum(final.dataframe$data_role == "derived statistic") == 10L,
          all(final.dataframe$value > 0))

## (1) Printed Means N vs the mean of the five printed animal values.
## 12 of 14 agree within 0.0005 million (printed rounding). The two
## exceptions (Granular layer -0.0020; Pre- and parasubiculum V/VI
## +0.0018) exceed what rounding of the printed animal values allows and
## are consistent with the means having been computed from the unrounded
## estimates; both are documented in the item README.
for (i in seq_len(nrow(raw))) {
  d <- mean(animal_N[i, ]) - raw$MeanN[i]
  message(item_name, ": Means N check, ", regions_printed[i],
          ": mean of printed animals ", sprintf("%.4f", mean(animal_N[i, ])),
          " vs printed ", sprintf("%.3f", raw$MeanN[i]), " (diff ", sprintf("%+.4f", d), ")")
  if (abs(d) > 0.0025) warning(item_name, ": printed Means N for ", regions_printed[i],
                               " does not recompute from the printed animal values")
}

## (2) Printed CV (= S.D./mean, Results p. 89) vs sample SD / mean of the
## printed animal values. The nine retrohippocampal CVs recompute within
## 0.011; the five West et al. (1991) CVs run up to 0.020 higher than the
## recomputation (largest: Regio superior (CA1), recomputed 0.170 vs
## printed 0.19) -- the printed statistics were computed from unrounded
## estimates and, for the hippocampal block, inherited from West et al.
## (1991). Values stay as printed; see the item README.
for (i in seq_len(nrow(raw))) {
  cv <- stats::sd(animal_N[i, ]) / mean(animal_N[i, ])
  d <- cv - raw$MeanCV[i]
  message(item_name, ": CV check, ", regions_printed[i],
          ": recomputed ", sprintf("%.3f", cv), " vs printed ", sprintf("%.2f", raw$MeanCV[i]),
          " (diff ", sprintf("%+.3f", d), ")")
  if (abs(d) > 0.021) warning(item_name, ": printed CV for ", regions_printed[i],
                              " does not recompute from the printed animal values")
}

## (3) Printed Means CE vs the root-mean-square of the five animal CEs:
## reproduces all 14 printed Means CEs at printed precision (largest
## deviation 0.005, Presubiculum II/III), identifying the Means CE as the
## RMS (sqrt of the mean CE variance) of the individual estimates.
for (i in seq_len(nrow(raw))) {
  rms <- sqrt(mean(animal_CE[i, ]^2))
  message(item_name, ": Means CE check, ", regions_printed[i],
          ": RMS of animal CEs ", sprintf("%.4f", rms), " vs printed ", sprintf("%.2f", raw$MeanCE[i]))
  if (abs(rms - raw$MeanCE[i]) > 0.006) warning(item_name, ": printed Means CE for ",
                                                regions_printed[i], " is not the RMS of the animal CEs")
}

## (4) The abstract's nine rounded means (2 significant figures) vs the
## printed Means of the retrohippocampal regions.
abstract_means <- c("Presubiculum II/III" = 3.3e5, "Parasubiculum II/III" = 1.5e5,
                    "Pre- and parasubiculum V/VI" = 2.2e5, "MEA II" = 6.6e4,
                    "MEA III" = 1.3e5, "MEA V/VI" = 1.9e5, "LEA II" = 4.6e4,
                    "LEA III" = 1.2e5, "LEA V/VI" = 1.4e5)
for (nm in names(abstract_means)) {
  v <- raw$MeanN[match(nm, regions_printed)] * 1e6
  stopifnot(abs(v - abstract_means[[nm]]) / abstract_means[[nm]] <= 0.03)
}
message(item_name, ": abstract cross-check passed for all 9 retrohippocampal means")

## (5) Table 2 (snapshot only, not built): every column of per-section
## counts must sum exactly to the printed SUM Q- row, and Table 2's N row
## must reproduce Table 1's Animal 4 column at printed precision. Eight of
## nine regions match exactly after rounding N/1e6 to 3 dp; LEA III is
## the documented exception (Table 2 prints N = 98,493, i.e. 0.098
## million, where Table 1 prints Animal 4 = 0.099 million -- a one-unit
## last-digit inconsistency between the two tables as printed; both are
## kept as printed).
t2 <- utils::read.csv(file.path(folder, "Mulders_etal_1997_Table2_snapshot.csv"), skip = 1L,
                      check.names = FALSE, colClasses = "character", na.strings = "",
                      stringsAsFactors = FALSE)
names(t2) <- c("Section", retro)
sec_rows <- t2[grepl("^[0-9]+$", t2$Section), ]
sum_row <- t2[t2$Section == "SUM Q-", ]
n_row <- t2[t2$Section == "N", ]
factor_row <- t2[t2$Section == "1/ssf.1/asf.t/h", ]
stopifnot(nrow(sec_rows) == 20L, nrow(sum_row) == 1L, nrow(n_row) == 1L)
for (cl in retro) {
  s <- sum(num(sec_rows[[cl]]), na.rm = TRUE)
  stopifnot(s == num(sum_row[[cl]]))
  ncalc <- s * num(factor_row[[cl]])
  message(item_name, ": Table 2 check, ", cl, ": section counts sum to ", s,
          " = printed SUM Q-; N printed ", num(n_row[[cl]]),
          " vs SUM Q- x printed factor = ", round(ncalc, 1))
  a4 <- raw$A4N[match(cl, regions_printed)]
  if (cl == "LEA III") {
    stopifnot(abs(num(n_row[[cl]]) / 1e6 - a4) <= 0.001)
    message(item_name, ": Table 2 / Table 1 Animal 4 exception confirmed for LEA III (0.098 vs 0.099 million, as printed in the two tables)")
  } else {
    stopifnot(round(num(n_row[[cl]]) / 1e6, 3) == a4)
  }
}
message(item_name, ": table checks done (84 analysis rows: 45 primary, 29 secondary, ",
        "10 derived statistic; Table 2 sums and Animal 4 cross-check pass)")

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, as in the Lange 1975
## and Pillay 2007 readers): this VM has no readxl installed, so the
## registry lookup is attempted only when the package is present. The
## built CSV and the checks above do not depend on it; when the item is
## unregistered the outcome is the same either way (TSV withheld).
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
