# Changizi 2001 — Figure 3

Changizi MA (2001). *Principles underlying mammalian neocortical scaling.* Biol Cybern 82(3):207–215.
doi:10.1007/s004220000205

Figure 3 axes are **log₁₀(number of cortical areas) versus log₁₀(brain volume in mm³)**. Changizi interprets the slope in relation to neocortical grey-matter scaling.

## Source → Snapshot
The 12 (x, y) points are given only in the **Fig. 3 caption**, not as a printed table, so they were
transcribed by hand to `Changizi__2001_Figure3_snapshot.csv` (column `Species` holds the **common
name**, then `log brain volume`, `log # areas`). Frozen/archival — all cleaning happens in the `.R`.

## Data readable
For analyses of the plotted relationship, use **4.06** for the Marmoset x-coordinate (record `r0008`). The caption-based CSV and TSV carry **4.60** as printed. The [source check below](#marmoset-brain-volume) documents the choice and gives a reproducible substitution.

`Changizi__2001_Figure3.R` → `Changizi__2001_Figure3.csv` (**use this**). It unlogs the two axes
(`10^log`: brain volume truncated to avoid false precision; discrete area count rounded to the nearest integer) and adds a binomial **`Species`**
column. Columns are defined in `reference_tables/Changizi__2001_Figure3_definitions.csv`.

## Species note (DONE)
The caption gives **common names only**. Following the repo policy for common-name tables
(`__merging_volumes/SPECIES_STANDARDIZATION_PLAN.md` §3), a binomial **`Species`** column was added
and the printed labels kept in **`common_name`**. Every mapping is recorded, with its basis, in the
reviewable **`common_name_to_species.csv`** (for sign-off):

- **collection_match** to Finlay et al. 2006 Table 6.1 (the sibling dataset, same Kaas/Krubitzer
  mapping literature): hedgehog→*Erinaceus europaeus*, tenrec→*Echinops telfairi* (also stated in
  Changizi's text), opossum→*Didelphis marsupialis*, quoll→*Dasyurus hallucatus*,
  marmoset→*Callithrix jacchus*, cat→*Felis catus*, owl monkey→*Aotus trivirgatus*,
  macaque→*Macaca mulatta* (Finlay's "Rhesus Macaque").
- **research_model / cited source**: star-nosed mole→*Condylura cristata* (Catania & Kaas),
  echidna→*Tachyglossus aculeatus* (Krubitzer et al. 1995 monotreme map), squirrel→*Sciurus
  carolinensis* (Krubitzer 1995, which Changizi cites), human→*Homo sapiens*.

All resolved names except *Tachyglossus aculeatus* are already in `_keys/species_reference.csv`
(this table is not part of any merge, so the reference was not modified).

Pipeline: Source → Snapshot ✅ → Data readable ✅ → Species note ✅ → Online database ✅

## Figure scope and replot check (2026-11-28)

The caption prints 11 plotted animal coordinates and one hypothetical human value, `(6.13, 1.70)`, introduced in prose as an added point that would change the slope. The human value is faithfully retained in the snapshot and item CSV, but the original plotted panel stops at x = 5.5 and does not show it. The separate replot therefore displays the 11 source markers and leaves the hypothetical human off panel.

Run `Rscript --vanilla Changizi__2001/Changizi__2001_Figure3_replot.R` from the repository root to read the item CSV and save `Changizi__2001_Figure3_replot.png`. The assistant checked the caption values, marker positions, log10 axes and 11-point shape against PDF p. 5. The published regression line is omitted; text labels in the replot can overlap at close points. Human visual signoff remains pending.

## Internal inverse-log check (2026-11-28)

The printed `log_n_areas` values are rounded log10 counts. The previous reader used `trunc(10^log_n_areas)`, which biased four counts downward (star-nosed mole 3 instead of 4, quoll 10 instead of 11, marmoset 21 instead of 22, cat 23 instead of 24). It now rounds the recovered discrete count. The frozen caption snapshot and printed log values were not changed; the item CSV and public TSV were rebuilt, and the existing replot was rerun. Brain-volume back-transforms retain their documented approximate truncation. Human source/snapshot signoff remains pending.

## Replot comparison for Figure3 on 2026-12-02

The panel puts Marmoset left of Cat. The caption reverses their horizontal order. The paired view shows both, with the same published regression and horizontal guide at 1.0. Run `Rscript --vanilla 'Changizi__2001/Changizi__2001_Figure3_replot.R'` from the repository root for the adjacent PNG. Source comparison used PDF p. 5.

The x-axis is log₁₀ **brain volume in mm³**. The caption uses the proportional scaling of brain and grey-matter volume to interpret the slope. The caption record and public TSV keep Marmoset (4.60, 1.34) and Cat (4.49, 1.38). The printed panel instead places Marmoset at approximately (4.06, 1.35) and Cat at (4.49, 1.38). The source check below resolves which x-coordinate to use for Figure 3.

The [panel readings](reference_tables/Changizi__2001_Figure3_panel_centres.csv) identify each printed diamond by its caption record ID and common name. To inspect the original 1350 × 1000 stencil, run `pdfimages -f 5 -l 5 -png 'Changizi-2001-Principles underlying mammalian.pdf' /tmp/changizi_fig3` from the paper folder. Pixel coordinates start at the upper left. The left and right frame at x = 94 and 1327 represent 2.5 and 5.5. The bottom and top at y = 876 and 12 represent 0 and 2. Manual centre readings are approximate to about 1–2 pixels. Neither panel includes the hypothetical human.

The regression printed below the panel is y = 0.4032x − 0.4988, R² = 0.8197, n = 11. Both views display that equation between the outer observations. The following independent diagnostic reproduces the two coordinate checks from the paper folder.

```r
caption <- read.csv("Changizi__2001_Figure3.csv")
caption <- subset(caption, common_name != "human")
panel <- read.csv("reference_tables/Changizi__2001_Figure3_panel_centres.csv")
compare <- function(x, y) {
  fit <- lm(y ~ x)
  c(intercept = unname(coef(fit)[1]), slope = unname(coef(fit)[2]),
    r_squared = summary(fit)$r.squared)
}
rbind(printed_diamonds = compare(2.5 + 3 * (panel$x_px - 94) / 1233,
                                 2 * (876 - panel$y_px) / 864),
      caption_pairs = compare(caption$log_brain_volume, caption$log_n_areas))
```

The diamond readings give slope 0.4036 and R² 0.8177. The caption pairs give slope 0.3979 and R² 0.8720. The primary item remains the transcription of the caption.

## Marmoset brain volume

Use **(4.06, 1.34)** for the Marmoset in a reconstruction from the caption pairs. The first coordinate follows the diamond and the second retains the caption’s value for 22 cortical areas. Reading the diamond directly gives approximately 1.35 on the y-axis. The caption’s 4.60 is a probable digit transposition.

Hofman (1985), one of the brain-volume sources in Changizi’s legend, lists *Callithrix* spec. under Simii in Table I, p. 30. The **brain volume** column gives **11.5 cm³**. This is 11,500 mm³, whose base-10 logarithm is 4.06070. The printed 4.60 would imply 39.8 cm³. Changizi cites the sources collectively, so attribution of this particular coordinate to Hofman is inferred from the numerical match. Hofman’s table and source key, pp. 30–31 (held in the private source repository: `Hofman__1985/Hofman__1985.pdf`) · [Existing Hofman item](../Hofman__1985/Hofman__1985_TableI.README.md)

Changing only the Marmoset x-coordinate in the 11 caption pairs gives slope 0.40329, intercept −0.49857 and R² 0.82006. Changizi gives 0.4032, −0.4988 and 0.8197, respectively. The original caption pairs give R² 0.87197. A second check adds the caption’s hypothetical human. With the corrected x, the 12 rounded caption pairs give slope 0.34041 and R² 0.84312 (published 0.34 and 0.8429). The human remains outside the plotted fit.

```r
d <- read.csv("Changizi__2001_Figure3.csv")
m <- which(d$record_id == "r0008" & d$common_name == "marmoset")
stopifnot(length(m) == 1L, d$log_brain_volume[m] == 4.60)
d$log_brain_volume[m] <- 4.06
d$brain_volume_mm3[m] <- trunc(10^d$log_brain_volume[m])  # same inverse-log convention as the reader
summary(lm(log_n_areas ~ log_brain_volume, data = d, subset = common_name != "human"))
```

Hofman’s reference 9 for this row is Schlenska (1974). Hofman gives the genus only and supplies no sample size for this row. Changizi’s area-count mapping to *C. jacchus* does not establish the identity or number of the animals measured for brain volume. The original Schlenska table remains an [open source request](../____TODO/text_snapshot_audit_plan.md). Count the Hofman volume once across this citation chain.
