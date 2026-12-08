# Finlay, Hinz & Darlington (2011), Table 1: volumes of brain structures
# (mm3) for eleven mouse strains (twelve strain columns as printed).
# Reader: reads the frozen snapshot CSV only; reshapes to long format;
# table checks run in memory and report via message()/warning().
# Source: Phil. Trans. R. Soc. B 366:2111-2123, doi:10.1098/rstb.2010.0344,
# open-access text at PMC3130365 (table transcribed from the PMC HTML table,
# which reproduces the printed table).

snap_path <- "Finlay_etal_2011_Table1_snapshot.csv"
snap <- read.csv(snap_path, check.names = FALSE, stringsAsFactors = FALSE)

strains <- setdiff(names(snap), "structure")
structures <- snap$structure

long <- do.call(rbind, lapply(strains, function(st) {
  data.frame(species = "Mus musculus", mouse_strain = st,
             structure_as_printed = structures,
             volume_mm3 = as.numeric(snap[[st]]),
             source = "Finlay_etal_2011_Table1",
             stringsAsFactors = FALSE)
}))

table_checks <- data.frame(check = character(), result = character(),
                           stringsAsFactors = FALSE)
add_check <- function(name, ok) {
  table_checks <<- rbind(table_checks, data.frame(
    check = name, result = if (ok) "pass" else "mismatch"))
  if (!ok) warning("TABLE CHECK MISMATCH: ", name) else
    message("table check pass: ", name)
}

add_check("12 strain columns x 12 structures = 144 values",
          nrow(long) == 144 && !any(is.na(long$volume_mm3)))
# telencephalon = sum of its seven printed parts, per strain
parts <- c("sept", "schiz", "striat", "obulb", "hippo", "neo", "palaeo")
tel_ok <- all(vapply(strains, function(st) {
  v <- setNames(as.numeric(snap[[st]]), structures)
  abs(v[["tel"]] - sum(v[parts])) <= 0.06  # rounding allowance
}, logical(1)))
add_check("tel = sept+schiz+striat+obulb+hippo+neo+palaeo (all strains)", tel_ok)
# whole brain implied: mes+di+cer+med+tel all present and positive
add_check("all volumes positive", all(long$volume_mm3 > 0))

out_path <- sub("_snapshot.csv$", ".csv", snap_path)
write.csv(long, out_path, row.names = FALSE)
message("wrote ", out_path, " (", nrow(long), " rows)")

## ---- Public TSV: Item encoded looked up by Item name in __ReadMe.xlsx ----
item_name <- "Finlay_etal_2011_Table1"
base <- normalizePath(file.path(getwd(), ".."), mustWork = FALSE)
read_registry <- function(path) {
  if (!file.exists(path)) return(NULL)
  x <- suppressMessages(readxl::read_excel(path, sheet = "Sheet1"))
  if (!all(c("Item name", "Item encoded") %in% names(x))) return(NULL)
  data.frame(`Item name` = as.character(x[["Item name"]]),
             `Item encoded` = as.character(x[["Item encoded"]]),
             check.names = FALSE, stringsAsFactors = FALSE)
}
filecodes <- read_registry(file.path(base, "__ReadMe.xlsx"))
item_encoded <- if (is.null(filecodes)) NA_character_ else
  filecodes$`Item encoded`[match(item_name, filecodes$`Item name`)]
if (length(item_encoded) != 1L || is.na(item_encoded) || !nzchar(item_encoded)) {
  warning("No 'Item encoded' in __ReadMe.xlsx for ", item_name,
          " -- public TSV NOT written.", call. = FALSE)
} else {
  tsv_path <- file.path(base, "__Public", "comparative-data",
                        paste0(item_encoded, ".tsv"))
  dir.create(dirname(tsv_path), recursive = TRUE, showWarnings = FALSE)
  utils::write.table(long, tsv_path, sep = "\t", row.names = FALSE, na = "",
                     fileEncoding = "UTF-8")
  message("Wrote public TSV: ", tsv_path)
}
