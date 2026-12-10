## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## West, M. J., & Andersen, A. H. (1980). An allometric study of the
## area dentata in the rat and mouse. Brain Research Reviews, 2(1-3),
## 317-348. https://doi.org/10.1016/0165-0173(80)90012-0
##
## LOCUS: the paper's eight data tables -- Tables I-VII (printed
## pp. 329, 329, 330, 330, 332, 333, 334) and Appendix I (printed
## p. 345). SOURCE: the publisher PDF in this folder
## ('West-1980-An allometric study of the area dent.pdf', 32 pp. =
## printed pp. 317-348, complete; Elsevier scan, PII
## 0165-0173(80)90012-0). The snapshot was transcribed by hand from
## the rendered page images (300 dpi); no OCR/text layer was used as
## numerical authority.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the
## snapshot transcribes ALL EIGHT tables in full, in printed order,
## and the analysis CSV builds every distinct quantity once. The
## seven text tables largely re-state the Appendix I volume means for
## subsets of structures; the reader verifies every re-statement
## against Appendix I in the in-memory checks below and builds each
## quantity from ONE locus only (volumes from Appendix I, the only
## locus that prints their S.D.s), so no value is counted twice.
##
## WHAT THE TABLES HOLD. Adult Wistar albino rats and DBA/2J mice.
## Appendix I: mean volumes (one hemisphere, n = 5 animals of each
## species, Timm heavy-metal sulfide material) of 11 structures, with
## S.D.s and the R/M (rat/mouse) ratios. Table I: telencephalon and
## hippocampal-region volumes (the Appendix I rows 1-2 means) plus the
## hippocampal region as a percentage of the telencephalon. Table II:
## fascia dentata and its two layers (Appendix I rows 5-7). Table III:
## the stratum moleculare and its three Timm-stained terminal zones
## (Appendix I rows 7-10; the first column heading is printed
## "Superfical zone" [sic]). Table IV: granule cell density (nuclei
## per cu. mm stratum granulosum), stratum granulosum volume and the
## total number of granule cells. Table V: surface area of the
## isomorphic plane of the fascia dentata, the total number of granule
## cells again, and granule cells per sq. mm of surface (n printed as
## 6 for the rat, 5 for the mouse). Table VI: synaptic contact density
## in the stratum moleculare, the stratum moleculare volume per
## granule cell (cell territory) and synaptic contacts per granule
## cell. Table VII: hilus, fascia dentata and the three zones
## (Appendix I rows 11, 5, 8-10). All volumes are UNILATERAL (one
## hemisphere); West (1990, Table II) prints BILATERAL volumes for
## other material, so the two items' volumes must not be pooled
## without the factor of two.
##
## PRIMARY / DERIVED. The paper's own section 2.2 lists eight
## "primary measurements" (parameters 1-8: the volumes, the two
## densities, the surface area) and five "secondary parameters"
## (9-13) estimated from them: total synaptic contacts, total granule
## cells, granule cells per unit surface area, layer thicknesses, and
## synaptic contacts per granule cell. In this dataset's vocabulary
## the paper's primary measurements are data_role "primary" and its
## computed parameters (with the R/M ratios and the Table I
## percentages) are "derived statistic" -- author-computed from this
## paper's own measurements, NOT re-reported from another publication
## (nothing in any table is secondary in the dataset's sense; every
## value is first published here). Two of the paper's computed
## parameters are never printed numerically and so have no rows: the
## total number of synaptic contacts in the stratum moleculare
## (parameter 9; only its per-granule-cell quotient, Table VI, is
## printed) and the layer thicknesses (parameter 12; the text states
## proportionalities only). Both absences are documented in the item
## README; the reader verifies the printed per-neuron values against
## density x volume / total granule cells instead.
##
## METHODS NOTES (candidates sheet check, H09). Totals were computed
## as density x volume, before the optical fractionator: granule cell
## density by the Weibel & Gomez stereological formula (Formula 1)
## from electron micrographs of TWO rats and TWO mice, with the
## beta-shape factor 1.6 for granule cell nuclei (section 2.3.2);
## synaptic contact density by the same formula with beta-form factor
## 1.8, from EM montages of the same material (section 2.3.3). The
## densities' standard errors come from the variance-component model
## of Appendix II (animals, sections, pictures); the totals' S.E.s
## combine the density and volume S.E.s (Appendix II). Sex is nowhere
## stated in the paper and is left blank. The paper prints no body or
## brain weights.
##
## PRINTED INCONSISTENCIES (kept as printed; see the item README).
## (1) The mouse total number of granule cells is 7.14 x 10^5 in
## Table IV but 7.13 x 10^5 in Table V (same S.E., 0.51 x 10^5); the
## analysis rows carry the Table IV value, and Table V's own derived
## per-surface values are consistent with its own 7.13 printing.
## (2) The rat stratum moleculare zones sum to 8.95 cu. mm against
## the printed total of 8.94 (rounding of the printed components).
## (3) Appendix I's preamble says standard errors are presented for
## the R/M ratios, but the ratio column heading is printed "(S.D.)";
## the ratio dispersions are carried as S.E. per the preamble.
## (4) In Table VI the S.E. parentheses of the Rat and Mouse rows of
## the contacts/neuron column are printed without the +/- sign.
## (5) Table V prints n = 6 for the rat where every other volumetric
## parameter uses n = 5 per species.
##
## OVERLAP. West (1990, candidate H04, registered 2026-12-09) does
## NOT relay this paper's rows: its Table II rodent volumes are
## Slomianka et al. (1989), Coleman et al. (1987) or primary to the
## 1990 chapter (DBA/2J), its Table IV neuron numbers are Slomianka
## et al. (1989) and West & Gundersen (1990), and its Table III
## progression indices are computed from those. The compiled dataset
## holds no row citing West & Andersen (1980) (0 hits in the compiled
## datapoints file on origin/main, checked 2026-12-09), so nothing
## here is counted twice. Note the near-miss: West (1990) prints a
## DBA/2J fascia dentata volume of 4.16 cu. mm BILATERAL (its own
## material) against this paper's 2.08 cu. mm UNILATERAL -- the same
## quantity at twice the scope, from different animals; and its
## Wistar fascia dentata granule cell number (1.08 x 10^6, unilateral,
## from Slomianka et al. 1989, 28-day animals) is a different estimate
## from this paper's adult total of 2.17 x 10^6. Cross-paper
## reconciliation belongs to the restricted repo.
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

