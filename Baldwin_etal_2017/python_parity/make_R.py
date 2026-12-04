import os
OUT = '/mnt/workspace/working/bald/build'
FIG = {
 6: dict(n=129, page=7, cases="14–88", panels="C = 50-ms (ST) movement map; D = 500-ms (LT) movement map; E = 50:500 threshold-ratio map",
         title="Figure 6. Short-train (ST, 50 ms) and long-train (LT, 500 ms) intracortical microstimulation (ICMS) maps of Case 14–88.",
         expected='''expected <- data.frame(
  panel    = c("C", "D"),
  case     = c("14–88", "14–88"),
  train_ms = c("50", "500"),
  t2_responsive = c(24L, 32L), t2_responsive_area_sum = c(24L, 32L), t2_tested_printed = c(52L, 42L), t2_tested_area_sum = c(42L, 42L),
  t3_tested = c(NA, 42L), t3_movement = c(NA, 32L),
  t3_multijoint = c(NA, 8L), t3_multibody = c(NA, 14L), t3_both = c(NA, 2L), t3_complex_total = c(NA, 20L),
  stringsAsFactors = FALSE)
ratio_pairs <- data.frame(panel = "E", short_panel = "C", long_panel = "D", stringsAsFactors = FALSE)
threshold_pairs <- data.frame(panel = character(0), movement_panel = character(0), stringsAsFactors = FALSE)'''),
 7: dict(n=344, page=8, cases="14–89", panels="B = 50-ms (ST) movement map; C = 500-ms (LT) movement map; D = 50:500 threshold-ratio map; E = 500:800 threshold-ratio map",
         title="Figure 7. Short-train (ST, 50 ms) and long-train (LT, 500 ms) intracortical microstimulation (ICMS) maps of Case 14–89.",
         expected='''expected <- data.frame(
  panel    = c("B", "C"),
  case     = c("14–89", "14–89"),
  train_ms = c("50", "500"),
  t2_responsive = c(40L, 58L), t2_responsive_area_sum = c(40L, 58L), t2_tested_printed = c(84L, 84L), t2_tested_area_sum = c(84L, 84L),
  t3_tested = c(NA, 84L), t3_movement = c(NA, 58L),
  t3_multijoint = c(NA, 12L), t3_multibody = c(NA, 18L), t3_both = c(NA, 4L), t3_complex_total = c(NA, 26L),
  stringsAsFactors = FALSE)
ratio_pairs <- data.frame(panel = c("D", "E"), short_panel = c("B", "C"), long_panel = c("C", "C"), stringsAsFactors = FALSE)
threshold_pairs <- data.frame(panel = character(0), movement_panel = character(0), stringsAsFactors = FALSE)'''),
 11: dict(n=172, page=11, cases="14–39 (A, C) and 14–124 (B, D)", panels="A, B = 500-ms (LT) movement maps; C, D = LT threshold maps",
         title="Figure 11. LT-ICMS maps of Case 14–39 (A) and Case 14–124 (B) with corresponding threshold maps in which larger black circles indicate sites where movements could be evoked with smaller currents (14–39: C), (14–124: D).",
         expected='''expected <- data.frame(
  panel    = c("A", "B"),
  case     = c("14–39", "14–124"),
  train_ms = c("500", "500"),
  t2_responsive = c(38L, 25L), t2_responsive_area_sum = c(38L, 26L), t2_tested_printed = c(50L, 36L), t2_tested_area_sum = c(50L, 36L),
  t3_tested = c(50L, 36L), t3_movement = c(38L, 26L),
  t3_multijoint = c(15L, 7L), t3_multibody = c(14L, 4L), t3_both = c(6L, 1L), t3_complex_total = c(22L, 10L),
  stringsAsFactors = FALSE)
ratio_pairs <- data.frame(panel = character(0), short_panel = character(0), long_panel = character(0), stringsAsFactors = FALSE)
threshold_pairs <- data.frame(panel = c("C", "D"), movement_panel = c("A", "B"), stringsAsFactors = FALSE)'''),
 12: dict(n=192, page=12, cases="14–36 (A, C) and 14–93 (B, D)", panels="A, B = 500-ms (LT) movement maps; C, D = LT threshold maps",
         title="Figure 12. LT-ICMS maps for Cases 14–36 (A) and 14–93 (B) with corresponding threshold maps (14–36: C), (14–93: D).",
         expected='''expected <- data.frame(
  panel    = c("A", "B"),
  case     = c("14–36", "14–93"),
  train_ms = c("500", "500"),
  t2_responsive = c(38L, 34L), t2_responsive_area_sum = c(38L, 34L), t2_tested_printed = c(48L, 48L), t2_tested_area_sum = c(48L, 48L),
  t3_tested = c(48L, 48L), t3_movement = c(38L, 34L),
  t3_multijoint = c(4L, 7L), t3_multibody = c(17L, 17L), t3_both = c(1L, 5L), t3_complex_total = c(20L, 19L),
  stringsAsFactors = FALSE)
ratio_pairs <- data.frame(panel = character(0), short_panel = character(0), long_panel = character(0), stringsAsFactors = FALSE)
threshold_pairs <- data.frame(panel = c("C", "D"), movement_panel = c("A", "B"), stringsAsFactors = FALSE)'''),
}
# 14-124 500 ms responsive area-cell sum is 26 (printed 25); fixed below in t2 'area sum' columns
R = r'''## Baldwin_etal_2017_Figure{fig}.R -- frozen site-level figure digitisation -> analysis CSV + public TSV
##
## Baldwin, M. K. L., Cooke, D. F., & Krubitzer, L. (2017). Intracortical microstimulation maps of motor,
## somatosensory, and posterior parietal cortex in tree shrews (Tupaia belangeri) reveal complex movement
## representations. Cerebral Cortex, 27(2), 1439-1456. https://doi.org/10.1093/cercor/bhv329
##
## THE ITEM IS A FIGURE (constructed snapshot). {title_ascii}
## Case(s) {cases_ascii}. Panels: {panels}.
## The snapshot Baldwin_etal_2017_Figure{fig}_snapshot.csv ({n} rows = one row per penetration site per panel)
## was digitised on 2026-12-03 from the embedded JPEG of PDF page {page} at native resolution (hybrid trace:
## template detection + manual additions, see the item README). The snapshot is read as text and never edited here.
## Tile colours were mapped to the Fig. 6B master legend (distances kept in the snapshot); ratio and threshold
## classes are legend classes or intervals between printed legend values -- never exact values.
## value_origin = digitised_from_figure on every row. Human visual signoff pending.

## 0. PATHS --------------------------------------------------------
.sp <- local({{
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) {{
    if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
    if (!is.null(fr$build_script) && grepl("Figure{fig}[.]R$", fr$build_script)) return(normalizePath(fr$build_script))
  }}
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {{
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }}
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
}})
folder    <- dirname(.sp)
item_name <- tools::file_path_sans_ext(basename(.sp))   # "Baldwin_etal_2017_Figure{fig}"
base <- local({{
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
}})
snapshot_csv <- file.path(folder, paste0(item_name, "_snapshot.csv"))
final_csv    <- file.path(folder, paste0(item_name, ".csv"))
legend_csv   <- file.path(folder, "reference_tables", "Baldwin_etal_2017_legend_colours.csv")
checks_csv   <- file.path(folder, "reference_tables", paste0(item_name, "_count_checks.csv"))
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))

## 1. PACKAGES ------------------------------------------------------
library(readxl)

## 2. LOAD ----------------------------------------------------------
snap <- read.csv(snapshot_csv, check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
stopifnot(nrow(snap) == {n}L, all(snap$row_type == "data"), !anyDuplicated(snap$record_id),
          !anyDuplicated(snap$panel_site_id), all(snap$figure == "Figure {fig}"),
          all(snap$marker %in% c("movement_dot", "no_movement_x", "unclear", "threshold_circle", "open_circle_did_not_measure")))
leg <- read.csv(legend_csv, check.names = FALSE, stringsAsFactors = FALSE, colClasses = "character", encoding = "UTF-8")
master <- leg[grepl("^Fig 6B master", leg$legend), ]
ratio_leg <- leg[grepl("threshold-ratio legend", leg$legend) & grepl("Fig {ratio_fig}", leg$legend, fixed = TRUE), ]

## Species: species key row for this paper (variant "tree shrews"); the figures print no species label.
key <- if (!is.na(base)) read.csv(file.path(base, "_keys", "General", "species_key.csv"), stringsAsFactors = FALSE, fileEncoding = "UTF-8") else NULL
if (!is.null(key)) {{
  key <- key[key$source_publication == "Baldwin_etal_2017" & key$variant_name == "tree shrews", ]
  stopifnot(nrow(key) == 1L)
  species <- key$accepted_name[1]
}} else {{
  warning("Repository base not found; Species set to the paper's stated binomial (Methods: Tupaia belangeri).")
  species <- "Tupaia belangeri"
}}
stopifnot(species == "Tupaia belangeri")

## 3. RESHAPE: one row per site x panel x movement category ----------------
role <- snap$panel_role
train_label <- ifelse(grepl(":", snap$train_ms), paste0(snap$train_ms, " ms threshold ratio"), paste0(snap$train_ms, " ms"))
src_loc <- paste0("Fig. {fig}", snap$panel, ", PDF p. ", snap$source_page, " (embedded image px ", snap$x_px, ", ", snap$y_px, ")")
num <- function(x) suppressWarnings(as.numeric(x))
hex_of <- function(cat) master$hex[match(cat, master$category)]
rows <- vector("list", nrow(snap))
for (i in seq_len(nrow(snap))) {{
  s <- snap[i, ]
  common <- list(snapshot_record_id = s$record_id, figure = s$figure, panel = s$panel, panel_role = s$panel_role,
                 case_as_published = s$case_as_published, case_id = gsub("\u2013", "-", s$case_as_published, fixed = TRUE),
                 train = train_label[i], train_ms = s$train_ms, site_key = s$site_key, panel_site_id = s$panel_site_id,
                 marker = s$marker, marker_detail = s$marker_detail,
                 x_mm = num(s$x_mm), y_mm = num(s$y_mm), x_px = num(s$x_px), y_px = num(s$y_px),
                 reference_panel = s$reference_panel, image_frame = s$image_frame, source_page = as.integer(s$source_page),
                 how_found = s$how_found, source_location = src_loc[i], note = s$note)
  blank <- list(movement_category = "", category_order = NA_integer_, n_categories = NA_integer_, striped = NA,
                category_share = NA_real_, category_legend_hex = "", category_legend_distance = NA_real_, category_inset_legend_name = "",
                bilateral = NA, repeated = NA, ratio_class = "", ratio_interval_low = "", ratio_interval_high = "", ratio_legend_hex = "",
                threshold_marker = "", threshold_diameter_mm = NA_real_, threshold_nearest_rung = NA_integer_,
                threshold_nearest_ref_uA = NA_integer_, threshold_interval_low_uA = NA_integer_, threshold_interval_high_uA = NA_integer_,
                threshold_class_label = "")
  if (s$panel_role == "movement map") {{
    cats <- if (nzchar(s$tile_categories) && !grepl("^none", s$tile_categories)) strsplit(s$tile_categories, " | ", fixed = TRUE)[[1]] else character(0)
    shares <- if (length(cats)) num(strsplit(s$tile_category_shares, " | ", fixed = TRUE)[[1]]) else numeric(0)
    dists  <- if (length(cats)) num(strsplit(s$legend_distances, " | ", fixed = TRUE)[[1]]) else numeric(0)
    inset  <- if (nzchar(s$fig_inset_legend_names)) strsplit(s$fig_inset_legend_names, " | ", fixed = TRUE)[[1]] else rep("", length(cats))
    if (!length(cats)) {{
      b <- blank; b$movement_category <- if (s$marker == "no_movement_x") "none (no movement)" else "unclear"
      b$n_categories <- 0L; b$striped <- FALSE
      rows[[i]] <- c(list(row_type = if (s$marker == "no_movement_x") "no-movement site" else "unclear site",
                          measure = "evoked movement (body part)", flag = s$colour_flag), common, b)
    }} else {{
      rows[[i]] <- lapply(seq_along(cats), function(k) {{
        b <- blank
        b$movement_category <- cats[k]; b$category_order <- k; b$n_categories <- length(cats)
        b$striped <- s$striped == "TRUE"; b$category_share <- shares[k]; b$category_legend_hex <- hex_of(cats[k])
        b$category_legend_distance <- dists[k]; b$category_inset_legend_name <- inset[k]
        b$bilateral <- s$bilateral_B == "TRUE"; b$repeated <- s$repeated_R == "TRUE"
        c(list(row_type = if (s$marker == "movement_dot") "movement category" else "unclear site",
               measure = "evoked movement (body part)", flag = s$colour_flag), common, b)
      }})
    }}
  }} else if (s$panel_role == "threshold ratio map") {{
    b <- blank
    b$ratio_class <- s$ratio_class; b$ratio_interval_low <- s$ratio_interval_low; b$ratio_interval_high <- s$ratio_interval_high
    b$ratio_legend_hex <- if (s$ratio_class %in% ratio_leg$category) ratio_leg$hex[match(s$ratio_class, ratio_leg$category)] else
                          if (s$ratio_class == "not measured (white)") "#FFFFFF" else if (s$ratio_class == "grey tile (no movement)") "#E7E7E7" else ""
    rows[[i]] <- c(list(row_type = "ratio site", measure = paste0("current-threshold ratio class (", s$train_ms, " ms trains)"),
                        flag = s$ratio_flag), common, b)
  }} else {{
    b <- blank
    b$threshold_marker <- s$threshold_marker; b$threshold_diameter_mm <- num(s$threshold_diameter_mm)
    b$threshold_nearest_rung <- as.integer(num(s$threshold_nearest_rung)); b$threshold_nearest_ref_uA <- as.integer(num(s$threshold_nearest_ref_uA))
    b$threshold_interval_low_uA <- as.integer(num(s$threshold_interval_low_uA)); b$threshold_interval_high_uA <- as.integer(num(s$threshold_interval_high_uA))
    if (s$marker == "threshold_circle") {{
      lo <- b$threshold_interval_low_uA; hi <- b$threshold_interval_high_uA
      rng <- if (is.na(lo)) paste0("<= ", hi, " uA") else if (is.na(hi)) paste0(">= ", lo, " uA") else paste0(lo, "-", hi, " uA")
      b$threshold_class_label <- paste0("nearest legend reference ", b$threshold_nearest_ref_uA, " uA; interval ", rng,
                                        "; ladder rung ", b$threshold_nearest_rung, " of 20")
    }} else if (s$marker == "open_circle_did_not_measure") b$threshold_class_label <- "did not measure (open circle)"
    rows[[i]] <- c(list(row_type = if (s$marker == "no_movement_x") "no-movement site" else "threshold site",
                        measure = "LT-ICMS current threshold (legend circle size class)", flag = s$threshold_flag), common, b)
  }}
}}
flat <- list()
for (r in rows) if (!is.null(r$row_type)) flat[[length(flat) + 1L]] <- r else flat <- c(flat, r)
long <- do.call(rbind, lapply(flat, function(r) as.data.frame(r, stringsAsFactors = FALSE)))
final.dataframe <- data.frame(
  record_id = sprintf("a%05d", seq_len(nrow(long))),
  row_type = long$row_type,
  snapshot_record_id = long$snapshot_record_id,
  species_as_published = "tree shrew",
  Species = species,
  case_as_published = long$case_as_published, case_id = long$case_id,
  figure = long$figure, panel = long$panel, panel_role = long$panel_role,
  train = long$train, train_ms = long$train_ms, measure = long$measure,
  site_key = long$site_key, panel_site_id = long$panel_site_id, marker = long$marker, marker_detail = long$marker_detail,
  movement_category = long$movement_category, category_order = long$category_order, n_categories = long$n_categories,
  striped = long$striped, category_share = long$category_share, category_legend_hex = long$category_legend_hex,
  category_legend_distance = long$category_legend_distance, category_inset_legend_name = long$category_inset_legend_name,
  bilateral = long$bilateral, repeated = long$repeated,
  ratio_class = long$ratio_class, ratio_interval_low = long$ratio_interval_low, ratio_interval_high = long$ratio_interval_high,
  ratio_legend_hex = long$ratio_legend_hex,
  threshold_marker = long$threshold_marker, threshold_diameter_mm = long$threshold_diameter_mm,
  threshold_nearest_rung = long$threshold_nearest_rung, threshold_nearest_ref_uA = long$threshold_nearest_ref_uA,
  threshold_interval_low_uA = long$threshold_interval_low_uA, threshold_interval_high_uA = long$threshold_interval_high_uA,
  threshold_class_label = long$threshold_class_label,
  x_mm = long$x_mm, y_mm = long$y_mm, x_px = long$x_px, y_px = long$y_px,
  reference_panel = long$reference_panel, image_frame = long$image_frame, source_page = long$source_page,
  how_found = long$how_found, flag = long$flag,
  observation_level = "cortical penetration site (one panel)",
  value_origin = "digitised_from_figure", data_role = "primary",
  source_location = long$source_location, note = long$note,
  stringsAsFactors = FALSE)

## 4. COUNT CHECKS AGAINST TABLES 2 AND 3 (reported, never enforced) ---------
## Expected values transcribed from Baldwin_etal_2017_Table2.csv / _Table3.csv (built 2026-11-23).
{expected}
fl <- c("Shoulder", "Elbow", "Wrist", "Digits")   # forelimb joints (multijoint = >= 2 of these)
chk <- list()
add <- function(panel, check, figure_value, table_value, source, note = "") {{
  chk[[length(chk) + 1L]] <<- data.frame(item = item_name, panel = panel, check = check, figure_value = figure_value,
    table_value = table_value, difference = ifelse(is.na(table_value), NA, figure_value - table_value),
    result = ifelse(is.na(table_value), "reported", ifelse(figure_value == table_value, "match", "DIFFERS")),
    table_source = source, note = note, stringsAsFactors = FALSE)
}}
for (j in seq_len(nrow(expected))) {{
  e <- expected[j, ]; s <- snap[snap$panel == e$panel, ]
  dots <- sum(s$marker == "movement_dot"); xs <- sum(s$marker == "no_movement_x")
  tile_only <- sum(s$marker == "unclear" & grepl("^tile without", s$marker_detail))
  x_unclear <- sum(s$marker == "unclear" & grepl("X", s$marker_detail))
  add(e$panel, "white movement dots", dots, e$t2_responsive, paste0("Table 2 printed responsive total, ", e$case, " ", e$train_ms, " ms"))
  add(e$panel, "movement sites incl. coloured tiles without a visible dot", dots + tile_only, e$t2_responsive, "Table 2 printed responsive total",
      if (tile_only) paste(tile_only, "tile(s) without a dot counted") else "")
  if (e$t2_responsive_area_sum != e$t2_responsive)
    add(e$panel, "movement sites incl. coloured tiles without a visible dot", dots + tile_only, e$t2_responsive_area_sum,
        "Table 2 sum of six area cells (responsive)", "Table 2 printed total differs from its own area cells (known printed discrepancy)")
  add(e$panel, "grey X (no movement), incl. unclear probable X", xs + x_unclear, e$t2_tested_area_sum - e$t2_responsive_area_sum,
      "Table 2 area-cell sums: tested - responsive", if (x_unclear) paste(x_unclear, "probable X hidden under a line counted") else "")
  add(e$panel, "all sites (tested)", nrow(s), e$t2_tested_printed, "Table 2 printed row total (tested)")
  if (e$t2_tested_area_sum != e$t2_tested_printed) add(e$panel, "all sites (tested)", nrow(s), e$t2_tested_area_sum, "Table 2 sum of six area cells (tested)",
      "Table 2 printed total differs from its own area cells (known printed discrepancy)")
  if (!is.na(e$t3_tested)) {{
    add(e$panel, "all sites (tested)", nrow(s), e$t3_tested, "Table 3 total sites tested")
    add(e$panel, "movement sites incl. tiles without dot", dots + tile_only, e$t3_movement, "Table 3 sites with movements (LT)")
    mv <- s[s$marker %in% c("movement_dot", "unclear") & nzchar(s$tile_categories) & !grepl("^none", s$tile_categories), ]
    st <- mv[mv$striped == "TRUE", ]
    cl <- strsplit(st$tile_categories, " | ", fixed = TRUE)
    mj <- vapply(cl, function(v) sum(v %in% fl) >= 2, logical(1))
    mb <- vapply(cl, function(v) (sum(!v %in% fl) + any(v %in% fl)) >= 2, logical(1))
    add(e$panel, "striped (multi-movement) tiles", nrow(st), e$t3_complex_total, "Table 3 total complex movements")
    add(e$panel, "striped tiles with >= 2 forelimb joints (multijoint)", sum(mj), e$t3_multijoint, "Table 3 multijoint",
        "figure-side rule: >= 2 of Shoulder/Elbow/Wrist/Digits; Table 3 categories overlap")
    add(e$panel, "striped tiles with >= 2 body parts (forelimb = 1 part)", sum(mb), e$t3_multibody, "Table 3 multibody-part", "figure-side rule, see README")
    add(e$panel, "striped tiles both multijoint and multibody-part", sum(mj & mb), e$t3_both, "Table 3 multibody-part + multijoint")
  }}
}}
key_of <- function(p) {{
  k <- snap[snap$panel == p, c("site_key", "marker", "ratio_class", "marker_detail")]
  k$moves <- k$marker == "movement_dot" | (k$marker == "unclear" & grepl("^tile without", k$marker_detail))
  k$no_move <- k$marker == "no_movement_x" | (k$marker == "unclear" & grepl("X", k$marker_detail))
  k
}}
for (j in seq_len(nrow(ratio_pairs))) {{
  rp <- ratio_pairs[j, ]; r <- key_of(rp$panel); sh <- key_of(rp$short_panel); lo <- key_of(rp$long_panel)
  m <- merge(merge(r[, c("site_key", "ratio_class")], sh[, c("site_key", "moves", "no_move")], by = "site_key"),
             lo[, c("site_key", "moves", "no_move")], by = "site_key", suffixes = c("_short", "_long"))
  for (cls in sort(unique(r$ratio_class))) add(rp$panel, paste0("ratio tiles: ", cls), sum(r$ratio_class == cls), NA, "")
  add(rp$panel, "sites matched to both comparison panels by site_key", nrow(m), nrow(r), "sites in this ratio panel")
  add(rp$panel, "grey ratio tiles at sites with no movement in the longer-train panel",
      sum(m$ratio_class == "grey tile (no movement)" & m$no_move_long), sum(m$no_move_long), paste0("no-movement sites in panel ", rp$long_panel))
  add(rp$panel, "coloured/white ratio tiles at sites with movement in the longer-train panel",
      sum(m$ratio_class != "grey tile (no movement)" & m$moves_long), sum(m$moves_long), paste0("movement sites in panel ", rp$long_panel))
  if (rp$short_panel != rp$long_panel)
    add(rp$panel, "burgundy tiles at sites with no movement in the short train and movement in the long train",
        sum(grepl("burgundy", m$ratio_class) & m$no_move_short & m$moves_long),
        sum(m$no_move_short & m$moves_long), paste0("X in ", rp$short_panel, " and movement in ", rp$long_panel))
}}
for (j in seq_len(nrow(threshold_pairs))) {{
  tp <- threshold_pairs[j, ]; t <- snap[snap$panel == tp$panel, ]; mvp <- snap[snap$panel == tp$movement_panel, ]
  add(tp$panel, "filled black threshold circles", sum(t$marker == "threshold_circle"), NA, "")
  add(tp$panel, "open 'did not measure' circles", sum(t$marker == "open_circle_did_not_measure"), NA, "")
  add(tp$panel, "circles (filled + open) vs movement dots in panel", sum(t$marker %in% c("threshold_circle", "open_circle_did_not_measure")),
      sum(mvp$marker == "movement_dot"), paste0("movement dots in panel ", tp$movement_panel))
  add(tp$panel, "grey X vs grey X in movement panel", sum(t$marker == "no_movement_x"), sum(mvp$marker == "no_movement_x"), paste0("panel ", tp$movement_panel))
  e <- expected[expected$panel == tp$movement_panel, ]
  add(tp$panel, "circles (filled + open) vs Table 3 movement sites", sum(t$marker %in% c("threshold_circle", "open_circle_did_not_measure")),
      e$t3_movement, "Table 3 sites with movements (LT)")
}}
checks <- do.call(rbind, chk)
print(checks[, c("panel", "check", "figure_value", "table_value", "result")], row.names = FALSE)
## Cross-check the transcribed expectations against the built Table 2/3 items when they are present.
t2f <- file.path(folder, "Baldwin_etal_2017_Table2.csv"); t3f <- file.path(folder, "Baldwin_etal_2017_Table3.csv")
if (file.exists(t2f) && file.exists(t3f)) {{
  t2 <- read.csv(t2f, stringsAsFactors = FALSE, fileEncoding = "UTF-8"); t3 <- read.csv(t3f, stringsAsFactors = FALSE, fileEncoding = "UTF-8")
  for (j in seq_len(nrow(expected))) {{
    e <- expected[j, ]; tt <- t2[t2$case_as_published == e$case & t2$stimulus_duration_ms == as.integer(e$train_ms), ]
    tot <- tt[tt$area_as_published == "Total", ]; ar <- tt[tt$area_as_published != "Total", ]
    stopifnot(tot$responsive_sites == e$t2_responsive, tot$tested_sites == e$t2_tested_printed,
              sum(ar$responsive_sites) == e$t2_responsive_area_sum, sum(ar$tested_sites) == e$t2_tested_area_sum)
    if (!is.na(e$t3_tested)) {{
      r3 <- t3[t3$case_as_published == e$case, ]
      stopifnot(r3$sites_tested == e$t3_tested, r3$sites_with_movements_LT_ICMS == e$t3_movement, r3$total_complex_numeric == e$t3_complex_total)
    }}
  }}
}} else warning("Table 2/3 CSVs not found beside this script; expectations not re-verified.")

## 5. WRITE CSV + CHECKS + PUBLIC TSV ----------------------------------
write.csv(final.dataframe, final_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
write.csv(checks, checks_csv, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (!is.na(base) && dir.exists(file.path(base, "__Public", "comparative-data"))) {{
  filecodes <- read_excel(file.path(base, "__ReadMe.xlsx"), sheet = "Sheet1"); registry_source <- "__ReadMe.xlsx"
  if (!item_name %in% filecodes[["Item name"]] && file.exists(file.path(base, "__ReadMeAddON.xlsx"))) {{
    filecodes <- read_excel(file.path(base, "__ReadMeAddON.xlsx"), sheet = "Sheet1"); registry_source <- "__ReadMeAddON.xlsx"
  }}
  rr <- which(!is.na(filecodes[["Item name"]]) & filecodes[["Item name"]] == item_name)
  item_encoded <- if (length(rr) == 1L) filecodes[["Item encoded"]][rr] else NA_character_
  if (is.na(item_encoded) || !nzchar(item_encoded) || grepl("_$|\\s", item_encoded))
    stop("No usable 'Item encoded' in ", registry_source, " for ", item_name, " -- refusing to write NA.tsv.", call. = FALSE)
  stopifnot(item_encoded == "10.1093%2Fcercor%2Fbhv329_Figure{fig}")
  write.table(final.dataframe, file.path(base, "__Public", "comparative-data", paste0(item_encoded, ".tsv")),
              sep = "\t", row.names = FALSE, na = "", fileEncoding = "UTF-8")
  cat("Registry:", registry_source, "; ")
}} else warning("__Public not mounted; TSV not written -- copy later")
cat("Built", item_name, ":", nrow(final.dataframe), "rows x", ncol(final.dataframe), "cols;",
    sum(checks$result == "DIFFERS"), "count checks differ from the tables (reported, not balanced)\n")
'''
for fig, c in FIG.items():
    exp = c['expected']
    if fig == 11:
        exp = exp.replace("t2_responsive = c(38L, 25L), t2_responsive_area_sum = c(38L, 26L), t2_tested_printed = c(50L, 36L), t2_tested_area_sum = c(50L, 36L),",
                          "t2_responsive = c(38L, 25L), t2_responsive_area_sum = c(38L, 26L), t2_tested_printed = c(50L, 36L), t2_tested_area_sum = c(50L, 36L),   # 14-124: responsive area cells sum to 26 (printed 25)")
    txt = R.format(fig=fig, n=c['n'], page=c['page'], cases_ascii=c['cases'].replace('–', '-'), panels=c['panels'],
                   title_ascii=c['title'].replace('–', '-'), expected=exp, ratio_fig=('6E' if fig == 6 else '7D/E' if fig == 7 else 'NA'))
    open(os.path.join(OUT, f'Baldwin_etal_2017_Figure{fig}.R'), 'w', encoding='utf-8').write(txt)
print('ok')
