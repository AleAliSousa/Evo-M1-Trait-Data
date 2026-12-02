# Four item names share one publisher workbook. Resolve the historical snapshot
# name in the download record, then verify the bytes before opening its sheet.
read_publisher_sheet <- function(folder, snapshot_name, sheet) {
  refs <- file.path(folder, "reference_tables")
  provenance <- read.csv(file.path(refs, "download_provenance.csv"), stringsAsFactors = FALSE)
  record <- provenance[provenance$snapshot == sub("^Sønderby_", "Sonderby_", snapshot_name), ]
  stopifnot(nrow(record) == 1L)
  archive <- file.path(refs, "publisher_workbook_original.zip")
  if (file.exists(archive)) {
    tmp <- tempfile("sonderby-workbook-")
    dir.create(tmp)
    on.exit(unlink(tmp, recursive = TRUE), add = TRUE)
    member <- basename(record$source_url)
    workbook <- utils::unzip(archive, files = member, exdir = tmp)
  } else {
    # Portable copies may supply the original publisher bytes under the item name.
    workbook <- file.path(folder, snapshot_name)
  }
  if (length(workbook) != 1L || !file.exists(workbook) ||
      !identical(digest::digest(workbook, file = TRUE, algo = "sha256"), record$sha256)) {
    stop("Verified publisher workbook unavailable for ", snapshot_name, call. = FALSE)
  }
  as.data.frame(readxl::read_excel(workbook, sheet = sheet, col_names = FALSE,
                                   col_types = "text", .name_repair = "minimal"))
}
