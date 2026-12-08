#!/usr/bin/env Rscript
# ============================================================================
# Ridgway_etal_2019_TABLES1.R -- item reader for Ridgway_etal_2019_TABLES1
#
# Reads ONLY the frozen snapshot (Ridgway_etal_2019_TABLES1_snapshot.csv,
# produced by Ridgway_etal_2019_TABLES1_snapshot.R) and writes the analysis
# CSV + the public TSV. No table value is typed in this script; the species
# expansions and the source-reference identities below are the caption
# legend and the paper's reference list, not data values.
#
# S1 Table (supplementary docx): one row per species/sample with neocortical
# neuron and glia densities, cortical surface area and thickness, total
# cortical neuron number, and brain / cortical gray matter / cerebellum /
# body masses. Rows sourced "auth" are the authors' own measurements
# (data_role primary); rows carrying a bracketed reference are values this
# paper re-reports from earlier publications (data_role secondary, with the
# cited reference named in the note). Printed marks are preserved in the
# note: "AVG" (averaged adult data from ref [37]), "*" (neonatal specimen),
# the triangle on some SACx values (surface-area estimates from other brains
# of similar mass [37]), and the (as)/(ps) sector tags on the Mn NDAVG.
# "-" cells emit no rows.
#
# This table carries the two values Avelino-de-Souza et al. (2026) plot in
# their Fig. 5f: cerebellum mass 57 g for Kogia breviceps (source [37]) and
# 220 g for Ziphius cavirostris (authors' own), which Avelino converted to
# volumes at 1.036 g/mL.
# ============================================================================

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  ## sourced by the dataset builder (sys.source): locate via the calling frame
  fr <- sys.frames()
  for (k in rev(seq_along(fr))) {
    of <- tryCatch(fr[[k]]$ofile, error = function(e) NULL)
    if (is.character(of) && length(of) == 1L && file.exists(of)) return(normalizePath(of))
  }
  stop("Run with Rscript file.R, or open in RStudio and click Source (save first).", call. = FALSE)
})
folder <- dirname(.sp); setwd(folder)
item_name <- sub("\\.R$", "", basename(.sp))
base  <- item_name
paper <- basename(folder)
locus <- sub(paste0("^", paper, "_"), "", item_name)

snap_file <- file.path(folder, paste0(base, "_snapshot.csv"))
if (!file.exists(snap_file)) stop("Frozen snapshot not found: ", snap_file,
  " -- run ", base, "_snapshot.R first.")
snap <- utils::read.csv(snap_file, colClasses = "character", check.names = FALSE,
                        na.strings = character(0), encoding = "UTF-8")
names(snap)[1] <- sub("^\ufeff", "", names(snap)[1])

## caption legend expansions
fam_map <- c("Bal." = "Balaenopteridae", "Mon." = "Monodontidae", "Phoc." = "Phocoenidae",
             "Ziph." = "Ziphiidae", "Kog." = "Kogiidae", "Delph." = "Delphinidae",
             "Hom." = "Hominidae")
sp_map <- c(Bp = "Balaenoptera physalus", Mn = "Megaptera novaeangliae",
            Dl = "Delphinapterus leucas", Pp = "Phocoena phocoena",
            Zc = "Ziphius cavirostris", Kb = "Kogia breviceps",
            Pc = "Pseudorca crassidens", Dd = "Delphinus delphis",
            Tt = "Tursiops truncatus", Oo = "Orcinus orca",
            Gm = "Globicephala melas", Hs = "Homo sapiens")
## identities of the bracketed sources, from the paper's reference list
ref_map <- c(
  "[31]" = "Morgane, McFarland & Jacobs 1982 (ref [31])",
  "[36]" = "Haug 1987 (ref [36])",
  "[36, 87]" = "Haug 1987 and Ridgway & Brownson 1984 (refs [36, 87])",
  "[37]" = "Ridgway, Carlin, Van Alstyne, Hanson & Tarpley 2017 (ref [37])",
  "[38]" = "Tower 1954 (ref [38])",
  "[40]" = "Garey & Leuba 1986 (ref [40])",
  "[44]" = "Kern et al. 2011 (ref [44])",
  "[45]" = "Mortensen et al. 2014 (ref [45])",
  "[88]" = "the human comparison source cited as ref [88]"
)
measures <- list(
  NDAVG  = c("NeuronDensity.cells_per_mm3", "cells/mm3", "neocortex (average)"),
  GDAVG  = c("GliaDensity.cells_per_mm3", "cells/mm3", "neocortex (average)"),
  SACx   = c("CerebralCortex_SurfaceArea.cm2", "cm2", "neocortex (both hemispheres)"),
  TCx    = c("CerebralCortex_Thickness.mm", "mm", "neocortex (average)"),
  NTotal = c("CerebralCortex_N.n_x1e9", "x10^9 neurons", "neocortex (total)"),
  MBrain = c("WholeBrain_Mass.g", "g", "whole brain"),
  MCGM   = c("CerebralCortexGrayMatter_Mass.g", "g", "cortical gray matter"),
  MCb    = c("Cerebellum_Mass.g", "g", "cerebellum"),
  MBody  = c("BodyMass.kg", "kg", "whole body")
)

