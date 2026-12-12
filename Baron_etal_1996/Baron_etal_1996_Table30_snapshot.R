# Baron, Stephan & Frahm (1996), Comparative Neurobiology in Chiroptera.
# One script per output: this copy writes ONLY <item_name>_snapshot.csv (item taken from its own file name);
# the shared extractor code is repeated in each Baron_etal_1996_<TableN>_snapshot.R.
# Frozen source transcription of the book's RAW (non-index) tables.
#
# The book's PDF text layer has a scrambled reading order and a per-page
# "staircase" typesetting in which a row's values sit one half-line above its
# species name, so line-based parsing is unreliable.  This script therefore
# works from word COORDINATES (pdftools::pdf_data): species names are the
# non-numeric tokens, data columns are recovered by clustering the right edges
# of the numeric tokens, and each value is attached to a species by a per-page
# vertical offset chosen to make the assignment injective.
#
# REGRESSION GUARD: Tables 10 and 32 already have frozen snapshots produced by
# the earlier Python extractor.  This script re-derives both and stops unless
# every species string and every printed value is reproduced exactly, so the
# other tables are transcribed by a method that is checked against known-good
# output.  Run it with Rscript, or open in RStudio and Source.
#
# Size-index, average-size-index and percentage tables are deliberately NOT
# transcribed: they are derived from these raw tables (see the book's own
# Table 1 key, PDF pp. 264-265).

## step 42: publisher sources are read through ONE helper (_helpers/source_files.R); see _REPO_BOUNDARY.md
if (!exists("evom1_source_file", mode = "function")) local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  d <- if (length(a)) dirname(normalizePath(sub("^--file=", "", a[1]), mustWork = FALSE)) else getwd()
  while (dirname(d) != d && !file.exists(file.path(d, "_helpers", "source_files.R"))) d <- dirname(d)
  h <- file.path(d, "_helpers", "source_files.R")
  if (file.exists(h)) source(h, local = FALSE) else {   # a lone folder without the repository: the file must sit beside the script
    nm <- function(paper, name) stop("PRIVATE SOURCE NOT MOUNTED: ", paper, "/", name, call. = FALSE)
    assign("evom1_source_file", function(paper, name, ..., must_exist = TRUE) {
      p <- file.path(getwd(), name, ...); if (file.exists(p) || !must_exist) p else nm(paper, name) }, envir = globalenv())
    assign("evom1_source_dir", function(paper, ..., must_exist = TRUE) nm(paper, file.path(...)), envir = globalenv())
    assign("evom1_source_list", function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE)
      list.files(getwd(), pattern = pattern, full.names = full.names, ignore.case = ignore.case), envir = globalenv())
  }
})
suppressPackageStartupMessages(library(pdftools))

.sp <- local({
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getActiveDocumentContext()$path
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, or open it in RStudio and click Source.", call. = FALSE)
})
HERE <- dirname(.sp)
item_name <- sub("_snapshot\\.R$", "", basename(.sp))   # Baron_etal_1996_<TableN>
PDF <- evom1_source_file("Baron_etal_1996", "baron_etal_1996 book Comparative Neurobiology.pdf")

# ---------------------------------------------------------------- OCR repairs
# Literal token repairs, each checked against the rendered page.  No biological
# value is inferred or recomputed; these restore what is visibly printed.
TOKEN_REPAIRS <- c("~1.4" = "21.4", "/\",2.6" = "72.6", "1O.7" = "10.7",
                   "I" = "1", "l" = "1", "O" = "0")
# Letterform confusions inside otherwise numeric tokens (l/I/i -> 1, O/o/Q/D -> 0,
# J -> 1).  Applied only to tokens that already contain a digit.
NUMLIKE <- "^[0-9lOIiQDoJ][0-9lOIiQDoJ.,]*$"

