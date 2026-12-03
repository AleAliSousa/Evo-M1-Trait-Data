## Ascoli_etal_2007_database_snapshot.R -- NeuroMorpho.Org REST API -> frozen snapshot (Jacobs archive)
##
## Source: Ascoli, G. A., Donohue, D. E., & Halavi, M. (2007). NeuroMorpho.Org: A central resource
##         for neuronal morphologies. Journal of Neuroscience, 27(35), 9247-9251.
##         https://doi.org/10.1523/JNEUROSCI.2055-07.2007 -- the item is the database itself
##         (https://neuromorpho.org; RRID:SCR_002145), not a table of that paper.
## Scope : every reconstruction in the Jacobs archive (API query q=archive:Jacobs): all species,
##         regions and cell types, as served on the download date.
##
## Writes ONLY: Ascoli_etal_2007_database_snapshot.csv (UTF-8), one row per neuron:
##   - every field of the API neuron record under the API's own name; list fields (brain_region,
##     cell_type, experiment_condition, reference_pmid, reference_doi) are joined with " | " in API
##     order; the _links block is dropped;
##   - every field of the neuron's morphometry record (api/morphometry/id/<neuron_id>), prefixed
##     "morphometry_"; its neuron_id is checked against the neuron record and not repeated;
##   - morphometry_status: "ok", or "not available (HTTP 404)";
##   - snapshot_* provenance: the query, totalElements reported by the API, the download start
##     (UTC), the release typed in release_seen below, and the reply of api/health.
##   Values are kept as the API sends them (numbers written to 15 significant digits). Nothing is
##   recoded or dropped here; Ascoli_etal_2007_database.R does all interpretation.
##
## Frozen-file guard: an existing snapshot is never overwritten and, by default, never downloaded
## again (no network use in the sweep). With refresh <- TRUE the archive is downloaded again and
## compared with the frozen snapshot (snapshot_* columns ignored); a difference is written to
## Ascoli_etal_2007_database_snapshot_NEW.csv and the run stops for a curator decision.
##
## FIRST RUN (no snapshot yet): needs an internet connection; about one request per neuron (several
## thousand, roughly an hour with the pauses NeuroMorpho.Org asks API users to add). Run it on its own:
##   in R or RStudio:  source("<repo>/Ascoli_etal_2007/Ascoli_etal_2007_database_snapshot.R")  (asks first)
##   in Terminal:      Rscript Ascoli_etal_2007/Ascoli_etal_2007_database_snapshot.R --download
## Without --download, a non-interactive run (the sweep) stops with a message instead of downloading.
## An interrupted download resumes: finished morphometry requests are kept in R's user cache folder
## (tools::R_user_dir("EvoM1", "cache"), outside the repo) until the snapshot is written.
## If neuromorpho.org does not answer, set api_base to the documented alternative below and retry.
## Optional quick test: set test_n <- 5L below; it writes ..._snapshot_TEST.csv only (delete it after).
## File size (AGENTS.md, "File size and GitHub"): a file over size_limit_mib (25 MiB) is written to the
## OneDrive large-file folder instead of the repo, and <file>.OUTSIDE_REPO.txt is left here to say where.
## The Jacobs archive should give about 2 MiB (estimated from the 90-neuron reply), so this is a safeguard.
##
## Needs: R >= 4.1 and the package jsonlite.
##
## Written 2026-12-03 by Microsoft Copilot (AI assistant) from the NeuroMorpho.Org API reference
## (endpoints, 500-record page limit, record layout) and a saved API reply of 90 neurons
## (BallesterosYanez_etal_2006/reference_tables). R NOT RUN: NeuroMorpho.Org could not be reached
## from that session, so no snapshot was written there.