## ---- snapshot parsing -------------------------------------------------------
## The snapshot stacks the eight tables, each introduced by a quoted
## caption line. Split on the caption lines and parse each block.
snap_lines <- readLines(file.path(folder, paste0(item_name, "_snapshot.csv")),
                        encoding = "UTF-8", warn = FALSE)
cap_idx <- grep('^"(TABLE [IVX]+|APPENDIX I) \\(printed p\\.', snap_lines)
stopifnot(length(cap_idx) == 8L)
sections <- list()
for (k in seq_along(cap_idx)) {
  from <- cap_idx[k] + 1L
  to <- if (k < length(cap_idx)) cap_idx[k + 1L] - 1L else length(snap_lines)
  nm <- sub('^"((TABLE [IVX]+)|APPENDIX I).*', "\\1", snap_lines[cap_idx[k]])
  sections[[nm]] <- utils::read.csv(text = paste(snap_lines[from:to], collapse = "\n"),
                                    header = TRUE, check.names = FALSE,
                                    colClasses = "character", na.strings = "",
                                    stringsAsFactors = FALSE)
}
parse_num <- function(x) {
  vapply(x, function(s) {
    if (is.na(s) || !nzchar(trimws(s))) return(NA_real_)
    s <- trimws(s)
    parts <- strsplit(s, " x 10^", fixed = TRUE)[[1L]]
    if (length(parts) == 2L) as.numeric(parts[1L]) * 10^as.numeric(parts[2L]) else as.numeric(s)
  }, numeric(1), USE.NAMES = FALSE)
}
colv <- function(df, j) parse_num(df[[j]])
row_of <- function(df, label) which(df[[1L]] == label)

app <- sections[["APPENDIX I"]]
stopifnot(nrow(app) == 11L)
structures <- sub("^\\([0-9]+\\) ", "", app[[1L]])
vol_rat <- colv(app, 2L); vol_rat_sd <- colv(app, 3L)
vol_mouse <- colv(app, 4L); vol_mouse_sd <- colv(app, 5L)
vol_ratio <- colv(app, 6L); vol_ratio_se <- colv(app, 7L)
stopifnot(all(!is.na(vol_rat)), all(!is.na(vol_mouse)), all(!is.na(vol_ratio)))

