## =============================================================================
## _helpers/source_files.R  --  resolve the PRIVATE source repository from this one
## =============================================================================
##
## Publisher-origin files (article and book PDFs, journal supplements, web captures, EBRAINS and
## Ecological Archives downloads) are not kept in this public repository. They live in the private
## repository **Evo-M1-Trait-Data-sources**, under the same `<paper folder>/<file>` relative paths
## (plain Git, no LFS). `_SOURCE_DISPOSITION/private_source_register.csv` lists every such file
## (path, bytes, sha256, tier). Frozen inputs that stay public (born-digital snapshots, registered
## supplements, open-repository deposits, the Nowak 1999 page transcriptions) are still in this tree.
##
## This file is the ONE sanctioned way for a public script to read the sources root
## (`_REPO_BOUNDARY.md`, invariant I2). The served route (`__compiled/`) and the apps never do.
##
##   source(file.path(base, "_helpers", "source_files.R"))
##   pdf <- evom1_source_file("Baron_etal_1996", "baron_etal_1996 book Comparative Neurobiology.pdf")
##
## Resolution order for `evom1_source_file(paper, name, ...)`:
##   1. the file in THIS public tree (so the same script runs before and after the move, and for the
##      frozen inputs that stay public);
##   2. the file in the sources root.
## Resolution order for the sources root:
##   1. the EVOM1_SOURCES environment variable (set it in ~/.Renviron);
##   2. the default side-by-side layout: <parent of this repo's parent>/Evo-M1-Trait-Data-sources;
##   3. a plain sibling of this repo.
## A candidate is accepted only if it holds the marker file `_SOURCES_ROOT.md`.
##
## If the file is in neither place the call stops with a message that BEGINS with exactly
##   PRIVATE SOURCE NOT MOUNTED: <paper>/<name>
## and `_run_all_scripts_v2.R` logs such a script as SKIPPED, not FAILED.
## =============================================================================

.evom1_sources_marker <- "_SOURCES_ROOT.md"
.evom1_sources_not_mounted <- "PRIVATE SOURCE NOT MOUNTED: "

## Directory this file was sourced from (NA when it was not sourced with source()).
.evom1_source_files_dir <- local({
  out <- NA_character_
  for (i in rev(seq_len(sys.nframe()))) {
    f <- tryCatch(get0("ofile", envir = sys.frame(i), inherits = FALSE), error = function(e) NULL)
    if (is.character(f) && length(f) == 1L && basename(f) == "source_files.R" && file.exists(f)) {
      out <- dirname(normalizePath(f)); break
    }
  }
  out
})

## Root of this public repository: the parent of `_helpers/` when sourced; otherwise the nearest
## ancestor of the working directory (or of the running script) that holds __ReadMe.xlsx.
evom1_public_root <- function() {
  if (!is.na(.evom1_source_files_dir) &&
      file.exists(file.path(dirname(.evom1_source_files_dir), "__ReadMe.xlsx")))
    return(dirname(.evom1_source_files_dir))
  d <- normalizePath(getwd(), mustWork = FALSE)
  a <- grep("^--file=", commandArgs(FALSE), value = TRUE)
  if (length(a)) {
    f <- sub("^--file=", "", a[1])
    if (file.exists(f)) d <- dirname(normalizePath(f))
  }
  while (dirname(d) != d && !file.exists(file.path(d, "__ReadMe.xlsx"))) d <- dirname(d)
  if (file.exists(file.path(d, "__ReadMe.xlsx"))) d else NA_character_
}

## The sources root, or NA (with a warning unless quiet) when it is not mounted.
evom1_sources <- function(quiet = FALSE) {
  is_src <- function(p) !is.na(p) && nzchar(p) && file.exists(file.path(p, .evom1_sources_marker))
  env <- Sys.getenv("EVOM1_SOURCES", "")
  if (nzchar(env)) {
    env <- path.expand(env)
    if (is_src(env)) return(normalizePath(env))
    if (!quiet) warning("EVOM1_SOURCES is set to '", env, "' but no ", .evom1_sources_marker, " is there.")
  }
  here <- evom1_public_root()
  if (!is.na(here)) {
    for (cand in c(file.path(dirname(dirname(here)), "Evo-M1-Trait-Data-sources"),
                   file.path(dirname(here), "Evo-M1-Trait-Data-sources"))) {
      if (is_src(cand)) return(normalizePath(cand))
    }
  }
  if (!quiet) warning("The private repo Evo-M1-Trait-Data-sources is not mounted; ",
                      "set EVOM1_SOURCES or clone it beside this one.")
  NA_character_
}

