# de Jager et al. 2022 — transverse foramen ↔ vertebral artery calibration

**Status: DATA STAGED AND VERIFIED — not yet wired into any merge.** The paper's two
tables are transcribed and internally cross-checked. Nothing in the repo reads this
folder yet. **Read the caveats below before wiring it in — one of them invalidates the
originally planned fossil pathway.**

de Jager E, Prigge L, Amod N, Oettlé A, Beaudet A (2022) *Exploring the relationship
between soft and hard tissues: the example of vertebral arteries and transverse
foramina.* **J. Anat.** 241(2), 447–452. doi:10.1111/joa.13681 (open access, CC BY-NC).

## Why this paper is here

The fossil brain-glucose merge (`../__merging_fossil_brain_glucose/`) estimates
whole-brain glucose use from **arterial canal size**, and both existing arterial teams
calibrate that relationship on **extant** animals and then apply it to fossil foramina:

- `Seymour_flow` — carotid **foramen** → ICA flow (extant primate calibration,
  `../Seymour_etal_2015/`).
- `Boyer_ACA_scaled` / `Boyer_ACA_ecvpred` — total arterial canal area (carotid +
  **vertebral**) → BGU (extant euarchontan calibration, `../Boyer_Harrington_2018/`).

Boyer's vertebral contribution for fossils is currently **predicted from ECV** (the
`Boyer_ACA_ecvpred` upper-bound team), not measured. de Jager et al. 2022 supplies the
missing **extant-human calibration for the vertebral artery**: cross-sectional area of
the cervical **transverse foramen** → cross-sectional area of the **vertebral artery**,
measured in the same living individuals by contrast CT, C1–C6. Same logic as
Seymour/Boyer: **calibrate on living animals**, **apply to a fossil**.

## What the paper actually provides

**Sample.** 16 living humans (5 F, 11 M), 21–75 y, South African, scans collected for
clinical indications at one Gauteng academic referral hospital; post-contrast CT of the
neck (Philips 128 Ingenuity / GE Optima 660), 0.5–1 mm slices. Cross-sectional areas
segmented in Avizo v9.0 on a best-fit plane through each foramen. Inter/intra-observer
differences < 5% — though that test was two observers remeasuring **one** individual, so
it is not a general error bound. The authors call it a *pilot study*.

**Model form.** Areas were log10-transformed (Shapiro–Wilk rejected normality), so:

```
log10(VA_area_mm2) = slope · log10(TF_area_mm2) + intercept
```

Back-transform with `10^(...)`. **No smearing / retransformation correction is given.**

**Analysis tables**

| File | Content |
|---|---|
| `deJager_etal_2022_calibration.csv` | Table 2 — slope, intercept, Pearson r, per level × side. **C2–C6 only, 15 rows.** |
| `deJager_etal_2022_Table1.csv` | Table 1 — mean and min–max foramen and artery areas, C1–C6, both sides. Descriptive reference distribution. |

### Table 1 source and analysis

Table 1 is on printed p. 450 (PDF p. 4). Its frozen CSV preserves the caption, the RF/LF/RA/LA column order, the six vertebral section headings, each printed Mean/Range pair and the overall Mean/Range pair, which has no vertebral heading. The ranges remain single cells, including the printed C5 RF range of 17.0–52.99 mm². Source PDF (held in the private source repository: `deJager_etal_2022/de Jager-2022-Exploring the relationship betwe.pdf`) · [Frozen Table 1](deJager_etal_2022_Table1_snapshot.csv)

The Table 1 reader expands each Mean/Range pair into four analysis rows, in printed column order. It decodes the structure and side, separates the two range limits, and labels the final pair `level = all`. The printed overall LF mean of 32.24 mm² is preserved. The mean of the six LF level means is 32.40 mm². The reader carries the study-wide sample size of 16 from Methods §2.1, printed p. 448 (PDF p. 2). That passage describes “16 individuals (including 5 females and 11 males)”. Each analysis row is a summary of the study cohort. [Table 1 reader](deJager_etal_2022_Table1.R) · [Analysis CSV](deJager_etal_2022_Table1.csv) · [Field definitions](reference_tables/deJager_etal_2022_definitions.csv)