t1 <- sections[["TABLE I"]]
t2 <- sections[["TABLE II"]]
t3 <- sections[["TABLE III"]]
t4 <- sections[["TABLE IV"]]
t5 <- sections[["TABLE V"]]
t6 <- sections[["TABLE VI"]]
t7 <- sections[["TABLE VII"]]

## ---- analysis rows ----------------------------------------------------------
sp_meta <- list(
  rat   = c("Wistar rat", "Rattus norvegicus", "Wistar"),
  mouse = c("DBA/2J mouse", "Mus musculus", "DBA/2J"),
  ratio = c("R/M ratio", "Rattus norvegicus : Mus musculus", ""))
rows <- list()
add <- function(sp, structure, measure, value, unit, disp, disp_type, n,
                role, prov, note) {
  m <- sp_meta[[sp]]
  rows[[length(rows) + 1L]] <<- data.frame(
    species_as_published = m[1L], species = m[2L], strain = m[3L],
    sex = "", age_class = if (sp == "ratio") "" else "adult",
    n_specimens = if (sp == "ratio") NA_integer_ else as.integer(n),
    hemisphere_scope = if (sp == "ratio") "" else "unilateral",
    structure = structure, measure = measure, value = value, unit = unit,
    dispersion = disp, dispersion_type = disp_type, data_role = role,
    provenance = prov, sample_note = note, source = item_name,
    stringsAsFactors = FALSE)
}
prov_vol <- "mean volume of one hemisphere (n = 5 animals) as printed in Appendix I; Timm heavy-metal sulfide stained material; first published here"
note_vol <- "group mean and S.D. as printed in Appendix I; volumes are unilateral (one hemisphere)"
for (i in seq_len(11L)) {
  add("rat", structures[i], "volume_V", vol_rat[i], "mm3", vol_rat_sd[i], "SD", 5L,
      "primary", prov_vol, note_vol)
  add("mouse", structures[i], "volume_V", vol_mouse[i], "mm3", vol_mouse_sd[i], "SD", 5L,
      "primary", prov_vol, note_vol)
}
prov_vol_ratio <- "R/M ratio (rat mean divided by mouse mean) computed in this paper and printed in Appendix I; verified by recomputation in the reader"
note_vol_ratio <- "Appendix I preamble states S.E.s are presented for the R/M ratios although the ratio column heading is printed '(S.D.)'; carried as S.E."
for (i in seq_len(11L)) {
  add("ratio", structures[i], "ratio_volume_V", vol_ratio[i], "ratio (dimensionless)",
      vol_ratio_se[i], "SE", NA, "derived statistic", prov_vol_ratio, note_vol_ratio)
}
## Table I percentage (its two volume columns duplicate Appendix I rows 1-2
## and are verified in the checks, not rebuilt).
prov_pct <- "per cent of the telencephalon occupied by the hippocampal region, computed in this paper and printed in Table I; verified by recomputation in the reader"
note_pct <- "S.E. as printed in Table I; volumes from the same 5 animals per species as Appendix I"
for (sp in c("rat", "mouse")) {
  r <- row_of(t1, if (sp == "rat") "Rat" else "Mouse")
  add(sp, structures[2L], "hippocampal_region_percent_of_telencephalon",
      colv(t1, 4L)[r], "%", colv(t1, 5L)[r], "SE", 5L, "derived statistic",
      prov_pct, note_pct)
}
## Table IV: density (primary), total (derived), their ratios (derived).
prov_dens <- "granule cell density (nuclei per cu. mm stratum granulosum) estimated from electron micrographs by the Weibel & Gomez formula (Formula 1, beta = 1.6) and printed in Table IV; first published here"
note_dens <- "density estimated in 2 animals per species prepared for electron microscopy (section 2.3.2); S.E. from the variance-component model of Appendix II"
prov_tot <- "total number of granule cells computed in this paper as granule cell density x stratum granulosum volume (section 2.2, parameter 10) and printed in Table IV; verified by recomputation in the reader"
note_tot <- "density from 2 EM animals x volume from 5 animals; S.E. derived from the density and volume S.E.s per Appendix II"
prov_ratio_iv <- "R/M ratio computed in this paper and printed in Table IV; verified by recomputation in the reader"
for (sp in c("rat", "mouse")) {
  r <- row_of(t4, if (sp == "rat") "Rat" else "Mouse")
  add(sp, "Stratum granulosum", "granule_cell_density_Nv", colv(t4, 2L)[r],
      "cells/mm3", colv(t4, 3L)[r], "SE", 2L, "primary", prov_dens, note_dens)
  add(sp, "Stratum granulosum", "granule_cells_N", colv(t4, 6L)[r],
      "cells", colv(t4, 7L)[r], "SE", NA, "derived statistic", prov_tot, note_tot)
}
rr <- row_of(t4, "R/M ratio")
add("ratio", "Stratum granulosum", "ratio_granule_cell_density_Nv", colv(t4, 2L)[rr],
    "ratio (dimensionless)", colv(t4, 3L)[rr], "SE", NA, "derived statistic", prov_ratio_iv, "")
