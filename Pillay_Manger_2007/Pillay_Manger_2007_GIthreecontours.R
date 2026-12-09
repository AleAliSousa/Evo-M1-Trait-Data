## Frozen publication snapshot -> analysis CSV -> registry-authoritative public TSV.
##
## Pillay, P., & Manger, P. R. (2007). Order-specific quantitative patterns
## of cortical gyrification. European Journal of Neuroscience, 25(9),
## 2705-2712. https://doi.org/10.1111/j.1460-9568.2007.05524.x
##
## TABLE 1 (printed p. 2707): "Brain weight and GIs of all the mammalian
## species used in the analyses included in the present study" -- one
## printed row per species (one representative individual of each
## species), six printed columns: Common name, Species name, Brain weight
## (g), GI (Zilles'), GI (gyral vs sulcal), GI (complete vs inner). The
## table is grouped as printed (Primates 8; Carnivores 5; Ungulates 5;
## Rodent 1 5; Rodent 2 4 = 27 printed rows), but mouse, hamster and rat
## are printed twice with identical values, once under each rodent
## grouping, so the table carries 24 distinct species -- although the
## abstract and text state 25 species, Table 1 as printed names only 24
## (8 primates + 5 carnivores + 5 ungulates + 6 rodents); no 25th species
## appears anywhere in the table. The build follows the table as printed
## and the discrepancy is documented in the item README. SOURCE: the
## Wiley publisher
## PDF in this folder ('Pillay-2007-Order-specific quantitative
## patter.pdf', 8 pp. = printed pp. 2705-2712, complete). The snapshot was
## transcribed by hand from the rendered page image (400 dpi); no
## OCR/text layer was used as numerical authority.
##
## WHOLE-TABLE RULE (owner, 2026-12-09: "no partial tables"): the snapshot
## transcribes the whole of Table 1 (all 27 printed rows, all four numeric
## columns) and the analysis CSV builds the whole table -- one row per
## species x measure (24 distinct species x 4 measures = 96 rows). The three
## rodent species printed twice are built ONCE each: the Rodent 2 rows
## are identical reprints of the same specimens' values for the second
## regression grouping, and building them twice would double-count the
## same measurements (the in-reader checks assert the duplicates are
## identical). The printed group of each species is named in its
## provenance.
##
## THE THREE METHODS (Materials and methods, printed p. 2706). Method 1
## ("GI (Zilles')") is the published Zilles et al. (1988) gyrification
## index: complete (pial) contour length / outer contour length. Method 2
## is the ratio of sulcal to gyral cortex: the sulcal length is the
## complete minus the outer contour (method 1 measurements) and the gyral
## length is the summed gyral crown length. Method 3 ("GI (complete vs
## inner)") is the complete contour length / inner contour length (inner
## surface of layer 6). Contours were measured with Image J on coronal
## Nissl-stained serial sections (about 30-40 evenly spaced sections
## through one cerebral hemisphere per species) downloaded from the
## Comparative Mammalian Brain Collections (brainmuseum.org); the
## entorhinal cortex was eliminated from all measurements. CAUTION: the
## table's method-2 heading is printed "GI (gyral vs sulcal)", but the
## Methods define the ratio as sulcal vs gyral, the Results section is
## headed "Method 2 - gyral vs sulcal" while its text speaks of "the
## ratio of sulcal to gyral cortex", and Fig. 4 plots "GI - sulcal/gyral".
## The values are the sulcal/gyral ratio (near zero in the lissencephalic
## rodents, 0.02-0.03; 2.51 in human); the built measure is named for the
## quantity computed, and the printed heading is preserved in the
## snapshot and documented in the item README.
##
## PROVENANCE. All 96 rows are PRIMARY: the three GIs were measured for
## this study and are first published here, and the brain weights are the
## exact weights of the individual specimens measured (Statistical
## analysis, printed pp. 2707-2708: "the exact brain weights of the
## individuals measured were used"; "no species averages were used"), not
## values attributed to an earlier publication.
##
## NOT BUILT. Table 2 (printed p. 2709) is a P-value matrix of the
## pairwise slope comparisons between orders for the three methods --
## derived statistics only, no species data; it is not built and not
## snapshotted (documented in the folder README). The allometric
## equations printed in Figs. 3-5 and the text (GI = a * Wbr^b, with r^2,
## per order grouping and method) are statistics computed from this
## table's own values: they are NOT built as data rows but are verified
## by in-reader recomputation below (the Lange Table 2 / Phillips
## conduction-time precedent). 14 of the 15 equations reproduce from the
## tabled values essentially exactly; the Rodent 1 method-2 equation is
## checked at a documented loose tolerance, and the primate method-2
## equation is checked against Fig. 4 (the text's version of that one
## equation, printed p. 2710, carries a misprinted intercept) -- see the
## item README.
##
## OVERLAP. No Pillay_Manger_2007 item is registered, and the reference
## chain analysis in the repo resolves this paper as a terminal external
## source cited by Lewitus_etal_2014 (its External Database S1 references
## list it, entry 10): the candidates sheet describes this paper as the
## non-primate primary GI behind the Lewitus compilation, so GI values in
## Lewitus_etal_2014_TableS1 / TableS8 that are sourced to this paper are
## secondary re-reports of the primaries built here. Manger_etal_2012
## (Table 1, cetacean gyrencephaly) shares no species with this table.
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
names(raw) <- c("CommonName", "SpeciesName", "BrainWt", "GI1", "GI2", "GI3")
groups <- c("Primates", "Carnivores", "Ungulates", "Rodent 1", "Rodent 2")
is_group <- raw$CommonName %in% groups & is.na(raw$SpeciesName)
stopifnot(sum(is_group) == 5L, sum(!is_group) == 27L)
grp <- character(nrow(raw)); cur <- NA_character_
for (i in seq_len(nrow(raw))) {
  if (is_group[i]) cur <- raw$CommonName[i]
  grp[i] <- cur
}
printed <- raw[!is_group, ]
printed$Group <- grp[!is_group]
stopifnot(!any(is.na(printed$Group)))