# Species-name letterform repairs.  The abbreviated taxon wording the book
# prints is deliberately kept; only OCR damage is corrected.
NAME_REPAIRS <- c(
  "Laviafrons" = "Lavia frons", "Nycteris macro tis" = "Nycteris macrotis",
  "CaroWa perspicillata" = "Carollia perspicillata",
  "Sturn ira lilium" = "Sturnira lilium", "Sturn ira ludovici" = "Sturnira ludovici",
  "Sturn ira tUdae" = "Sturnira tildae", "Uroderma bUobatum" = "Uroderma bilobatum",
  "Lionycteris spurreUi" = "Lionycteris spurrelli",
  "Tadarida pUcata pUcata" = "Tadarida plicata plicata",
  "Cyttarops alec to" = "Cyttarops alecto", "Pteropus alec to" = "Pteropus alecto",
  "EctophyUa macconnelli" = "Ectophylla macconnelli",
  "Artibeus cine reus" = "Artibeus cinereus",
  "Artibeus jamaicen;is" = "Artibeus jamaicensis",
  "Miniopterus in flatus" = "Miniopterus inflatus", "fa io" = "Ia io",
  "Tonatia schuld" = "Tonatia schulzi",
  "Cynopterus braehyotis" = "Cynopterus brachyotis",
  "Eonyeteris spelaea" = "Eonycteris spelaea",
  "Hipposideros bieolor" = "Hipposideros bicolor",
  "Noetilio leporinus" = "Noctilio leporinus",
  "Molossus trinitatis (" = "Molossus trinitatis",
  "Penthetor /ucasi (PTN)" = "Penthetor lucasi (PTN)",
  "Penthetor /ucasi" = "Penthetor lucasi",
  "Ametrida centuria" = "Ametrida centurio",
  "Tadarida leu eo stigma" = "Tadarida leucostigma")

HEAD_RE  <- "^(Table|For|Brains|Size|Average|A verage|>|<)"
BAD_NAME <- "\\((cont|cant)\\.?\\)|^n$|^[A-Z]{2,4}$|\\bmm\\b|%"

fix_tok <- function(x) {
  x <- ifelse(x %in% names(TOKEN_REPAIRS), TOKEN_REPAIRS[x], x)
  i <- grepl(NUMLIKE, x) & grepl("[lOIiQDoJ]", x) & grepl("[0-9]", x)
  x[i] <- chartr("lOIiQDoJ", "10110001", x[i])
  x
}
is_heading <- function(s) {
  L <- gsub("[^A-Za-z]", "", s)
  nchar(L) < 3 || identical(L, toupper(L)) || grepl(BAD_NAME, s) || grepl(HEAD_RE, s)
}
# A value printed as "71. 4" reaches the text layer as two adjacent tokens.
merge_split_numbers <- function(pg) {
  pg <- pg[order(pg$y, pg$x), ]
  isn <- grepl("^[0-9][0-9.,]*$", pg$text); drop <- rep(FALSE, nrow(pg)); i <- 1L
  while (i < nrow(pg)) {
    if (isn[i] && isn[i + 1L] && abs(pg$y[i + 1L] - pg$y[i]) <= 2 &&
        (pg$x[i + 1L] - (pg$x[i] + pg$width[i])) < 3 &&
        (grepl("\\.$", pg$text[i]) || grepl("^[.,]", pg$text[i + 1L]))) {
      pg$text[i] <- paste0(pg$text[i], pg$text[i + 1L])
      pg$width[i] <- pg$x[i + 1L] + pg$width[i + 1L] - pg$x[i]
      drop[i + 1L] <- TRUE; isn[i + 1L] <- FALSE; i <- i + 2L
    } else i <- i + 1L
  }
  pg[!drop, ]
}
# Single-linkage clustering of numeric right edges into `ncol` data columns.
# Small clusters (marginal notes outside the table block) are discarded.
split_cols <- function(v, ncol) {
  cl <- function(thr) { o <- order(v); s <- v[o]; lab <- integer(length(v))
                        lab[o] <- cumsum(c(TRUE, diff(s) > thr)); lab }
  for (thr in c(8, 6, 10, 5, 12, 4, 14, 16, 3, 18, 20, 24)) {
    lab <- cl(thr); tb <- table(lab)
    keep <- as.integer(names(tb)[tb >= max(3, 0.25 * median(tb))])
    if (length(keep) == ncol) {
      out <- rep(NA_integer_, length(v))
      for (j in seq_along(keep)) out[lab == keep[j]] <- j
      return(out)
    }
  }
  o <- order(v); s <- v[o]; g <- diff(s)
  cut <- sort(order(g, decreasing = TRUE)[seq_len(ncol - 1L)])
  lab <- integer(length(v)); lab[o] <- rep(seq_len(ncol), times = diff(c(0, cut, length(s)))); lab
}

