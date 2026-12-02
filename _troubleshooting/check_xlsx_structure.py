#!/usr/bin/env python3
"""Read-only structural check of Excel workbooks (.xlsx, .xlsm).

Looks for the defects that have broken workbooks in this project before, and for
the usual causes of Excel's "We found a problem with some content" warning.
See broken_xlsx_files.md beside this script. It never writes anything.

    python3 _troubleshooting/check_xlsx_structure.py __ReadMe.xlsx
    python3 _troubleshooting/check_xlsx_structure.py Some_Paper_2001/      every workbook below a folder
    python3 _troubleshooting/check_xlsx_structure.py --quiet .             whole repository, problems only

Levels
    ERROR  Excel is likely to show its recovery warning, or to refuse the file
    WARN   inconsistent; Excel usually opens it, but it is worth fixing
    INFO   not a defect, but explains odd behaviour in R, Git or Excel

Exit status: 0 no ERROR, 1 at least one ERROR, 2 nothing to check.
A clean result means none of the known defects was found, not that Excel will
open the file: reopening it in desktop Excel is the final check.
Needs only Python 3.
"""
import argparse
import os
import posixpath
import re
import sys
import zipfile
from urllib.parse import unquote
# ElementTree is used here only to READ workbook XML. Never use it to write
# workbook XML: it renames namespace prefixes (see broken_xlsx_files.md).
import xml.etree.ElementTree as ET

REL_NS = ("http://schemas.openxmlformats.org/officeDocument/2006/relationships",
          "http://purl.oclc.org/ooxml/officeDocument/relationships")
WORKBOOK_EXT = (".xlsx", ".xlsm", ".xltx", ".xltm")
SKIP_DIRS = {".git", "__pycache__", "node_modules", ".Rproj.user", ".claude"}
CELL_REF = re.compile(r"^([A-Z]{1,3})([1-9][0-9]*)$")
NOTE = "see _troubleshooting/broken_xlsx_files.md"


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


def short_type(rel_type):
    return rel_type.rsplit("/", 1)[-1]


def examples(items, n=5):
    items = list(items)
    more = len(items) - n
    return ", ".join(items[:n]) + (", ... (%d more)" % more if more > 0 else "")


class Report:
    def __init__(self, path):
        self.path = path
        self.items = []
        self.summary = ""

    def add(self, level, message, hint=None):
        self.items.append((level, message, hint))

    def levels(self):
        return {lvl for lvl, _, _ in self.items}


def check_workbook(path):
    rep = Report(path)
    try:
        size = os.path.getsize(path)
        with open(path, "rb") as fh:
            head = fh.read(8)
    except OSError as e:
        rep.add("ERROR", "cannot read the file: %s" % e,
                "if it is cloud-only, let OneDrive download it and try again")
        return rep
    if size == 0:
        rep.add("ERROR", "empty file (0 bytes)",
                "usually a cloud-only placeholder or an interrupted download; restore the version "
                "Git or a backup holds (%s, section 4)" % NOTE)
        return rep
    if not zipfile.is_zipfile(path):
        if head.startswith(b"\xd0\xcf\x11\xe0"):
            rep.add("WARN", "not a ZIP package: a password-protected workbook, or an old binary .xls "
                            "with an .xlsx name; this check cannot look inside it")
        elif head.lstrip().startswith(b"<"):
            rep.add("ERROR", "text, not a workbook (a saved web page or a download error message?)")
        else:
            rep.add("ERROR", "not a valid ZIP package (truncated or damaged)",
                    "restore the version Git or a backup holds (%s, section 4)" % NOTE)
        return rep
    try:
        z = zipfile.ZipFile(path)
    except (zipfile.BadZipFile, OSError) as e:
        rep.add("ERROR", "cannot open the ZIP package: %s" % e)
        return rep
    with z:
        _check_package(z, rep)
    return rep