dat_all <- data.frame(
  common_name = trimws(printed$CommonName),
  species_as_published = trimws(printed$SpeciesName),
  group = printed$Group,
  BrainWt = num(printed$BrainWt), GI1 = num(printed$GI1),
  GI2 = num(printed$GI2), GI3 = num(printed$GI3),
  stringsAsFactors = FALSE)
stopifnot(nrow(dat_all) == 27L,
          all(!is.na(dat_all[, c("BrainWt", "GI1", "GI2", "GI3")])),
          all(dat_all$BrainWt > 0), all(dat_all$GI1 >= 1),
          all(dat_all$GI2 >= 0), all(dat_all$GI3 > 1))

## The three duplicated rodent species: assert the two printings agree,
## then build each species once (first printing, group "Rodent 1").
dup_species <- c("Mus musculus", "Mesocricetus auratus", "Rattus norvegicus")
for (sp in dup_species) {
  two <- dat_all[dat_all$species_as_published == sp, ]
  stopifnot(nrow(two) == 2L,
            identical(two$BrainWt[1], two$BrainWt[2]),
            identical(two$GI1[1], two$GI1[2]),
            identical(two$GI2[1], two$GI2[2]),
            identical(two$GI3[1], two$GI3[2]))
}
dat <- dat_all[!duplicated(dat_all$species_as_published), ]
stopifnot(nrow(dat) == 24L)
dat$individual_id <- seq_len(nrow(dat))
dat$group_label <- ifelse(dat$species_as_published %in% dup_species,
                          "Rodent 1 and Rodent 2 (printed twice, identical values; built once)",
                          dat$group)