extract_page <- function(pg, ncol, y_min, y_max = Inf) {
  Encoding(pg$text) <- "UTF-8"
  a <- pg$y[grepl("^Abbreviations", pg$text)]
  ymax <- min(c(if (length(a)) min(a) - 2 else Inf, y_max))
  pg <- pg[pg$y >= y_min & pg$y <= ymax, ]
  pg <- pg[order(pg$y, pg$x), ]
  pg$text <- fix_tok(pg$text); pg <- pg[nzchar(pg$text), ]
  pg <- merge_split_numbers(pg)
  # The column header "n  mm3  %  mm3  %  mm3  %" is repeated at the top of every
  # page of Table 8, and the superscript 3 of each "mm3" reaches the text layer as
  # its own numeric token "3". Left in, those three tokens are clustered into the
  # mm3 columns and attached to the first species row of the page (2026-10-31:
  # seven species carried NET = VENT = REST = 3 mm3 -- Baron_etal_1996-E001..E007).
  # A numeral is a header token when a "mm" token sits on the same line.
  mm_y <- pg$y[pg$text == "mm"]
  if (length(mm_y)) {
    hdr_num <- grepl("^[0-9]$", pg$text) &
      vapply(pg$y, function(y) any(abs(y - mm_y) <= 6), logical(1))
    pg <- pg[!hdr_num, ]
  }
  isnum <- grepl("^[0-9][0-9.,]*$", pg$text)
  nm <- pg[!isnum, ]; recs <- character(0); recy <- numeric(0)
  if (nrow(nm)) {
    g <- cumsum(c(TRUE, diff(nm$y) > 3))
    for (k in unique(g)) {
      L <- nm[g == k, ]; L <- L[order(L$x), ]
      s <- gsub("\\s+", " ", trimws(paste(L$text, collapse = " ")))
      if (is_heading(s)) next
      recs <- c(recs, s); recy <- c(recy, max(L$y))
    }
  }
  num <- pg[isnum, ]
  if (!length(recs) || !nrow(num)) return(NULL)
  lab <- split_cols(num$x + num$width, ncol)
  num <- num[!is.na(lab), ]; lab <- lab[!is.na(lab)]
  list(names = recs, y = recy,
       cols = lapply(seq_len(ncol), function(j) { t <- num[lab == j, ]; t[order(t$y, t$x), ] }))
}

assemble <- function(dat, pages, ncol, colnames_, y_min_first, y_max = Inf) {
  out <- NULL
  for (i in seq_along(pages)) {
    r <- extract_page(dat[[pages[i]]], ncol, if (i == 1L) y_min_first else 80, y_max)
    if (is.null(r)) next
    ns <- length(r$names); ny <- r$y
    score <- vapply(0:14, function(dl) sum(vapply(r$cols, function(t) {
      if (!nrow(t)) return(0L)
      idx <- vapply(t$y + dl, function(yy) which.min(abs(ny - yy)), 1L)
      length(unique(idx)) - 2L * sum(duplicated(idx))
    }, 1L)), 1L)
    dl <- (0:14)[which.max(score)]
    m <- as.data.frame(matrix(NA_character_, ns, ncol), stringsAsFactors = FALSE)
    names(m) <- colnames_
    for (j in seq_len(ncol)) {
      t <- r$cols[[j]]; if (!nrow(t)) next
      idx <- vapply(t$y + dl, function(yy) which.min(abs(ny - yy)), 1L)
      keep <- !duplicated(idx); m[idx[keep], j] <- t$text[keep]
    }
    nmv <- r$names
    nmv <- ifelse(nmv %in% names(NAME_REPAIRS), NAME_REPAIRS[nmv], nmv)
    out <- rbind(out, cbind(source_pdf_page = pages[i], species_printed = nmv, m,
                            stringsAsFactors = FALSE))
  }
  out <- out[rowSums(!is.na(out[, colnames_, drop = FALSE])) > 0, ]
  cbind(species_row = seq_len(nrow(out)), out, stringsAsFactors = FALSE)
}

