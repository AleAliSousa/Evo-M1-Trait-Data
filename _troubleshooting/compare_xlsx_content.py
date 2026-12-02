#!/usr/bin/env python3
"""Did anything real change between two versions of a workbook? Read-only.

    python3 _troubleshooting/compare_xlsx_content.py OLD.xlsx NEW.xlsx
    python3 _troubleshooting/compare_xlsx_content.py --head Some_Paper_2001/table.xlsx ...
    python3 _troubleshooting/compare_xlsx_content.py --git-modified

The first form compares two files. --head compares each working file with the
version committed at Git HEAD; --git-modified does that for every .xlsx/.xlsm
that Git lists as modified. Run the Git forms from inside the repository.

Compares, in this order: the package parts (which ZIP members differ once
decompressed), the sheet names and their order, merged cells, and every
cell's value and formula. Numbers are compared as numbers (1 and 1.0 are
equal). Cell formatting is compared only when styles.xml is identical in both.
See broken_xlsx_files.md beside this script.

Exit status: 0 same content, 1 content differs, 2 could not compare.
Needs only Python 3 (and git for the Git forms). Never changes a file in the
repository; the Git forms write the HEAD version to a temporary file and
delete it afterwards.
"""
import argparse
import os
import posixpath
import subprocess
import sys
import tempfile
import zipfile
from urllib.parse import unquote
# ElementTree is used here only to READ workbook XML.
import xml.etree.ElementTree as ET

METADATA_PREFIXES = ("docprops/", "customxml/", "[trash]/", "xl/printersettings/", "xl/theme/")
METADATA_NAMES = ("[content_types].xml", "xl/calcchain.xml")


def local(tag):
    return tag.rsplit("}", 1)[-1]


def col_number(letters):
    n = 0
    for ch in letters:
        n = n * 26 + ord(ch) - 64
    return n


def col_letters(n):
    s = ""
    while n:
        n, r = divmod(n - 1, 26)
        s = chr(65 + r) + s
    return s


def is_metadata(name):
    low = name.lower()
    return low.startswith(METADATA_PREFIXES) or low in METADATA_NAMES or low.endswith(".rels")


def text_of(el):
    """Visible text of a shared or inline string: every <t>, skipping phonetic runs."""
    out = []

    def walk(node):
        for child in node:
            tag = local(child.tag)
            if tag == "rPh":
                continue
            if tag == "t":
                out.append(child.text or "")
            else:
                walk(child)
    walk(el)
    return "".join(out)