## One row per species x measure (25 x 4 = 100). All rows primary.
measures <- list(
  list(col = "BrainWt", structure = "Brain", measure = "Brain weight", unit = "g",
       prov = "brain weight (g) of the individual specimen measured, as printed in Table 1; the Statistical analysis states the exact brain weights of the individuals measured were used and no species averages were used"),
  list(col = "GI1", structure = "Cerebral cortex",
       measure = "Gyrification index (GI), complete vs outer (method 1, Zilles')", unit = "ratio",
       prov = "gyrification index by method 1 (the published Zilles et al. 1988 method): complete (pial) contour length / outer contour length, measured with Image J on serial coronal sections, entorhinal cortex excluded; measured for this study; first published here"),
  list(col = "GI2", structure = "Cerebral cortex",
       measure = "Gyrification index (GI), sulcal vs gyral (method 2)", unit = "ratio",
       prov = "gyrification index by method 2: sulcal contour length (complete minus outer contour) / gyral crown length, measured with Image J on serial coronal sections; the table heading prints 'gyral vs sulcal' but the Methods (p. 2706) and Fig. 4 define the ratio as sulcal vs gyral -- see README; measured for this study; first published here"),
  list(col = "GI3", structure = "Cerebral cortex",
       measure = "Gyrification index (GI), complete vs inner (method 3)", unit = "ratio",
       prov = "gyrification index by method 3: complete contour length / inner contour length (inner surface of layer 6), measured with Image J on serial coronal sections; measured for this study; first published here"))
rows <- list()
for (i in seq_len(nrow(dat))) {
  for (m in measures) {
    rows[[length(rows) + 1L]] <- data.frame(
      species_as_published = dat$species_as_published[i], species = dat$species_as_published[i],
      common_name = dat$common_name[i],
      strain = "", sex = "", age_class = "", n_specimens = 1L,
      individual_id = dat$individual_id[i], structure = m$structure, measure = m$measure,
      value = dat[[m$col]][i], unit = m$unit, data_role = "primary",
      provenance = paste0(m$prov, "; order grouping as printed: ",
                          dat$group_label[i],
                          "; one representative individual of the species"),
      source = item_name, stringsAsFactors = FALSE)
  }
}
final.dataframe <- do.call(rbind, rows)

## In-memory table checks (never written to a file). Mismatches warn;
## values stay as printed and are explained in the item README.
stopifnot(nrow(final.dataframe) == 96L, all(final.dataframe$value > 0),
          sum(dat$group == "Primates") == 8L, sum(dat$group == "Carnivores") == 5L,
          sum(dat$group == "Ungulates") == 5L, sum(dat$group == "Rodent 1") == 5L,
          sum(dat$group == "Rodent 2") == 1L)

## The printed allometric equations (Figs. 3-5; the primate method-2
## equation is taken from Fig. 4, not the text -- see the header) refit
## from the tabled values: least-squares regression of log10(GI) on
## log10(brain weight) per order grouping and method. The rodent
## groupings are the paper's own: Rodent 1 = mouse, hamster, rat, agouti,
## capybara; Rodent 2 = mouse, hamster, rat, beaver. 14 of the 15
## equations reproduce essentially exactly (tolerances: intercept within
## 1.5%, slope within 0.002, r^2 within 0.012). The exception is Rodent 1
## method 2 (printed GI = 0.0274 W^0.6965, r^2 = 0.84; refit from the
## 2-dp tabled values 0.0237 W^0.7399, r^2 = 0.86): its three smallest
## values (0.02-0.03) carry up to 25% rounding, and the printed slope
## sits at the edge of the rounding envelope, so it is checked at the
## loose tolerances stated in the check list and explained in the README.
fit_eq <- function(x, y) {
  m <- stats::lm(log10(y) ~ log10(x))
  cf <- unname(stats::coef(m))
  c(a = 10^cf[1], b = cf[2], r2 = summary(m)$r.squared)
}
rodent2 <- dat[dat$species_as_published %in%
                 c(dup_species, "Castor canadensis"), ]
