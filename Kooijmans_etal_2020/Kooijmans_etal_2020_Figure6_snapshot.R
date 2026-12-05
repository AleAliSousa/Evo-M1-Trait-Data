## Kooijmans_etal_2020_Figure6_snapshot.R -- constructed snapshot of Figure 6 (depth profiles) from located pixels
##
## Kooijmans, R. N., Sierhuis, W., Self, M. W., & Roelfsema, P. R. (2020). A quantitative comparison of inhibitory
## interneuron size and distribution between mouse and macaque V1, using calcium-binding proteins. Cerebral Cortex
## Communications, 1(1), tgaa068. https://doi.org/10.1093/texcom/tgaa068 (open access, CC BY 4.0)
##
## Figure 6, PDF p. 8, native bitmap Im6 (2000 x 1952 px, kept as reference_tables/<item>_source.png).
## Pixels (zero-based, upper-left origin) located by Microsoft Copilot (AI assistant) on 2026-12-05:
##   reference_tables/<item>_axis_calibration.csv     labelled y ticks (two anchors per panel), y-axis line (vertex 0),
##                                                    right-end tick (vertex n), layer-boundary ticks, x-axis lines
##   reference_tables/<item>_digitization_points.csv  PV, CB and CR mean-line centres at every vertex (empty = hidden)
## Arithmetic: value = v0 + (y0 - y) x (v1 - v0) / (y0 - y1) with the two anchor ticks of the panel; vertex_position =
## k / n; layer_position = the layer label between the enclosing layer ticks (or the tick the vertex sits on).
## Not read: coexpression lines, SEM bands, panel C (see the README). Frozen guard: stops if an existing snapshot
## differs. R NOT RUN in the build session (2026-12-05): the committed snapshot was written by a Python mirror.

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
folder    <- dirname(.sp)
item_name <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))   # "Kooijmans_etal_2020_Figure6"
invisible(Sys.setlocale("LC_CTYPE", "en_US.UTF-8"))
rd <- function(suffix) utils::read.csv(file.path(folder, "reference_tables", paste0(item_name, suffix)),
  colClasses = "character", na.strings = character(), check.names = FALSE, fileEncoding = "UTF-8")
points <- rd("_digitization_points.csv")
cal    <- rd("_axis_calibration.csv")
num <- function(x) as.numeric(x)

PROFILES <- c("Mouse", "Mouse 1", "Mouse 2", "Macaque", "Monkey A", "Monkey R")
CLASSES  <- c("PV", "CB", "CR")
layer_position <- function(x, tx, tl) {
  on <- which(abs(x - tx) < 1)
  if (length(on)) return(sprintf("on the %s boundary tick", tl[on[1]]))
  i <- sum(tx < x)
  if (i == 0) sub("[|].*$", "", tl[1]) else sub("^.*[|]", "", tl[i])
}

fields <- c("record_id", "row_type", "panel", "profile_as_printed", "class_as_printed", "vertex_k", "n_intervals",
  "vertex_position", "layer_position", "fraction_read", "source_x_px", "source_y_px", "reading_halfwidth_fraction", "note")
rows <- list()
add <- function(...) {
  z <- stats::setNames(as.list(rep("", length(fields))), fields)
  v <- list(...)
  for (k in names(v)) z[[k]] <- v[[k]]
  rows[[length(rows) + 1L]] <<- z
}
add(row_type = "caption", profile_as_printed = paste("Figure 6. CBP laminar profile in mouse (A) and macaque (B) as",
  "function of cortical depth. C. Detail of CB-IR and PV-IR sublaminar profiles for layers II/III and IV in mouse and",
  "macaque. Lines represent averages, shaded areas\u2014standard error of the mean. The compared layer compartments (I,",
  "I/III, IV, V, and VI) are labeled for both species. For macaque, further borders are marked: the transition between",
  "layers II and III, as well as the subdivisions of layer IV (IVA, IVB, and IVC)."))
add(row_type = "units", profile_as_printed = paste("fraction_read: \"Fraction CBP-IR\" (y-axis label), linear axis;",
  "vertex_k = vertex index along the x-axis (0 = left end, n = right end; mouse n = 10, macaque n = 20), vertex_position",
  "= k / n; pixel coordinates zero-based from the upper-left corner of the native bitmap (2000 x 1952 px)."))
