"""Compare a paper's analysis CSV with its public TSV in observation order."""

import csv
import io
from decimal import Decimal, InvalidOperation
from unicodedata import normalize


# These measurement fields have reviewed differences in numeric formatting.
# In particular, numeric-looking specimen IDs and source labels remain literal.
NUMERIC_FIELDS = {
    "BarbeitoAndrés_etal_2019_celldensity": {"value"},
    "BarbeitoAndrés_etal_2019_cellnumber": {"value"},
    "BarbeitoAndrés_etal_2019_volumes": {"value"},
    "Campos_Welker_1976_Table1": {"factor_absolute_difference", "recomputed_multiplication_factor"},
    "deJager_etal_2022_Table1": {"min_mm2", "mean_mm2", "max_mm2"},
    "Dooley_etal_2012_ResultsText": {"body_mass_min_g", "body_mass_max_g"},
    "HerculanoHouzel_etal_2016_Table2": {"N_CX", "N_M1", "N_SC"},
    "HrvojMihic_etal_2026_SD": {"age_years", "brain_weight_mg"},
    "Jones_etal_2009_PanTHERIA1-0WR93Aug2008.txt": {
        "21-1_PopulationDensity_n/km2", "22-1_HomeRange_km2", "22-2_HomeRange_Indiv_km2",
        "26-2_GR_MaxLat_dd", "26-3_GR_MinLat_dd", "26-4_GR_MRLat_dd", "26-6_GR_MinLong_dd",
        "26-7_GR_MRLong_dd", "27-2_HuPopDen_Mean_n/km2", "27-4_HuPopDen_Change", "5-3_NeonateBodyMass_g",
    },
    "Latimer__1942_TABLEI": {"value_mean_mg"},
    "Reep_etal_2007_Table1": {
        "amygdala_mm3", "cerebellum_mm3", "diencephalon_mm3", "hippocampus_mm3",
        "isocortex_mm3", "medulla_mm3", "mesencephalon_mm3", "paleocortex_mm3",
        "schizocortex_mm3", "septum_mm3", "striatum_mm3",
    },
    "Zilles_Rehkämper_1988_Table12-3": {"progression_index", "slope", "y_intercept"},
}


def file_text(path):
    data = path.read_bytes()
    try:
        return data.decode("utf-8-sig")
    except UnicodeDecodeError:
        return data.decode("cp1252")


def parse(text, delimiter, **options):
    return list(csv.reader(io.StringIO(text, newline=""), delimiter=delimiter, **options))


def same_measurement(left, right):
    try:
        x, y = Decimal(left), Decimal(right)
        return (x.is_finite() and y.is_finite()
                and abs(x - y) <= Decimal("5e-15") * max(abs(x), abs(y)))
    except InvalidOperation:
        return False


def compare_cells(local, public, numeric_fields):
    if len(local) != len(public):
        return "mismatch", f"record counts differ (including header): {len(local)} and {len(public)}"
    if local[0] != public[0]:
        return "mismatch", "column headings or order differ"
    status = "literal"
    for row, (a, b) in enumerate(zip(local[1:], public[1:]), start=2):
        if len(b) != len(a):
            return "mismatch", f"record {row} has {len(a)} CSV fields and {len(b)} TSV fields"
        for field, x, y in zip(local[0], a, b):
            if x == y:
                continue
            if {x, y} == {"", "NA"}:
                if status == "literal":
                    status = "missing token"
            elif field in numeric_fields and same_measurement(x, y):
                status = "numeric display"
            else:
                return "mismatch", f"record {row}, field {field!r}: {x[:80]!r} versus {y[:80]!r}"
    return status, ""


def compare_exports(item, csv_path, tsv_path):
    """Return the strongest difference found and the first unreconciled field."""
    item = normalize("NFC", item)
    csv.field_size_limit(max(csv.field_size_limit(), 2**31 - 1))
    try:
        local = parse(file_text(csv_path), ",")
        tsv = file_text(tsv_path)
        public = parse(tsv, "\t")
        if not local or not local[0] or any(len(row) != len(local[0]) for row in local):
            return "mismatch", "the local CSV is empty or has records of differing widths"
        if local == public:
            return "literal", ""
        numeric = NUMERIC_FIELDS.get(item, set())
        status, detail = compare_cells(local, public, numeric)
        if status != "mismatch":
            return status, detail

        if item == "Baron_etal_1996_Table25":
            # The unquoted R writer preserves a literal opening quote in a label.
            alternative = parse(tsv, "\t", quoting=csv.QUOTE_NONE)
        elif item == "Weigl__2005_Records":
            # Some OCR strings end in a literal backslash before the closing
            # quote. This file has one record per line and no embedded tabs.
            alternative = [
                [cell[1:-1].replace('\\"', '"') if len(cell) >= 2 and cell[0] == cell[-1] == '"' else cell
                 for cell in record]
                for record in parse(tsv, "\t", quoting=csv.QUOTE_NONE)
            ]
        elif '\\"' in tsv:
            # Convert just R's embedded quote escape to CSV quoting. This
            # retains quoted tabs and newlines as well as other backslashes.
            alternative = parse(tsv.replace('\\"', '""'), "\t")
        else:
            return status, detail
        alternate_status, _ = compare_cells(local, alternative, numeric)
        if alternate_status != "mismatch":
            return "writer quoting", alternate_status
        return status, detail
    except (OSError, UnicodeError, csv.Error) as exc:
        return "mismatch", str(exc)