def _check_package(z, rep):
    try:
        bad = z.testzip()
        problem = "damaged ZIP member %s: its data fail the CRC check" % bad if bad else None
    except Exception as e:  # unsupported compression, truncated member, ...
        problem = "damaged ZIP package: %s" % e
    if problem:
        rep.add("ERROR", problem, "restore the version Git or a backup holds (%s, section 4)" % NOTE)
        return

    names = [i.filename for i in z.infolist() if not i.filename.endswith("/")]
    lower = {}
    dupes = []
    for n in names:
        if n.lower() in lower:
            dupes.append(n)
        lower[n.lower()] = n
    if dupes:
        rep.add("ERROR", "the ZIP package holds the same part twice: %s" % examples(dupes))

    def exists(part):
        return part.lower() in lower

    # ---- every XML part: well-formed, and namespace prefixes declared ----------
    parsed = {}
    for n in names:
        low = n.lower()
        if not low.endswith((".xml", ".rels", ".vml")):
            continue
        data = z.read(n)
        text = data.decode("utf-8", "replace")
        declared = set(re.findall(r"\bxmlns:([A-Za-z_][\w.\-]*)\s*=", text))
        listed = []
        for m in re.finditer(r"\b[\w.\-]+:(?:Ignorable|Requires)\s*=\s*\"([^\"]*)\"", text):
            listed.extend(m.group(1).split())
        missing = sorted({p for p in listed if p not in declared})
        if missing:
            rep.add("ERROR", "%s: namespace prefixes listed as ignorable/required but never declared: %s"
                    % (n, ", ".join(missing)),
                    "the part was re-written by a generic XML library (e.g. Python's ElementTree), which "
                    "renamed or dropped prefixes; restore the original declarations (%s, section 1)" % NOTE)
        generated = sorted(set(re.findall(r"\bxmlns:(ns\d+)\s*=", text)), key=lambda p: int(p[2:]))
        # Only Excel's own workbook, sheet, styles and strings parts: SharePoint's customXml
        # parts and openpyxl's VML drawings use ns0, ns1, ... legitimately.
        if generated and re.match(r"xl/(worksheets/)?[^/]+\.xml$", low):
            quoted = " Its XML declaration uses single quotes." if text.lstrip().startswith("<?xml version='") else ""
            rep.add("WARN", "%s: automatically generated namespace prefixes (%s): the part was re-saved by a "
                            "generic XML library.%s" % (n, ", ".join(generated[:4]), quoted),
                    "harmless only if every prefix Excel needs is still declared (checked above)")
        if low == "xl/workbook.xml" and re.search(r"<[A-Za-z_][\w.\-]*:workbook\b", text):
            rep.add("INFO", "xl/workbook.xml uses a prefixed main namespace (<x:workbook>): Excel reads it, "
                            "R openxlsx 4.2.8 does not",
                    "read it in R through _helpers/openxlsx_compat.R")
        if low.startswith("xl/worksheets/") and low.endswith(".xml"):
            continue  # worksheets are parsed below, as a stream
        try:
            parsed[n] = ET.fromstring(data)
        except ET.ParseError as e:
            level = "WARN" if low.endswith(".vml") else "ERROR"
            rep.add(level, "%s: not well-formed XML (%s)" % (n, e))

    # ---- content types ---------------------------------------------------------
    ct = parsed.get(lower.get("[content_types].xml", ""))
    if ct is None:
        rep.add("ERROR", "[Content_Types].xml is missing or unreadable")
    else:
        defaults = {(e.get("Extension") or "").lower() for e in ct if local(e.tag) == "Default"}
        overrides = {(e.get("PartName") or "").lower() for e in ct if local(e.tag) == "Override"}
        untyped = []
        for n in names:
            if n == "[Content_Types].xml" or n.startswith("[trash]/"):
                continue  # [trash]/ holds parts discarded by an in-place save; Excel ignores it
            base = n.rsplit("/", 1)[-1]
            ext = base.rsplit(".", 1)[-1].lower() if "." in base else ""
            if "/" + n.lower() not in overrides and ext not in defaults:
                untyped.append(n)
        if untyped:
            rep.add("ERROR", "parts with no content type in [Content_Types].xml: %s" % examples(untyped))
        ghosts = sorted(p for p in overrides if not exists(p.lstrip("/")))
        if ghosts:
            rep.add("WARN", "[Content_Types].xml lists parts that are not in the file: %s" % examples(ghosts))

    # ---- relationships ---------------------------------------------------------
    rels = {}
    dangling = []
    for n in names:
        if not n.lower().endswith(".rels"):
            continue
        root = parsed.get(n)
        if root is None:
            continue
        folder, base = posixpath.split(n)
        if posixpath.basename(folder) != "_rels":
            continue
        src_dir = posixpath.dirname(folder)
        src = posixpath.join(src_dir, base[:-5]) if base != ".rels" else ""
        table = rels.setdefault(src, {})
        for r in root:
            if local(r.tag) != "Relationship":
                continue
            rid, rtype, target = r.get("Id"), r.get("Type") or "", r.get("Target") or ""
            if rid in table:
                rep.add("ERROR", "%s: relationship id %s is used twice" % (n, rid))
            if (r.get("TargetMode") or "").lower() == "external":
                table[rid] = (rtype, None)
                continue
            t = unquote(target)
            part = posixpath.normpath(t.lstrip("/") if t.startswith("/") else posixpath.join(src_dir, t))
            table[rid] = (rtype, part)
            if not exists(part):
                dangling.append((n, rid, short_type(rtype), target))
    metadata_kinds = {"customXml", "core-properties", "extended-properties", "custom-properties",
                      "metadata/core-properties", "thumbnail", "customXmlProps"}
    for group, level in ((lambda k: k not in metadata_kinds, "ERROR"), (lambda k: k in metadata_kinds, "WARN")):
        links = [d for d in dangling if group(d[2])]
        if not links:
            continue
        kinds = {k for _, _, k, _ in links}
        hint = None
        if kinds <= {"drawing", "vmlDrawing"}:
            hint = ("openxlsx 4.2.8 writes these links into workbooks that have no drawings; "
                    "_helpers/repair_empty_drawing_rels.R removes them")
        elif level == "WARN":
            hint = ("document-metadata parts (customXml holds SharePoint's metadata): a tool that re-saved the "
                    "workbook dropped the parts but kept the links")
        rep.add(level, "relationships point to parts that are not in the file: %s"
                % examples("%s %s (%s) -> %s" % d for d in links), hint)

    def target(src, kind):
        for rtype, part in rels.get(src, {}).values():
            if part and short_type(rtype) == kind:
                return lower.get(part.lower(), part)
        return None

    def check_rel_ids(part, used):
        missing = sorted(set(used) - set(rels.get(part, {})))
        if missing:
            rep.add("ERROR", "%s refers to relationship ids that its .rels part does not define: %s"
                    % (part, examples(missing)))

    for n, root in parsed.items():
        if n.lower().endswith(".rels"):
            continue
        used = [v for el in root.iter() for k, v in el.attrib.items()
                if k.startswith("{") and k[1:].split("}", 1)[0] in REL_NS]
        check_rel_ids(n, used)

    # ---- workbook --------------------------------------------------------------
    wb_part = target("", "officeDocument") or lower.get("xl/workbook.xml")
    wb = parsed.get(wb_part) if wb_part else None
    if wb is None:
        rep.add("ERROR", "the workbook part (xl/workbook.xml) is missing or unreadable")
        return
    sheets = []   # (name, sheetId, part)
    seen = {}
    for el in wb.iter():
        name = local(el.tag)
        if name == "sheet":
            rid = next((v for k, v in el.attrib.items() if local(k) == "id" and k.startswith("{")), None)
            entry = rels.get(wb_part, {}).get(rid)
            part = lower.get(entry[1].lower(), entry[1]) if entry and entry[1] else None
            kind = short_type(entry[0]) if entry else ""
            sname = el.get("name") or ""
            sheets.append((sname, el.get("sheetId"), part, kind))
            key = sname.casefold()
            if key in seen:
                rep.add("ERROR", "two sheets are called %r" % sname)
            seen[key] = True
            if len(sname) > 31 or re.search(r"[\[\]:*?/\\]", sname) or not sname.strip():
                rep.add("ERROR", "invalid sheet name %r (at most 31 characters, none of [ ] : * ? / \\)" % sname)
        elif name == "calcPr" and (el.get("fullCalcOnLoad") or "").lower() in ("1", "true"):
            rep.add("INFO", "fullCalcOnLoad is set: Excel recalculates the whole workbook on opening, so it may "
                            "ask to save changes even when nothing was edited")

    # ---- shared strings and styles ----------------------------------------------
    sst_part = target(wb_part, "sharedStrings")
    n_strings, sst_count = None, None
    if sst_part and sst_part in parsed:
        sst = parsed[sst_part]
        n_strings = sum(1 for el in sst if local(el.tag) == "si")
        unique = sst.get("uniqueCount")
        if unique is not None and unique.isdigit() and int(unique) != n_strings:
            rep.add("WARN", "%s: uniqueCount says %s strings; the part holds %d" % (sst_part, unique, n_strings))
        c = sst.get("count")
        sst_count = int(c) if c is not None and c.isdigit() else None
    styles_part = target(wb_part, "styles")
    n_xf = None
    if styles_part and styles_part in parsed:
        for el in parsed[styles_part]:
            if local(el.tag) == "cellXfs":
                n_xf = sum(1 for x in el if local(x.tag) == "xf")

    # ---- worksheets, streamed ----------------------------------------------------
    formulas_by_part = {}
    total_cells = total_formulas = string_refs = 0
    checked_sheets = 0
    all_sheets_read = True
    for sname, sheet_id, part, kind in sheets:
        if kind not in ("worksheet", "chartsheet", "dialogsheet") or not part or not exists(part):
            all_sheets_read = False  # reported above as a missing or dangling relationship
            continue
        if kind != "worksheet":
            continue
        checked_sheets += 1
        res = _scan_sheet(z, part, n_strings, n_xf)
        formulas_by_part[part] = res["formulas"]
        total_cells += res["cells"]
        total_formulas += len(res["formulas"])
        string_refs += res["string_refs"]
        where = "%s (%s)" % (part, sname)
        if res["parse_error"]:
            rep.add("ERROR", "%s: not well-formed XML (%s)" % (where, res["parse_error"]))
            all_sheets_read = False
            continue
        check_rel_ids(part, res["rel_ids"])
        if res["out_of_order"]:
            rows = res["out_of_order"]
            first = rows[0]
            rep.add("ERROR", "%s: cells out of column order in %d row%s: %s (first: %s after %s)"
                    % (where, len(rows), "" if len(rows) == 1 else "s", examples(r for r, _, _ in rows),
                       first[1], first[2]),
                    "Excel needs A, B, ..., Z, AA, ... within each row. Reorder the existing <c> elements "
                    "in those rows and change nothing else (%s, section 1)" % NOTE)
        if res["duplicates"]:
            rep.add("ERROR", "%s: the same cell appears twice: %s" % (where, examples(res["duplicates"])))
        if res["bad_rows"]:
            rep.add("ERROR", "%s: rows out of order or repeated: %s" % (where, examples(res["bad_rows"])))
        if res["bad_refs"]:
            rep.add("ERROR", "%s: invalid or misplaced cell references: %s" % (where, examples(res["bad_refs"])))
        if res["bad_strings"]:
            rep.add("ERROR", "%s: cells point to shared strings that do not exist (%d strings): %s"
                    % (where, n_strings, examples(res["bad_strings"])))
        if res["bad_styles"]:
            rep.add("ERROR", "%s: cells use cell formats that do not exist (%d formats): %s"
                    % (where, n_xf, examples(res["bad_styles"])))
        dim, last = res["dimension"], res["last"]
        if dim and last and dim.upper() == "A1" and last != "A1":
            rep.add("INFO", "%s: the recorded size (dimension A1) is smaller than the data (up to %s); readers "
                            "that trust it, such as openpyxl in read-only mode, see too little" % (where, last))
    if all_sheets_read and sst_count is not None and n_strings is not None and sst_count != string_refs:
        rep.add("INFO", "%s: count says %d shared-string cells; the sheets have %d (common in files written "
                        "by scripts and usually harmless; corrected in __ReadMe.xlsx on 26 Oct 2026)"
                % (sst_part, sst_count, string_refs))

    # ---- calculation chain ---------------------------------------------------------
    cc_part = target(wb_part, "calcChain")
    if cc_part and cc_part in parsed:
        by_id = {sid: (sname, part) for sname, sid, part, kind in sheets}
        no_formula, no_sheet = [], 0
        current = None
        for el in parsed[cc_part]:
            if local(el.tag) != "c":
                continue
            current = el.get("i") or current
            sname, part = by_id.get(current, (None, None))
            if part is None or part not in formulas_by_part:
                no_sheet += 1
            elif el.get("r") not in formulas_by_part[part]:
                no_formula.append("%s!%s" % (sname, el.get("r")))
        if no_formula or no_sheet:
            what = []
            if no_formula:
                what.append("%d cell%s with no formula (%s)" % (len(no_formula), "" if len(no_formula) == 1 else "s",
                                                               examples(no_formula, 3)))
            if no_sheet:
                what.append("%d entr%s for a sheet that does not exist" % (no_sheet, "y" if no_sheet == 1 else "ies"))
            rep.add("ERROR", "%s lists %s" % (cc_part, " and ".join(what)),
                    "Excel rebuilds this optional part: delete it together with its entries in "
                    "xl/_rels/workbook.xml.rels and [Content_Types].xml (%s, section 1)" % NOTE)

    rep.summary = "%d sheet%s, %s cell%s, %s formula%s" % (
        checked_sheets, "" if checked_sheets == 1 else "s", format(total_cells, ","),
        "" if total_cells == 1 else "s", format(total_formulas, ","), "" if total_formulas == 1 else "s")