class Workbook:
    def __init__(self, path):
        self.path = path
        self.zip = zipfile.ZipFile(path)
        self.names = {i.filename: i for i in self.zip.infolist() if not i.filename.endswith("/")}
        self.lower = {n.lower(): n for n in self.names}
        self.rels = self._rels("xl/workbook.xml")
        self.sheets = self._sheets()
        self.strings = self._strings()

    def read(self, name):
        return self.zip.read(self.lower.get(name.lower(), name))

    def _rels(self, part):
        folder, base = posixpath.split(part)
        rels_name = posixpath.join(folder, "_rels", base + ".rels")
        out = {}
        if rels_name.lower() not in self.lower:
            return out
        for r in ET.fromstring(self.read(rels_name)):
            if (r.get("TargetMode") or "").lower() == "external":
                continue
            t = unquote(r.get("Target") or "")
            target = posixpath.normpath(t.lstrip("/") if t.startswith("/") else posixpath.join(folder, t))
            out[r.get("Id")] = (r.get("Type") or "", target)
        return out

    def _sheets(self):
        wb = ET.fromstring(self.read("xl/workbook.xml"))
        sheets = []
        for el in wb.iter():
            if local(el.tag) != "sheet":
                continue
            rid = next((v for k, v in el.attrib.items() if k.startswith("{") and local(k) == "id"), None)
            rtype, part = self.rels.get(rid, ("", None))
            sheets.append((el.get("name"), part if rtype.endswith("/worksheet") else None))
        return sheets

    def _strings(self):
        part = next((p for t, p in self.rels.values() if t.endswith("/sharedStrings")), None)
        if not part or part.lower() not in self.lower:
            return []
        return [text_of(si) for si in ET.fromstring(self.read(part)) if local(si.tag) == "si"]

    def cells(self, part):
        """{ref: (kind, value, formula, style)} and the set of merged ranges for one worksheet."""
        cells, merged = {}, set()
        if not part or part.lower() not in self.lower:
            return cells, merged
        row_no, prev_col = 0, 0
        sheet_data = None
        with self.zip.open(self.lower[part.lower()]) as fh:
            for event, el in ET.iterparse(fh, events=("start", "end")):
                tag = local(el.tag)
                if event == "start":
                    if tag == "sheetData":
                        sheet_data = el
                    elif tag == "row":
                        r = el.get("r")
                        row_no = int(r) if r and r.isdigit() else row_no + 1
                        prev_col = 0
                    continue
                if tag == "c":
                    ref = el.get("r")
                    if ref:
                        letters = ref.rstrip("0123456789")
                        prev_col = col_number(letters)
                    else:
                        prev_col += 1
                        ref = "%s%d" % (col_letters(prev_col), row_no)
                    kind = el.get("t") or "n"
                    value, formula = None, None
                    for child in el:
                        ct = local(child.tag)
                        if ct == "v":
                            value = child.text
                        elif ct == "f":
                            formula = (child.get("t") or "", (child.text or "").strip(), child.get("ref") or "",
                                       child.get("si") or "" if not (child.text or "").strip() else "")
                        elif ct == "is":
                            value = text_of(child)
                    if kind == "s" and value is not None:
                        try:
                            value = self.strings[int(value)]
                        except (ValueError, IndexError):
                            value = "<missing shared string %s>" % value
                        kind = "str"
                    elif kind in ("inlineStr", "str"):
                        kind = "str"
                    cells[ref] = (kind, value, formula, el.get("s") or "0")
                elif tag == "row":
                    if sheet_data is not None:
                        sheet_data.clear()
                elif tag == "mergeCell":
                    merged.add(el.get("ref"))
        return cells, merged


def same_value(a, b):
    (ka, va), (kb, vb) = a, b
    if va in (None, "") and vb in (None, ""):
        return True  # an empty-text cell and no cell read the same (NA in R)
    if va == vb and ka == kb:
        return True
    if ka == "n" and kb == "n" and va is not None and vb is not None:
        try:
            return float(va) == float(vb)
        except ValueError:
            return False
    return False


def show(v):
    s = repr(v) if v is not None else "(empty)"
    return s if len(s) <= 60 else s[:57] + "...'"