## SETTINGS ---------------------------------------------------------------------------
api_base     <- "https://neuromorpho.org/api"   # documented alternative: "http://cngpro.gmu.edu:8080/api"
api_query    <- "archive:Jacobs"    # scope of this item; another query is another item
page_size    <- 500L                # API maximum per page
pause_s      <- 0.3                 # seconds between requests
release_seen <- ""                  # optional: release shown on neuromorpho.org that day, e.g. "8.7.2"
refresh      <- FALSE               # TRUE = download again and compare with the frozen snapshot
test_n       <- NA_integer_         # e.g. 5L = fetch 5 neurons into ..._snapshot_TEST.csv only
size_limit_mib <- 25                # largest file kept in the repo (GitHub's browser limit); larger -> OneDrive

## 0. PATHS (no setwd) ------------------------------------------------------------
.sp <- local({
  for (f in rev(sys.frames())) {                                      # source("file.R")
    p <- f$ofile
    if (is.character(p) && length(p) == 1L && file.exists(p)) return(normalizePath(p))
  }
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)             # Rscript file.R
  if (length(a)) return(normalizePath(sub("^--file=", "", a[1])))
  if (requireNamespace("rstudioapi", quietly = TRUE) && rstudioapi::isAvailable()) {
    p <- rstudioapi::getSourceEditorContext()$path                    # RStudio editor
    if (nzchar(p)) return(normalizePath(p))
  }
  stop("Run with Rscript file.R, source() the file, or run it from the RStudio editor (save it first).",
       call. = FALSE)
})
folder     <- dirname(.sp)
item_name  <- sub("_snapshot$", "", tools::file_path_sans_ext(basename(.sp)))
snap_file  <- file.path(folder, paste0(item_name, "_snapshot.csv"))
cache_dir  <- tools::R_user_dir("EvoM1", which = "cache")            # outside the repo (not synced or committed)
cache_file <- file.path(cache_dir, paste0(item_name, "_download_cache.rds"))
repo_root  <- local({                                                  # repo root; NA if run as a lone folder
  d <- folder
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
})

## 0b. FILE SIZE (AGENTS.md, "File size and GitHub") ---------------------------------
## A file over size_limit_mib is not kept in the repo. It goes to the OneDrive large-file folder at
## Evo-M1-Trait-Data-large/<repo folder name>/<same path>, and <file>.OUTSIDE_REPO.txt in the repo
## records its location, size and SHA-256. The folder is found through EVOM1_LARGE (~/.Renviron),
## else beside Evo-M1-Trait-Data-restricted, two levels above this repo.
large_root <- function() {
  env <- Sys.getenv("EVOM1_LARGE", "")
  d <- if (nzchar(env)) path.expand(env) else if (is.na(repo_root)) NA_character_ else
    file.path(dirname(dirname(repo_root)), "Evo-M1-Trait-Data-large")
  if (!is.na(d) && dir.exists(d)) normalizePath(d) else NA_character_
}
outside_note <- function(path) paste0(path, ".OUTSIDE_REPO.txt")
repo_rel     <- function(path) substring(path, nchar(repo_root) + 2L)  # path inside the repo
outside_path <- function(path) {                                       # NA when there is nowhere to put it
  root <- large_root()
  if (is.na(root) || is.na(repo_root)) NA_character_ else file.path(root, basename(repo_root), repo_rel(path))
}
file_sha256 <- function(p) {
  if (requireNamespace("digest", quietly = TRUE)) return(digest::digest(file = p, algo = "sha256"))
  h <- tryCatch(system2("shasum", c("-a", "256", shQuote(p)), stdout = TRUE, stderr = FALSE),
                error = function(e) character(), warning = function(w) character())
  if (length(h) && grepl("^[0-9a-f]{64}", h[1])) substr(h[1], 1L, 64L) else "not computed (install digest)"
}
## The file at path, or its copy in the large-file folder when the repo holds only the note
locate <- function(path) {
  if (file.exists(path) || !file.exists(outside_note(path))) return(path)
  alt <- outside_path(path)
  if (is.na(alt) || !file.exists(alt))
    stop(basename(path), " is kept outside the repo (", basename(outside_note(path)), ") but is not in the ",
         "large-file folder. Set EVOM1_LARGE in ~/.Renviron to that folder.", call. = FALSE)
  alt
}
## Put a finished temporary file at path, or in the large-file folder when it is over the limit
place_file <- function(tmp, path, rebuild) {
  bytes <- file.size(tmp)
  note  <- outside_note(path)
  if (bytes <= size_limit_mib * 1024^2) {
    if (!file.copy(tmp, path, overwrite = TRUE)) stop("Could not write ", path, call. = FALSE)
    if (file.exists(note)) {
      unlink(note)
      message(basename(path), " is back in the repo; an older copy may remain in the large-file folder.")
    }
    return(invisible(path))
  }
  dest <- outside_path(path)
  if (is.na(dest))
    stop(basename(path), " would be ", round(bytes / 1024^2, 1), " MiB, over the ", size_limit_mib,
         " MiB kept in the repo, and no large-file folder was found. Create Evo-M1-Trait-Data-large beside ",
         "Evo-M1-Trait-Data-restricted in OneDrive, or set EVOM1_LARGE in ~/.Renviron, and run again. ",
         "Nothing was written.", call. = FALSE)
  dir.create(dirname(dest), recursive = TRUE, showWarnings = FALSE)
  if (!file.copy(tmp, dest, overwrite = TRUE)) stop("Could not write ", dest, call. = FALSE)
  if (file.exists(path)) unlink(path)
  writeLines(c(
    paste0(basename(path), " is kept outside Git because it is over ", size_limit_mib,
           " MiB (AGENTS.md, \"File size and GitHub\")."),
    paste0("location: Evo-M1-Trait-Data-large/", basename(repo_root), "/", repo_rel(path),
           " (owner's OneDrive; EVOM1_LARGE overrides)"),
    paste0("bytes: ", format(bytes, scientific = FALSE)),
    paste0("sha256: ", file_sha256(dest)),
    paste0("written: ", format(Sys.Date())),
    paste0("rebuild: ", rebuild)), note)
  message(basename(path), " is ", round(bytes / 1024^2, 1), " MiB, so it was written to the large-file folder (",
          dest, "); ", basename(note), " records it here.")
  invisible(dest)
}

