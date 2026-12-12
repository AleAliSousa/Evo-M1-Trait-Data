"""Extract the main-paper bibliography and compare S1 ECV to the one table's endocranial volume.

Python is kept only for the main-paper bibliography (MacLean_etal_2014_MainPaperReferences.csv):
it needs pypdf's text layout, which an R PDF reader (poppler) does not reproduce (it finds 40 of
the 201 entries and spaces punctuation differently). The other outputs of this script
(SIReferences, TableS1/S2_source_links, S1_vs_ECV_merge) are now written by
internal_checks/MacLean_etal_2014_TableS1_internal_check.R and ..._TableS2_internal_check.R,
byte-identical to the copies this script leaves in this folder.
"""
# step 42: publisher sources are read through ONE helper (_helpers/sources_root.py); see _REPO_BOUNDARY.md
import sys as _sys42
from pathlib import Path as _Path42
for _d42 in _Path42(__file__).resolve().parents:
    if (_d42 / "_helpers" / "sources_root.py").is_file():
        _sys42.path.insert(0, str(_d42 / "_helpers"))
        break
try:
    from sources_root import evom1_source_file
except ImportError:   # a lone folder without the repository: the file must sit beside this script
    def evom1_source_file(paper, name, *more, must_exist=True):
        p = _Path42(__file__).resolve().parent.joinpath(name, *more)
        if p.exists() or not must_exist:
            return p
        raise SystemExit("PRIVATE SOURCE NOT MOUNTED: %s/%s" % (paper, name))
import csv
import gzip
import re
from pathlib import Path

from pypdf import PdfReader

ROOT = Path(__file__).resolve().parent
REPO = ROOT.parent


def write(name, rows, fields):
    with (ROOT / name).open("w", newline="") as file:
        out = csv.DictWriter(file, fieldnames=fields)
        out.writeheader()
        out.writerows(rows)


pages = PdfReader(evom1_source_file('MacLean_etal_2014', 'MacLean-2014-The evolution of sel.pdf')).pages
lines = "\n".join(page.extract_text() for page in pages).splitlines()
refs = []
for line in lines:
    match = re.match(r"^(\d{1,3})\.\s+(.+)", line)
    if match and int(match[1]) == len(refs) + 1:
        refs.append({"reference_number": int(match[1]), "citation_as_extracted": match[2]})
    elif refs and line.strip() and not re.match(r"^MacLean et al\.|^PNAS|^E\d{4}|^www\.pnas|^PSYCHOLOGICAL AND COGNITIVE SCIENCES", line):
        refs[-1]["citation_as_extracted"] += " " + line.strip()
assert len(refs) == 201, len(refs)
write("MacLean_etal_2014_MainPaperReferences.csv", refs, list(refs[0]))


si_lines = (ROOT / "MacLean_etal_2014_SIText_extracted.txt").read_text().splitlines()
si_refs = []
for line in si_lines:
    if line.startswith("Fig. S1."):
        break
    match = re.match(r"^(\d{1,2})\.\s+(.+)", line)
    if match and int(match[1]) == len(si_refs) + 1:
        si_refs.append({"reference_number": int(match[1]), "citation_as_extracted": match[2]})
    elif si_refs and line.strip() and not line.startswith("MacLean et al. www.pnas.org"):
        si_refs[-1]["citation_as_extracted"] += " " + line.strip()
assert len(si_refs) == 31, len(si_refs)
write("MacLean_etal_2014_SIReferences.csv", si_refs, list(si_refs[0]))
si_lookup = {str(row["reference_number"]): row["citation_as_extracted"] for row in si_refs}
for table, number_field in [("S1", "source_numbers_as_published"), ("S2", "reference_numbers_as_published")]:
    table_rows = list(csv.DictReader((ROOT / f"MacLean_etal_2014_Table{table}.csv").open()))
    links = []
    for row in table_rows:
        for number in row[number_field].split(","):
            number = number.strip()
            if number:
                links.append({"table": table, "source_row": row["source_row"], "species_as_published": row["species_as_published"], "si_reference_number": number, "si_citation_as_extracted": si_lookup[number]})
    write(f"MacLean_etal_2014_Table{table}_source_links.csv", links, list(links[0]))

s1 = list(csv.DictReader((ROOT / "MacLean_etal_2014_TableS1.csv").open()))
# the one table (the dataset "Endocranial volume" is served from data points since step 25); species rows
merge = list(csv.DictReader(gzip.open(REPO / "__compiled/compiled_long.csv.gz", "rt", encoding="utf-8")))
by_species = {row["Species"]: row for row in merge if row["Dataset"] == "Endocranial volume"
              and row["Variable"] == "Endocranial_volume (mL)" and not row["Subspecies"]}
comparison = []
for row in s1:
    other = by_species.get(row["species_as_published"])
    maclean = float(row["ecv_cc"])
    merged = float(other["Value"]) if other else None
    comparison.append({
        "species_as_published": row["species_as_published"],
        "maclean_ecv_cc": row["ecv_cc"],
        "merge_species_exact_match": bool(other),
        "merge_ecv_ml": other["Value"] if other else "",
        "merge_teams": other["Teams"] if other else "",
        "difference_maclean_minus_merge_ml": round(maclean - merged, 6) if merged is not None else "",
        "maclean_source_numbers_unresolved": row["source_numbers_as_published"],
    })
write("MacLean_etal_2014_S1_vs_ECV_merge.csv", comparison, list(comparison[0]))
