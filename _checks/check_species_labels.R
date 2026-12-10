#!/usr/bin/env Rscript
# check_species_labels.R  --  the register of species-label decisions agrees with the table (steps 36 and 37)
# -----------------------------------------------------------------------------
#   Rscript _checks/check_species_labels.R [repo] [folder with compiled_long.csv.gz] [--audit=FILE]
#
# __compiled/species_label_decisions.csv (written by hand; the build never rewrites it) lists every printed species
# label the species-name audits looked at (step 36: 385 labels; step 37: 484 more, 869 in all; one file, the column `step`
# says which step decided a label), with what was decided: action = resolved | filed_as_subspecies |
# renamed_genus | removed_from_species_column | kept_as_printed | undetermined | deferred_medium_or_low, the target,
# the step, the audit category and confidence, the reason, and the audit track. Column `subspecies_value` (filed_as_subspecies
# only) is the name the Subspecies column carries for the filed name.
#
# Guards (any failure: exit status 1):
#   1. the register is well formed: the columns exist, every action is one of the seven, every label is listed once (also
#      ignoring case and spacing), every entry has a reason, a resolved / filed / renamed entry has a target, `step` is 36, 37 or
#      38, `confidence` starts with high, medium or low (or is empty), and a renamed_genus target has the house form 'Genus sp.';
#   2. a label the register marks resolved, filed_as_subspecies, renamed_genus or removed_from_species_column is not served
#      as a Species label of compiled_long.csv.gz;
#   3. the target of a resolved, filed or renamed entry is served: a Species label of the table, or served under another
#      name that is (__compiled/species_names.csv) -- a name that only _keys/species_reference.csv holds fails; for a filed
#      entry the Subspecies column of the target's rows carries the filed name (subspecies_value, or the label itself);
#   4. two entries do not collide: a target is not itself a label of an entry that is resolved, filed, renamed or removed
#      (a chain), and a filed or renamed entry's target is not a removed label;
#   5. a removed label has data points in datapoints.csv.gz under its name (a label of step 38, a value withheld as a stand-in, also by
#      its printed name), none of them served, and at least one with the status 'not_served: not a species-level taxon: ...' (a label of
#      step 38: any status 'not_served: ...'); a renamed label's printed name is recorded in the data points
#      (species_printed) under the target;
#   6. a label the register keeps (kept_as_printed, undetermined, deferred_medium_or_low) is still served as a Species label;
#   7. (optional, --audit=FILE) the register holds exactly the labels of an audit table (a csv with the column `label`): every
#      label of the table is listed, and every entry of step 37 is a label of the table.
# Reads only. Run in a UTF-8 locale. Needs __compiled/datapoints.csv.gz beside the table.
# -----------------------------------------------------------------------------
a <- commandArgs(TRUE); pos <- a[!grepl("^--", a)]
audit_f <- sub("^--audit=", "", grep("^--audit=", a, value = TRUE)); if (!length(audit_f)) audit_f <- NA_character_
.self <- grep("^--file=", commandArgs(FALSE), value = TRUE)
repo <- normalizePath(if (length(pos) >= 1) pos[1] else if (length(.self)) file.path(dirname(normalizePath(sub("^--file=", "", .self[1]))), "..") else ".")
dir  <- if (length(pos) >= 2) pos[2] else file.path(repo, "__compiled")
invisible(Sys.setlocale("LC_ALL", "en_US.UTF-8"))
rd <- function(p) { d <- read.csv(p, colClasses = "character", check.names = FALSE, na.strings = character(0), encoding = "UTF-8")
                    names(d) <- sub("^\ufeff", "", names(d)); d }
cols <- function(p, want) { h <- names(read.csv(p, nrows = 1, check.names = FALSE))
                            read.csv(p, colClasses = ifelse(h %in% want, "character", "NULL"), check.names = FALSE,
                                     na.strings = character(0), encoding = "UTF-8") }
fails <- character(0); add <- function(...) fails <<- c(fails, paste0(...))
show <- function(x, n = 25) paste0(paste(head(x, n), collapse = "\n    "), if (length(x) > n) paste0("\n    ... and ", length(x) - n, " more") else "")
ACTIONS <- c("resolved", "filed_as_subspecies", "renamed_genus", "removed_from_species_column", "kept_as_printed", "undetermined", "deferred_medium_or_low")
MOVED <- c("resolved", "filed_as_subspecies", "renamed_genus", "removed_from_species_column")
KEPT <- c("kept_as_printed", "undetermined", "deferred_medium_or_low")

