#!/usr/bin/env python3
"""Explain the "notfound" values in __ReadMe.xlsx Sheet1 column L.

Read-only: changes nothing. Standard library only.

Column L ("Public TSV match ...") looks each row's Item encoded (K) up in the
AUTO_Public_TSV_FileList sheet that _tools/file_list.R writes. This check
compares the registry with the files actually in __Public/comparative-data and
sorts every row without a public TSV into one reason, so you can see which ones
need a script run, which need a registry fix and which are expected.

Usage (from anywhere inside the repository):
    python3 _troubleshooting/check_public_tsv_matches.py
    python3 _troubleshooting/check_public_tsv_matches.py --all   # list every row, not the first 25 per group

Notes:
- Values are the ones last saved in the workbook. Excel recalculates column L
  when it opens the file; file_list.R writes the same values directly.
- Exit status: 0 = nothing needs action, 1 = something needs action (see the end).
"""
import argparse
import os
import re
import sys
import zipfile
import xml.etree.ElementTree as ET
from collections import defaultdict

NS = {"m": "http://schemas.openxmlformats.org/spreadsheetml/2006/main",
      "r": "http://schemas.openxmlformats.org/officeDocument/2006/relationships",
      "pr": "http://schemas.openxmlformats.org/package/2006/relationships"}
LIST_SHEET = "AUTO_Public_TSV_FileList"


def find_root(start):
    d = os.path.abspath(start)
    while True:
        if os.path.exists(os.path.join(d, "__ReadMe.xlsx")):
            return d
        parent = os.path.dirname(d)
        if parent == d:
            sys.exit("No __ReadMe.xlsx found above " + start)
        d = parent


def col_index(ref):
    letters = re.match(r"[A-Z]+", ref).group(0)
    n = 0
    for ch in letters:
        n = n * 26 + ord(ch) - 64
    return n


def read_sheets(path, wanted):
    """Return {sheet: {row: {col: (value, formula_text)}}} for the wanted sheets."""
    with zipfile.ZipFile(path) as z:
        shared = []
        if "xl/sharedStrings.xml" in z.namelist():
            for si in ET.fromstring(z.read("xl/sharedStrings.xml")).findall("m:si", NS):
                shared.append("".join(t.text or "" for t in si.iter("{%s}t" % NS["m"])))
        wb = ET.fromstring(z.read("xl/workbook.xml"))
        rels = ET.fromstring(z.read("xl/_rels/workbook.xml.rels"))
        target = {r.get("Id"): r.get("Target") for r in rels.findall("pr:Relationship", NS)}
        out = {}
        for s in wb.find("m:sheets", NS).findall("m:sheet", NS):
            name = s.get("name")
            if name not in wanted:
                continue
            t = target[s.get("{%s}id" % NS["r"])].lstrip("/")
            part = t if t.startswith("xl/") else "xl/" + t
            rows = defaultdict(dict)
            for c in ET.fromstring(z.read(part)).iter("{%s}c" % NS["m"]):
                ref = c.get("r")
                row = int(re.search(r"\d+", ref).group(0))
                f = c.find("m:f", NS)
                v = c.find("m:v", NS)
                kind = c.get("t")
                if kind == "s" and v is not None:
                    val = shared[int(v.text)]
                elif kind == "inlineStr":
                    val = "".join(x.text or "" for x in c.iter("{%s}t" % NS["m"]))
                else:
                    val = v.text if v is not None and v.text is not None else ""
                rows[row][col_index(ref)] = (val, (f.text or "") if f is not None else None)
            out[name] = rows
        return out