add("ratio", "Stratum granulosum", "ratio_granule_cells_N", colv(t4, 6L)[rr],
    "ratio (dimensionless)", colv(t4, 7L)[rr], "SE", NA, "derived statistic", prov_ratio_iv, "")
## Table V: surface area (primary), cells per unit surface (derived), ratios.
prov_surf <- "mean surface area of the isomorphic plane of the fascia dentata as printed in Table V; first published here"
prov_persurf <- "number of granule cells per unit surface area computed in this paper (section 2.2, parameter 11) and printed in Table V; verified by recomputation in the reader"
note_persurf <- "Table V prints the mouse total as 7.13 x 10^5 against Table IV's 7.14 x 10^5; this row is Table V's own quotient of its printed total and surface"
prov_ratio_v <- "R/M ratio computed in this paper and printed in Table V; verified by recomputation in the reader"
for (sp in c("rat", "mouse")) {
  r <- row_of(t5, if (sp == "rat") "Rat" else "Mouse")
  add(sp, "Fascia dentata", "surface_area_isomorphic_plane_S", colv(t5, 2L)[r],
      "mm2", colv(t5, 3L)[r], "SE", if (sp == "rat") 6L else 5L, "primary", prov_surf,
      if (sp == "rat") "Table V prints n = 6 for the rat (every other volumetric parameter uses n = 5 per species); S.E. as printed"
      else "n = 5 as printed in Table V; S.E. as printed")
  add(sp, "Fascia dentata", "granule_cells_per_unit_surface", colv(t5, 6L)[r],
      "cells/mm2", colv(t5, 7L)[r], "SE", NA, "derived statistic", prov_persurf, note_persurf)
}
rr <- row_of(t5, "R/M ratio")
add("ratio", "Fascia dentata", "ratio_surface_area_isomorphic_plane_S", colv(t5, 2L)[rr],
    "ratio (dimensionless)", colv(t5, 3L)[rr], "SE", NA, "derived statistic", prov_ratio_v, "")
add("ratio", "Fascia dentata", "ratio_granule_cells_per_unit_surface", colv(t5, 6L)[rr],
    "ratio (dimensionless)", colv(t5, 7L)[rr], "SE", NA, "derived statistic", prov_ratio_v, "")
## Table VI: synaptic density (primary), territory and per-neuron (derived), ratios.
prov_syndens <- "synaptic contact density (contacts per cu. mm stratum moleculare) estimated from electron-microscope montages by Formula 1 (beta-form factor 1.8) and printed in Table VI; first published here"
note_syndens <- "density estimated in 2 animals per species prepared for electron microscopy (section 2.3.3); S.E. from the variance-component model of Appendix II"
prov_terr <- "volume of stratum moleculare per granule cell (cell territory) computed in this paper as stratum moleculare volume / total number of granule cells (section 3.2.6) and printed in Table VI; verified by recomputation in the reader"
note_terr <- "computed from the stratum moleculare volume (n = 5) and the total number of granule cells"
prov_pern <- "number of synaptic contacts per granule cell computed in this paper (section 2.2, parameter 13) as cell territory x synaptic contact density and printed in Table VI; verified by recomputation in the reader"
note_pern <- "in Table VI the S.E. parentheses of the species rows of this column are printed without the +/- sign"
prov_ratio_vi <- "R/M ratio computed in this paper and printed in Table VI; verified by recomputation in the reader"
for (sp in c("rat", "mouse")) {
  r <- row_of(t6, if (sp == "rat") "Rat" else "Mouse")
  add(sp, "Stratum moleculare", "synaptic_contact_density_Nv", colv(t6, 2L)[r],
      "contacts/mm3", colv(t6, 3L)[r], "SE", 2L, "primary", prov_syndens, note_syndens)
  add(sp, "Stratum moleculare", "granule_cell_territory_T", colv(t6, 4L)[r],
      "mm3/granule cell", colv(t6, 5L)[r], "SE", NA, "derived statistic", prov_terr, note_terr)
  add(sp, "Stratum moleculare", "synaptic_contacts_per_neuron", colv(t6, 6L)[r],
      "contacts/granule cell", colv(t6, 7L)[r], "SE", NA, "derived statistic", prov_pern, note_pern)
}
rr <- row_of(t6, "R/M ratio")
add("ratio", "Stratum moleculare", "ratio_synaptic_contact_density_Nv", colv(t6, 2L)[rr],
    "ratio (dimensionless)", colv(t6, 3L)[rr], "SE", NA, "derived statistic", prov_ratio_vi, "")