reg_f <- file.path(repo, "__compiled", "species_label_decisions.csv")
if (!file.exists(reg_f)) { cat("FAIL: ", reg_f, " does not exist\n", sep = ""); quit(status = 1) }
reg <- rd(reg_f)
need <- c("label", "action", "target", "step", "category", "confidence", "reason", "audit_track")
if (!all(need %in% names(reg))) { cat("FAIL: the register needs the columns ", paste(need, collapse = ", "), "\n", sep = ""); quit(status = 1) }
if (!"subspecies_value" %in% names(reg)) reg$subspecies_value <- ""

# 1. well formed
bad <- setdiff(unique(reg$action), ACTIONS)
if (length(bad)) add("ACTION: ", length(bad), " unknown action(s): ", paste(bad, collapse = ", "))
dup <- reg$label[duplicated(reg$label)]
if (length(dup)) add("COLLISION: ", length(dup), " label(s) listed twice:\n    ", show(unique(dup)))
nk <- tolower(gsub("[[:space:]]+", " ", trimws(reg$label))); dk <- reg$label[nk %in% nk[duplicated(nk)] & !reg$label %in% dup]
if (length(dk)) add("COLLISION: labels that differ only in case or spacing:\n    ", show(dk))
if (any(!nzchar(trimws(reg$label)))) add("a register entry has no label")
nr <- reg$label[!nzchar(trimws(reg$reason))]; if (length(nr)) add("NO REASON: ", length(nr), " entr(ies):\n    ", show(nr))
nt <- reg$label[reg$action %in% c("resolved", "filed_as_subspecies", "renamed_genus") & !nzchar(trimws(reg$target))]
if (length(nt)) add("NO TARGET: ", length(nt), " resolved / filed / renamed entr(ies) without a target:\n    ", show(nt))
bs <- setdiff(unique(reg$step), c("36", "37", "38"))
if (length(bs)) add("STEP: step must be 36, 37 or 38, found: ", paste(bs, collapse = ", "))
bc <- unique(reg$confidence[!grepl("^(high|medium|low)\\b", reg$confidence) & nzchar(reg$confidence)])
if (length(bc)) add("CONFIDENCE: a confidence must start with high, medium or low: ", paste(bc, collapse = "; "))
rg <- reg[reg$action == "renamed_genus" & nzchar(trimws(reg$target)), , drop = FALSE]
bf <- rg$label[!grepl("^[^ ]+ sp\\.$", rg$target)]
if (length(bf)) add("GENUS FORM: ", length(bf), " renamed_genus target(s) are not of the form 'Genus sp.':\n    ", show(paste0(bf, "  ->  ", rg$target[match(bf, rg$label)])))
ns <- reg$label[reg$action == "filed_as_subspecies" & !nzchar(trimws(reg$subspecies_value))]
if (length(ns)) add("NO SUBSPECIES NAME: ", length(ns), " filed entr(ies) without subspecies_value:\n    ", show(ns))

# the table, the data points, the names
tab <- cols(file.path(dir, "compiled_long.csv.gz"), c("Species", "Subspecies"))
served <- unique(tab$Species)
dpf <- file.path(dir, "datapoints.csv.gz")
dp <- cols(dpf, c("species", "species_printed", "status"))
nm_f <- file.path(dir, "species_names.csv")
nm <- if (file.exists(nm_f)) rd(nm_f) else data.frame(name = character(0), served_as = character(0))
ref <- unique(rd(file.path(repo, "_keys", "species_reference.csv"))$accepted_name)
served_as <- function(x) { k <- match(x, nm$name); ifelse(is.na(k), x, nm$served_as[k]) }

# 2. what the register says moved is no longer served
m <- reg[reg$action %in% MOVED, , drop = FALSE]
still <- m$label[m$label %in% served]
if (length(still)) add("STILL SERVED: ", length(still), " label(s) the register marks resolved / filed / renamed / removed are still a Species label:\n    ", show(still))