def main():
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--all", action="store_true", help="list every row in each group")
    args = ap.parse_args()
    show = None if args.all else 25

    root = find_root(os.path.dirname(os.path.abspath(__file__)))
    public = os.path.join(root, "__Public", "comparative-data")
    files = sorted(os.listdir(public))
    tsv = [f for f in files if f.lower().endswith(".tsv")]
    tsv_set = set(tsv)
    files_set = set(files)
    tsv_lower = defaultdict(list)
    for f in tsv:
        tsv_lower[f.lower()].append(f)
    stems = defaultdict(list)
    for f in files:
        stems[os.path.splitext(f)[0]].append(f)

    sheets = read_sheets(os.path.join(root, "__ReadMe.xlsx"), {"Sheet1", LIST_SHEET})
    s1 = sheets["Sheet1"]
    listed = [s1v for _, s1v in sorted(
        (r, cells.get(1, ("", None))[0]) for r, cells in sheets.get(LIST_SHEET, {}).items())]
    listed = [x for x in listed if x]

    def cell(r, c):
        return s1.get(r, {}).get(c, ("", None))

    needs_action = False
    print("Repository:", root)
    print(f"__Public/comparative-data: {len(tsv)} .tsv files ({len(files) - len(tsv)} other files)")
    print(f"{LIST_SHEET}: {len(listed)} names")

    # 1. Lookup bound in column L versus the length of the list.
    bounds = defaultdict(int)
    for r in s1:
        if r == 1:
            continue
        f = cell(r, 12)[1]
        if f:
            for b in set(re.findall(r"\$A\$1:\$A\$(\d+)", f)):
                bounds[int(b)] += 1
    print("\n1. Column L lookup range")
    if not bounds:
        print("   No explicit column-L formulas found.")
    for b, n in sorted(bounds.items()):
        flag = ""
        if b < max(len(listed), len(tsv)):
            flag = (f"  <-- TOO SHORT: names past row {b} can only show notfound. "
                    "Raise lookup_rows in _tools/file_list.R and re-run it.")
            needs_action = True
        print(f"   {n} formula(s) look up $A$1:$A${b}{flag}")

    # 2. Is the generated list current?
    missing_from_list = sorted(tsv_set - set(listed))
    gone_from_folder = sorted(set(listed) - tsv_set)
    print("\n2. Generated list versus the folder")
    if missing_from_list or gone_from_folder:
        needs_action = True
        print(f"   {len(missing_from_list)} TSV(s) in the folder but not in the list; "
              f"{len(gone_from_folder)} listed but no longer in the folder.")
        print("   -> run: Rscript _tools/file_list.R")
    else:
        print("   Current (same names as the folder).")

    # 3. Registry rows whose TSV is not in the folder, by reason.
    groups = defaultdict(list)
    keys = set()
    n_rows = 0
    for r in sorted(s1):
        if r == 1 or not cell(r, 1)[0].strip():
            continue
        n_rows += 1
        item_number, pub, item, code = (cell(r, 4)[0], cell(r, 8)[0], cell(r, 10)[0], cell(r, 11)[0])
        if code:
            keys.add(code)
        target = code + ".tsv"
        if re.search(r"\._|\.$|\s", code):
            # e.g. a citation whose DOI ends with the sentence's full stop
            groups["FIX REGISTRY: Item encoded holds '._', a final '.' or a space "
                   "(DOI copied with punctuation; put the clean DOI in column C)"].append((r, item, code))
            continue
        if code and target in tsv_set:
            continue
        if not item_number.strip() or not code or code.endswith("_"):
            groups["expected: citation-only row (no Item number)"].append((r, item, code))
        elif tsv_lower.get(target.lower()):
            groups["FIX NAME: a TSV exists with different upper/lower case"].append((r, item, code + "  vs  " + tsv_lower[target.lower()][0]))
        elif code in files_set or stems.get(code):
            groups["expected: public file is not a TSV"].append(
                (r, item, code if code in files_set else ", ".join(stems[code])))
        else:
            script = os.path.join(root, pub, item + ".R")
            if os.path.exists(script):
                with open(script, encoding="utf-8", errors="replace") as fh:
                    writes_public = re.search(r"__Public|comparative-data", fh.read())
                if writes_public:
                    groups["RUN: item script exists but its TSV is missing"].append(
                        (r, item, os.path.relpath(script, root)))
                else:
                    groups["expected: item script writes no public TSV"].append(
                        (r, item, os.path.relpath(script, root)))
            else:
                groups["no item script (unbuilt, reference-only or kept outside the repo)"].append((r, item, code))
    print(f"\n3. Registry rows without a public TSV, or with a malformed name "
          f"({sum(len(v) for v in groups.values())} of {n_rows})")
    if not groups:
        print("   None.")
    for reason in sorted(groups, key=lambda k: (not k.startswith(("FIX", "RUN")), k)):
        rows = groups[reason]
        if reason.startswith(("FIX", "RUN")):
            needs_action = True
        print(f"   {reason}: {len(rows)}")
        for r, item, extra in rows[:show]:
            print(f"     row {r}: {item}  [{extra}]")
        if show and len(rows) > show:
            print(f"     ... {len(rows) - show} more (use --all)")
    run = groups.get("RUN: item script exists but its TSV is missing", [])
    if run:
        print("   To run them all at once: bash _tools/run_missing_registry_item_builds.sh")

    # 4. TSVs that no registry row names.
    orphans = [f for f in tsv if f[:-4] not in keys and f not in keys]
    print(f"\n4. TSVs in the folder that no Item encoded names: {len(orphans)}")
    for f in orphans[:show]:
        print("     " + f)
    if show and len(orphans) > show:
        print(f"     ... {len(orphans) - show} more (use --all)")
    if orphans:
        needs_action = True
        print("   Usually a renamed item or a registry fix that left the old file behind.")
        print("   Check each one; move stale copies out of the repository rather than deleting them.")

    print("\nResult:", "something needs action (see above)." if needs_action else "nothing needs action.")
    return 1 if needs_action else 0


if __name__ == "__main__":
    sys.exit(main())