def _scan_sheet(z, part, n_strings, n_xf):
    res = {"cells": 0, "formulas": set(), "string_refs": 0, "rel_ids": [], "out_of_order": [],
           "duplicates": [], "bad_rows": [], "bad_refs": [], "bad_strings": [], "bad_styles": [],
           "dimension": None, "last": None, "parse_error": None}
    row_no = 0
    prev_col, prev_ref = 0, None
    row_flagged = False
    max_row = max_col = 0
    sheet_data = None
    try:
        with z.open(part) as fh:
            for event, el in ET.iterparse(fh, events=("start", "end")):
                tag = local(el.tag)
                if event == "start":
                    for k, v in el.attrib.items():
                        if k.startswith("{") and k[1:].split("}", 1)[0] in REL_NS:
                            res["rel_ids"].append(v)
                    if tag == "sheetData":
                        sheet_data = el
                    elif tag == "row":
                        r = el.get("r")
                        new = int(r) if r and r.isdigit() else row_no + 1
                        if new <= row_no:
                            res["bad_rows"].append(str(new))
                        row_no = new
                        prev_col, prev_ref, row_flagged = 0, None, False
                    elif tag == "dimension":
                        res["dimension"] = (el.get("ref") or "").split(":")[-1]
                    continue
                if tag == "c":
                    res["cells"] += 1
                    ref = el.get("r")
                    if ref:
                        m = CELL_REF.match(ref)
                        if not m:
                            res["bad_refs"].append(ref)
                            el.clear()
                            continue
                        col, row = col_number(m.group(1)), int(m.group(2))
                        if row != row_no:
                            res["bad_refs"].append("%s in row %d" % (ref, row_no))
                    else:
                        col = prev_col + 1
                        ref = "%s%d" % (col_letters(col), row_no)
                    if col == prev_col:
                        res["duplicates"].append(ref)
                    elif col < prev_col and not row_flagged:
                        res["out_of_order"].append((str(row_no), ref, prev_ref))
                        row_flagged = True
                    if col > prev_col:
                        prev_col, prev_ref = col, ref
                    max_row, max_col = max(max_row, row_no), max(max_col, col)
                    has_formula = False
                    value = None
                    for child in el:
                        t = local(child.tag)
                        if t == "f":
                            has_formula = True
                        elif t == "v":
                            value = child.text
                    if has_formula:
                        res["formulas"].add(ref)
                    if el.get("t") == "s":
                        res["string_refs"] += 1
                        if n_strings is not None and value is not None:
                            if not value.strip().isdigit() or int(value) >= n_strings:
                                res["bad_strings"].append(ref)
                    s = el.get("s")
                    if n_xf is not None and s is not None and (not s.isdigit() or int(s) >= n_xf):
                        res["bad_styles"].append(ref)
                elif tag == "row":
                    if sheet_data is not None:
                        sheet_data.clear()
    except ET.ParseError as e:
        res["parse_error"] = str(e)
    if max_row:
        res["last"] = "%s%d" % (col_letters(max_col), max_row)
    return res


