## Baldwin_etal_2017_Figure11_internal_check.R -- the paper checked against itself (build HOWTO sec. 7b)
##
## Compares the site counts of Fig. 11 (cases 14-39 and 14-124: A, B = 500-ms (LT) movement maps; C, D = their LT threshold maps; the item's frozen constructed snapshot) with the case counts
## printed in two sibling tables, read from their frozen snapshots in the paper folder:
##   - Baldwin_etal_2017_Table2_snapshot.csv (Table 2, "Case overview"): sites with movements / total sites tested per
##     case, stimulus duration and brain area, and the printed row Total;
##   - Baldwin_etal_2017_Table3_snapshot.csv (Table 3, "Complex and simple movements with LT ICMS"): sites tested,
##     sites with movements and complex movements per case (500-ms LT trains only).
## Panel-vs-panel counts inside the figure stay in the item reader (table_checks). Table 4 is not used. Figure values
## are kept as seen; differences are reported, never balanced (tolerance 0).
## Only reads; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Baldwin_etal_2017_Figure11_internal_check.csv (one row per check).
##
## Outputs of 2026-12-05 were written by a Python mirror of this script (R run 2026-12-05: outputs byte-identical).

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (!nzchar(p)) p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open in RStudio and Source (save first).", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))

## ---- 1. Fig. 11 (the item's own snapshot): one row per penetration site per panel ----
snap <- read.csv(file.path(folder, paste0(item_name, "_snapshot.csv")), check.names = FALSE, stringsAsFactors = FALSE,
                 colClasses = "character", encoding = "UTF-8", na.strings = character(0))
stopifnot(nrow(snap) == 172L, all(snap$row_type == "data"), !anyDuplicated(snap$record_id),
          !anyDuplicated(snap$panel_site_id), all(snap$figure == "Figure 11"),
          all(snap$marker %in% c("movement_dot", "no_movement_x", "unclear", "threshold_circle", "open_circle_did_not_measure")))
movement_panels <- c("A", "B")                                       # movement maps (case and train read from the snapshot)
threshold_pairs <- data.frame(panel = c("C", "D"), movement_panel = c("A", "B"), stringsAsFactors = FALSE)
fl <- c("Shoulder", "Elbow", "Wrist", "Digits")   # forelimb joints (multijoint = >= 2 of these)

## ---- 2. Table 2 (sibling snapshot): sites with movements / sites tested per case, duration and area ----
t2 <- utils::read.csv(file.path(folder, paste0(sub("Figure[0-9]+$", "Table2", item_name), "_snapshot.csv")), header = FALSE,
                      colClasses = "character", na.strings = "", check.names = FALSE, fileEncoding = "UTF-8")
stopifnot(nrow(t2) == 23L, ncol(t2) == 9L, t2[1, 1] == "Table 2", t2[2, 1] == "Case No.", t2[3, 1] == "Case No.",
          t2[23, 1] == "Note:")
d2 <- t2[4:22, , drop = FALSE]
t2_case <- d2[[1]]
for (i in seq_along(t2_case)) if (is.na(t2_case[i]) || !nzchar(t2_case[i])) t2_case[i] <- t2_case[i - 1L]
t2_duration <- as.integer(d2[[2]])
parse_pair <- function(x) {
  p <- strsplit(gsub(" ", "", x, fixed = TRUE), "/", fixed = TRUE); stopifnot(all(lengths(p) == 2L))
  matrix(as.integer(unlist(p)), ncol = 2L, byrow = TRUE)
}
counts <- lapply(3:9, function(j) parse_pair(d2[[j]]))       # M, 3a, 3b, Sc, PP, S2/Pv, Total; columns responsive, tested
t2_area_sum <- Reduce("+", counts[1:6])                      # sum of the six printed area cells
t2_total    <- counts[[7]]                                   # printed row Total

## ---- 3. Table 3 (sibling snapshot): LT-ICMS sites tested, sites with movements, complex movements per case ----
t3 <- utils::read.csv(file.path(folder, paste0(sub("Figure[0-9]+$", "Table3", item_name), "_snapshot.csv")), skip = 2,
                      check.names = FALSE, colClasses = "character", stringsAsFactors = FALSE, fileEncoding = "UTF-8")
names(t3) <- c("Case No.", "Total sites Tested", "Sites with Movements using LT-ICMS", "Complex movements: Multijoint",
               "Complex movements: Multibody-part", "Complex movements: Multibody-part + multijoint", "Total Complex movements")
stopifnot(nrow(t3) == 10L, ncol(t3) == 7L)
num <- function(x) as.integer(sub("^([0-9]+).*", "\\1", x))
t3_case <- gsub("\u1d43", "", t3[["Case No."]], fixed = TRUE)   # case label without the printed footnote mark a

