#!/usr/bin/env python3
"""Copy the complete Hoja1 cell grid to an item CSV and TSV snapshot."""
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
import sys
from pathlib import Path

from openpyxl import load_workbook


def main(stem: str) -> None:
    folder = Path(__file__).resolve().parent
    sheet = load_workbook(evom1_source_file('BarbeitoAndrés_etal_2019', 'data_figshare.xlsx'), read_only=True,
                          data_only=False)["Hoja1"]
    rows = [["" if cell.value is None else cell.value for cell in row]
            for row in sheet.iter_rows(min_row=1, max_row=69,
                                       min_col=1, max_col=16)]
    for suffix, delimiter in (("csv", ","), ("tsv", "\t")):
        output = folder / f"BarbeitoAndrés_etal_2019_{stem}_snapshot.{suffix}"
        with output.open("w", newline="") as target:
            writer = csv.writer(target, delimiter=delimiter)
            writer.writerows(rows)
        print(f"Wrote {output.name}: 69 source rows x 16 columns")


if __name__ == "__main__":
    if len(sys.argv) != 2 or sys.argv[1] not in {"volumes", "cellnumber", "celldensity"}:
        raise SystemExit("Usage: python3 _snapshot_source_grid.py volumes|cellnumber|celldensity")
    main(sys.argv[1])
