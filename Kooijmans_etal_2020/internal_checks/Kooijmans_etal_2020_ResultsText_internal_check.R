## Kooijmans_etal_2020_ResultsText_internal_check.R -- the text checked against the figures (build HOWTO sec. 7b)
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068
##
## Compares every value or claim of the text item (Kooijmans_etal_2020_ResultsText_snapshot.csv, records X01-X73) that
## cites Figures 3-7 with the figure snapshots (Kooijmans_etal_2020_Figure3_snapshot.csv ... _Figure7_snapshot.csv).
## Reads only these six snapshots; never writes a snapshot, CSV or TSV; never changes a value. Writes
## internal_checks/Kooijmans_etal_2020_ResultsText_internal_check.csv (one row per check, table_checks columns).
##   Numeric: printed value vs figure reading; tolerance = half a unit of the printed value's last digit (0.5 for a
##     verbal fold "5 times", 0.25 for "twice") + the figure's reading half-widths (summed for sums, propagated for
##     ratios); slices or bars not visible add their detection limit. The layer I share "<3%" is an upper bound.
##   Ordinal claims: observed 1 = the claim holds in the figure by more than the reading half-widths, 0 = contradicted
##     by more than them, empty = within them (not_evaluable); printed = 1 (the text's claim). The operationalisation
##     of each claim is in basis and note.
## Built 2026-12-05 by Microsoft Copilot (AI assistant). R NOT RUN in that session: the committed CSV was written by a
## Python mirror of this script. Run it from a clean R session to confirm it is reproduced identically.

