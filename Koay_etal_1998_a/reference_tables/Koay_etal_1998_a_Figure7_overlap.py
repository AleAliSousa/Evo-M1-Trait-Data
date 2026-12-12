"""Measure the overlapping Figure 7 discs from native JPEGs. See item README."""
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
import argparse
import csv
import hashlib
import subprocess
import tempfile
from pathlib import Path

import numpy as np
from PIL import Image, ImageDraw
from scipy.optimize import least_squares
from scipy.special import expit

PAPER = Path(__file__).resolve().parents[1]
ROOT = PAPER.parent
ITEM = "Koay_etal_1998_a_Figure7"
TABLES = PAPER / "reference_tables"
SNAP = PAPER / (ITEM + "_snapshot.csv")
BEFORE = ROOT / "____TODO/reference_captures/koay_overlap_2026-12-02/before" / PAPER.name / SNAP.name
# Isolated filled circles spanning the native page. Exclude the target cluster,
# touching marks, open symbols and points crossed by the regression lines.
CONTROLS = set("1 2 3 4 7 9 15 21 22 25 26 27 28 33 35 36 37 38 39 40 41 42 43 49 55".split())
SOURCES = [(evom1_source_file('Koay_etal_1998_a', 'koay_etal_1998.pdf'), 11),
           (evom1_source_file('Koay_etal_1998_a', 'reference_sources/wayback/Hearing_in_Egyptian_fruit_bat_1998.pdf'), 10)]


def read_csv(path):
    with path.open(newline="", encoding="utf-8-sig") as stream:
        return list(csv.DictReader(stream))


def write_csv(path, records, quoting=csv.QUOTE_MINIMAL):
    with path.open("w", newline="", encoding="utf-8") as stream:
        writer = csv.DictWriter(stream, records[0], lineterminator="\n", quoting=quoting)
        writer.writeheader()
        writer.writerows(records)


def native_page(pdf, page, tmp):
    prefix = tmp / pdf.stem
    subprocess.run(["pdfimages", "-f", str(page), "-l", str(page), "-j", str(pdf), str(prefix)],
                   check=True)
    with Image.open(str(prefix) + "-000.jpg") as im:
        return np.asarray(im.convert("L"))


def circle_coverage(x, y, cx, cy, rx, ry, blur):
    distance = np.sqrt(((x - cx) / rx) ** 2 + ((y - cy) / ry) ** 2)
    return expit((1 - distance) * rx / blur)


def control_shapes(im, before):
    shapes = []
    for row in before:
        if row["figure_id"] not in CONTROLS:
            continue
        sx, sy = (float(row[k]) / 2 for k in ("source_x_px", "source_y_px"))
        cx, cy = round(sx), round(sy)
        y, x = np.mgrid[cy-6:cy+7, cx-6:cx+7]

        def residual(p):
            mx, my, rx, ry, blur, dark, paper = p
            pred = paper - (paper-dark) * circle_coverage(x, y, mx, my, rx, ry, blur)
            return (pred-im[y, x]).ravel()

        fit = least_squares(residual, [sx, sy, 3.6, 3.7, .35, 5, 223],
                            bounds=([sx-3, sy-3, 2.5, 2.5, .07, 0, 180],
                                    [sx+3, sy+3, 5.5, 5.5, 1, 40, 255]),
                            loss="soft_l1", f_scale=8)
        shapes.append(fit.x[2:6])
    assert len(shapes) == len(CONTROLS)
    return np.array(shapes)


def fit_components(im, shape, half_width):
    # The x crop excludes the '4' to the left and '3' to the right. The diagonal
    # exclusion follows the dash centers (approximately x=808,y=582 to x=837,y=578).
    y, x = np.mgrid[578:596, 815:826]
    keep = abs(y - (580.25 - .14*(x-822))) > half_width
    x, y = x[keep], y[keep]
    dark = shape[3]
    paper = np.median(im[599:603, 817:826])
    raw = im[y, x].astype(float)

    def residual(points):
        uncovered = np.ones(len(raw))
        for cx, cy in points.reshape(-1, 2):
            uncovered *= 1 - circle_coverage(x, y, cx, cy, *shape[:3])
        return dark + (paper-dark)*uncovered - raw

    def fit(start):
        n = len(start)//2
        return least_squares(residual, start, bounds=([815, 578]*n, [825, 595]*n),
                             loss="soft_l1", f_scale=8)

    one = fit([820, 586])
    # Use independent positions with the same bounds. Sort after fitting.
    two = min((fit(start) for start in ([820, 583, 820, 589], [818, 585, 822, 586])),
              key=lambda result: result.cost)
    centers = sorted(two.x.reshape(-1, 2), key=lambda point: point[1])
    return centers, np.mean(abs(one.fun)), np.mean(abs(two.fun))


