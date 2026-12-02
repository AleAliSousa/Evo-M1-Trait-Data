## Audit file roles before building. With item_name omitted, summarize the folder.
audit_dataset_item <- function(item_dir, verbose = TRUE, item_name = NULL, registry_file = NULL) {
  if (!dir.exists(item_dir)) stop("item_dir does not exist: ", item_dir)
  item_dir <- normalizePath(item_dir)
  rel <- list.files(item_dir, recursive = TRUE)
  files <- if (length(rel)) file.path(item_dir, rel) else character()
  filenames <- .dataset_key(basename(rel))
  folder <- .dataset_key(basename(item_dir))
  if (!is.null(item_name)) item_name <- .dataset_key(item_name)
  registry_file <- .dataset_registry_path(item_dir, registry_file)
  registry <- if (is.null(registry_file)) data.frame() else
    readxl::read_excel(registry_file, sheet = "Sheet1")
  registered <- .dataset_key(as.character(registry[["Item name"]]))
  if (nrow(registry)) registry[["Item name"]] <- registered
  # Some paper folders are prefixes of other paper folders (e.g. year suffixes).
  siblings <- list.dirs(dirname(item_dir), recursive = FALSE, full.names = FALSE)
  siblings <- .dataset_key(siblings)
  within <- startsWith(registered, paste0(folder, "_")) | registered == folder
  for (longer in siblings[startsWith(siblings, paste0(folder, "_"))])
    within <- within & !startsWith(registered, paste0(longer, "_")) & registered != longer
  local <- registry[which(within | registered %in% item_name), , drop = FALSE]
  items <- unique(local[["Item name"]])
  if (!is.null(item_name)) items <- union(items, item_name)
  ordinary <- grepl(paste0("_snapshot\\.(", paste(.dataset_snapshot_extensions, collapse = "|"), ")$"),
                    filenames, ignore.case = TRUE)
  # Include prepared, unregistered items identified by a top-level capture or
  # an item-named reader with a matching CSV.
  top <- dirname(rel) == "."
  stems <- tools::file_path_sans_ext(filenames)
  items <- union(items, sub("_snapshot$", "", stems[top & ordinary], ignore.case = TRUE))
  readers <- stems[top & grepl("\\.R$", filenames) & startsWith(stems, paste0(folder, "_"))]
  # A constructed snapshot often has its own *_snapshot.R maker and CSV.
  readers <- readers[!grepl("_snapshot$", readers, ignore.case = TRUE)]
  items <- union(items, intersect(readers, stems[top & grepl("\\.csv$", filenames)]))

  output_items <- union(registered, items)
  output_files <- files[filenames %in% paste0(output_items, ".csv")]
  encoded <- local[["Item encoded"]]
  encoded <- encoded[!is.na(encoded) & nzchar(encoded)]
  public_names <- if (length(encoded)) paste0(encoded, ".tsv") else character()
  if (length(public_names))
    output_files <- c(output_files, file.path(dirname(registry_file), "__Public", "comparative-data", public_names))

  sources <- lapply(items, function(item) {
    row <- local[which(local[["Item name"]] == item), , drop = FALSE]
    if (nrow(row) > 1L) return(list(paths = character(), issue = "Multiple registry rows"))
    .dataset_source(item_dir, files, item, row, output_files)
  })
  names(sources) <- items
  source_status <- vapply(sources, function(source) {
    if (nzchar(source$issue)) return(source$issue)
    if (!length(source$paths)) return("No snapshot/source found")
    if (length(source$paths) > 1L) return("Ambiguous snapshot/source")
    "PASS"
  }, character(1))
  frozen_paths <- unlist(lapply(sources[source_status == "PASS"], "[[", "paths"), use.names = FALSE)
  conventional <- files[ordinary]
  conventional <- conventional[!.dataset_is_output(conventional, output_files)]
  folder_frozen <- files %in% c(frozen_paths, conventional)
  is_snapshot <- folder_frozen
  is_csv <- filenames %in% paste0(items, ".csv") & !folder_frozen
  is_readme <- grepl("(^|[._])README\\.md$", filenames, ignore.case = TRUE)
  is_definitions <- grepl("^reference_tables/.*_definitions\\.csv$", rel, ignore.case = TRUE)
  if (!is.null(item_name)) {
    is_snapshot <- files %in% sources[[item_name]]$paths
    is_csv <- is_csv & filenames == paste0(item_name, ".csv")
    item_readme <- tolower(filenames) %in% tolower(paste0(item_name, c(".README.md", "_README.md")))
    paper_readme <- tolower(filenames) %in% tolower(c("README.md", paste0(folder, c(".README.md", "_README.md"))))
    is_readme <- if (any(item_readme)) item_readme else paper_readme
    item_definitions <- is_definitions & filenames == paste0(item_name, "_definitions.csv")
    paper_definitions <- is_definitions & filenames == paste0(folder, "_definitions.csv")
    is_definitions <- if (any(item_definitions)) item_definitions else paper_definitions
  }
  # A TSV extension alone cannot distinguish an archived author file, support
  # table or a misplaced public export. Leave unclassified files for review.
  local_tsv <- grepl("\\.tsv$", filenames, ignore.case = TRUE) & !folder_frozen
  is_tsv <- local_tsv & filenames %in% public_names
  review_tsv <- local_tsv & !is_tsv
  counts <- c(snapshot = sum(is_snapshot), csv = sum(is_csv), readme = sum(is_readme),
              definitions = sum(is_definitions), orphan_tsv = sum(is_tsv))
  convention <- data.frame(check = names(counts), found = unname(counts),
                           status = ifelse(counts > 0L, "PASS", "MISSING"), row.names = NULL)
  convention$status[convention$check == "orphan_tsv"] <- if (any(is_tsv)) "ORPHAN_TSV" else "PASS"
  if (!is.null(item_name)) {
    if (!source_status[[item_name]] %in% c("PASS", "No snapshot/source found"))
      convention$status[convention$check == "snapshot"] <- "REVIEW"
    ambiguous <- convention$check %in% c("csv", "readme", "definitions") & convention$found > 1L
    convention$status[ambiguous] <- "REVIEW"
  }
  if (any(review_tsv) && !any(is_tsv))
    convention$status[convention$check == "orphan_tsv"] <- "REVIEW"

  ## ---- file-level frame (with orphan flag) ----------------------------------
  files_df <- data.frame(
    relative_path = rel,
    full_path     = files,
    orphan_tsv    = is_tsv,
    frozen_source = is_snapshot,
    analysis_csv  = is_csv,
    review_tsv    = review_tsv,
    stringsAsFactors = FALSE
  )

  report <- list(
    convention = convention,
    files      = files_df,
    source_status = source_status
  )

  if (verbose) {
    cat("\n--- audit:", basename(item_dir), "---\n")
    print(convention)
    if (any(review_tsv)) cat("\nLocal TSVs requiring role review:\n", paste(rel[review_tsv], collapse = "\n"), "\n")
    if (any(is_tsv)) {
      cat("\nLocal TSV(s) match registered public filenames:\n")
      cat(paste0("  ", rel[is_tsv]), sep = "\n")
      cat("\n")
    }
  }

  invisible(report)
}
