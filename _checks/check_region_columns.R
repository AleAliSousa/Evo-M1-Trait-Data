#!/usr/bin/env Rscript
# check_region_columns.R  (step 39, item 6)
# -----------------------------------------------------------------------------
# The five Region Comparison columns of __compiled/compiled_long.csv.gz (region, layer, cell_type, measure,
# n_printed) against their key (_keys/vocabulary/region_labels.csv) and the data points (datapoints.csv.gz).
# Reads only; exit non-zero on any failure. Does not rebuild the table.
#
#   Rscript _checks/check_region_columns.R [repo] [folder of the table and the data points, default __compiled]
#
# 1.  the table's first 24 columns are the known ones, in order; the five new ones follow `vocabulary_relation`
# 2.  every served cell of the eight datasets has a region and a measure; every cell outside them has all five blank
# 3.  the key: one row per label; its dataset is the table's for every served label; no served label lacks a row;
#     key rows of labels the table does not serve are allowed only for the cell-morphology block
# 4.  the table's region, layer, cell_type and measure equal the key's, row by row (so layer and cell_type are blank
#     only where the key says so)
# 5.  the cell-morphology rows of the key equal cell_morphology_labels.csv (else: python3 _keys/sync_region_labels.py)
# 6.  region = what the Region Comparison tab takes as Structure from the label today (rules of TraitExplorer
#     data_layer.R at HEAD 76dc082, copied here), so the anatomy crosswalk join keeps working; and the layer and
#     measure that the label spells out (CMR, GLI, layers, Cell counts code, volumes) are the key's
# 7.  n_printed = the sum over the reports of the cell of the sample sizes they print, recomputed from
#     datapoints.csv.gz (a report = its served points of the cell, summed; reports summed); blank where no report
#     prints one and for rows without served points; whole numbers without decimals; a row has served points exactly
#     when its Source_details says "<k> data point(s)" (so a name that differs between points and table cannot blank cells silently)
# -----------------------------------------------------------------------------
.self_dir <- local({ a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]))) else getwd() })
.args <- commandArgs(trailingOnly = TRUE)
repo <- normalizePath(if (length(.args) >= 1) .args[1] else file.path(.self_dir, ".."))
cdir <- if (length(.args) >= 2 && grepl("^/", .args[2])) .args[2] else file.path(repo, if (length(.args) >= 2) .args[2] else "__compiled")
bad <- 0L
fail <- function(...) { bad <<- bad + 1L; cat("FAIL: ", ..., "\n", sep = "") }
ok <- function(...) cat("ok:   ", ..., "\n", sep = "")
rd <- function(f, ...) read.csv(f, colClasses = "character", na.strings = character(0), check.names = FALSE, stringsAsFactors = FALSE, fileEncoding = "UTF-8", ...)

EXPECT <- c("Species", "Dataset", "Variable", "Value", "Value_num", "Source", "Items", "Source_details", "Teams", "N_sources",
            "Variable_raw", "Unit", "Unit_raw", "population_verdict", "domain", "measure_class", "Subspecies", "Hemispheres",
            "structure_id", "trait_id", "cell_type_id", "measure_class_id", "unit_id", "vocabulary_relation")
NEW5 <- c("region", "layer", "cell_type", "measure", "n_printed")
DOM <- c("Cerebral metabolic rate" = "CMR", "Grey-level index" = "GLI", "Cell type, size & morphology" = "cell_morphology",
         "Cell counts" = "cellcounts", "Cortical areas & surfaces" = "cortical_areas", "Cortical layer thickness" = "cortical_layers",
         "Brain-structure volumes" = "volumes", "Brain-part weights" = "weights")
D8 <- names(DOM)

tf <- file.path(cdir, "compiled_long.csv.gz"); pf <- file.path(cdir, "datapoints.csv.gz")
kf <- file.path(repo, "_keys/vocabulary/region_labels.csv")
for (f in c(tf, pf, kf)) if (!file.exists(f)) { cat("FAIL: missing ", f, "\n", sep = ""); quit(status = 1, save = "no") }
tb <- rd(tf); key <- rd(kf)