def calibrate(axis, pixel):
    ticks = [r for r in read_csv(TABLES/(ITEM+"_native_tick_calibration.csv")) if r["axis"] == axis]
    scale, origin = np.polyfit(np.log10([float(r["printed_value"]) for r in ticks]),
                               [float(r["native_pixel"]) for r in ticks], 1)
    return 10 ** ((pixel-origin)/scale)


def save_overlay(im, centers):
    left, top, right, bottom = 795, 571, 847, 603
    scale = 8
    crop = Image.fromarray(im[top:bottom, left:right]).convert("RGB").resize(
        ((right-left)*scale, (bottom-top)*scale), Image.Resampling.NEAREST)
    panel = Image.new("RGB", (2*crop.width + 16, crop.height + 54), "white")
    panel.paste(crop, (0, 24))
    offset = crop.width + 16
    panel.paste(crop, (offset, 24))
    pen = ImageDraw.Draw(panel)
    pen.text((5, 5), "Original paper: Figure 7, p. 380", fill="black")
    pen.text((offset+5, 5), "Approximate centers", fill="black")
    for label, color in [("24", "#d73027"), ("32", "#2166ac")]:
        x, y = centers[label]
        cx, cy = offset+(x-left+.5)*scale, 24+(y-top+.5)*scale
        pen.ellipse((cx-4, cy-4, cx+4, cy+4), outline=color, width=3)
    pen.text((5, crop.height+32), "Lower disc: provisional 24 (red). Upper disc: provisional 32 (blue).", fill="black")
    panel.save(TABLES/(ITEM+"_overlap_source.png"))


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true", help="write the snapshot and model audit")
    args = parser.parse_args()
    before = read_csv(BEFORE)
    audits = []
    primary = None
    paper_image = None
    with tempfile.TemporaryDirectory() as workspace:
        for pdf, page in SOURCES:
            im = native_page(pdf, page, Path(workspace))
            shapes = control_shapes(im, before)
            digest = hashlib.sha256(pdf.read_bytes()).hexdigest()
            for mask in (1.3, 1.8, 2.4, 2.9):
                for quantile in (10, 50, 90):
                    centers, mae_one, mae_two = fit_components(im, np.percentile(shapes, quantile, axis=0), mask)
                    (ux, uy), (lx, ly) = centers
                    audits.append(dict(source=pdf.name, pdf_page=page, source_sha256=digest,
                                       control_size_percentile=quantile, dash_mask_half_width_px=mask,
                                       upper_x_px=round(ux, 3), upper_y_px=round(uy, 3),
                                       lower_x_px=round(lx, 3), lower_y_px=round(ly, 3),
                                       one_disc_mae=round(mae_one, 3), two_disc_mae=round(mae_two, 3)))
                    if pdf == SOURCES[0][0] and mask == 1.8 and quantile == 50:
                        primary = {"24": (lx, ly), "32": (ux, uy)}
                        paper_image = im
    if not all(r["two_disc_mae"] < r["one_disc_mae"] for r in audits):
        raise ValueError("Two circles do not improve every source/mask/size comparison.")
    for row in before:
        label = row["figure_id"]
        if label not in primary:
            continue
        x, y = primary[label]
        row["source_x_px"] = f"{2*x:.1f}"
        row["source_y_px"] = f"{2*y:.1f}"
        row["high_frequency_hearing_limit_khz_as_read"] = f"{calibrate('x', x):.2f}"
        row["low_frequency_hearing_limit_khz_as_read"] = f"{calibrate('y', y):.4f}"
        row["read_method"] = "overlapping_disc_edges"
        position = "lower" if label == "24" else "upper"
        row["note"] = (f"Provisional assignment of the {position} disc to label {label}. "
                       "The two discs overlap beside the dashed line; neither label has a leader.")
    if args.write:
        if SNAP.exists():
            existing = read_csv(SNAP)
            if len(existing) != len(before) or any(
                previous["figure_id"] != measured["figure_id"] or
                (previous["figure_id"] not in primary and previous != measured)
                for previous, measured in zip(existing, before)
            ):
                raise ValueError("Current snapshot differs outside the two reviewed records.")
        write_csv(SNAP, before, csv.QUOTE_ALL)
        write_csv(TABLES/(ITEM+"_overlap_audit.csv"), audits)
        save_overlay(paper_image, primary)
    print("Native centers by provisional label:", primary)
    print("One-disc versus two-disc comparisons:", len(audits))


if __name__ == "__main__":
    main()