if (!requireNamespace("jsonlite", quietly = TRUE))
  stop("The package jsonlite is needed: install.packages(\"jsonlite\")", call. = FALSE)
options(timeout = max(120, getOption("timeout")))

## 1. HELPERS -------------------------------------------------------------------------
## One GET. Returns list(ok = TRUE, value = <parsed JSON>) or list(ok = FALSE, msg = <reason>).
fetch_json <- function(url) {
  tmp <- tempfile(fileext = ".json")
  on.exit(unlink(tmp), add = TRUE)
  msgs <- character()
  status <- tryCatch(
    withCallingHandlers(
      utils::download.file(url, tmp, quiet = TRUE, mode = "wb"),
      warning = function(w) {
        msgs <<- c(msgs, conditionMessage(w))
        invokeRestart("muffleWarning")
      }),
    error = function(e) {
      msgs <<- c(msgs, conditionMessage(e))
      -1L
    })
  if (!isTRUE(status == 0) || !file.exists(tmp) || is.na(file.size(tmp)) || file.size(tmp) == 0)
    return(list(ok = FALSE, msg = paste(c(msgs, "no data"), collapse = "; ")))
  txt <- paste(readLines(tmp, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
  val <- tryCatch(jsonlite::fromJSON(txt, simplifyVector = FALSE), error = function(e) e)
  if (inherits(val, "error")) return(list(ok = FALSE, msg = paste("reply is not JSON:", conditionMessage(val))))
  list(ok = TRUE, value = val)
}

## GET with retries (not for HTTP 404, which is an answer: no such record)
get_json <- function(url, tries = 4L) {
  r <- list(ok = FALSE, msg = "not tried")
  for (k in seq_len(tries)) {
    r <- fetch_json(url)
    if (r$ok || grepl("404", r$msg, fixed = TRUE)) return(r)
    if (k < tries) Sys.sleep(pause_s * 10 * k)                         # back off 3, 6, 9 s
  }
  r
}

## API value -> one text cell: lists joined with " | ", numbers to 15 significant digits
as_text <- function(v) {
  v <- unlist(v, use.names = FALSE)
  if (is.null(v) || !length(v)) return(NA_character_)
  out <- vapply(v, function(x) {
    if (is.na(x)) "" else if (is.numeric(x)) sprintf("%.15g", as.double(x))
    else if (is.logical(x)) tolower(as.character(x)) else as.character(x)
  }, character(1), USE.NAMES = FALSE)
  paste(out, collapse = " | ")
}

## One record (named list) -> named character vector; _links dropped
flat_record <- function(rec, prefix = "") {
  rec <- rec[setdiff(names(rec), "_links")]
  if (!length(rec)) return(character())
  stats::setNames(vapply(rec, as_text, character(1), USE.NAMES = FALSE), paste0(prefix, names(rec)))
}

query_url <- function(page, size)
  sprintf("%s/neuron/select?q=%s&size=%d&page=%d&sort=neuron_id,asc",
          api_base, utils::URLencode(api_query), as.integer(size), as.integer(page))

morph_url <- function(rec) {
  href <- rec[["_links"]][["measurements"]][["href"]]
  if (is.null(href)) paste0(api_base, "/morphometry/id/", as_text(rec$neuron_id))
  else sub("^https?://[^/]+/api", api_base, href)
}

## Written through a temporary file, then placed by size (0b)
write_snap <- function(d, path, rebuild) {
  tmp <- tempfile(fileext = ".csv")
  on.exit(unlink(tmp), add = TRUE)
  utils::write.csv(d, tmp, row.names = FALSE, na = "", fileEncoding = "UTF-8")
  place_file(tmp, path, rebuild)
}

read_snap <- function(path)
  utils::read.csv(locate(path), colClasses = "character", na.strings = character(),
                  check.names = FALSE, fileEncoding = "UTF-8")

## 2. DOWNLOAD ------------------------------------------------------------------------
## Neuron records: all pages of the query (or the first n_max records for a test)
download_records <- function(n_max = NA_integer_) {
  size  <- if (is.na(n_max)) page_size else as.integer(n_max)
  first <- get_json(query_url(0L, size))
  if (!first$ok) stop("NeuroMorpho.Org API not reachable: ", first$msg, call. = FALSE)
  pg   <- first$value$page
  recs <- first$value[["_embedded"]][["neuronResources"]]
  if (is.null(pg$totalElements) || pg$totalElements == 0 || !length(recs))
    stop("The query ", api_query, " returned no neurons.", call. = FALSE)
  message("NeuroMorpho.Org: ", pg$totalElements, " neurons for ", api_query, ".")
  if (is.na(n_max) && pg$totalPages > 1) for (p in seq_len(pg$totalPages - 1)) {
    Sys.sleep(pause_s)
    r <- get_json(query_url(p, page_size))
    if (!r$ok) stop("Neuron page ", p, " failed: ", r$msg, call. = FALSE)
    recs <- c(recs, r$value[["_embedded"]][["neuronResources"]])
  }
  if (is.na(n_max) && length(recs) != pg$totalElements)
    stop("Downloaded ", length(recs), " neuron records; the API reported ", pg$totalElements, ".", call. = FALSE)
  if (!is.na(n_max)) recs <- utils::head(recs, n_max)
  list(recs = recs, total = pg$totalElements)
}

## Morphometry, one request per neuron; progress kept in the cache file (NULL = no cache)
download_morphometry <- function(recs, cache = NULL) {
  ids <- vapply(recs, function(r) as_text(r$neuron_id), character(1))
  cc  <- if (!is.null(cache) && file.exists(cache)) readRDS(cache) else NULL
  if (is.null(cc) || !identical(cc$query, api_query)) cc <- list(query = api_query, morph = list())
  if (length(cc$morph)) {                                              # retry earlier failures
    failed <- vapply(cc$morph, function(m) startsWith(m$status, "error"), logical(1))
    cc$morph <- cc$morph[!failed]
  }
  todo <- which(!ids %in% names(cc$morph))
  if (length(todo))
    message("Morphometry: ", length(todo), " requests (", length(ids) - length(todo), " already cached); about ",
            ceiling(length(todo) * (pause_s + 0.4) / 60), " min.")
  for (j in seq_along(todo)) {
    i <- todo[j]
    r <- get_json(morph_url(recs[[i]]))
    cc$morph[[ids[i]]] <- if (r$ok) list(status = "ok", value = r$value) else
      if (grepl("404", r$msg, fixed = TRUE)) list(status = "not available (HTTP 404)") else
        list(status = paste("error:", r$msg))
    if (j %% 100L == 0L || j == length(todo)) {
      if (!is.null(cache)) saveRDS(cc, cache)
      message("  ", j, " / ", length(todo))
    }
    Sys.sleep(pause_s)
  }
  cc$morph[ids]
}

## Records + morphometry -> snapshot data frame (all text), ordered by neuron_id
build_snapshot <- function(recs, morph, total, started) {
  ids <- vapply(recs, function(r) as_text(r$neuron_id), character(1))
  if (anyDuplicated(ids)) stop("Duplicated neuron_id in the download.", call. = FALSE)
  neu <- lapply(recs, flat_record)
  mor <- lapply(seq_along(recs), function(i) {
    m <- morph[[i]]
    if (is.null(m) || !identical(m$status, "ok")) return(character())
    v <- m$value
    if (!is.null(v$neuron_id) && !identical(as_text(v$neuron_id), ids[i]))
      stop("The morphometry reply for neuron ", ids[i], " carries neuron_id ", as_text(v$neuron_id), ".", call. = FALSE)
    v$neuron_id <- NULL
    v$neuron_name <- NULL
    flat_record(v, "morphometry_")
  })
  status <- vapply(morph, function(m) if (is.null(m)) "missing" else m$status, character(1))
  cols_n <- unique(unlist(lapply(neu, names), use.names = FALSE))
  cols_m <- unique(unlist(lapply(mor, names), use.names = FALSE))
  cells  <- lapply(seq_along(recs), function(i) {
    x <- c(neu[[i]], mor[[i]])
    c(unname(x[c(cols_n, cols_m)]), status[i])
  })
  snap <- as.data.frame(do.call(rbind, cells), stringsAsFactors = FALSE)
  names(snap) <- c(cols_n, cols_m, "morphometry_status")
  snap <- snap[order(as.numeric(snap$neuron_id)), , drop = FALSE]
  health <- get_json(paste0(api_base, "/health"), tries = 1L)
  hv <- if (health$ok) unlist(health$value) else NULL
  snap$snapshot_api_query <- paste0(sprintf("%s/neuron/select?q=%s&size=%d&sort=neuron_id,asc (all pages)",
                                            api_base, api_query, page_size),
                                    "; morphometry: ", api_base, "/morphometry/id/<neuron_id>")
  snap$snapshot_total_elements <- as_text(total)
  snap$snapshot_downloaded_utc <- format(started, "%Y-%m-%dT%H:%M:%SZ", tz = "UTC")
  snap$snapshot_release_seen   <- release_seen
  snap$snapshot_api_health     <- if (length(hv)) paste(names(hv), hv, sep = "=", collapse = "; ") else
    paste("no reply:", if (is.null(health$msg)) "" else health$msg)
  rownames(snap) <- NULL
  snap
}

## Columns compared by the frozen guard: everything except snapshot_* provenance
core_cols <- function(d) {
  d <- d[, !startsWith(names(d), "snapshot_"), drop = FALSE]
  d[] <- lapply(d, function(x) ifelse(is.na(x), "", x))
  d[order(as.numeric(d$neuron_id)), sort(names(d)), drop = FALSE]
}

## 3. RUN -----------------------------------------------------------------------------
have <- file.exists(snap_file) || file.exists(outside_note(snap_file))  # in the repo or the large-file folder

if (!is.na(test_n)) {                                                  # quick test only
  started   <- Sys.time()
  dl        <- download_records(test_n)
  snap      <- build_snapshot(dl$recs, download_morphometry(dl$recs), dl$total, started)
  test_file <- file.path(folder, paste0(item_name, "_snapshot_TEST.csv"))
  write_snap(snap, test_file, "test download of a few neurons; delete it")
  message("TEST: ", nrow(snap), " of ", dl$total, " neurons written to ", basename(test_file),
          ". Delete it and set test_n <- NA_integer_ for the real download.")
} else if (have && !isTRUE(refresh)) {                                 # frozen: no network use
  old <- read_snap(snap_file)
  message(basename(snap_file), ": unchanged (frozen) -- ", nrow(old), " neurons downloaded ",
          old$snapshot_downloaded_utc[1], "; not downloaded again (refresh <- TRUE compares with the live database).")
} else {
  ok <- "--download" %in% commandArgs(trailingOnly = TRUE)
  if (!ok && interactive())
    ok <- tolower(trimws(readline(paste0(
      if (have) "Download the archive again and compare it with the frozen snapshot"
      else "Download the Jacobs archive from NeuroMorpho.Org now",
      " (several thousand requests, about an hour)? [y/N] ")))) %in% c("y", "yes")
  if (!ok) stop(if (have) "Refresh not confirmed; the frozen snapshot is unchanged." else
    paste0("No snapshot yet. Download it by running this script on its own: source() it in R/RStudio ",
           "and answer y, or run  Rscript ", basename(.sp), " --download  (see the header)."), call. = FALSE)
  started <- Sys.time()
  dl  <- download_records()
  dir.create(cache_dir, recursive = TRUE, showWarnings = FALSE)
  mor <- download_morphometry(dl$recs, cache_file)
  bad <- vapply(mor, function(m) is.null(m) || startsWith(m$status, "error"), logical(1))
  if (any(bad))
    stop(sum(bad), " morphometry request(s) failed (first: neuron_id ", names(mor)[bad][1],
         "). Run the script again: finished requests are cached and only these are retried.", call. = FALSE)
  snap <- build_snapshot(dl$recs, mor, dl$total, started)
  n_ok <- sum(snap$morphometry_status == "ok")
  n_sp <- if ("species" %in% names(snap)) length(unique(snap$species)) else NA
  if (!have) {
    write_snap(snap, snap_file, paste("frozen download; it cannot be rebuilt (NeuroMorpho.Org changes between",
                                      "releases), so keep this copy"))
    unlink(cache_file)
    message("Wrote ", basename(snap_file), ": ", nrow(snap), " neurons, ", n_sp, " species; morphometry for ",
            n_ok, " (", nrow(snap) - n_ok, " without). Next: run ", item_name, ".R")
  } else {
    a <- core_cols(read_snap(snap_file))
    b <- core_cols(snap)
    same <- identical(names(a), names(b)) && identical(a$neuron_id, b$neuron_id) &&
            all(mapply(identical, a, b))
    unlink(cache_file)
    if (same) {
      message(basename(snap_file), ": unchanged (frozen) -- the live database gives the same ", nrow(b), " neurons and values.")
    } else {
      alt <- sub("\\.csv$", "_NEW.csv", snap_file)
      write_snap(snap, alt, "refresh comparison with the frozen snapshot; review it, then delete it")
      common <- intersect(a$neuron_id, b$neuron_id)
      cols_c <- intersect(names(a), names(b))
      key <- function(d) do.call(paste, c(d[match(common, d$neuron_id), cols_c, drop = FALSE], sep = "\r"))
      new_cols <- setdiff(names(b), names(a))
      gone_cols <- setdiff(names(a), names(b))
      stop(basename(snap_file), " differs from the live database: ", length(setdiff(b$neuron_id, a$neuron_id)),
           " neurons added, ", length(setdiff(a$neuron_id, b$neuron_id)), " removed, ",
           sum(key(a) != key(b)), " changed; fields added: ",
           if (length(new_cols)) paste(new_cols, collapse = ", ") else "none", "; fields gone: ",
           if (length(gone_cols)) paste(gone_cols, collapse = ", ") else "none",
           ". Review ", basename(alt), "; the frozen snapshot is unchanged.", call. = FALSE)
    }
  }
}
