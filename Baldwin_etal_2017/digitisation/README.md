# Digitisation pipeline (Baldwin et al. 2017 Figs 6, 7, 11, 12)

Python scripts that produced the frozen `*_snapshot.csv` files. The snapshots are frozen; rerunning is only for audit.

1. `extract_native.py` checks that `fig<N>_native.png` (the embedded JPEGs, native px) are identical to the PDF's images.
2. `stage1.py` runs template detection of white dots and grey Xs → `det_auto.json`. Panel registrations are frozen in `regs_frozen.json` (fitted residuals in `stage1.log`).
3. `build_sites.py` applies `manual_edits.csv` (hand additions and one removal, each with a reason). `snap=2` rows take the position of the same site registered from a sibling panel.
4. `make_snapshot.py` does the tile colours (`palette.py`), ratio classes, threshold circles (`thresh.py`), B/R letters (`letters_manual.csv`, read by eye), the threshold override (`thr_overrides.csv`), site keys and the scale bars.
5. `export.py` writes the snapshots, calibration tables and the legend-colour table. `check_png.py` writes the digitisation-check PNGs.

Review helpers: `review.py`, `montage.py`, `zoom.py`. Run them from this folder: `python3 make_snapshot.py && python3 export.py && python3 check_png.py`. A rerun reproduced the frozen Figure 7 snapshot byte for byte (2026-12-04).
