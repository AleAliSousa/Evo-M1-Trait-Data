# Heffner_Heffner_1985_Figure6 — figure extraction audit

Original source: `Heffner_Heffner_1985/Heffner_Heffner_1985.pdf`. Item data: `Heffner_Heffner_1985_Figure6.csv`.

## Figure audit replot (2026-11-28)

Run from the repository root: `Rscript --vanilla Heffner_Heffner_1985/Heffner_Heffner_1985_Figure6_replot.R`. The script reads `Heffner_Heffner_1985_Figure6.csv` directly and writes `Heffner_Heffner_1985_Figure6_replot.png` beside it. Assistant inspection against the original source (PDF page 9): 31 paired high- and low-frequency limits reproduce the log-log point cloud and numbered labels. The source regression line and animal silhouette are omitted. Reconcile each paired label and position against the source image. **Human visual signoff: pending.**

## Same-paper result check (2026-11-28)

Run `python3 Heffner_Heffner_1985/reference_tables/check_figure6_against_results.py` from the repository root; it writes `reference_tables/Heffner_Heffner_1985_Figure6_results_crosscheck.csv`. The least-weasel silhouette reads 0.0547 and 59.42 kHz, versus 0.051 and 60.5 kHz in the Results text (+7.25% and −1.79%). The low-frequency percentage is sensitive to the small absolute value. These are approximate marker coordinates, so the differences are recorded for source review rather than treated as exact-equality failures. No measurement was changed. Human signoff remains pending.