stopifnot(nrow(rodent2) == 4L)
eqs <- list(
  list(g = "Primates",   col = "GI1", a = 0.8002, b =  0.1822, r2 = 0.96, loose = FALSE),
  list(g = "Carnivores", col = "GI1", a = 0.9875, b =  0.1150, r2 = 0.99, loose = FALSE),
  list(g = "Ungulates",  col = "GI1", a = 1.1697, b =  0.1392, r2 = 0.65, loose = FALSE),
  list(g = "Rodent 1",   col = "GI1", a = 1.0194, b =  0.0605, r2 = 0.92, loose = FALSE),
  list(g = "Rodent 2",   col = "GI1", a = 1.0203, b = -0.0003, r2 = 0.00, loose = FALSE),
  list(g = "Primates",   col = "GI2", a = 0.1196, b =  0.4352, r2 = 0.91, loose = FALSE),
  list(g = "Carnivores", col = "GI2", a = 0.1609, b =  0.3370, r2 = 0.98, loose = FALSE),
  list(g = "Ungulates",  col = "GI2", a = 0.8282, b =  0.1868, r2 = 0.46, loose = FALSE),
  list(g = "Rodent 1",   col = "GI2", a = 0.0274, b =  0.6965, r2 = 0.84, loose = TRUE),
  list(g = "Rodent 2",   col = "GI2", a = 0.0234, b =  0.0476, r2 = 0.14, loose = FALSE),
  list(g = "Primates",   col = "GI3", a = 1.6430, b = -0.0555, r2 = 0.86, loose = FALSE),
  list(g = "Carnivores", col = "GI3", a = 1.4523, b = -0.0321, r2 = 0.79, loose = FALSE),
  list(g = "Ungulates",  col = "GI3", a = 1.4949, b = -0.0546, r2 = 0.76, loose = FALSE),
  list(g = "Rodent 1",   col = "GI3", a = 1.8172, b = -0.0724, r2 = 0.78, loose = FALSE),
  list(g = "Rodent 2",   col = "GI3", a = 1.8131, b = -0.0322, r2 = 0.49, loose = FALSE))
n_eq_ok <- 0L
for (e in eqs) {
  s <- if (e$g == "Rodent 2") rodent2 else dat[dat$group == e$g, ]
  f <- fit_eq(s$BrainWt, s[[e$col]])
  tol_a <- if (e$loose) 0.25 else 0.015
  tol_b <- if (e$loose) 0.05 else 0.002
  tol_r <- if (e$loose) 0.03 else 0.012
  ok <- abs(f[["a"]] - e$a) / e$a <= tol_a && abs(f[["b"]] - e$b) <= tol_b &&
        abs(f[["r2"]] - e$r2) <= tol_r
  if (ok) n_eq_ok <- n_eq_ok + 1L
  message(item_name, ": ", e$g, " ", e$col, " equation: printed GI = ",
          e$a, " W^", e$b, " (r2 ", e$r2, "); refit GI = ",
          round(f[["a"]], 4), " W^", round(f[["b"]], 4),
          " (r2 ", round(f[["r2"]], 3), ")",
          if (e$loose) " [loose tolerance, see README]" else "")
  if (!ok) warning(item_name, ": printed equation for ", e$g, " ", e$col,
                   " does not recompute from the tabled values")
}
message(item_name, ": printed-equation checks reproduced: ", n_eq_ok, "/15")

## Cross-method plausibility: method 1 GI must exceed 1 except in the
## lissencephalic rodents (printed 1.01-1.03 there); the human carries
## the highest method-1 value in the table (2.99) and the llama the
## highest method-2 value (2.82).
stopifnot(all(dat$GI1 >= 1.01), all(dat$GI3 >= 1.03),
          dat$GI1[dat$species_as_published == "Homo sapiens"] == max(dat$GI1),
          dat$GI2[dat$species_as_published == "Lama glama domesticus"] == max(dat$GI2))
message(item_name, ": table checks done (96 analysis rows from 24 distinct species; ",
        "27 printed rows including 3 duplicated rodent rows)")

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
