"""Rebuild the discovery portion of the figure snapshot audit ledger.

Run from the repository root. Existing review fields are retained by item key.
The classification is intentionally conservative: review a row before treating
its provisional class as final.
"""

import csv
import re
import unicodedata
from pathlib import Path
from figure_live_registry import FigureRegistry

ROOT = Path(__file__).resolve().parent.parent
LEDGER = ROOT / "____TODO" / "figure_snapshot_audit_ledger.csv"
EXTS = {".csv", ".tsv", ".xlsx", ".xls", ".docx", ".doc"}
SOURCE_EXTS = {".pdf", ".tif", ".tiff", ".jpg", ".jpeg", ".png"}
FIELDS = [
    "item", "snapshot", "classification", "classification_evidence",
    "source_candidates", "source_availability", "source_locator",
    "source_snapshot_comparison", "comparison_evidence", "replot_script",
    "replot_png", "replot_review", "correction", "output_comparison",
    "human_visual_signoff", "next_action", "text_audit_items",
]


def canonical(value):
    """macOS filenames may be decomposed even when registry/CSV names are NFC."""
    return unicodedata.normalize("NFC", value)


def classify(item, fmt):
    low = fmt.lower()
    if re.search(r"^table/figure|^table \(.*figure|^printed table", low):
        return "exclude: figure-adjacent or supplied table"
    if "figure legend" in low or "snapshot of caption, legend" in low:
        return "caption/legend text; numeric replot not applicable"
    if "figure diagram" in low:
        return "figure diagram/annotations; numeric replot not applicable"
    if "no dataset extraction" in low:
        return "needs classification: registry says no extraction"
    if "qualitative" in low or item == "Chang_etal_2015_Figure2":
        return "figure-derived qualitative"
    if item == "Aschoff__1971_Text":
        return "figure and prose printed values"
    if re.search(r"figure|fig\d|figures|plot|graph", item, re.I) or low.startswith("figure"):
        return "live figure-derived (provisional)"
    if "figure" in low:
        return "needs classification: mixed source"
    return "needs classification"


def main():
    registry = FigureRegistry()
    text_items = {}
    with (ROOT / "____TODO" / "text_snapshot_figure_crosswalk.csv").open(newline="", encoding="utf-8-sig") as f:
        for link in csv.DictReader(f):
            if link["figure_ledger_item"]:
                text_items.setdefault(canonical(link["figure_ledger_item"]), []).append(link["text_item"])
    prior = {}
    if LEDGER.exists():
        with LEDGER.open(newline="", encoding="utf-8-sig") as f:
            prior = {canonical(r["item"]): r for r in csv.DictReader(f)}
    snapshots = {}
    for folder in ROOT.iterdir():
        if not folder.is_dir() or folder.name.startswith("_"):
            continue
        for path in folder.iterdir():
            if (path.is_file() and path.suffix.lower() in EXTS
                    and path.stem.lower().endswith("_snapshot")
                    and re.search(r"fig(?:ure)?s?\s*\d", path.stem, re.I)):
                snapshots[canonical(path.stem[:-9])] = path
    # Add figure-derived snapshots whose item names do not contain Fig.
    for item, reg in registry.rows.items():
        fmt = reg["Source format (table, figure, text; legibility notes)"]
        if not re.search(
            r"^(?:figure\b|table/figure\b|text/figure\b|"
            r"constructed snapshot from a printed figure\b|"
            r"constructed qualitative snapshot from Results and Figures\b|"
            r"table \(journal supplementary dataset sheet .*figure)",
            fmt, re.I,
        ):
            continue
        folder = ROOT / reg["Publication name"]
        for path in folder.glob(item + "_snapshot.*"):
            if path.suffix.lower() in EXTS:
                snapshots.setdefault(item, path)

    rows = []
    for item, snap in sorted(snapshots.items()):
        folder = snap.parent
        reg = registry.rows.get(item, {})
        fmt = reg.get("Source format (table, figure, text; legibility notes)", "")
        source_paths = sorted(p for p in folder.iterdir()
                              if p.is_file() and p.suffix.lower() in SOURCE_EXTS
                              and "replot" not in p.name.lower()
                              and "digitisation_check" not in p.name.lower())
        row = {field: "" for field in FIELDS}
        row.update({
            "item": item,
            "snapshot": canonical(str(snap.relative_to(ROOT))),
            "classification": classify(item, fmt),
            "classification_evidence": ("registry source format: " + fmt[:180]) if fmt else "filename; README review pending",
            "source_candidates": "; ".join(canonical(str(p.relative_to(ROOT))) for p in source_paths),
            "source_availability": "candidate on disk" if source_paths else "local source not found",
            "source_snapshot_comparison": "pending",
            "replot_script": canonical(str((folder / (item + "_replot.R")).relative_to(ROOT))) if (folder / (item + "_replot.R")).exists() else "",
            "replot_png": canonical(str((folder / (item + "_replot.png")).relative_to(ROOT))) if (folder / (item + "_replot.png")).exists() else "",
            "replot_review": "pending verification" if (folder / (item + "_replot.R")).exists() else "pending or not applicable",
            "correction": "none recorded",
            "human_visual_signoff": "pending; assistant checks do not sign off",
            "next_action": "Confirm classification, source locator, and source-to-snapshot comparison.",
        })
        # Keep review work intact on subsequent discovery refreshes.
        for field in ("classification", "classification_evidence", "source_availability",
                      "source_locator", "source_snapshot_comparison", "comparison_evidence",
                      "replot_review", "correction", "output_comparison",
                      "human_visual_signoff", "next_action"):
            if prior.get(item, {}).get(field):
                if field == "classification" and prior[item][field] == "live figure-derived (provisional)":
                    continue
                row[field] = prior[item][field]
        row["text_audit_items"] = " | ".join(text_items.get(item, []))
        rows.append(row)
    registry.check_unchanged()
    with LEDGER.open("w", newline="", encoding="utf-8") as f:
        writer = csv.DictWriter(f, fieldnames=FIELDS)
        writer.writeheader()
        writer.writerows(rows)
    print(f"{len(rows)} ledger rows; {len(snapshots)} discovered snapshots")


if __name__ == "__main__":
    main()