From the repository root, run `Rscript deJager_etal_2022/deJager_etal_2022_Table1.R` to rebuild Table 1 and its registered public TSV. The frozen table was checked against the PDF text and rendered page. The rebuilt 28 analysis records reproduce the earlier values, order and eight columns. Human source review remains pending.

Foramen areas span 13.40–71.25 mm²; artery areas 4.53–29.40 mm². Foramen area is large
at C1–C2, dips at C3–C4, and rises again to C6; **artery area stays nearly constant**
(mean 10.6–12.8 mm²) all the way up. That flatness is why the foramen is only a moderate
predictor.

### Table 2 source and calibration

Printed p. 451 (PDF p. 5) gives 18 regressions. The snapshot keeps the caption, five printed columns, vertebral group labels and blank continuation cells. Each superscript `ᵃ` is attached to its printed Pearson correlation, and the last row gives the footnote. The snapshot includes the three C1 fits. [Frozen Table 2](deJager_etal_2022_Table2_snapshot.csv)

From the repository root, `Rscript deJager_etal_2022/deJager_etal_2022.R` runs the Table 1 reader, builds the calibration from the 15 marked C2–C6 fits and writes the calibration check. It adds the study sample size from Methods §2.1, the log transform described in §2.4 and the matching foramen ranges from Table 1. A bilateral row uses the lowest and highest of the two side-specific range limits to flag extrapolation. The `r2` and `p_value` cells stay blank because Table 2 reports Pearson *r* and a significance mark. The rebuilt CSV preserves the 15 original rows, all 15 fields and the published decimal precision of the coefficients. The rendered table was compared with the snapshot, including all 15 significance marks. Human source review remains pending. [Calibration CSV](deJager_etal_2022_calibration.csv) · [Field definitions](reference_tables/deJager_etal_2022_definitions.csv)

### C1 is excluded on purpose

Table 2 prints C1 coefficients, but the correlation is **not significant** there
(r = 0.38 right, 0.41 left, 0.23 both). The paper reports R² "much lower for C1", and
particularly high RMSE and MAE for the **C1 left side specifically** (Table S1). The atlas
foramen is large relative to the artery passing through it, plausibly because of C1's
pivotal biomechanical role. Note the authors do *not* forbid the C1 equations — they print
them, and say that because atlas and axis are often recovered as fossils, "investigating
the predictive power of such structures was essential". The printed C1 rows are recorded
here **for the record only** and are deliberately kept out of the machine-readable
calibration so nothing downstream can pick them up silently:

| Level | Side | r | Intercept | Slope |
|---|---|---|---|---|
| C1 | Right | 0.38 (n.s.) | 0.4104 | 0.3854 |
| C1 | Left | 0.41 (n.s.) | −0.1194 | 0.7142 |
| C1 | Both | 0.23 (n.s.) | 0.5013 | 0.3236 |

### `side = "both"` — probably means, not pooling

The Table 2 caption says the combined coefficients come from "considering the **mean
values of both sides**". We read that as a regression on the per-individual mean of left
and right, i.e. **n stays 16 rather than 32**. Flagging it as an **inference**: no n is
printed for those rows, and the running text elsewhere calls them the formulas "combining
both sides". If the distinction matters for your use (weighting, error propagation), treat
it as unresolved. The authors offer a combined equation at all because their t-test found
no significant left–right asymmetry.

## Verification performed

