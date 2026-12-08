#!/usr/bin/env Rscript
# check_label_names.R  --  the naming convention of the served labels (step 34)
# -----------------------------------------------------------------------------
#   Rscript _checks/check_label_names.R [repo] [folder with compiled_long.csv.gz]
#           [--allow=FILE] [--exclude=FILE] [--list]
#
# Convention (owner, 8 December 2026): a label names the trait (structure_measure_unit), never the source. A source and
# a year in a label (`_Dunn2018`, `_Kamilar2013`, `_Harcourt_Nunn2018`, `_deCastro2025`) is the convention of the retired
# supplementary merge (label_policy `distinct` of _keys/supplementary_sources.csv) and is not used for new labels; a
# source is a report of a label (data points, Source_details), not part of its name.
#
# Rule: no served label (the Variable column, unit in brackets removed) contains a tag
#       _<letters with a capital><year 1900-2099>   (regex TAG_RE below; a figure suffix after the year is still a tag)
# except the labels of the allow-list (default _checks/label_name_allow.csv: label, due_step, reason; today the 108 labels of
# the step-35 pooling groups and one Preuss label, every entry due in step 35).
#   --allow=FILE    another allow-list
#   --exclude=FILE  labels to leave out of the test (a csv with a column old_label or label, or one label per line): the
#                   labels another hook of the same step is still to fix. Use it only on a table that the hook of the step
#                   has not yet produced, e.g. the current table with the rename and retire lists of step 34:
#                     Rscript _checks/check_label_names.R . __compiled --exclude=step34_rename_list.csv --exclude=step34_copies_list.csv
#                   (repeat the flag for each file). On the final table of the step no exclude is given.
#   --list          print every tagged label found, one per line: allowed / excluded / FAIL, a tab, the label
# Guards: 1. no unlisted tagged label is served;  2. every allow-list entry is served (an entry that is no longer
# served is stale: delete it) and has a reason and due_step.
# Exit non-zero on failure. Run in a UTF-8 locale. Reads only.
# -----------------------------------------------------------------------------
a <- commandArgs(TRUE); flags <- a[grepl("^--", a)]; pos <- a[!grepl("^--", a)]
.self <- grep("^--file=", commandArgs(FALSE), value = TRUE)
repo <- normalizePath(if (length(pos) >= 1) pos[1] else if (length(.self)) file.path(dirname(normalizePath(sub("^--file=", "", .self[1]))), "..") else ".")
dir  <- if (length(pos) >= 2) pos[2] else file.path(repo, "__compiled")
flag <- function(k) sub(paste0("^--", k, "="), "", flags[grepl(paste0("^--", k, "="), flags)])
allow_f <- if (length(flag("allow"))) flag("allow")[1] else file.path(repo, "_checks", "label_name_allow.csv")
excl_f <- flag("exclude"); show_all <- "--list" %in% flags
invisible(Sys.setlocale("LC_ALL", "en_US.UTF-8"))
rd <- function(p) { d <- read.csv(p, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
                    names(d) <- sub("^\ufeff", "", names(d)); d }
TAG_RE <- "_\\p{L}*\\p{Lu}\\p{L}*(?:[.-]\\p{L}+)*(?:19|20)[0-9]{2}(?![0-9])"
fails <- character(0); add <- function(...) fails <<- c(fails, paste0(...))
show <- function(x, n = 40) paste0(paste(head(x, n), collapse = "\n    "), if (length(x) > n) paste0("\n    ... and ", length(x) - n, " more") else "")
cmp_f <- file.path(dir, "compiled_long.csv.gz")
h <- names(read.csv(cmp_f, nrows = 1, check.names = FALSE))
served <- unique(read.csv(cmp_f, colClasses = ifelse(h == "Variable", "character", "NULL"), check.names = FALSE,
                          na.strings = character(0), encoding = "UTF-8")[[1]])
tagged <- function(l) grepl(TAG_RE, sub("\\s*\\([^()]*\\)\\s*$", "", l), perl = TRUE)
hit <- served[tagged(served)]
allow <- if (file.exists(allow_f)) rd(allow_f) else data.frame(label = character(0), due_step = character(0), reason = character(0), stringsAsFactors = FALSE)
if (!all(c("label", "due_step", "reason") %in% names(allow))) { add("ALLOW-LIST: ", allow_f, " needs the columns label, due_step, reason"); allow <- allow[0, ] }
excl <- character(0)
for (f in excl_f) {
  if (!file.exists(f)) { add("EXCLUDE: ", f, " does not exist"); next }
  d <- tryCatch(rd(f), error = function(e) NULL)
  cn <- if (!is.null(d)) intersect(c("old_label", "label"), names(d)) else character(0)
  excl <- c(excl, if (length(cn)) d[[cn[1]]] else trimws(readLines(f, encoding = "UTF-8", warn = FALSE)))
}
bad <- setdiff(hit, c(allow$label, excl))
if (length(bad)) add("TAGGED LABELS: ", length(bad), " served label(s) carry a source and year tag and are not on the allow-list:\n    ", show(bad))
if (nrow(allow)) {
  stale <- setdiff(allow$label, served)
  if (length(stale)) add("ALLOW-LIST: ", length(stale), " entr", if (length(stale) == 1) "y is" else "ies are", " not served (stale; delete the row):\n    ", show(stale))
  noreason <- allow$label[!nzchar(allow$reason) | !nzchar(allow$due_step)]
  if (length(noreason)) add("ALLOW-LIST: entries without a reason or due_step:\n    ", show(noreason))
  dupe <- unique(allow$label[duplicated(allow$label)]); if (length(dupe)) add("ALLOW-LIST: label twice:\n    ", show(dupe))
}
if (show_all) cat(sprintf("%s\t%s\n", ifelse(hit %in% allow$label, "allowed", ifelse(hit %in% excl, "excluded", "FAIL")), hit), sep = "")
cat(sprintf("table: %d labels; %d carry a source+year tag (%d allow-listed, %d excluded, %d failing); allow-list %d entries\n",
            length(served), length(hit), sum(hit %in% allow$label), sum(hit %in% excl & !hit %in% allow$label), length(bad), nrow(allow)))
if (length(fails)) {
  for (f in fails) cat("FAIL  ", f, "\n\n", sep = "")
  stop("check_label_names.R: ", length(fails), " guard(s) failed.", call. = FALSE)
}
cat("PASS  check_label_names.R: no served label carries a source tag outside the allow-list.\n")