add(row_type = "method", profile_as_printed = paste("Constructed snapshot from the native 300-dpi bitmap (PDF p. 8, image",
  "Im6). The mean lines are straight segments between vertices at x0 + k (x_end - x0) / n (x0 = y-axis line, x_end =",
  "right-end tick; checked by intersecting adjacent segment fits); the four layer-boundary ticks fall on vertices. At",
  "each vertex the line centre was evaluated from robust straight-line fits of the stroke pixels on the adjacent",
  "segments (mean of both where both visible). Values from two labelled y ticks per panel. PV, CB and CR lines only;",
  "the coexpression lines, SEM bands and panel C (enlarged repeat of II/III-IV) were not read. Read by Microsoft",
  "Copilot (AI assistant), 2026-12-05."))
add(row_type = "error_bars", profile_as_printed = paste("Shaded bands = standard error of the mean (caption); not read",
  "(translucent, overlapping). reading_halfwidth_fraction = 1 px + half the difference of the two segment fits (1.5 px",
  "from one fit), in fraction units."))

for (p in PROFILES) {
  a <- cal[cal$profile_as_printed == p & cal$anchor == "tick" & cal$use == "anchor", , drop = FALSE]
  if (nrow(a) != 2L) stop("two anchor ticks expected for ", p, call. = FALSE)
  a <- a[order(num(a$value)), , drop = FALSE]
  v0 <- num(a$value[1]); y0 <- num(a$y_px[1]); v1 <- num(a$value[2]); y1 <- num(a$y_px[2])
  n <- as.integer(cal$value[cal$profile_as_printed == p & cal$anchor == "end_tick"])
  lt <- cal[cal$profile_as_printed == p & cal$anchor == "layer_tick", , drop = FALSE]
  lt <- lt[order(num(lt$x_px)), , drop = FALSE]
  tx <- num(lt$x_px); tl <- lt$label
  for (s in CLASSES) {
    b <- points[points$profile_as_printed == p & points$class_as_printed == s, , drop = FALSE]
    b <- b[order(num(b$vertex_k)), , drop = FALSE]
    if (nrow(b) != n + 1L) stop("expected ", n + 1L, " vertices for ", p, " ", s, call. = FALSE)
    for (i in seq_len(nrow(b))) {
      k <- as.integer(b$vertex_k[i])
      x <- num(b$x_px[i])
      if (!nzchar(b$y_px[i])) {
        add(row_type = "data", panel = b$panel[i], profile_as_printed = p, class_as_printed = s,
          vertex_k = as.character(k), n_intervals = as.character(n), vertex_position = sprintf("%.2f", k / n),
          layer_position = layer_position(x, tx, tl), source_x_px = b$x_px[i], note = b$basis[i])
        next
      }
      y <- num(b$y_px[i])
      add(row_type = "data", panel = b$panel[i], profile_as_printed = p, class_as_printed = s,
        vertex_k = as.character(k), n_intervals = as.character(n), vertex_position = sprintf("%.2f", k / n),
        layer_position = layer_position(x, tx, tl),
        fraction_read = sprintf("%.4f", v0 + (y0 - y) * (v1 - v0) / (y0 - y1)),
        source_x_px = b$x_px[i], source_y_px = b$y_px[i],
        reading_halfwidth_fraction = sprintf("%.4f", num(b$halfwidth_px[i]) * (v1 - v0) / (y0 - y1)),
        note = b$basis[i])
    }
  }
}

snapshot <- as.data.frame(do.call(rbind, lapply(rows, unlist)), stringsAsFactors = FALSE)
snapshot$record_id <- sprintf("r%04d", seq_len(nrow(snapshot)))
stopifnot(identical(names(snapshot), fields), nrow(snapshot) == 292L)
out <- file.path(folder, paste0(item_name, "_snapshot.csv")); tmp <- tempfile(fileext = ".csv")
utils::write.csv(snapshot, tmp, row.names = FALSE, na = "", fileEncoding = "UTF-8")
if (file.exists(out)) {
  if (!identical(readLines(out, warn = FALSE, encoding = "UTF-8"), readLines(tmp, warn = FALSE, encoding = "UTF-8")))
    stop("Frozen snapshot differs; review before replacing.", call. = FALSE)
  message("Frozen snapshot reproduced identically: ", basename(out))
} else {
  file.copy(tmp, out)
  message("Froze constructed snapshot: ", basename(out))
}
unlink(tmp)