No per-individual areas are published in the paper, so the house refit-and-verify policy
used for Boyer/Seymour cannot be applied. Be precise about why, because it is narrower than
it looks: the Data Availability Statement is **conditional and about the scans**, not the
derived measurements — "*CT scans cannot be made publicly available as sharing these data
requires ethical clearance from the Research Ethics committee.*" Supplementary **Table S1 has
not been retrieved or inspected**; it is described in a leave-one-out cross-validation
context and probably holds RMSE/MAE/R², but the sentence "we applied a leave-one-out
cross-validation approach to the data set that contains value measurements from the two
sides separately and together (Table S1)" can also be read as S1 containing the dataset.
**Worth downloading S1 before concluding a refit is impossible**; if it holds per-individual
areas, redo this folder as a proper refit.

Pending that, the transcription is checked four ways by `deJager_etal_2022.R`, all passing:

1. **Text vs table.** The three C2 equations quoted in the running text (p. 450)
   reproduce the C2 rows of Table 2 exactly.
2. **Prediction at the mean.** Each level's mean foramen area (Table 1) pushed through
   its own equation lands within **5.8%** of that level's mean artery area, and almost
   always slightly low — the expected direction for a back-transformed log–log fit.
3. **Range coherence.** The `side = "both"` foramen ranges are the outer envelope of the
   printed right and left ranges.
4. **Independent reproduction of a published summary.** The paper states arteries occupy
   ~35% of foramen area. Recomputing from the transcribed Table 1 over C1–C6 gives
   **35.2%** — an independent confirmation that Table 1 was transcribed correctly.

The R script passes the four checks above and writes the per-row report to
`deJager_etal_2022_calibration_check.csv`.

Separately, every number in both CSVs was re-derived from the PDF by an independent
audit pass: all 45 Table 2 coefficients and all 84 Table 1 values match the print, signs
and all.

> **Transcription note.** The Discussion says the 35% figure was "computed using the
> measurements for C1-C2". C1–C2 alone actually gives 29.8%; C1–C6 gives 35.2%. The
> printed range is almost certainly a typo for C1–C6, consistent with the Results
> section's "Overall … approximately 35%". Recorded, not corrected.

## ⚠ Caveats — read before wiring this into the merge

**1. The authors restrict the equations to fossil *humans*.** Verbatim: "*Because our study
is restricted to extant humans, at this stage we recommend that our equations are applied
to fossil humans only.*" This is the firmest constraint on the whole pathway, and it rules
out australopiths.

**2. The planned fossil specimen is also the wrong vertebra.** The integration plan pointed
at Beaudet et al. (2020), *The **atlas** of StW 573* — an atlas is **C1**, the one level
where the correlation is not significant. Two independent problems therefore hit that
specimen at once: it is an australopith (caveat 1) *and* it is a C1. Note the paper does
not itself forbid C1 use — it prints C1 coefficients and calls testing atlas/axis
predictive power "essential" precisely because those elements fossilise well. So the C1
point is a quality argument, not a prohibition; **caveat 1 is the reason StW 573 should be
dropped.**

A usable specimen needs to be fossil *Homo*, with a preserved **C2–C6** transverse foramen.
The paper cites atlas/axis material (Lovejoy et al. 1982 on Hadar A.L. 333; Gómez-Olivencia
et al. 2007 on the Sima de los Huesos upper cervical spine; Beaudet et al. 2020) as
motivation, not as a candidate list — A.L. 333 is *A. afarensis* and so fails caveat 1, and
Gómez-Olivencia is upper cervical, meaning only its **C2** qualifies. Sima de los Huesos is
the most promising lead on both counts, but the specific element still has to be checked.

**3. Three incompatible bone→lumen assumptions would collide.** The fraction of foramen
area occupied by the artery is assumed differently in each component:

| Source | VA lumen area as % of canal area | Basis |
|---|---|---|
| de Jager et al. 2022 | **~35%** | measured, contrast CT, 16 humans |
| `../__flow_comparison/` (`lumen radius = canal radius / 1.4`) | **~51%** | geometric rule of thumb |
| Boyer & Harrington 2019, *Homo sapiens* | **63%** | their own estimate |