# 1 ---------------------------------------------------------------------------------------------------------
if (identical(names(tb), c(EXPECT, NEW5))) ok("29 columns: the 24 known ones, then ", paste(NEW5, collapse = ", "), " after vocabulary_relation") else fail("columns are [", paste(names(tb), collapse = ", "), "]")
if (!identical(names(key), c("label", "dataset", "region", "layer", "cell_type", "measure", "source"))) fail("region_labels.csv header is [", paste(names(key), collapse = ", "), "]")
if (anyNA(tb[NEW5]) || any(vapply(tb[NEW5], function(x) !is.character(x), TRUE))) fail("a new column is not all text / has NA")

# 2 ---------------------------------------------------------------------------------------------------------
in8 <- tb$Dataset %in% D8
miss <- in8 & (!nzchar(tb$region) | !nzchar(tb$measure))
if (any(miss)) fail(sum(miss), " cell(s) of the eight datasets without region or measure, e.g. ", tb$Variable[miss][1]) else ok("all ", sum(in8), " cells of the eight datasets have a region and a measure")
out <- !in8 & (nzchar(tb$region) | nzchar(tb$layer) | nzchar(tb$cell_type) | nzchar(tb$measure) | nzchar(tb$n_printed))
if (any(out)) fail(sum(out), " cell(s) outside the eight datasets have a value in the new columns, e.g. ", tb$Dataset[out][1]) else ok("no cell outside the eight datasets has a value in the five columns (", sum(!in8), " cells)")

# 3 ---------------------------------------------------------------------------------------------------------
if (anyDuplicated(key$label)) fail("a label twice in the key: ", key$label[anyDuplicated(key$label)])
for (cn in c("label", "dataset", "region", "measure")) if (any(!nzchar(key[[cn]]))) fail("key: empty ", cn)
if (!all(key$dataset %in% D8)) fail("key: a dataset that is not one of the eight: ", unique(key$dataset[!key$dataset %in% D8])[1])
lab8 <- unique(tb[in8, c("Variable", "Dataset")])
if (anyDuplicated(lab8$Variable)) fail("a label of the eight datasets is served in two of them")
m <- match(lab8$Variable, key$label)
if (anyNA(m)) fail(sum(is.na(m)), " served label(s) without a key row, e.g. ", lab8$Variable[is.na(m)][1]) else if (any(key$dataset[m] != lab8$Dataset)) fail(sum(key$dataset[m] != lab8$Dataset), " label(s) whose key dataset is not the table's") else ok("the key covers all ", nrow(lab8), " served labels of the eight datasets, each under its table dataset")
extra <- setdiff(key$label, lab8$Variable); ex_ok <- key$dataset[match(extra, key$label)] == "Cell type, size & morphology"
if (!all(ex_ok)) fail(sum(!ex_ok), " key row(s) of labels the table does not serve, outside cell morphology, e.g. ", extra[!ex_ok][1]) else ok(length(extra), " key row(s) of labels the table does not serve (cell-morphology vocabulary rows, e.g. ", if (length(extra)) extra[1] else "none", ")")
if (any(key$label %in% tb$Variable[!in8])) fail("a key label is served in a dataset outside the eight")

# 4 ---------------------------------------------------------------------------------------------------------
kk <- match(tb$Variable, key$label)
for (cn in c("region", "layer", "cell_type", "measure")) {
  want <- ifelse(in8, key[[cn]][kk], ""); want[is.na(want)] <- ""
  d <- tb[[cn]] != want
  if (any(d)) fail(sum(d), " row(s): ", cn, " differs from the key, e.g. ", tb$Variable[d][1]) else ok(cn, " equals the key in all ", nrow(tb), " rows (blank only where the key is blank: ", sum(in8 & !nzchar(tb[[cn]])), " of ", sum(in8), " cells of the eight datasets)")
}