# ------------------------------------------------------- table specifications
# pages / number of data columns / column names / first-page y cut / optional
# y cut where a later table starts on the same page.  Expected row counts are
# the species counts printed in the book's own Table 1 key.
SPECS <- list(
  Table8  = list(pages = 46:53,   cols = c("n","NET_mm3","NET_pct","VENT_mm3","VENT_pct","REST_mm3","REST_pct"), y1 = 142, N = 272),
  Table13 = list(pages = 74:78,   cols = c("TR","TSO","FUN","FGR","FCM","FCE"), y1 = 136, N = 150),
  Table16 = list(pages = 86:90,   cols = c("motX","motXII","REL","INO","PRP"), y1 = 134, N = 150),
  Table19 = list(pages = 98:102,  cols = c("VC","VM","VI","VL","VS"), y1 = 135, N = 150),
  Table22 = list(pages = 110:114, cols = c("AUD","CON","DCO","VCO","OLS"), y1 = 138, N = 150),
  Table25 = list(pages = 122:126, cols = c("MES","MTG","MTC","INC","SUC"), y1 = 135, N = 150),
  Table28 = list(pages = 134,     cols = c("CER","TCN","MCN","ICN","LCN"), y1 = 112, N = 18),
  Table30 = list(pages = 136,     cols = c("NLL","CGM","CGL","GLD","GLV"), y1 = 124, N = 19),
  Table36 = list(pages = 159,     cols = c("TOT","TOT_minus_BOL","ALLO_minus_BOL","NEO","ALLO","PAL_plus_BOL","SCH","HIP","CING"), y1 = 122, y2 = 293, N = 14),
  Table39 = list(pages = 161,     cols = c("TOT","NEO","ALLO","SEMI","SCH","BIC"), y1 = 98, y2 = 206, N = 6),
  Table42 = list(pages = 162,     cols = c("SEMI","PRPI","TOL","PSD","PAM"), y1 = 97, y2 = 204, N = 6),
  Table45 = list(pages = 163,     cols = c("BIC","RB","TT","CA","FD"), y1 = 99, y2 = 207, N = 6),
  Table48 = list(pages = 164,     cols = c("TOT","NEO","VIS","PRC","PRF","FRL","ALLO"), y1 = 100, y2 = 341, N = 15),
  # Table 51 prints two stacked blocks for the same six species.
  Table51 = list(pages = 166,     cols = c("BoW_g","BrW_mg","OBL","MES","CER","DIE","TEL"), y1 = 120, y2 = 200, N = 6,
                 block2 = list(cols = c("MOB","PAL_AMY","SEP","STR","HIP","SCH","NEO"), y1 = 205, y2 = 298))
)

message("Reading word coordinates from the PDF ...")
dat <- pdf_data(PDF, font_info = FALSE)
stopifnot(length(dat) == 170L)

# ------------------------------------------------------------ regression guard
# The frozen snapshots were later re-laid-out to mirror the printed page: the
# book's family/subfamily headings were inserted as their own rows
# (is_header = "TRUE") and species names were indented. The extractor emits
# species rows only, so compare against the species rows of the frozen copy.
# (Before this, Table10 compared 272 re-derived rows with 309 = 272 + 37 headers.)
is_header_row <- function(x) {
  if (is.null(x)) return(logical(0))
  x <- toupper(trimws(as.character(x)))   # read.csv types "TRUE"/"" as logical
  !is.na(x) & x == "TRUE"
}
read_frozen <- function(item) {
  read.csv(file.path(HERE, paste0("Baron_etal_1996_", item, "_snapshot.csv")),
           check.names = FALSE, stringsAsFactors = FALSE)
}
read_frozen_species_rows <- function(item) {
  old <- read_frozen(item)
  if (!is.null(old$is_header)) old <- old[!is_header_row(old$is_header), , drop = FALSE]
  old
}
guard <- function(item, pages, cols, y1) {
  old <- read_frozen_species_rows(item)
  new <- assemble(dat, pages, length(cols), cols, y1)
  if (nrow(new) != nrow(old)) stop(item, ": ", nrow(new), " rows re-derived, frozen snapshot has ", nrow(old))
  bad <- sum(iconv(trimws(old$species_printed), "UTF-8", "UTF-8") != new$species_printed, na.rm = TRUE)
  for (v in cols) {
    a <- suppressWarnings(as.numeric(old[[v]])); b <- suppressWarnings(as.numeric(new[[v]]))
    bad <- bad + sum(!(is.na(a) & is.na(b)) & (is.na(a) != is.na(b) | abs(a - b) > 1e-9))
  }
  if (bad) stop(item, ": ", bad, " cells differ from the frozen snapshot")
  message("  regression OK: ", item, " reproduced exactly (", nrow(new), " rows)")
}
message("Checking the extractor against the two frozen snapshots ...")
guard("Table10", 56:63, c("n","OBL","MES","CER","DIE","TEL"), 128)
guard("Table32", 138:145, c("MOB","PAL","STR","SEP","AMY","HIP","SCH","NEO"), 138)

