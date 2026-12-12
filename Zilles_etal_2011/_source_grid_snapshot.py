#!/usr/bin/env python3
"""Copy the complete cell grid of one publisher XLS supplement to XLSX."""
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

from pathlib import Path
from tempfile import TemporaryDirectory
import subprocess

from openpyxl import Workbook, load_workbook
from openpyxl.styles import Font


def build(table_number: int) -> None:
    folder = Path(__file__).resolve().parent
    source = evom1_source_file("Zilles_etal_2011", f"nyas_5978_sm_table{table_number}.xls")
    output = folder / f"Zilles_etal_2011_TableS{table_number}_snapshot.xlsx"
    widths = {1: 9, 2: 11, 3: 10}
    ncol = widths[table_number]
    with TemporaryDirectory() as temporary:
        temp = Path(temporary)
        profile = (temp / "lo-profile").as_uri()
        subprocess.run(
            ["soffice", f"-env:UserInstallation={profile}", "--headless",
             "--convert-to", "xlsx", "--outdir", str(temp), str(source)],
            check=True, stdout=subprocess.DEVNULL,
        )
        converted = load_workbook(temp / (source.stem + ".xlsx"),
                                  read_only=True, data_only=False).active
        workbook = Workbook()
        snapshot = workbook.active
        snapshot.title = f"TableS{table_number}"
        for row in converted.iter_rows(min_row=1, max_row=converted.max_row,
                                       min_col=1, max_col=ncol):
            for cell in row:
                if cell.value is not None:
                    out = snapshot.cell(cell.row, cell.column, cell.value)
                    out.font = Font(name="Arial", size=10)
        workbook.save(output)
    print(f"Wrote {output.name}: {snapshot.max_row} source rows x {ncol} columns")