# 3. targets
t <- reg[reg$action %in% c("resolved", "filed_as_subspecies", "renamed_genus") & nzchar(trimws(reg$target)), , drop = FALSE]
ok <- t$target %in% served | t$target %in% ref | served_as(t$target) %in% served | served_as(t$target) %in% ref
if (any(!ok)) add("TARGET: ", sum(!ok), " target(s) are neither a Species label of the table nor a name of species_reference.csv:\n    ", show(paste0(t$label[!ok], "  ->  ", t$target[!ok])))
ns2 <- ok & !(t$target %in% served | served_as(t$target) %in% served)
if (any(ns2)) add("TARGET NOT SERVED: ", sum(ns2), " target(s) are a name of species_reference.csv but no Species label of the table (the values would be served nowhere):\n    ", show(paste0(t$label[ns2], "  ->  ", t$target[ns2])))
f <- reg[reg$action == "filed_as_subspecies" & nzchar(trimws(reg$target)), , drop = FALSE]
if (nrow(f)) {
  lacks <- character(0)
  for (i in seq_len(nrow(f))) {
    sp <- unique(c(f$target[i], served_as(f$target[i])))
    sub <- unique(tab$Subspecies[tab$Species %in% sp])
    if (!any(c(f$subspecies_value[i], f$label[i]) %in% sub)) lacks <- c(lacks, paste0(f$label[i], "  ->  ", f$target[i], " (Subspecies ", f$subspecies_value[i], ")"))
  }
  if (length(lacks)) add("SUBSPECIES: ", length(lacks), " filed name(s) are not a Subspecies value of their target's rows:\n    ", show(lacks))
}

# 4. collisions between entries
acts <- setNames(reg$action, reg$label)
chain <- t$label[t$target %in% reg$label[reg$action %in% MOVED] & t$target != t$label]
if (length(chain)) add("COLLISION: ", length(chain), " target(s) are themselves labels the register moves (a chain):\n    ", show(paste0(chain, "  ->  ", t$target[match(chain, t$label)])))
rem <- reg$label[reg$action == "removed_from_species_column"]
tr <- t$label[t$target %in% rem]
if (length(tr)) add("COLLISION: ", length(tr), " target(s) are removed labels:\n    ", show(tr))

# 5. data points: removed labels stay as points, not served; the printed name of a renamed label is recorded
for (l in rem) {
  s38 <- reg$step[match(l, reg$label)] == "38"   # step 38: a value withheld as a stand-in; the label may be filed under a species
  p <- dp$status[dp$species == l | (s38 & dp$species_printed == l)]
  if (!length(p)) add("DATA POINTS: removed label '", l, "' has no data point under its name")
  else {
    if (any(p == "served")) add("DATA POINTS: removed label '", l, "' still has ", sum(p == "served"), " served data point(s)")
    if (!any(grepl(if (s38) "^not_served: " else "^not_served: not a species-level taxon", p))) add("DATA POINTS: removed label '", l, "' has no data point with the status 'not_served: not a species-level taxon: ...'")
  }
}
rn <- reg[reg$action == "renamed_genus", , drop = FALSE]
for (i in seq_len(nrow(rn))) {
  k <- dp$species_printed == rn$label[i]
  if (!any(k)) add("DATA POINTS: renamed label '", rn$label[i], "' is not recorded as a printed name (species_printed)")
  else if (!all(dp$species[k] %in% c(rn$target[i], served_as(rn$target[i])))) add("DATA POINTS: printed '", rn$label[i], "' is not filed under '", rn$target[i], "'")
}

# 6. kept labels are still served
kl <- reg$label[reg$action %in% KEPT]
gone <- kl[!kl %in% served]
if (length(gone)) add("KEPT LABEL GONE: ", length(gone), " label(s) the register keeps are no longer a Species label:\n    ", show(gone))

# 7. completeness against an audit table (optional)
if (!is.na(audit_f)) {
  au <- rd(audit_f)
  if (!"label" %in% names(au)) add("AUDIT: ", audit_f, " has no column `label`")
  else {
    miss <- setdiff(au$label, reg$label); if (length(miss)) add("AUDIT: ", length(miss), " label(s) of the audit table are not in the register:\n    ", show(miss))
    extra <- setdiff(reg$label[reg$step == "37"], au$label); if (length(extra)) add("AUDIT: ", length(extra), " step-37 register entr(ies) are not labels of the audit table:\n    ", show(extra))
  }
}

cat(sprintf("species label decisions: %d entries (%s)\n", nrow(reg), paste(sprintf("%s %d", ACTIONS, as.integer(table(factor(reg$action, ACTIONS)))), collapse = "; ")))
cat(sprintf("by step: %s\n", paste(sprintf("step %s %d", names(table(reg$step)), as.integer(table(reg$step))), collapse = "; ")))
if (length(fails)) { cat("FAIL:\n"); for (x in fails) cat(" - ", x, "\n", sep = ""); quit(status = 1) }
cat("OK: the register agrees with the table and the data points.\n")