def compare(path_a, path_b, max_lines=20, label_a="A", label_b="B", brief=False):
    """Returns (status, short_reason, lines). status: 'identical', 'same', 'differs'."""
    lines = []
    with open(path_a, "rb") as fa, open(path_b, "rb") as fb:
        if fa.read() == fb.read():
            return "identical", "byte-for-byte identical", ["The two files are byte-for-byte identical."]
    a, b = Workbook(path_a), Workbook(path_b)

    # 1. package parts
    only_a = sorted(set(a.names) - set(b.names))
    only_b = sorted(set(b.names) - set(a.names))
    changed = sorted(n for n in set(a.names) & set(b.names) if a.zip.read(n) != b.zip.read(n))
    meta = [n for n in only_a + only_b + changed if is_metadata(n)]
    content = [n for n in only_a + only_b + changed if not is_metadata(n)]

    def tag(n):
        return n + (" [only in %s]" % label_a if n in only_a else " [only in %s]" % label_b if n in only_b else "")
    lines.append("Package parts that differ: %d" % (len(meta) + len(content)))
    if content:
        lines.append("   content : " + ", ".join(tag(n) for n in content))
    if meta:
        lines.append("   metadata: " + ", ".join(tag(n) for n in meta))

    # 2. sheets
    names_a, names_b = [s for s, _ in a.sheets], [s for s, _ in b.sheets]
    differs = False
    if names_a == names_b:
        lines.append("Sheets: same names and order (%s)" % ", ".join(names_a))
    else:
        differs = True
        lines.append("Sheets DIFFER: %s has %s; %s has %s" % (label_a, names_a, label_b, names_b))

    # 3. cells
    styles_same = True
    for part in ("xl/styles.xml",):
        in_a, in_b = part in a.lower, part in b.lower
        styles_same = in_a == in_b and (not in_a or a.read(part) == b.read(part))
    parts_b = dict(b.sheets)
    total_cells, style_diffs = 0, 0
    detail = []
    for name, part_a in a.sheets:
        if name not in parts_b:
            continue
        ca, ma = a.cells(part_a)
        cb, mb = b.cells(parts_b[name])
        total_cells += len(ca)
        diffs = []
        for ref in sorted(set(ca) | set(cb), key=lambda r: (int(r.lstrip("ABCDEFGHIJKLMNOPQRSTUVWXYZ") or 0),
                                                            col_number(r.rstrip("0123456789")))):
            x, y = ca.get(ref), cb.get(ref)
            vx = (x[0], x[1]) if x else ("n", None)
            vy = (y[0], y[1]) if y else ("n", None)
            fx, fy = (x[2] if x else None), (y[2] if y else None)
            if not same_value(vx, vy):
                diffs.append("%s!%s value %s -> %s" % (name, ref, show(vx[1]), show(vy[1])))
            if fx != fy:
                diffs.append("%s!%s formula %s -> %s" % (name, ref, show(fx[1] if fx else None),
                                                         show(fy[1] if fy else None)))
            if styles_same and (x[3] if x else "0") != (y[3] if y else "0"):
                style_diffs += 1
        if ma != mb:
            diffs.append("%s merged cells: %s only in %s; %s only in %s" % (
                name, sorted(ma - mb)[:5], label_a, sorted(mb - ma)[:5], label_b))
        if diffs:
            differs = True
            detail.append("%s: %d difference%s" % (name, len(diffs), "" if len(diffs) == 1 else "s"))
            detail.extend("   " + d for d in diffs[:max_lines])
            if len(diffs) > max_lines:
                detail.append("   ... (%d more)" % (len(diffs) - max_lines))
    if detail:
        lines.extend(detail)
    else:
        lines.append("Cells: every value, formula and merged range is the same (%s cells compared)"
                     % format(total_cells, ","))
    if styles_same:
        if style_diffs:
            lines.append("Formatting: %d cells use a different cell format" % style_diffs)
    else:
        lines.append("Formatting: not compared (styles.xml differs)")

    if differs:
        lines.append("VERDICT: CONTENT DIFFERS")
        reason = "; ".join(d for d in detail if not d.startswith("   ")) or "sheets differ"
        return "differs", reason, lines
    lines.append("VERDICT: SAME CONTENT; only the package parts listed above differ"
                 + (" (and cell formatting)" if style_diffs else ""))
    reason = "parts differ: " + ", ".join((meta + content)[:4]) + (" ..." if len(meta + content) > 4 else "")
    if style_diffs:
        reason += "; formatting of %d cells" % style_diffs
    return "same", reason, lines


def git(args, cwd, binary=False):
    out = subprocess.run(["git"] + args, cwd=cwd, stdout=subprocess.PIPE, stderr=subprocess.PIPE)
    if out.returncode != 0:
        raise RuntimeError(out.stderr.decode("utf-8", "replace").strip() or "git failed")
    return out.stdout if binary else out.stdout.decode("utf-8", "replace")