# ------------------------------------------------------------------- write out
for (item in sub("^Baron_etal_1996_", "", item_name)) {   # this script writes only its own snapshot
  s <- SPECS[[item]]
  y2 <- if (is.null(s$y2)) Inf else s$y2
  df <- assemble(dat, s$pages, length(s$cols), s$cols, s$y1, y2)
  if (!is.null(s$block2)) {
    b <- s$block2
    df2 <- assemble(dat, s$pages, length(b$cols), b$cols, b$y1, b$y2)
    # Block 2 repeats the species without the book's collection-code suffix,
    # so the blocks are matched on genus + epithet only.
    binom <- function(x) tolower(sub("^(\\S+\\s+\\S+).*$", "\\1", x))
    if (nrow(df) != nrow(df2) || !identical(binom(df$species_printed), binom(df2$species_printed)))
      stop(item, ": the two printed blocks do not agree on species")
    df <- cbind(df, df2[, b$cols, drop = FALSE])
  }
  if (nrow(df) != s$N)
    stop(item, ": ", nrow(df), " rows extracted, the book's Table 1 key gives N = ", s$N)
  out <- file.path(HERE, paste0("Baron_etal_1996_", item, "_snapshot.csv"))
  # This frozen single-page source grid keeps the printed caption, notes and columns.
  # Verify the PDF extraction against its species cells, without replacing that grid.
  if (item == "Table30") {
    if (!file.exists(out)) stop(item, ": frozen source-grid snapshot is missing")
    old <- read.csv(out, header=FALSE, check.names=FALSE, stringsAsFactors=FALSE,
                    colClasses="character", na.strings="", fileEncoding="UTF-8")
    is_species <- !is.na(old[[2]]) & grepl("^[0-9]+(?:\\.[0-9]+)?$", trimws(old[[2]]))
    old <- old[is_species, , drop=FALSE]
    if (nrow(old) != nrow(df)) stop(item, ": source-grid species count differs from extraction")
    if (!identical(trimws(old[[1]]), trimws(df$species_printed)))
      stop(item, ": source-grid species labels differ from extraction")
    for (j in seq_along(s$cols)) {
      a <- as.numeric(old[[j+1L]]); b <- as.numeric(df[[s$cols[j]]])
      if (any(is.na(a) != is.na(b) | (!is.na(a) & !is.na(b) & abs(a-b)>1e-9)))
        stop(item, ": source-grid values differ in ", s$cols[j])
    }
    message("  source-grid regression OK: ", item)
    next
  }
  # A frozen snapshot that already carries the printed section headings
  # (is_header column) is the hand-checked, page-faithful copy: never overwrite
  # it with the header-less extraction. Verify the extraction reproduces its
  # species rows instead, and leave the file untouched.
  if (file.exists(out) && !is.null(read_frozen(item)$is_header)) {
    old <- read_frozen_species_rows(item)
    if (nrow(old) != nrow(df))
      stop(item, ": ", nrow(df), " rows extracted, frozen snapshot has ", nrow(old), " species rows")
    bad <- sum(iconv(trimws(old$species_printed), "UTF-8", "UTF-8") != df$species_printed, na.rm = TRUE)
    for (v in intersect(names(df), names(old))) {
      if (v %in% c("species_row", "species_printed", "source_pdf_page", "is_header")) next
      a <- suppressWarnings(as.numeric(old[[v]])); b <- suppressWarnings(as.numeric(df[[v]]))
      bad <- bad + sum(!(is.na(a) & is.na(b)) & (is.na(a) != is.na(b) | abs(a - b) > 1e-9))
    }
    if (bad) stop(item, ": ", bad, " cells differ from the frozen snapshot (left untouched)")
    message(sprintf("  kept   %-42s %3d species rows (frozen copy with headers; extraction matches)",
                    basename(out), nrow(df)))
    next
  }
  write.csv(df, out, row.names = FALSE, na = "")
  message(sprintf("  wrote %-42s %3d rows, %d empty cells",
                  basename(out), nrow(df),
                  sum(is.na(df[, setdiff(names(df), c("species_row","source_pdf_page","species_printed"))]))))
}
message("Done. Tables 2, 5 and 35 are NOT transcribed - see the folder README.")