The three figures are not strictly commensurable — Boyer & Harrington's 63% is a
lumen/canal ratio for *H. sapiens*, the `/1.4` is a radius rule of thumb (→ 51.0% by area),
and de Jager's 35% is a ratio of sample *mean* areas pooled across C1–C6 — but they are
doing the same job in the pipeline. Feeding a de Jager VA area into Boyer's BGU regression
mixes a measured 35% with a fitted 63%, which **we expect to bias the result downward**
relative to the existing `Boyer_ACA_*` teams (an inference, not something either paper
states; it should be quantified, not assumed). This has to be a deliberate, documented
choice, not a silent one. Note also that de Jager gives the VA **area directly**, so the
`/1.4` lumen approximation is not needed for the vertebral artery at all.

**4. Small, clinical, single-population sample.** n = 16 from one South African hospital,
scans collected for clinical indications, ages 21–75. The authors call the data
preliminary. Per-row n is not printed; 16 is taken from the Methods and is consistent with
which correlations are flagged significant.

**5. Log–log retransformation bias.** Uncorrected back-transformation gives a
geometric-mean-like prediction, biased low. Visible as the systematically negative
deviations in the check file.

## Revised integration plan

Superseding the scaffold's original plan (which assumed StW 573):

0. **Retrieve supplementary Table S1** and confirm it holds only cross-validation metrics.
   If it turns out to contain per-individual areas, rebuild this folder as a genuine refit.
1. ~~Refit from raw areas~~ — not possible from the paper itself; coefficients transcribed
   and verified instead. **Done**, pending step 0.
2. **Pick a usable fossil.** Stage a source folder for a fossil ***Homo*** **C2–C6** with a
   measured transverse-foramen area. Sima de los Huesos is the most promising lead
   (Gómez-Olivencia et al. 2007), but check which element actually preserves the foramen —
   that material is upper cervical, so only C2 would qualify.
3. Fossil transverse-foramen area → **VA area directly** (this calibration). No `/1.4` step.
4. VA area → lumen radius → VA flow via the wall-shear-stress allometry and Poiseuille
   physics already in `../__flow_comparison/`.
5. Add VA flow to carotid flow → total encephalic flow → Boyer's BGU regression, **with
   caveat 3 documented in the merge README**.
6. New team in `../__merging_fossil_brain_glucose/build_fossil_brain_glucose_merge.py`,
   **filtered only where a measured fossil foramen exists**; keep ECV-predicted VA in
   `*_unfiltered.csv` exactly as `Boyer_ACA_ecvpred` is handled today.
7. Regenerate `fossil_brain_glucose_long/wide/unfiltered.csv`; update that merge's
   references and caveats.

## Files in this folder

| File | Status | Purpose |
|---|---|---|
| `deJager_etal_2022.README.md` | this file | scope, verification, caveats |
| `de Jager-2022-Exploring the relationship betwe.pdf` | staged | the paper |
| `deJager_etal_2022_Table2_snapshot.csv` | frozen | printed Table 2 coefficients and significance footnote, C1–C6 |
| `deJager_etal_2022_calibration.csv` | **done** | Table 2 coefficients, C2–C6 × 3 sides |
| `deJager_etal_2022_Table1_snapshot.csv` | frozen | printed Table 1 layout, labels and ranges |
| `deJager_etal_2022_Table1.csv` | **done** | reshaped Table 1 descriptive areas, C1–C6 and overall |
| `deJager_etal_2022_calibration_check.csv` | verified | per-row calibration checks |
| `deJager_etal_2022_Table1.R` | verified | registered item reader for the Table 1 analysis CSV and public TSV |
| `deJager_etal_2022.R` | verified | paper command for Table 1, calibration, validation and the `estimate_VA_area()` accessor |
| `reference_tables/deJager_etal_2022_definitions.csv` | **done** | column definitions |
| _(supplementary Table S1)_ | **TODO** | not retrieved; assumed to be cross-validation metrics, unverified — see step 0 |
