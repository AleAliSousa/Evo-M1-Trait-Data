## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## West, M. J. (1990). Stereological studies of the hippocampus: A comparison of the
## hippocampal subdivisions of diverse species including hedgehogs, laboratory rodents,
## wild mice and men. In J. Storm-Mathisen, J. Zimmer, & O. P. Ottersen (Eds.),
## Progress in Brain Research (Vol. 83, pp. 13-36). Elsevier.
## https://doi.org/10.1016/S0079-6123(08)61238-8
##
## TABLE IV (printed p. 28): "Estimates of N, number of neurons, and V, volume of the
## subdivisions (mm3) for each of the subdivisions of the hippocampus of humans and
## Wistar rats (unilateral values)" -- for Fascia dentata, Hilus, Regio inferior,
## Regio superior and Subiculum: the group mean neuron number N, volume V and neuron
## territory T (= V/N, um3/neuron), the coefficient of variation (CV = S.D./mean)
## beside each N and V estimate (T carries no CV in print), and the printed
## Humans/Wistar ratios. The individual estimates of N and V were made in the same 5
## human hippocampi; in Wistar rats they were made in two separate groups of 5
## specimens each (table note). Material (chapter Table I, printed p. 18): man, 5
## adult males 47-85 years, Giemsa; Wistar rat, 5 males 28 days, Giemsa (neuron
## numbers) / Timm (volumes).
## SOURCE: the Elsevier publisher PDF in this folder
## ('West-1990-Stereological studie.pdf'). The snapshot was transcribed by hand from
## the rendered page image (300 dpi); no OCR/text layer was used as numerical
## authority. Scientific notation is frozen as printed ("1.54 x 10^7") and parsed here.
##
## Provenance (author provenance at data-point level): the human estimates re-report
## West & Gundersen (1990) -- e.g. the printed human FD neuron number, 1.54 x 10^7,
## is the mean of the five individual granule-cell-layer counts in that item's
## Table 2 (19.5, 10.1, 18.6, 11.3, 17.7 x 10^6; mean 15.44 x 10^6). The Wistar
## estimates re-report Slomianka et al. (1989). T and the Humans/Wistar ratios are
## computed in this chapter from those re-reported estimates. All rows are therefore
## flagged data_role = "secondary": count the observations once, at their primary
## sources (West_Gundersen_1990; Slomianka et al. 1989, not yet built).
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

sci <- function(x) {  # "1.54 x 10^7" (multiplication sign as printed) -> 1.54e7
  x <- trimws(x)
  parts <- strsplit(x, "×", fixed = TRUE)[[1]]
  if (length(parts) == 1L) return(as.numeric(parts))
  as.numeric(parts[1]) * 10^as.numeric(sub("^10\\^?", "", trimws(parts[2])))
}

raw <- utils::read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), skip = 1L,
                       check.names = FALSE, colClasses = "character", na.strings = "",
                       stringsAsFactors = FALSE)
names(raw) <- c("label", "Humans", "Humans_CV", "Wistar", "Wistar_CV", "Ratio")
structure_names <- c("FD" = "Fascia dentata", "Hilus" = "Hilus", "RI" = "Regio inferior",
                     "RS" = "Regio superior", "Subic." = "Subiculum")
subdiv <- NA_character_
blocks <- list()
for (i in seq_len(nrow(raw))) {
  lab <- raw$label[i]
  if (lab %in% names(structure_names)) { subdiv <- unname(structure_names[lab]); next }
  if (!lab %in% c("N", "V", "T")) next  # footnote row
  blocks[[length(blocks) + 1L]] <- data.frame(
    structure = subdiv, measure_printed = lab,
    humans = sci(raw$Humans[i]), humans_CV = as.numeric(raw$Humans_CV[i]),
    wistar = sci(raw$Wistar[i]), wistar_CV = as.numeric(raw$Wistar_CV[i]),
    ratio = as.numeric(raw$Ratio[i]), stringsAsFactors = FALSE)
}
blocks <- do.call(rbind, blocks)
stopifnot(nrow(blocks) == 15L)