.evom1_not_mounted <- function(rel, root) {
  stop(.evom1_sources_not_mounted, rel, "\n",
       if (is.na(root))
         paste0("  The private repository Evo-M1-Trait-Data-sources is not reachable.\n",
                "  Set EVOM1_SOURCES=/path/to/Evo-M1-Trait-Data-sources (or add it to ~/.Renviron).")
       else paste0("  Not in the sources root either: ", file.path(root, rel)),
       call. = FALSE)
}

## Full path to a source file: the public tree first, then the sources root.
##   must_exist = TRUE  (default): stop with 'PRIVATE SOURCE NOT MOUNTED: <paper>/<name>' if neither has it.
##   must_exist = FALSE: never stops; returns the path that exists, else the public-tree path (which does
##                       not exist, so a caller's own file.exists() guard keeps working).
evom1_source_file <- function(paper, name, ..., must_exist = TRUE) {
  rel <- file.path(paper, name, ...)
  pub <- evom1_public_root()
  p_pub <- if (is.na(pub)) rel else file.path(pub, rel)
  if (file.exists(p_pub)) return(p_pub)
  root <- evom1_sources(quiet = TRUE)
  if (!is.na(root) && file.exists(file.path(root, rel))) return(file.path(root, rel))
  if (!must_exist) return(p_pub)
  .evom1_not_mounted(rel, root)
}

## A source DIRECTORY (a downloaded tree such as ebrains_downloads/). The sources root first when it
## holds the directory, else the public tree. Use only for a directory whose files all moved together.
##   must_exist = FALSE: never stops; when neither place has the directory it returns the sources-root path
##   if the root is mounted (so a downloader creates the tree there), else the public path.
evom1_source_dir <- function(paper, ..., must_exist = TRUE) {
  rel <- file.path(paper, ...)
  root <- evom1_sources(quiet = TRUE)
  if (!is.na(root) && dir.exists(file.path(root, rel))) return(file.path(root, rel))
  pub <- evom1_public_root()
  p_pub <- if (is.na(pub)) rel else file.path(pub, rel)
  if (dir.exists(p_pub)) return(p_pub)
  if (!must_exist) return(if (!is.na(root)) file.path(root, rel) else p_pub)   # a downloader writes into the sources root
  .evom1_not_mounted(rel, root)
}

## list.files() over both places: the union of the public folder and the sources-root folder
## (a name present in both is listed once, the public one). Same arguments as list.files(), plus
## must_exist = TRUE: stop with 'PRIVATE SOURCE NOT MOUNTED: <paper>/<files matching pattern>' when nothing matches.
evom1_source_list <- function(paper, ..., pattern = NULL, full.names = FALSE, ignore.case = FALSE, must_exist = FALSE) {
  rel <- file.path(paper, ...)
  pub <- evom1_public_root()
  roots <- c(if (!is.na(pub)) pub, evom1_sources(quiet = TRUE))
  out <- character(); seen <- character()
  for (r in roots) {
    d <- file.path(r, rel)
    if (!dir.exists(d)) next
    f <- list.files(d, pattern = pattern, full.names = FALSE, ignore.case = ignore.case)
    f <- f[!(f %in% seen)]; seen <- c(seen, f)
    out <- c(out, if (full.names) file.path(d, f) else f)
  }
  ## must_exist = TRUE: an empty result stops with the fixed prefix (the name part shows the pattern), as for a file
  if (must_exist && !length(out))
    .evom1_not_mounted(file.path(rel, paste0("<files matching ", if (is.null(pattern)) "*" else pattern, ">")), evom1_sources(quiet = TRUE))
  out
}