def collect(paths):
    found, skipped_xls = [], []
    for p in paths:
        if os.path.isdir(p):
            for dirpath, dirnames, filenames in os.walk(p):
                dirnames[:] = sorted(d for d in dirnames if d not in SKIP_DIRS)
                for f in sorted(filenames):
                    if f.startswith(("~$", "._")):
                        continue
                    low = f.lower()
                    full = os.path.join(dirpath, f)
                    if low.endswith(WORKBOOK_EXT):
                        found.append(full)
                    elif low.endswith(".xls"):
                        skipped_xls.append(full)
        elif os.path.isfile(p):
            if p.lower().endswith(".xls"):
                skipped_xls.append(p)
            else:
                found.append(p)
        else:
            print("Not found: %s" % p, file=sys.stderr)
    return found, skipped_xls


def main():
    ap = argparse.ArgumentParser(description="Read-only structural check of .xlsx/.xlsm workbooks.")
    ap.add_argument("paths", nargs="+", help="workbooks and/or folders to search")
    ap.add_argument("-q", "--quiet", action="store_true", help="list only workbooks with an ERROR or WARN")
    args = ap.parse_args()

    files, xls = collect(args.paths)
    if not files and not xls:
        print("No workbooks found.", file=sys.stderr)
        return 2
    counts = {"ERROR": 0, "WARN": 0, "INFO": 0, "OK": 0}
    for path in files:
        rep = check_workbook(path)
        lv = rep.levels()
        status = "ERROR" if "ERROR" in lv else "WARN" if "WARN" in lv else "INFO" if "INFO" in lv else "OK"
        counts[status] += 1
        if args.quiet and status in ("OK", "INFO"):
            continue
        print(os.path.relpath(path) if not os.path.isabs(path) else path)
        if not rep.items:
            print("  OK     %s; none of the known defects found" % rep.summary)
        for level, message, hint in sorted(rep.items, key=lambda x: ("ERROR", "WARN", "INFO").index(x[0])):
            print("  %-6s %s" % (level, message))
            if hint:
                print("         -> %s" % hint)
        if rep.items and rep.summary:
            print("         (%s)" % rep.summary)
    for p in xls:
        if not args.quiet and len(files) + len(xls) <= 20:
            print("%s\n  SKIP   binary .xls: not checked (compare values in R with readxl)" % p)
    print("\nChecked %d workbook%s: %d with errors, %d with warnings only, %d clean (%d of them with notes)."
          % (len(files), "" if len(files) == 1 else "s", counts["ERROR"], counts["WARN"],
             counts["OK"] + counts["INFO"], counts["INFO"]))
    if xls:
        print("Skipped %d binary .xls file%s." % (len(xls), "" if len(xls) == 1 else "s"))
    return 1 if counts["ERROR"] else 0


if __name__ == "__main__":
    sys.exit(main())