# 5 ---------------------------------------------------------------------------------------------------------
cm <- rd(file.path(repo, "_keys/vocabulary/cell_morphology/cell_morphology_labels.csv")); kc <- key[key$dataset == "Cell type, size & morphology", ]
if (!setequal(kc$label, cm$label)) fail("cell-morphology rows of the key and the vocabulary differ in labels (", length(setdiff(kc$label, cm$label)), " / ", length(setdiff(cm$label, kc$label)), "): run python3 _keys/sync_region_labels.py") else { j <- match(cm$label, kc$label)
  dd <- cm$region != kc$region[j] | cm$layer != kc$layer[j] | cm$cell_type != kc$cell_type[j] | cm$measure != kc$measure[j]
  if (any(dd)) fail(sum(dd), " cell-morphology key row(s) differ from cell_morphology_labels.csv: run python3 _keys/sync_region_labels.py") else ok("the ", nrow(kc), " cell-morphology rows of the key equal cell_morphology_labels.csv") }

# 6 ---------------------------------------------------------------------------------------------------------
vd <- rd(file.path(repo, "_keys/variable_domain.csv")); vd <- vd[!duplicated(vd$label), ]
lab <- lab8$Variable; dom <- unname(DOM[lab8$Dataset]); reg <- tb$region[match(lab, tb$Variable)]; lay <- tb$layer[match(lab, tb$Variable)]; mea <- tb$measure[match(lab, tb$Variable)]
tab_structure <- character(length(lab))
STR <- c("all_layers", "supragranular", "granular", "infragranular", "layerII", "layerIII", "layerV", "layerVI")
LREG <- c(M1 = "primary motor cortex", V1 = "primary visual cortex", PFC = "prefrontal cortex", FrontalCortex = "frontal cortex", OccipitalCortex = "occipital cortex", Area44 = "Area 44 (IFG)", Area4a = "Area 4a (PreCG)", Area7P = "Area 7P (SPL)", AreaFG1 = "Area FG1 (FusG)", AreaFG3 = "Area FG3 (FusG)", AreaFG4 = "Area FG4 (FusG)", AreaFp1 = "Area Fp1 (FPole)", AreahOc1 = "Area hOc1 (V1, 17, CalcS)", AreahOc2 = "Area hOc2 (V2, 18)", AreahOc3d = "Area hOc3d (Cuneus)", AreahOc4d = "Area hOc4d (Cuneus)", AreahOc5 = "Area hOc5 (LOC)")
cmr <- grepl("^.+_(CMRgl|CMRO2|CBF) \\([^)]*\\)$", lab)
for (i in seq_along(lab)) { L <- lab[i]
  tab_structure[i] <- switch(dom[i],
    CMR = sub("_(CMRgl|CMRO2|CBF) \\(.*$", "", L),
    GLI = { core <- sub(" \\([^)]*\\)$", "", sub("^GLI_", "", L)); hit <- STR[endsWith(core, paste0("_", STR))]; st <- hit[which.max(nchar(hit))]; substr(core, 1, nchar(core) - nchar(st) - 1L) },
    weights = sub("_Mass \\(g\\)$", "", L),
    volumes = sub("_(Vol|Mass)[.][A-Za-z0-9]+$", "", L),
    cellcounts = { s <- vd$canonical_structure[match(L, vd$label)]; if (is.na(s) || !nzchar(s)) sub("_.*$", "", L) else s },
    cortical_areas = sub("_(Surface_Area|Area|Thickness).*$", "", L),
    cortical_layers = unname(LREG[sub("_Layer.*$", "", L)]),
    cell_morphology = cm$region[match(L, cm$label)]) }