add("ratio", "Stratum moleculare", "ratio_granule_cell_territory_T", colv(t6, 4L)[rr],
    "ratio (dimensionless)", colv(t6, 5L)[rr], "SE", NA, "derived statistic", prov_ratio_vi, "")
add("ratio", "Stratum moleculare", "ratio_synaptic_contacts_per_neuron", colv(t6, 6L)[rr],
    "ratio (dimensionless)", colv(t6, 7L)[rr], "SE", NA, "derived statistic", prov_ratio_vi, "")

final.dataframe <- do.call(rbind, rows)
rownames(final.dataframe) <- NULL

## ---- in-memory table checks (never written to a file) -----------------------
## Mismatches warn; values stay as printed and are explained in the README.
eq <- function(a, b) isTRUE(all.equal(a, b, tolerance = 0, check.attributes = FALSE))

## (1) The text tables re-state Appendix I means: every shared mean must
## agree exactly, as printed.
mismatch <- character(0)
chk <- function(what, a, b) if (!eq(a, b)) mismatch <<- c(mismatch, what)
for (sp in c("Rat", "Mouse")) {
  av <- if (sp == "Rat") vol_rat else vol_mouse
  r1 <- row_of(t1, sp); r2 <- row_of(t2, sp); r3 <- row_of(t3, sp)
  r4 <- row_of(t4, sp); r7 <- row_of(t7, sp)
  chk(paste(sp, "Table I telencephalon"), colv(t1, 2L)[r1], av[1L])
  chk(paste(sp, "Table I hippocampal region"), colv(t1, 3L)[r1], av[2L])
  chk(paste(sp, "Table II stratum moleculare"), colv(t2, 2L)[r2], av[7L])
  chk(paste(sp, "Table II stratum granulosum"), colv(t2, 4L)[r2], av[6L])
  chk(paste(sp, "Table II fascia dentata"), colv(t2, 6L)[r2], av[5L])
  chk(paste(sp, "Table III superficial zone"), colv(t3, 2L)[r3], av[10L])
  chk(paste(sp, "Table III intermediate zone"), colv(t3, 4L)[r3], av[9L])
  chk(paste(sp, "Table III deep zone"), colv(t3, 6L)[r3], av[8L])
  chk(paste(sp, "Table III stratum moleculare"), colv(t3, 8L)[r3], av[7L])
  chk(paste(sp, "Table IV stratum granulosum volume"), colv(t4, 4L)[r4], av[6L])
  chk(paste(sp, "Table VII hilus"), colv(t7, 2L)[r7], av[11L])
  chk(paste(sp, "Table VII fascia dentata"), colv(t7, 4L)[r7], av[5L])
  chk(paste(sp, "Table VII deep zone"), colv(t7, 6L)[r7], av[8L])
  chk(paste(sp, "Table VII intermediate zone"), colv(t7, 8L)[r7], av[9L])
  chk(paste(sp, "Table VII superficial zone"), colv(t7, 10L)[r7], av[10L])
}
message(item_name, ": cross-table mean agreement: ", if (length(mismatch)) "MISMATCH" else "30/30 exact")
if (length(mismatch)) warning(item_name, ": printed means disagree between tables: ",
                              paste(mismatch, collapse = "; "))