## ---- 4. Checks: figure counts vs printed table values ----
tc <- list()
add_check <- function(panel, check, figure_value, table_value, source, note = "") {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = paste0(panel, ": ", check, if (nzchar(source)) paste0(" [", source, "]") else ""),
    basis = if (nzchar(source)) source else "count only (nothing printed to compare)",
    observed = figure_value, printed = table_value, difference = ifelse(is.na(table_value), NA, figure_value - table_value),
    tolerance = ifelse(is.na(table_value), NA, 0),
    status = ifelse(is.na(table_value), "not_evaluable", ifelse(figure_value == table_value, "pass", "mismatch")),
    note = note, stringsAsFactors = FALSE)
}
for (p in movement_panels) {
  s <- snap[snap$panel == p, ]
  case <- unique(s$case_as_published); train_ms <- unique(s$train_ms)
  stopifnot(length(case) == 1L, length(train_ms) == 1L)
  j2 <- which(t2_case == case & t2_duration == as.integer(train_ms)); stopifnot(length(j2) == 1L)
  dots <- sum(s$marker == "movement_dot"); xs <- sum(s$marker == "no_movement_x")
  tile_only <- sum(s$marker == "unclear" & grepl("^tile without", s$marker_detail))
  x_unclear <- sum(s$marker == "unclear" & grepl("X", s$marker_detail))
  add_check(p, "white movement dots", dots, t2_total[j2, 1], paste0("Table 2 printed responsive total, ", case, " ", train_ms, " ms"))
  add_check(p, "movement sites incl. coloured tiles without a visible dot", dots + tile_only, t2_total[j2, 1],
            "Table 2 printed responsive total", if (tile_only) paste(tile_only, "tile(s) without a dot counted") else "")
  if (t2_area_sum[j2, 1] != t2_total[j2, 1])
    add_check(p, "movement sites incl. coloured tiles without a visible dot", dots + tile_only, t2_area_sum[j2, 1],
              "Table 2 sum of six area cells (responsive)", "Table 2 printed total differs from its own area cells (known printed discrepancy)")
  add_check(p, "grey X (no movement), incl. unclear probable X", xs + x_unclear, t2_area_sum[j2, 2] - t2_area_sum[j2, 1],
            "Table 2 area-cell sums: tested - responsive", if (x_unclear) paste(x_unclear, "probable X hidden under a line counted") else "")
  add_check(p, "all sites (tested)", nrow(s), t2_total[j2, 2], "Table 2 printed row total (tested)")
  if (t2_area_sum[j2, 2] != t2_total[j2, 2])
    add_check(p, "all sites (tested)", nrow(s), t2_area_sum[j2, 2], "Table 2 sum of six area cells (tested)",
              "Table 2 printed total differs from its own area cells (known printed discrepancy)")
  if (train_ms == "500") {                                      # Table 3 counts the 500-ms (LT) sites only
    j3 <- which(t3_case == case); stopifnot(length(j3) == 1L)
    add_check(p, "all sites (tested)", nrow(s), num(t3[j3, "Total sites Tested"]), "Table 3 total sites tested")
    add_check(p, "movement sites incl. tiles without dot", dots + tile_only, num(t3[j3, "Sites with Movements using LT-ICMS"]),
              "Table 3 sites with movements (LT)")
    mv <- s[s$marker %in% c("movement_dot", "unclear") & nzchar(s$tile_categories) & !grepl("^none", s$tile_categories), ]
    st <- mv[mv$striped == "TRUE", ]
    cl <- strsplit(st$tile_categories, " | ", fixed = TRUE)
    mj <- vapply(cl, function(v) sum(v %in% fl) >= 2, logical(1))
    mb <- vapply(cl, function(v) (sum(!v %in% fl) + any(v %in% fl)) >= 2, logical(1))
    add_check(p, "striped (multi-movement) tiles", nrow(st), num(t3[j3, "Total Complex movements"]), "Table 3 total complex movements")
    add_check(p, "striped tiles with >= 2 forelimb joints (multijoint)", sum(mj), num(t3[j3, "Complex movements: Multijoint"]),
              "Table 3 multijoint", "figure-side rule: >= 2 of Shoulder/Elbow/Wrist/Digits; Table 3 categories overlap")
    add_check(p, "striped tiles with >= 2 body parts (forelimb = 1 part)", sum(mb), num(t3[j3, "Complex movements: Multibody-part"]),
              "Table 3 multibody-part", "figure-side rule, see README")
    add_check(p, "striped tiles both multijoint and multibody-part", sum(mj & mb),
              num(t3[j3, "Complex movements: Multibody-part + multijoint"]), "Table 3 multibody-part + multijoint")
  }
}
for (j in seq_len(nrow(threshold_pairs))) {
  tp <- threshold_pairs[j, ]; t <- snap[snap$panel == tp$panel, ]
  j3 <- which(t3_case == unique(snap$case_as_published[snap$panel == tp$movement_panel])); stopifnot(length(j3) == 1L)
  add_check(tp$panel, "circles (filled + open) vs Table 3 movement sites", sum(t$marker %in% c("threshold_circle", "open_circle_did_not_measure")),
            num(t3[j3, "Sites with Movements using LT-ICMS"]), "Table 3 sites with movements (LT)")
}

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed", call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