rows <- list()
for (i in seq_len(nrow(snap))) {
  code_raw <- snap$species[i]
  neonatal <- grepl("\\*$", code_raw)
  code <- sub("\\*$", "", code_raw)
  species <- sp_map[[code]]
  printed <- paste0(code, if (neonatal) "*" else "")
  src <- snap$source[i]
  is_auth <- src == "auth"
  role <- if (is_auth) "primary" else "secondary"
  base_note <- if (is_auth) "authors' own measurement (Source: auth)"
               else paste0("value as re-reported in this paper's S1 Table, sourced to ",
                           ref_map[[src]], "; Source as printed: ", src)
  for (mc in names(measures)) {
    cell <- snap[[mc]][i]
    if (cell == "-") next
    note <- base_note
    value <- suppressWarnings(as.numeric(gsub("[,▲]", "", sub("AVG$", "", sub(" \\((as|ps)\\)$", "", cell)))))
    if (grepl("AVG$", cell)) note <- paste0(note, "; printed with the AVG mark: averaged adult data from a previous publication [37]")
    if (grepl("▲", cell, fixed = TRUE)) note <- paste0(note, "; printed with the triangle mark: cortical surface area estimate based on other previously measured brains of similar mass [37]")
    if (grepl("\\(as\\)$", cell)) note <- paste0(note, "; value for the anterior supracallosal sector (as)")
    if (grepl("\\(ps\\)$", cell)) note <- paste0(note, "; value for the posterior supracallosal sector (ps)")
    if (neonatal) note <- paste0(note, "; neonatal specimen (printed with *)")
    m <- measures[[mc]]
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_printed = printed, species_harmonised = species,
      family_as_printed = snap$family[i], family = fam_map[[snap$family[i]]],
      specimen = if (neonatal) paste0(code, " neonate") else paste0(code, " (S1 row ", i, ")"),
      life_stage = if (neonatal) "neonate" else "",
      variable = m[1], value = value, unit = m[2], scope = m[3],
      data_role = role, source_as_printed = src, note = note,
      stringsAsFactors = FALSE)
  }
}
out <- do.call(rbind, rows)
out <- out[order(out$species_harmonised, out$variable), ]
rownames(out) <- NULL

csv_out <- file.path(folder, paste0(base, ".csv"))
utils::write.csv(out, csv_out, row.names = FALSE, quote = TRUE, fileEncoding = "UTF-8")
message("Wrote ", csv_out, "  (", nrow(out), " rows)")

## ---- table checks (in memory only; reported via message/warning) ---------
## Cross-checks against the paper's own main tables and text (kept in the
## in-memory frame per the Dec 5, 2026 owner decision; these are internal
## consistencies of THIS paper, not cross-publication comparisons):
## the five "auth" rows' MBrain must equal the brain masses printed in the
## Tables 1-3 headings, and their NDAVG/GDAVG must equal the printed
## layer-mean area means of Tables 2 and 3.
expect <- list(
  Zc = c(mbrain = 2004, nd = 11282, gd = 35839),
  Dd = c(mbrain = 783,  nd = 20866, gd = 41548),
  Tt = c(mbrain = 1559, nd = 16909, gd = 33205),
  Oo = c(mbrain = 6215, nd = 16270, gd = 27376)
)
chk <- list()
for (code in names(expect)) {
  r <- snap[snap$species == code & snap$source == "auth", ]
  stopifnot(nrow(r) == 1L)
  got <- c(mbrain = suppressWarnings(as.numeric(gsub(",", "", r$MBrain))),
           nd = suppressWarnings(as.numeric(gsub(",", "", r$NDAVG))),
           gd = suppressWarnings(as.numeric(gsub(",", "", r$GDAVG))))
  for (k in names(expect[[code]]))
    chk[[length(chk) + 1L]] <- data.frame(
      check_id = paste0(code, "_auth_", k), basis = "S1 'auth' row vs the paper's Tables 1-3",
      observed = got[[k]], printed = expect[[code]][[k]],
      difference = got[[k]] - expect[[code]][[k]], tolerance = 0,
      status = if (got[[k]] == expect[[code]][[k]]) "pass" else "mismatch",
      note = "auth rows must reproduce the main tables' values", stringsAsFactors = FALSE)
}
table_checks <- do.call(rbind, chk)
for (i in which(table_checks$status != "pass"))
  warning(sprintf("Table check %s: S1 value %.0f vs main-table %.0f.",
                  table_checks$check_id[i], table_checks$observed[i], table_checks$printed[i]))
message(sprintf("Table checks: %d pass, %d mismatch of %d.",
                sum(table_checks$status == "pass"), sum(table_checks$status != "pass"),
                nrow(table_checks)))

## ---- public TSV -------------------------------------------------------------
repo_root <- folder
repeat {
  parent <- dirname(repo_root)
  if (file.exists(file.path(repo_root, "__ReadMe.xlsx")) || parent == repo_root) break
  repo_root <- parent
}
tsv_done <- FALSE
if (file.exists(file.path(repo_root, "__ReadMe.xlsx")) &&
    requireNamespace("readxl", quietly = TRUE)) {
  reg <- tryCatch(readxl::read_excel(file.path(repo_root, "__ReadMe.xlsx"), sheet = "Sheet1"),
                  error = function(e) NULL)
  enc_col <- "Item encoded"; name_col <- "Item name"
  if (!is.null(reg) && all(c(enc_col, name_col) %in% names(reg))) {
    hit <- which(reg[[name_col]] == item_name)
    if (length(hit) == 1L) {
      enc <- reg[[enc_col]][hit]
      tsv_path <- file.path(repo_root, "__Public", "comparative-data", paste0(enc, ".tsv"))
      dir.create(dirname(tsv_path), showWarnings = FALSE, recursive = TRUE)
      utils::write.table(out, tsv_path, sep = "\t", row.names = FALSE, quote = TRUE,
                         fileEncoding = "UTF-8")
      message("Wrote ", tsv_path)
      tsv_done <- TRUE
    }
  }
}
if (!tsv_done) warning("Repo root / readxl unavailable; public TSV skipped (registry lookup needs __ReadMe.xlsx).")