## (2) The text tables' R/M ratios (and their dispersions) re-state the
## Appendix I ratios for the shared structures: exact agreement.
mismatch <- character(0)
r2 <- row_of(t2, "R/M ratio"); r3 <- row_of(t3, "R/M ratio")
r4 <- row_of(t4, "R/M ratio"); r7 <- row_of(t7, "R/M ratio")
for (pair in list(list("Table II SM", colv(t2, 2L)[r2], colv(t2, 3L)[r2], 7L),
                  list("Table II SG", colv(t2, 4L)[r2], colv(t2, 5L)[r2], 6L),
                  list("Table II FD", colv(t2, 6L)[r2], colv(t2, 7L)[r2], 5L),
                  list("Table III superficial", colv(t3, 2L)[r3], colv(t3, 3L)[r3], 10L),
                  list("Table III intermediate", colv(t3, 4L)[r3], colv(t3, 5L)[r3], 9L),
                  list("Table III deep", colv(t3, 6L)[r3], colv(t3, 7L)[r3], 8L),
                  list("Table III SM", colv(t3, 8L)[r3], colv(t3, 9L)[r3], 7L),
                  list("Table IV SG volume", colv(t4, 4L)[r4], colv(t4, 5L)[r4], 6L),
                  list("Table VII hilus", colv(t7, 2L)[r7], colv(t7, 3L)[r7], 11L),
                  list("Table VII FD", colv(t7, 4L)[r7], colv(t7, 5L)[r7], 5L),
                  list("Table VII deep", colv(t7, 6L)[r7], colv(t7, 7L)[r7], 8L),
                  list("Table VII intermediate", colv(t7, 8L)[r7], colv(t7, 9L)[r7], 9L),
                  list("Table VII superficial", colv(t7, 10L)[r7], colv(t7, 11L)[r7], 10L))) {
  chk(paste(pair[[1]], "ratio"), pair[[2]], vol_ratio[pair[[4]]])
  chk(paste(pair[[1]], "ratio dispersion"), pair[[3]], vol_ratio_se[pair[[4]]])
}
message(item_name, ": cross-table R/M ratio agreement: ", if (length(mismatch)) "MISMATCH" else "13/13 exact (values and dispersions)")
if (length(mismatch)) warning(item_name, ": printed R/M ratios disagree between tables: ",
                              paste(mismatch, collapse = "; "))

## (3) Composite identities among the Appendix I means (paper section
## 2.1: area dentata = fascia dentata + hilus; hippocampal region =
## Ammon's horn + area dentata; fascia dentata = stratum granulosum +
## stratum moleculare). Exact for both species. The three zones sum to
## the stratum moleculare within printed rounding (rat components sum
## to 8.95 against the printed 8.94 -- a documented rounding case).
for (sp in c("rat", "mouse")) {
  av <- if (sp == "rat") vol_rat else vol_mouse
  eqf <- function(a, b) isTRUE(all.equal(a, b, tolerance = 1e-9, check.attributes = FALSE))
  stopifnot(eqf(av[4L], av[5L] + av[11L]), eqf(av[2L], av[3L] + av[4L]),
            eqf(av[5L], av[6L] + av[7L]))
  zone_sum <- av[8L] + av[9L] + av[10L]
  message(item_name, ": ", sp, " zone sum = ", zone_sum, " vs printed stratum moleculare ",
          av[7L], " (difference ", round(zone_sum - av[7L], 3L), ")")
  if (abs(zone_sum - av[7L]) > 0.011)
    warning(item_name, ": ", sp, " zone volumes do not sum to the stratum moleculare volume")
}

## (4) Every printed R/M ratio and percentage against recomputation
## from the printed means (ratios of rounded means: tolerance 0.011).
d <- abs(vol_rat / vol_mouse - vol_ratio)
message(item_name, ": Appendix I R/M ratios recomputed, max |difference| = ", max(d))
if (any(d > 0.011)) warning(item_name, ": an Appendix I R/M ratio disagrees with the printed means")
for (sp in c("rat", "mouse")) {
  av <- if (sp == "rat") vol_rat else vol_mouse
  r1 <- row_of(t1, if (sp == "rat") "Rat" else "Mouse")
  dpct <- abs(100 * av[2L] / av[1L] - colv(t1, 4L)[r1])
  message(item_name, ": ", sp, " Table I percentage recomputed, |difference| = ", round(dpct, 4L))
  if (dpct > 0.011) warning(item_name, ": ", sp, " Table I percentage disagrees with the printed means")
}

