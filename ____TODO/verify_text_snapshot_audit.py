"""Verify the text audit, or export a single item with the common CSV schema."""
import argparse
import csv
import hashlib
import re
import sys
import unicodedata
from collections import Counter, defaultdict
from pathlib import Path

import openpyxl

TODO = Path(__file__).resolve().parent
ROOT = TODO.parent
sys.path.insert(0, str(ROOT / "_tools"))
from analysis_export_parity import compare_exports


def rows(path, delimiter=","):
    with path.open(encoding="utf-8-sig", newline="") as stream:
        return list(csv.DictReader(stream, delimiter=delimiter))


def normalized(value):
    return unicodedata.normalize("NFC", str(value or ""))


def audit_path(relative):
    """Resolve historical capitalization consistently on case-sensitive checkouts."""
    path = ROOT / relative
    if path.is_file():
        return path
    path = ROOT
    for part in Path(relative).parts:
        matches = [p for p in path.iterdir() if normalized(p.name).casefold() == normalized(part).casefold()]
        assert len(matches) == 1, ("missing or ambiguous audit path", relative, part)
        path = matches[0]
    return path


def matches_digest(path, expected):
    data = path.read_bytes()
    if hashlib.sha256(data).hexdigest() == expected:
        return True
    if path.suffix.lower() in {".csv", ".tsv"}:
        # Older audit hashes used the working copy's native text line endings.
        lf = data.replace(b"\r\n", b"\n")
        return any(hashlib.sha256(text).hexdigest() == expected
                   for text in (lf, lf.replace(b"\n", b"\r\n")))
    return False


def verify(claims):
    book = openpyxl.load_workbook(ROOT / "__ReadMe.xlsx", read_only=True, data_only=True)
    sheet = iter(book["Sheet1"].values)
    header = next(sheet)
    registry = {normalized(row[9]): row for row in sheet if row[9]}
    assert header[9] == "Item name" and header[10] == "Item encoded"
    ledger = rows(TODO / "text_snapshot_audit_ledger.csv")
    items = {row["item"]: row for row in ledger}
    assert len(items) == len(ledger), "duplicate item"
    for item, row in registry.items():
        if "text" in item.lower() or re.search("text|prose", str(row[14]), re.I):
            assert item in items, ("unclassified registry candidate", item)
    captures = {normalized(row["snapshot"]).casefold() for row in ledger}
    for pattern in ("*/*[Tt]ext*_snapshot.*", "*/reference_tables/*[Tt]ext*_snapshot.*"):
        for path in ROOT.glob(pattern):
            if path.suffix.lower() in {".xlsx", ".csv"}:
                assert normalized(path.relative_to(ROOT)).casefold() in captures, ("unclassified snapshot", path)
    ids = {row["claim_id"] for row in claims}
    assert len(ids) == len(claims), "duplicate claim ID"
    counts = Counter(row["item"] for row in claims)
    dispositions = defaultdict(set)
    for row in claims:
        item = row["item"]
        assert item in items and row["authoritative_claim"] in ids, row["claim_id"]
        for key in ("source_file", "source_locator", "source_field", "value_as_captured",
                    "comparison", "assistant_evidence", "snapshot_record"):
            assert row[key].strip(), (row["claim_id"], key)
        assert audit_path(row["snapshot"]).is_file(), row["snapshot"]
        dispositions[item].add(row["comparison"])
        if row["comparison"] != "checked":
            assert row["next_source_action"], row["claim_id"]
    for item, row in items.items():
        assert counts[item] == int(row["matrix_claims"]), item
        if row["snapshot_sha256"]:
            assert matches_digest(audit_path(row["snapshot"]), row["snapshot_sha256"]), ("changed snapshot", item)
        if row["source_comparison"] == "excluded/duplicate":
            assert counts[item] == 0 and row["assistant_evidence"], item
            continue
        assert counts[item] and row["next_action"] and row["internal_check"] and row["cited_primary_status"], item
        complete = dispositions[item] == {"checked"}
        assert complete == (row["source_comparison"] == "checked at extracted scope"), item
        live_record = registry.get(row["registry_item"])
        original = str(live_record[38] or "") if live_record else ""
        assert row["human_signoff"] == (original if original.startswith("Checked snapshot") else "pending"), item
    figures = {normalized(row["item"]): row for row in rows(TODO / "figure_snapshot_audit_ledger.csv")}
    for link in rows(TODO / "text_snapshot_figure_crosswalk.csv"):
        assert link["text_item"] in counts
        figure = link["figure_ledger_item"]
        if figure:
            assert link["text_item"] in figures[figure]["text_audit_items"].split(" | "), link
    for check in rows(TODO / "text_snapshot_internal_checks.csv"):
        agrees = abs(float(check["observed"]) - float(check["reference"])) <= float(check["tolerance"]) + 1e-7
        assert agrees == (check["result"] == "agrees"), check
    diffs = rows(TODO / "text_snapshot_output_diff.csv")
    for path, sha in {(r["output"], r["after_sha256"]) for r in diffs}:
        assert matches_digest(audit_path(path), sha), ("changed rebuilt output", path)
    for item in {r["item"] for r in diffs}:
        local = audit_path(Path(items[item]["snapshot"]).parent / (item + ".csv"))
        public = audit_path(Path("__Public/comparative-data") / (registry[item][10] + ".tsv"))
        status, detail = compare_exports(item, local, public)
        assert status == "literal" or (status, detail) == ("writer quoting", "literal"), (
            "CSV/TSV disagreement", item, status, detail)
    print(f"{len(ledger)} dispositions, {len(counts)} live items, {len(claims)} unique claims. Checks passed.")


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--item", help="write the named item's matrix to standard output as CSV")
    parser.add_argument("--missing-wording", action="store_true",
                        help="list audit rows with an empty source_wording field for review against the paper-folder evidence")
    args = parser.parse_args()
    claims = rows(TODO / "text_snapshot_claim_matrix.csv")
    selection = claims
    if args.item:
        selection = [row for row in claims if row["item"] == normalized(args.item)]
        if not selection:
            parser.error("No live text item with that name")
    if args.missing_wording:
        selection = [row for row in selection if not row["source_wording"].strip()]
    if args.item or args.missing_wording:
        writer = csv.DictWriter(sys.stdout, fieldnames=list(claims[0]), lineterminator="\n")
        writer.writeheader()
        writer.writerows(selection)
    else:
        verify(claims)