measure_map <- c("N" = "neurons_N", "V" = "volume_V", "T" = "neuron_territory_T")
unit_map <- c("N" = "neurons", "V" = "mm3", "T" = "um3/neuron")
rows <- list()
add <- function(...) rows[[length(rows) + 1L]] <<- data.frame(..., stringsAsFactors = FALSE)
for (i in seq_len(nrow(blocks))) {
  b <- blocks[i, ]; meas <- unname(measure_map[b$measure_printed]); unit <- unname(unit_map[b$measure_printed])
  derived <- b$measure_printed == "T"
  add(species_as_published = "Humans", species = "Homo sapiens", sex = "male",
      age_class = "adult (47-85 years)", structure = b$structure, measure = meas,
      value = b$humans, unit = unit, CV = b$humans_CV, n_specimens = 5L,
      hemisphere_scope = "unilateral", data_role = "secondary",
      provenance = if (derived) "neuron territory computed in this chapter (V/N) from the West & Gundersen 1990 estimates"
                   else "West & Gundersen 1990",
      sample_note = "N and V estimated in the same 5 human hippocampi (Table IV note)",
      source = item_name)
  add(species_as_published = "Wistar", species = "Rattus norvegicus", sex = "male",
      age_class = "28 days", structure = b$structure, measure = meas,
      value = b$wistar, unit = unit, CV = b$wistar_CV, n_specimens = 5L,
      hemisphere_scope = "unilateral", data_role = "secondary",
      provenance = if (derived) "neuron territory computed in this chapter (V/N) from the Slomianka et al. 1989 estimates"
                   else "Slomianka et al. 1989",
      sample_note = "N and V estimated in two separate groups of 5 specimens each (Table IV note)",
      source = item_name)
  add(species_as_published = "Humans/Wistar", species = "Homo sapiens : Rattus norvegicus",
      sex = "", age_class = "", structure = b$structure,
      measure = paste0("ratio_", meas), value = b$ratio, unit = "ratio (dimensionless)",
      CV = NA_real_, n_specimens = NA_integer_, hemisphere_scope = "unilateral",
      data_role = "secondary",
      provenance = "Humans/Wistar ratio as printed in Table IV; computed in this chapter from the re-reported estimates",
      sample_note = "ratio of the group means as printed (right column of Table IV)",
      source = item_name)
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn; values stay
## as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 45L, all(final.dataframe$value > 0))
est <- function(sp, s, m) final.dataframe$value[final.dataframe$species_as_published == sp &
                                                final.dataframe$structure == s &
                                                final.dataframe$measure == m]
relcheck <- function(calc, printed, tol, label) {
  rel <- abs(calc - printed) / printed
  if (rel > tol)
    warning(item_name, ": ", label, " mismatch as printed: computed ", signif(calc, 4),
            " vs printed ", printed, " (", round(100 * rel, 2), "%). Kept as printed.")
  else message(item_name, ": ", label, " check pass (", signif(calc, 4), " vs printed ", printed, ")")
}
for (s in unname(structure_names)) {
  for (sp in c("Humans", "Wistar"))
    relcheck(est(sp, s, "volume_V") * 1e9 / est(sp, s, "neurons_N"),
             est(sp, s, "neuron_territory_T"), 0.01, paste(sp, s, "T = V/N"))
  relcheck(est("Humans", s, "neurons_N") / est("Wistar", s, "neurons_N"),
           est("Humans/Wistar", s, "ratio_neurons_N"), 0.02, paste(s, "ratio N"))
  relcheck(est("Humans", s, "volume_V") / est("Wistar", s, "volume_V"),
           est("Humans/Wistar", s, "ratio_volume_V"), 0.02, paste(s, "ratio V"))
  relcheck(est("Humans", s, "neuron_territory_T") / est("Wistar", s, "neuron_territory_T"),
           est("Humans/Wistar", s, "ratio_neuron_territory_T"), 0.02, paste(s, "ratio T"))
}
## Cross-table check against the sibling Table II snapshot (same folder): twice the
## unilateral Table IV volume should reproduce the bilateral Table II group mean.
t2_file <- file.path(folder, "West__1990_TableII_snapshot.csv")
if (file.exists(t2_file)) {
  t2 <- utils::read.csv(t2_file, skip = 1L, check.names = FALSE, colClasses = "character",
                        na.strings = "", stringsAsFactors = FALSE)
  t2num <- function(x) as.numeric(gsub(",", "", x, fixed = TRUE))
  t2_structures <- c("FD" = "Fascia dentata", "Hilus" = "Hilus", "RI" = "Regio inferior",
                     "RS" = "Regio superior", "Sub." = "Subiculum")
  for (cfg in list(list(sp = "Humans", row = "Homo sapiens"),
                   list(sp = "Wistar", row = "Wistar rat"))) {
    r <- t2[t2[[1]] == cfg$row, , drop = FALSE]
    if (nrow(r) == 1L) for (col in names(t2_structures)) {
      sname <- unname(t2_structures[col])
      relcheck(2 * est(cfg$sp, sname, "volume_V"), t2num(r[[col]]), 0.005,
               paste(cfg$sp, sname, "2 x Table IV V vs Table II bilateral mean"))
    }
  }
}
message(item_name, ": table checks done (45 analysis rows: 30 estimates + 15 printed ratios)")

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