d <- tab_structure != reg | is.na(tab_structure)
if (any(d)) fail(sum(d), " label(s): region is not the Structure the tab takes today, e.g. ", lab[d][1], " (", reg[d][1], " vs ", tab_structure[d][1], ")") else ok("region = the tab's Structure for all ", length(lab), " served labels (crosswalk keys: region, and the label itself for volumes, Cell counts and cortical areas, as Term)")
e1 <- dom == "CMR" & mea != sub("^.*_(CMRgl|CMRO2|CBF) \\(.*$", "\\1", lab)
e2 <- dom == "GLI" & lay != vd$structure_qualifier[match(lab, vd$label)]
e3 <- dom == "cortical_layers" & (lay != sub("^[A-Za-z0-9]+_Layer(.+)_Thickness_.*$", "\\1", lab) |
        mea != paste0(ifelse(grepl("_Thickness_prop", lab), "proportional thickness", "absolute thickness"), ifelse(grepl("_newborn", lab, fixed = TRUE), " (newborn)", "")))
e4 <- dom == "cellcounts" & mea != vd$Measure[match(lab, vd$label)]
e5 <- dom == "volumes" & mea != "Vol.mm3"
if (any(e1 | e2 | e3 | e4 | e5)) fail("layer or measure disagrees with the label or the key files: ", paste(head(lab[e1 | e2 | e3 | e4 | e5], 3), collapse = "; ")) else ok("measure and layer agree with what the label spells out (CMR, GLI, cortical layers, Cell counts code, volumes)")

# 7 ---------------------------------------------------------------------------------------------------------
dp <- rd(pf)
s <- dp[dp$status == "served" & dp$dataset %in% D8, c("species", "trait", "dataset", "report", "n")]
nn <- suppressWarnings(as.numeric(s$n)); if (any(nzchar(s$n) & is.na(nn))) fail("a served point of the eight datasets has an n that is not a number")
s$nn <- nn; s$cell <- paste(s$species, s$trait, s$dataset, sep = "\r")
rep_sum <- aggregate(nn ~ cell + report, data = s[!is.na(s$nn), ], FUN = sum)             # reports that print n: their sum
cell_n <- tapply(rep_sum$nn, rep_sum$cell, sum)
rk <- paste(ifelse(nzchar(tb$Subspecies), tb$Subspecies, tb$Species), tb$Variable, tb$Dataset, sep = "\r")
v <- unname(cell_n[rk]); v[!in8] <- NA
want <- ifelse(is.na(v), "", ifelse(v == round(v), sprintf("%.0f", v), sprintf("%.15g", v)))
d <- tb$n_printed != want
if (any(d)) fail(sum(d), " row(s): n_printed differs from the recomputation, e.g. ", tb$Species[d][1], " / ", tb$Variable[d][1], ": '", tb$n_printed[d][1], "' vs '", want[d][1], "'") else ok("n_printed equals the recomputation from datapoints.csv.gz in all ", nrow(tb), " rows (", sum(nzchar(tb$n_printed)), " cells have a value, ", sum(in8 & !nzchar(tb$n_printed)), " are blank)")
if (any(nzchar(tb$n_printed) & grepl("[.]0+$", tb$n_printed))) fail("n_printed written with a trailing .0")
# a row is made of served data points exactly when its Source_details says "<k> data point(s)"; derived rows (sums of parts, ratios, fill-only masses) have none: a divergence of names between the points and the table would blank cells silently
has_pts <- in8 & rk %in% unique(s$cell); says_pts <- in8 & grepl("^[0-9]+ data points? ", tb$Source_details)
if (any(has_pts != says_pts)) fail(sum(has_pts != says_pts), " row(s) of the eight datasets: the served data points found for the cell and Source_details disagree, e.g. ", tb$Variable[has_pts != says_pts][1]) else ok(sum(has_pts), " cells are made of served data points, ", sum(in8 & !has_pts), " are derived (n_printed blank)")
cat(if (bad) sprintf("%d check(s) FAILED\n", bad) else "all checks passed\n")
quit(status = if (bad) 1 else 0, save = "no")