def compare_with_head(path, args):
    path = os.path.abspath(path)
    folder = os.path.dirname(path)
    top = git(["rev-parse", "--show-toplevel"], folder).strip()
    rel = os.path.relpath(path, top).replace(os.sep, "/")
    if not os.path.exists(path):
        return "differs", "deleted from the working tree", []
    try:
        blob = git(["show", "HEAD:" + rel], top, binary=True)
    except RuntimeError:
        return "new", "not in HEAD (a new file)", []
    fd, tmp = tempfile.mkstemp(suffix=".xlsx", prefix="head_")
    try:
        with os.fdopen(fd, "wb") as fh:
            fh.write(blob)
        return compare(tmp, path, args.max, "HEAD", "working copy")
    finally:
        os.remove(tmp)


def main():
    ap = argparse.ArgumentParser(description="Compare the content of two versions of a workbook (read-only).")
    ap.add_argument("files", nargs="*", help="OLD.xlsx NEW.xlsx, or with --head the workbooks to check")
    ap.add_argument("--head", action="store_true", help="compare each file with its version at Git HEAD")
    ap.add_argument("--git-modified", action="store_true",
                    help="compare every .xlsx/.xlsm that Git lists as modified with its HEAD version")
    ap.add_argument("--max", type=int, default=20, help="differences to list per sheet (default 20)")
    args = ap.parse_args()

    if args.git_modified or args.head:
        if args.git_modified:
            try:
                top = git(["rev-parse", "--show-toplevel"], os.getcwd()).strip()
                listed = git(["-c", "core.quotepath=false", "diff", "--name-only", "-z", "HEAD", "--",
                              "*.xlsx", "*.xlsm", "*.XLSX", "*.XLSM"], top)
            except (RuntimeError, OSError) as e:
                print("Git could not list modified files: %s" % e, file=sys.stderr)
                return 2
            paths = [os.path.join(top, p) for p in listed.split("\0") if p]
            if not paths:
                print("Git lists no modified .xlsx/.xlsm files.")
                return 0
        else:
            paths = args.files
            if not paths:
                ap.error("--head needs at least one workbook")
        tally = {}
        worst = 0
        for p in paths:
            try:
                status, reason, lines = compare_with_head(p, args)
            except (RuntimeError, OSError, zipfile.BadZipFile, ET.ParseError, KeyError) as e:
                status, reason, lines = "error", "could not compare: %s" % e, []
            tally[status] = tally.get(status, 0) + 1
            label = {"identical": "IDENTICAL", "same": "SAME CONTENT", "differs": "CONTENT DIFFERS",
                     "new": "NEW FILE", "error": "NOT COMPARED"}[status]
            print("%-16s %s\n%17s%s" % (label, os.path.relpath(p), "", reason))
            if status == "differs" and len(paths) == 1:
                print("\n".join("   " + l for l in lines))
            worst = max(worst, {"identical": 0, "same": 0, "new": 0, "differs": 1, "error": 2}[status])
        print("\n%d workbook%s: %s" % (len(paths), "" if len(paths) == 1 else "s",
                                      ", ".join("%d %s" % (n, s) for s, n in sorted(tally.items()))))
        return worst

    if len(args.files) != 2:
        ap.error("give two workbooks (OLD.xlsx NEW.xlsx), or use --head / --git-modified")
    a, b = args.files
    for p in (a, b):
        if p.lower().endswith(".xls"):
            print("%s is a binary .xls file, which this script cannot read; compare it in R with readxl." % p)
            return 2
    try:
        status, reason, lines = compare(a, b, args.max)
    except (OSError, zipfile.BadZipFile, ET.ParseError, KeyError) as e:
        print("Could not compare: %s" % e, file=sys.stderr)
        return 2
    print("A: %s\nB: %s" % (a, b))
    print("\n".join(lines))
    return 1 if status == "differs" else 0


if __name__ == "__main__":
    sys.exit(main())
