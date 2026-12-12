"""Extract the bibliography paragraphs from the untouched author DOCX."""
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
from pathlib import Path
import xml.etree.ElementTree as ET
from zipfile import ZipFile

folder = Path(__file__).resolve().parent
source = evom1_source_file('Martin_etal_2017', 'evo13128-sup-0001-suppmat.docx')
target = folder / "Martin_etal_2017_SupportingInformationS1_snapshot.csv"
ns = {"w": "http://schemas.openxmlformats.org/wordprocessingml/2006/main"}
with ZipFile(source) as archive:
    root = ET.fromstring(archive.read("word/document.xml"))
paragraphs = ["".join(t.text or "" for t in p.findall(".//w:t", ns)).strip()
              for p in root.findall(".//w:p", ns)]
paragraphs = [p for p in paragraphs if p]
assert paragraphs[:2] == ["Electronic Supporting Information",
                          "Supporting Information  S1. List of references for frequency data."]
references = paragraphs[2:]
assert len(references) == 147
with target.open("w", newline="", encoding="utf-8") as stream:
    writer = csv.writer(stream)
    writer.writerow(["source_paragraph", "citation_verbatim"])
    writer.writerows((i + 3, ref) for i, ref in enumerate(references))
print(f"{target.name}: {len(references)} bibliography entries")