options(scipen = 0)
.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  for (fr in rev(sys.frames())) if (!is.null(fr$ofile)) return(normalizePath(fr$ofile))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or source() the saved file.", call. = FALSE)
})
check_dir <- dirname(.sp)
folder    <- dirname(check_dir)                                          # the paper folder
item_name <- sub("_internal_check$", "", tools::file_path_sans_ext(basename(.sp)))   # Kooijmans_etal_2020_ResultsText
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
rdsnap <- function(name) {
  f <- file.path(folder, paste0(name, "_snapshot.csv"))
  if (!file.exists(f)) stop("snapshot missing: ", basename(f), call. = FALSE)
  utils::read.csv(f, colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
}
rt  <- rdsnap(item_name)
fig <- lapply(stats::setNames(3:7, paste0("F", 3:7)), function(n) {
  s <- rdsnap(sprintf("Kooijmans_etal_2020_Figure%d", n)); s[s$row_type == "data", , drop = FALSE] })
num <- function(s) if (nzchar(s)) as.numeric(s) else NA_real_
one <- function(d, ok) { i <- which(ok); if (length(i) != 1L) stop("lookup failed", call. = FALSE); d[i, ] }

## ---- printed text values ----
MINUS <- "\u2212"
WORDS <- c("a single" = 1, "twice" = 2, "doubling" = 2)
vp <- function(x) rt$value_as_printed[match(x, rt$record_id)]
v  <- function(x) { p <- vp(x); if (p %in% names(WORDS)) unname(WORDS[p]) else as.numeric(gsub(MINUS, "-", p, fixed = TRUE)) }
hu <- function(x) { p <- vp(x); if (grepl(".", p, fixed = TRUE)) 0.5 * 10^(-nchar(sub("^.*\\.", "", p))) else 0.5 }
rtf <- function(x, col) rt[[col]][match(x, rt$record_id)]

## ---- figure readings (value, reading half-width; detection limit where nothing is visible) ----
F3r <- function(d, c) one(fig$F3, fig$F3$donut_as_printed == d & fig$F3$class_as_printed == c)
s3 <- function(d, c) num(F3r(d, c)$slice_percent_read)
h3 <- function(d, c) { r <- F3r(d, c); if (nzchar(r$slice_percent_read)) num(r$reading_halfwidth_percent) else num(r$detection_limit_percent) }
F4r <- function(sp, L, c) one(fig$F4, fig$F4$species_as_printed == sp & fig$F4$layer_as_printed == L & fig$F4$class_as_printed == c)
f4 <- function(sp, L, c) num(F4r(sp, L, c)$fraction_read)
h4 <- function(sp, L, c) { r <- F4r(sp, L, c); if (nzchar(r$fraction_read)) num(r$reading_halfwidth_fraction) else num(r$detection_limit_fraction) }
F5r <- function(st, L, c) one(fig$F5, fig$F5$stack_as_printed == st & fig$F5$layer_as_printed == L & fig$F5$class_as_printed == c)
f5 <- function(st, L, c) num(F5r(st, L, c)$fraction_read)
h5 <- function(st, L, c) { r <- F5r(st, L, c); if (nzchar(r$fraction_read)) num(r$reading_halfwidth_fraction) else num(r$detection_limit_fraction) }
F6r <- function(p, c, k) one(fig$F6, fig$F6$profile_as_printed == p & fig$F6$class_as_printed == c & fig$F6$vertex_k == as.character(k))
f6 <- function(p, c, k) num(F6r(p, c, k)$fraction_read)
h6 <- function(p, c, k) num(F6r(p, c, k)$reading_halfwidth_fraction)
F7r <- function(pan, cbp, sp, L) one(fig$F7, fig$F7$panel == pan & fig$F7$cbp_as_printed == cbp & fig$F7$species_as_printed == sp &
  fig$F7$layer_as_printed == L)
f7 <- function(pan, cbp, sp, L) num(F7r(pan, cbp, sp, L)$mean_um_read)
h7 <- function(pan, cbp, sp, L) num(F7r(pan, cbp, sp, L)$mean_reading_halfwidth_um)
LAYERS <- c("I", "II/III", "IV", "V", "VI")
DEEP   <- c("II/III", "IV", "V", "VI")

## ---- check rows ----
sig6 <- function(x) if (is.na(x)) NA_real_ else as.numeric(sprintf("%.6g", x))
g4   <- function(x) sprintf("%.4g", x)
tc <- list()
add <- function(id, basis, observed, printed, tolerance, status, note) {
  tc[[length(tc) + 1L]] <<- data.frame(check_id = id, basis = basis, observed = sig6(observed), printed = sig6(printed),
    difference = sig6(observed - printed), tolerance = sig6(tolerance), status = status, note = note,
    stringsAsFactors = FALSE)
}
numeric_check <- function(id, basis, observed, printed, tolerance, note = "") {
  if (is.na(observed)) return(add(id, basis, NA_real_, printed, NA_real_, "not_evaluable", note))
  add(id, basis, observed, printed, tolerance,
      if (abs(observed - printed) <= tolerance + 1e-9) "pass" else "mismatch", note)
}
ordinal <- function(id, basis, margin, tol, note) {
  if (length(margin) == 0L || is.na(margin)) return(add(id, basis, NA_real_, 1, tol, "not_evaluable", note))
  obs <- if (margin > tol) 1 else if (margin < -tol) 0 else NA_real_
  add(id, basis, obs, 1, tol, if (is.na(obs)) "not_evaluable" else if (obs == 1) "pass" else "mismatch",
      paste0(note, "; margin ", g4(margin)))
}
ssum <- function(vals, hws, labs) {            # sequential sums; a value not visible adds its detection limit
  s <- 0; t <- 0; miss <- character()
  for (i in seq_along(vals)) {
    if (is.na(vals[i])) { t <- t + hws[i]; miss <- c(miss, labs[i]) } else { s <- s + vals[i]; t <- t + hws[i] }
  }
  list(s = s, t = t, miss = miss)
}
S3 <- function(d, cls) ssum(sapply(cls, function(c) s3(d, c)), sapply(cls, function(c) h3(d, c)), cls)

## ---- 1. Figure 3: single-labelled classes (printed labels and read slices) ----
SINGLE <- list(c("X24", "Mouse", "PV"), c("X25", "Mouse", "CB"), c("X26", "Mouse", "CR"),
               c("X27", "Macaque", "PV"), c("X28", "Macaque", "CB"), c("X29", "Macaque", "CR"))
for (z in SINGLE) {
  x <- z[1]; d <- z[2]; c <- z[3]
  lab <- F3r(d, c)$percent_label_as_printed
  numeric_check(paste0(x, "_label"), sprintf("text %s %s %s-only %s%% vs the Fig 3 %s %s label (%s)", x, tolower(d), c,
    vp(x), d, c, lab), as.numeric(sub("%", "", lab, fixed = TRUE)), v(x), 0, "both printed as whole percents: must be equal")
  numeric_check(paste0(x, "_slice"), sprintf("text %s %s %s-only %s%% vs the read Fig 3 %s %s slice", x, tolower(d), c,
    vp(x), d, c), s3(d, c), v(x), hu(x) + h3(d, c), "tolerance: rounding of the printed value + slice reading half-width")
}
## ---- 2. Figure 3: coexpressing classes ----
COEXP <- list(c("X32", "Mouse", "CB+CR"), c("X33", "Mouse", "PV+CB"), c("X34", "Mouse", "CR+PV"), c("X35", "Mouse", "CB+CR+PV"),
              c("X36", "Macaque", "CB+CR"), c("X37", "Macaque", "PV+CB"), c("X39", "Macaque", "CR+PV"),
              c("X42", "Macaque", "CB+CR+PV"))
for (z in COEXP) {
  x <- z[1]; d <- z[2]; c <- z[3]
  val <- s3(d, c)
  note <- "tolerance: rounding of the printed value + slice reading half-width"
  if (is.na(val)) note <- sprintf(paste("slice not visible in the figure (detection limit %s%%); the printed %s%% is below",
    "it, so the figure is consistent but cannot check the value"), F3r(d, c)$detection_limit_percent, vp(x))
  numeric_check(paste0(x, "_slice"), sprintf("text %s %s %s %s%% vs the read Fig 3 %s %s slice", x, tolower(d),
    rtf(x, "cell_class_as_printed"), vp(x), d, c), val, v(x), if (is.na(val)) NA_real_ else hu(x) + h3(d, c), note)
}
## ---- 3. Figure 3: totals of single-labelled, coexpressing and any-positive cells ----
GROUPS <- list(
  list("X22", "Mouse", c("PV", "CB", "CR"), "single-labelled (PV + CB + CR slices)"),
  list("X23", "Macaque", c("PV", "CB", "CR"), "single-labelled (PV + CB + CR slices)"),
  list("X30", "Mouse", c("CR+PV", "CB+CR+PV", "PV+CB", "CB+CR"), "coexpressing (sum of the 4 coexpressing slices)"),
  list("X31", "Macaque", c("CR+PV", "CB+CR+PV", "PV+CB", "CB+CR"), "coexpressing (sum of the 4 coexpressing slices)"),
  list("X16", "Mouse", c("PV", "PV+CB", "CR+PV", "CB+CR+PV"), "PV+ (any): PV + PV+CB + CR+PV + CB+CR+PV slices"),
  list("X17", "Mouse", c("CB", "PV+CB", "CB+CR", "CB+CR+PV"), "CB+ (any): CB + PV+CB + CB+CR + CB+CR+PV slices"),
  list("X18", "Mouse", c("CR", "CB+CR", "CR+PV", "CB+CR+PV"), "CR+ (any): CR + CB+CR + CR+PV + CB+CR+PV slices"),
  list("X19", "Macaque", c("PV", "PV+CB", "CR+PV", "CB+CR+PV"), "PV+ (any): PV + PV+CB + CR+PV + CB+CR+PV slices"),
  list("X20", "Macaque", c("CB", "PV+CB", "CB+CR", "CB+CR+PV"), "CB+ (any): CB + PV+CB + CB+CR + CB+CR+PV slices"),
  list("X21", "Macaque", c("CR", "CB+CR", "CR+PV", "CB+CR+PV"), "CR+ (any): CR + CB+CR + CR+PV + CB+CR+PV slices"))
for (z in GROUPS) {
  x <- z[[1]]; d <- z[[2]]
  s <- S3(d, z[[3]])
  note <- "tolerance: rounding of the printed value + reading half-widths of the summed slices"
  if (length(s$miss)) note <- paste0(note, " + detection limit of the slice not visible (", paste(s$miss, collapse = ", "), ")")
  numeric_check(paste0(x, "_slices"), sprintf("text %s %s %s %s%% vs Fig 3 %s %s", x, tolower(d),
    rtf(x, "cell_class_as_printed"), vp(x), d, z[[4]]), s$s, v(x), hu(x) + s$t, note)
}
## ---- 4. Figure 3: folds ----
for (z in list(c("CB+CR", "CB + CR"), c("PV+CB", "CB + PV"))) {
  a <- s3("Mouse", z[1]); b <- s3("Macaque", z[1]); ha <- h3("Mouse", z[1]); hb <- h3("Macaque", z[1])
  numeric_check(paste0("X38_fold_", gsub("+", "", z[1], fixed = TRUE)),
    sprintf("text X38 \"5 times less\" (%s, macaque vs mouse) vs Fig 3 Mouse / Macaque %s slices", z[2], z[1]),
    a / b, v("X38"), 0.5 + ha / b + a * hb / (b * b),
    "tolerance: nearest whole number (0.5) + propagated slice reading half-widths")
}
a <- s3("Macaque", "CR+PV"); b <- s3("Mouse", "CR+PV"); ha <- h3("Macaque", "CR+PV"); hb <- h3("Mouse", "CR+PV")
numeric_check("X40_fold_CRPV", "text X40 \"twice as large\" (CR + PV, macaque vs mouse) vs Fig 3 Macaque / Mouse CR+PV slices",
  a / b, v("X40"), 0.25 + ha / b + a * hb / (b * b),
  "tolerance: verbal \"twice\" (1.75-2.25) + propagated slice reading half-widths")
## ---- 5. Figure 4: layer I share (<3%, an upper bound) ----
ALL7 <- c("PV", "CB", "CR", "PV+CB", "CB+CR", "CR+PV", "CB+CR+PV")
for (sp in c("Mouse", "Macaque")) {
  s <- ssum(sapply(ALL7, function(c) f4(sp, "I", c)), sapply(ALL7, function(c) h4(sp, "I", c)), ALL7)
  obs <- 100 * s$s; tol <- 100 * s$t
  add(paste0("X47_layerI_", sp), sprintf(paste("text X47 layer I cells \"few (<3%%)\" vs the sum of the Fig 4 %s layer I",
    "bars (percent of all cells)"), sp), obs, v("X47"), tol, if (obs - v("X47") <= tol + 1e-9) "pass" else "mismatch",
    paste0("upper bound: holds if the sum is below 3 + tolerance; tolerance: bar reading half-widths + detection limits ",
      "of the bars not visible (", paste(s$miss, collapse = ", "), ")"))
}
## ---- 6. Figure 7: mean soma diameters ----
SIZE <- list(c("X60", "A", "PV", ""), c("X61", "A", "CB", ""), c("X62", "A", "CR", ""), c("X63", "B", "PV", "Macaque"),
             c("X64", "B", "PV", "Mouse"), c("X66", "B", "CB", "Mouse"), c("X67", "B", "CB", "Macaque"))
for (z in SIZE) {
  x <- z[1]; spr <- rtf(x, "species_as_printed")
  numeric_check(paste0(x, "_mean"), sprintf("text %s %s %s %s um vs the Fig 7%s %s%s mean line", x,
    if (nzchar(spr)) spr else "pooled", rtf(x, "cell_class_as_printed"), vp(x), z[2], z[3],
    if (nzchar(z[4])) paste0(" ", z[4]) else ""), f7(z[2], z[3], z[4], ""), v(x), hu(x) + h7(z[2], z[3], z[4], ""),
    "tolerance: rounding of the printed value + mean-line reading half-width")
}

## ---- 7. ordinal claims ----
top2 <- function(get, hw, sp, layers, pick) {   # lower of the picked layers minus the highest other layer
  vals <- sapply(layers, function(L) get(sp, L))
  others <- layers[!layers %in% pick]
  lo <- pick[which.min(vals[pick])]; hi <- others[which.max(vals[others])]
  list(m = unname(vals[lo] - vals[hi]), t = hw(sp, lo) + hw(sp, hi), lo = lo, hi = hi)
}
get4 <- function(c) function(sp, L) f4(sp, L, c)
hw4  <- function(c) function(sp, L) h4(sp, L, c)
r <- top2(get4("PV"), hw4("PV"), "Mouse", LAYERS, c("II/III", "V"))
ordinal("fig4_mouse_PV_highest_IIIII_V", "Results: \"In mouse, PV-IR cell counts were highest in layers II/III and V\" (Fig 4A PV bars)",
  r$m, r$t, sprintf("lower of II/III and V (%s) minus the highest other layer (%s)", r$lo, r$hi))
r <- top2(get4("PV"), hw4("PV"), "Macaque", LAYERS, c("II/III", "IV"))
ordinal("fig4_macaque_PV_highest_IIIII_IV", "Results: \"In macaque, the highest PV cell counts were in layers II/III and IV\" (Fig 4B PV bars)",
  r$m, r$t, sprintf("lower of II/III and IV (%s) minus the highest other layer (%s)", r$lo, r$hi))
a <- min(f4("Macaque", "II/III", "PV"), f4("Macaque", "IV", "PV"))
ordinal("fig4_macaque_PV_much_lower_V", paste("Results: \"PV expression was much lower in layer V\" (Fig 4B; taken as below",
  "half of the lower of II/III and IV)"), a / 2 - f4("Macaque", "V", "PV"), h4("Macaque", "V", "PV") + h4("Macaque", "IV", "PV") / 2,
  "half the lower of II/III and IV minus layer V")
ordinal("fig4_mouse_IIIII_CR_gt_CB", "Results: \"In mouse layer II/III CR-IR neurons outnumbered CB-IR cells\" (Fig 4A)",
  f4("Mouse", "II/III", "CR") - f4("Mouse", "II/III", "CB"), h4("Mouse", "II/III", "CR") + h4("Mouse", "II/III", "CB"),
  "CR minus CB in II/III")
ordinal("fig4_mouse_V_CB_gt_CR", "Results: \"in layer V there were more CB-IR than CR-IR cells\" (Fig 4A)",
  f4("Mouse", "V", "CB") - f4("Mouse", "V", "CR"), h4("Mouse", "V", "CB") + h4("Mouse", "V", "CR"), "CB minus CR in V")
for (sp in c("Mouse", "Macaque")) {
  r <- top2(get4("CR"), hw4("CR"), sp, LAYERS, "II/III")
  ordinal(sprintf("fig4_%s_CR_highest_IIIII", tolower(sp)),
    sprintf("Results: \"the highest CR-IR proportion [in] layer II/III\" in both species (Fig 4, %s CR bars)", sp),
    r$m, r$t, sprintf("II/III minus the highest other layer (%s)", r$hi))
}
COEXP4 <- c("PV+CB", "CB+CR", "CR+PV", "CB+CR+PV")
sum4 <- function(sp, layers, cls) {
  g <- expand.grid(c = cls, L = layers, stringsAsFactors = FALSE)      # layer-major order, classes within
  ssum(mapply(function(L, c) f4(sp, L, c), g$L, g$c), mapply(function(L, c) h4(sp, L, c), g$L, g$c), g$c)
}
for (z in list(list("Mouse", c("II/III", "IV", "V"), "\"In mouse, coexpressing cells ... were mostly located in layers II/III to V\" (Fig 4A)"),
               list("Macaque", "II/III", "\"In macaque, the small number of coexpressing cells ... were mostly located in layer II/III\" (Fig 4B)"))) {
  sp <- z[[1]]; inside <- z[[2]]
  tot <- sum4(sp, LAYERS, COEXP4); ins <- sum4(sp, inside, COEXP4)
  ordinal(sprintf("fig4_%s_coexp_mostly_%s", tolower(sp), paste(gsub("/", "", inside), collapse = "_")), paste0("Results: ", z[[3]]),
    ins$s / tot$s - 0.5, tot$t / tot$s, sprintf("share of the coexpressing bars in %s = %s of %s (taken as mostly = more than half)",
      paste(inside, collapse = ", "), g4(ins$s), g4(tot$s)))
}
for (z in list(list("Mouse", c("II/III", "V")), list("Macaque", c("II/III", "IV")))) {
  sp <- z[[1]]; pick <- z[[2]]
  tot <- lapply(stats::setNames(LAYERS, LAYERS), function(L) sum4(sp, L, c("PV", "CB", "CR", COEXP4)))
  ts <- sapply(tot, function(q) unname(q$s))
  others <- LAYERS[!LAYERS %in% pick]
  lo <- pick[which.min(ts[pick])]; hi <- others[which.max(ts[others])]
  ordinal(sprintf("fig4_%s_total_highest_%s", tolower(sp), paste(gsub("/", "", pick), collapse = "_")),
    sprintf("Discussion: highest counts in layers %s in the %s (Fig 4; all classes summed per layer)", paste(pick, collapse = " and "),
      tolower(sp)), unname(ts[lo] - ts[hi]), tot[[lo]]$t + tot[[hi]]$t,
    sprintf("lower of the two layer totals (%s) minus the highest other layer (%s)", lo, hi))
}
for (z in list(c("Mouse", "V"), c("Macaque", "IV"))) {
  r <- top2(get4("PV"), hw4("PV"), z[1], LAYERS, z[2])
  ordinal(sprintf("fig4_%s_PV_max_%s", tolower(z[1]), z[2]),
    sprintf("Discussion: \"shift of highest PV expression in layer V in mouse to layer IV in macaque\" (Fig 4, %s)", z[1]),
    r$m, r$t, sprintf("%s minus the highest other layer (%s)", z[2], r$hi))
}
## Figure 5 (species stacks; layer I left out as in the text)
seq_margin <- function(st, c, layers, increasing) {
  vals <- sapply(layers, function(L) f5(st, L, c)); hws <- sapply(layers, function(L) h5(st, L, c))
  n <- length(vals)
  steps <- if (increasing) vals[-1] - vals[-n] else vals[-n] - vals[-1]
  tols <- hws[-n] + hws[-1]
  i <- which.min(steps)
  list(m = unname(steps[i]), t = unname(tols[i]), w = sprintf("%s to %s", layers[i], layers[i + 1]))
}
r <- seq_margin("Mouse", "PV", DEEP, TRUE)
ordinal("fig5_mouse_PV_increases_with_depth", "Results: \"the percentage of PV-IR cells increased with laminar depth in mouse\" (Fig 5A; II/III to VI)",
  r$m, r$t, sprintf("smallest step (%s); layer I left out (no proportional conclusions from layer I)", r$w))
r <- top2(function(sp, L) f5(sp, L, "PV"), function(sp, L) h5(sp, L, "PV"), "Macaque", DEEP, "IV")
ordinal("fig5_macaque_PV_highest_IV", "Results: \"the highest percentage of PV-cells in layer IV\" in macaque (Fig 5B)",
  r$m, r$t, sprintf("IV minus the highest other layer (%s); layer I left out", r$hi))
for (sp in c("Mouse", "Macaque")) {
  r <- seq_margin(sp, "CR", DEEP, FALSE)
  ordinal(sprintf("fig5_%s_CR_decreases_with_depth", tolower(sp)),
    sprintf("Results: CR-IR \"proportion decreases with laminar depth in both mouse and macaque\" (Fig 5, %s; II/III to VI)", sp),
    r$m, r$t, sprintf("smallest decrease (%s); layer I left out", r$w))
}
vals <- sapply(DEEP, function(L) f5("Macaque", L, "CR"))
oth <- DEEP[DEEP != "IV"]; hi <- oth[which.min(vals[oth])]
ordinal("fig5_macaque_CR_lowest_IV", paste("Results: \"The opposite held for CR-IR cells\" read as macaque CR lowest in layer IV,",
  "where PV is highest (Fig 5B)"), unname(vals[hi] - vals["IV"]), h5("Macaque", hi, "CR") + h5("Macaque", "IV", "CR"),
  sprintf("lowest other layer (%s) minus IV; layer I left out", hi))
for (sp in c("Mouse", "Macaque")) {
  rng <- sapply(c("PV", "CB", "CR"), function(c) { vv <- sapply(DEEP, function(L) f5(sp, L, c)); max(vv) - min(vv) })
  rtol <- sapply(c("PV", "CB", "CR"), function(c) 2 * max(sapply(DEEP, function(L) h5(sp, L, c))))
  other <- c("PV", "CR")[which.min(rng[c("PV", "CR")])]
  ordinal(sprintf("fig5_%s_CB_stable", tolower(sp)), sprintf(paste("Results: \"The fraction of CB-IR cells was relatively stable",
    "across the layers\" (Fig 5, %s; range over II/III to VI smaller than for PV and CR)"), sp),
    unname(rng[other] - rng["CB"]), unname(rtol[other] + rtol["CB"]),
    sprintf("range CB %s, PV %s, CR %s", g4(rng[["CB"]]), g4(rng[["PV"]]), g4(rng[["CR"]])))
}
## Figure 6 (species profiles)
ks_of <- function(p) sort(unique(as.integer(fig$F6$vertex_k[fig$F6$profile_as_printed == p])))
lpos  <- function(p, k) F6r(p, "PV", k)$layer_position
span <- function(p, layer) {                    # vertices inside a layer span, with the enclosing boundary ticks
  ks <- ks_of(p)
  ks[sapply(ks, function(k) { lp <- lpos(p, k)
    lp == layer || (startsWith(lp, "on the ") &&
      layer %in% strsplit(sub("^on the (.*) boundary tick$", "\\1", lp), "|", fixed = TRUE)[[1]]) })]
}
peak_in <- function(p, c, inside) {             # highest vertex inside minus the highest outside (first on ties)
  ks <- ks_of(p)
  vin <- sapply(inside, function(k) f6(p, c, k)); kin <- inside[!is.na(vin)]; vin <- vin[!is.na(vin)]
  out <- ks[!ks %in% inside]
  vout <- sapply(out, function(k) f6(p, c, k)); kout <- out[!is.na(vout)]; vout <- vout[!is.na(vout)]
  ka <- kin[which.max(vin)]; kb <- kout[which.max(vout)]
  list(m = max(vin) - max(vout), t = h6(p, c, ka) + h6(p, c, kb), ka = ka, kb = kb)
}
for (sp in c("Mouse", "Macaque")) {
  r <- peak_in(sp, "CR", span(sp, "II/III"))
  ordinal(sprintf("fig6_%s_CR_peak_IIIII", tolower(sp)), sprintf("Results: CR \"with a prominent peak in layer II/III (Fig. 6)\" (%s profile)", sp),
    r$m, r$t, sprintf("highest CR vertex in II/III (k = %d) minus the highest elsewhere (k = %d)", r$ka, r$kb))
}
ks <- ks_of("Mouse")
insV <- ks[sapply(ks, function(k) lpos("Mouse", k) %in% c("V", "on the IV|V boundary tick"))]
for (c in c("PV", "CB")) {
  r <- peak_in("Mouse", c, insV)
  ordinal(sprintf("fig6_mouse_%s_peak_V_near_IV", c),
    sprintf("Results: mouse PV and CB distributions \"peaked in layer V, close to the boundary with layer IV\" (Fig 6A, %s)", c),
    r$m, r$t, sprintf("highest %s vertex in V or on the IV|V tick (k = %d) minus the highest elsewhere (k = %d)", c, r$ka, r$kb))
}
both <- Filter(function(k) !is.na(f6("Macaque", "PV", k)) && !is.na(f6("Macaque", "CB", k)), 0:20)
xs <- sapply(both, function(k) f6("Macaque", "PV", k)); ys <- sapply(both, function(k) f6("Macaque", "CB", k))
mx <- 0; my <- 0
for (i in seq_along(xs)) { mx <- mx + xs[i]; my <- my + ys[i] }
mx <- mx / length(xs); my <- my / length(ys)
sxy <- 0; sxx <- 0; syy <- 0
for (i in seq_along(xs)) {
  sxy <- sxy + (xs[i] - mx) * (ys[i] - my); sxx <- sxx + (xs[i] - mx) * (xs[i] - mx); syy <- syy + (ys[i] - my) * (ys[i] - my)
}
rr <- sxy / sqrt(sxx * syy)
ordinal("fig6_macaque_PV_CB_anticorrelated", paste("Results: \"an anticorrelation between the density of PV-IR and CB-IR",
  "populations across the layers (Fig. 6B, C)\" (macaque profile)"), -rr, 0,
  sprintf(paste("Pearson r of the PV and CB vertex values = %s over %d vertices read for both (plotted means, not the",
    "per-section correlation of the text)"), sprintf("%.2f", rr), length(both)))
local_peak <- function(p, c, k) {
  nb <- c(k - 1, k + 1); nv <- sapply(nb, function(q) f6(p, c, q)); nb <- nb[!is.na(nv)]; nv <- nv[!is.na(nv)]
  b <- nb[which.max(nv)]
  list(m = f6(p, c, k) - f6(p, c, b), t = h6(p, c, k) + h6(p, c, b), b = b)
}
for (z in list(list("PV", 9, "at the II/III|IV boundary", "PV \"peaked at the boundary between layer II/III and layer IV (IVa)\""),
               list("PV", 19, "in layer VI", "PV peaked \"in layer VI\""),
               list("CB", 4, "in upper layer II/III", "CB \"peaked in upper layer II/III\""),
               list("CB", 11, "in layer IV", "CB \"had a second, shallower peak in layer IV (a/b)\""),
               list("CB", 17, "in layer V", "CB \"peaked again in layer V\""))) {
  r <- local_peak("Macaque", z[[1]], z[[2]])
  ordinal(sprintf("fig6_macaque_%s_peak_k%02d", z[[1]], z[[2]]), sprintf("Results: macaque %s (Fig 6B; vertex %d, %s, %s)", z[[4]],
    z[[2]], z[[3]], lpos("Macaque", z[[2]])), r$m, r$t, sprintf("vertex %d minus its higher neighbour (k = %d)", z[[2]], r$b))
}
lowIV <- 13:16; outn <- c(12, 17)
vin <- sapply(lowIV, function(k) f6("Macaque", "PV", k)); vout <- sapply(outn, function(k) f6("Macaque", "PV", k))
ka <- lowIV[which.max(vin)]; kb <- outn[which.max(vout)]
ordinal("fig6_macaque_PV_peak_lower_IV", "Results: macaque PV peaked \"in lower layer IV (layer IVc)\" (Fig 6B; vertices 13-16 = lower half of IV)",
  max(vin) - f6("Macaque", "PV", kb), h6("Macaque", "PV", ka) + h6("Macaque", "PV", kb),
  sprintf("highest of vertices 13-16 (k = %d) minus the higher outside neighbour (k = %d)", ka, kb))
ordinal("fig6_macaque_CB_IV_peak_shallower", "Results: the macaque CB peak in layer IV is \"shallower\" than the II/III peak (Fig 6B, vertices 11 and 4)",
  f6("Macaque", "CB", 4) - f6("Macaque", "CB", 11), h6("Macaque", "CB", 4) + h6("Macaque", "CB", 11), "vertex 4 minus vertex 11")
add("fig6_total_unimodal_IIIII", paste("Results: \"The total number of cells expressing the labeled CBPs ... largely unimodal",
  "distribution peaking in layer II/III\" (Fig 6)"), NA_real_, 1, NA_real_, "not_evaluable",
  "the total includes the coexpression lines, which were not read; several PV and CB vertices are hidden")
## Figure 7C
vals <- sapply(LAYERS, function(L) f7("C", "CB", "Macaque", L))
oth <- LAYERS[LAYERS != "IV"]; hi <- oth[which.min(vals[oth])]
ordinal("fig7_macaque_CB_smallest_IV", "Results: \"In the monkey, CB-IR cell bodies had a particularly small size in layer IV\" (Fig 7C)",
  unname(vals[hi] - vals["IV"]), h7("C", "CB", "Macaque", hi) + h7("C", "CB", "Macaque", "IV"),
  sprintf("smallest other layer (%s) minus IV, um", hi))
## Figure 3 comparison
pm <- S3("Mouse", c("PV", "PV+CB", "CR+PV", "CB+CR+PV")); pq <- S3("Macaque", c("PV", "PV+CB", "CR+PV", "CB+CR+PV"))
ordinal("fig3_PV_higher_in_monkey", "Results: \"a higher count for PV ... in monkey, as compared with mouse\" (Fig 3; PV+ any = PV and its coexpressing slices)",
  pq$s - pm$s, pq$t + pm$t, "macaque minus mouse PV+ (any), percent")
cm <- S3("Mouse", c("CR", "CB+CR", "CR+PV", "CB+CR+PV")); cq <- S3("Macaque", c("CR", "CB+CR", "CR+PV", "CB+CR+PV"))
ordinal("fig3_CR_lower_in_monkey", "Results: \"... complemented by a lower CR count in monkey, as compared with mouse\" (Fig 3; CR+ any)",
  cm$s - cq$s, cm$t + cq$t, "mouse minus macaque CR+ (any), percent")

internal_check <- do.call(rbind, tc)
write.csv(internal_check, file.path(check_dir, paste0(item_name, "_internal_check.csv")), row.names = FALSE, na = "",
          fileEncoding = "UTF-8")
if (any(internal_check$status == "mismatch"))
  warning(sum(internal_check$status == "mismatch"), " internal check(s) did not pass -- values kept as printed and as read",
          call. = FALSE)
message(item_name, " internal check: ", paste(names(table(internal_check$status)), table(internal_check$status),
                                              sep = " = ", collapse = ", "))