## (5) The derived columns of Tables IV-VI against recomputation from
## the printed primary values (relative tolerances; the authors
## computed from unrounded values).
relchk <- function(what, recomputed, printed, tol) {
  rd <- abs(recomputed - printed) / printed
  message(item_name, ": ", what, " recomputed = ", signif(recomputed, 5L),
          " vs printed ", printed, " (relative difference ", round(100 * rd, 2L), "%)")
  if (rd > tol) warning(item_name, ": ", what, " disagrees with recomputation")
}
for (sp in c("rat", "mouse")) {
  lab <- if (sp == "rat") "Rat" else "Mouse"
  r4 <- row_of(t4, lab); r5 <- row_of(t5, lab); r6 <- row_of(t6, lab)
  av <- if (sp == "rat") vol_rat else vol_mouse
  relchk(paste(sp, "Table IV total granule cells = density x volume"),
         colv(t4, 2L)[r4] * colv(t4, 4L)[r4], colv(t4, 6L)[r4], 0.01)
  relchk(paste(sp, "Table V cells per surface = total / surface (Table V's own total)"),
         colv(t5, 4L)[r5] / colv(t5, 2L)[r5], colv(t5, 6L)[r5], 0.01)
  relchk(paste(sp, "Table VI cell territory = stratum moleculare volume / total granule cells"),
         av[7L] / colv(t4, 6L)[r4], colv(t6, 4L)[r6], 0.01)
  relchk(paste(sp, "Table VI contacts per neuron = density x territory"),
         colv(t6, 2L)[r6] * colv(t6, 4L)[r6], colv(t6, 6L)[r6], 0.02)
}
## (6) The remaining printed R/M ratios (Tables IV, V, VI) against the
## ratios of their own tables' printed species values.
for (pair in list(list("Table IV density", colv(t4, 2L), 2L, t4),
                  list("Table IV total", colv(t4, 6L), 6L, t4),
                  list("Table V surface", colv(t5, 2L), 2L, t5),
                  list("Table V total", colv(t5, 4L), 4L, t5),
                  list("Table V per-surface", colv(t5, 6L), 6L, t5),
                  list("Table VI density", colv(t6, 2L), 2L, t6),
                  list("Table VI territory", colv(t6, 4L), 4L, t6),
                  list("Table VI per-neuron", colv(t6, 6L), 6L, t6))) {
  vals <- pair[[2]]; df <- pair[[4]]
  recomputed <- vals[row_of(df, "Rat")] / vals[row_of(df, "Mouse")]
  printed <- vals[row_of(df, "R/M ratio")]
  rd <- abs(recomputed - printed) / printed
  message(item_name, ": ", pair[[1]], " R/M recomputed = ", signif(recomputed, 5L),
          " vs printed ", printed, " (relative difference ", round(100 * rd, 2L), "%)")
  if (rd > 0.01) warning(item_name, ": ", pair[[1]], " R/M ratio disagrees with recomputation")
}
## (7) The documented Table IV / Table V mouse-total discrepancy:
## 7.14 x 10^5 (Table IV) against 7.13 x 10^5 (Table V).
dmouse <- colv(t4, 6L)[row_of(t4, "Mouse")] - colv(t5, 4L)[row_of(t5, "Mouse")]
message(item_name, ": mouse total granule cells, Table IV - Table V = ", dmouse,
        " (documented printed discrepancy: 7.14 vs 7.13 x 10^5)")
if (!eq(dmouse, 1000)) warning(item_name, ": the Table IV / Table V mouse-total difference is not the documented 0.01 x 10^5")

## (8) Row accounting.
n_primary <- sum(final.dataframe$data_role == "primary")
n_derived <- sum(final.dataframe$data_role == "derived statistic")
message(item_name, ": analysis rows = ", nrow(final.dataframe),
        " (primary ", n_primary, ", derived statistic ", n_derived, ")")
stopifnot(nrow(final.dataframe) == 56L, n_primary == 28L, n_derived == 28L)

utils::write.csv(final.dataframe, file.path(folder, paste0(item_name, ".csv")),
                 row.names = FALSE, na = "NA")
item_encoded <- NA_character_
key <- function(x) gsub("_", "", x, fixed = TRUE)
## Deviation from the West 1990 readers (documented, as in the Lange 1975
## and Torigoe 1985 readers): this VM has no readxl installed, so the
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
