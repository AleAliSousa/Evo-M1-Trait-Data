# Heiss_etal_1984

Heiss, W.-D., Pawlik, G., Herholz, K., Wagner, R., Goldner, H., & Wienhard, K. (1984). Regional kinetic constants and cerebral metabolic rate for glucose in normal human volunteers determined by dynamic positron emission tomography of [18F]-2-fluoro-2-deoxy-D-glucose. *Journal of Cerebral Blood Flow and Metabolism*, 4(2), 212-223. <https://doi.org/10.1038/jcbfm.1984.30>

Dynamic [18F]FDG-PET in seven healthy male volunteers (aged 28-38): the Sokoloff three-compartment model's rate constants (k1, k2, k3) fitted per region, and regional CMRglu computed from the individually fitted constants (kinetic) and from the autoradiographic operational equation with standard constants. 43 side-specific topographic regions, summarised as 22 bilateral/midline regions. Anatomical scope and its limits are assessed in `ANATOMICAL_MATCHING.md` (sampled regions, not whole-structure masks; the Table 3 sizes are sampled ROI sizes).

## Items built (2026-12-06)

| Item | Content | Role |
|---|---|---|
| `Heiss_etal_1984_TABLE1` | TABLE 1 (pp. 216-217): k1, k2, k3 per region and side, both-sides means, 95% CLs, Av. CVs, Av. differences between sides | primary |
| `Heiss_etal_1984_TABLE3` | TABLE 3 (p. 220): kinetic and autoradiographic CMRglu per region and side, sampled sizes, significance of the kinetic-vs-autoradiographic differences | primary |
| `Heiss_etal_1984_TABLE4` | TABLE 4 (p. 221): the present study's autoradiographic CMRglu beside nine earlier studies' values | secondary |

Registration is staged in `registry_changes_heiss1984.csv` (apply with `_tools/registry_apply.R`, then run `_tools/file_list.R` on a full checkout); until then the public TSVs carry the derived codes and each item README says so.

## TABLE 2 — not built as an item (documented skip)

TABLE 2 (p. 219) prints the mean vectors of the paper's four maximum-likelihood clusters of regions. Those centroids are the paper's own analysis output, derived from TABLE 1, not measurements; following the documented-skip precedent for analysis-output tables, no registry item is made of it. Its content is not lost: `internal_checks/Heiss_etal_1984_TABLE1_internal_check.R` checks all twelve centroid values against the means of TABLE 1's both-sides values over each cluster's member regions — **12 pass of 12** — and the cluster membership is recorded in that script.

## Checks summary (R runs, 2026-12-06)

* TABLE 1 reader table checks: 65 pass, 1 mismatch of 66 (Primary visual cortex k3 both-sides mean; pooled, kept as printed — see the item README).
* TABLE 3 reader table checks: 22 pass of 22.
* TABLE 1 internal check (Abstract ranges, six printed correlations, TABLE 2 centroids): 25 pass, 1 mismatch of 26 (the Abstract's k3 maximum, 0.0823 vs the table's 0.0822; kept as printed in both places).
* TABLE 4 internal check (Present study column vs TABLE 3): 44 pass of 44.

## Later re-report

Heiss et al. (2004, *J Nucl Med* 45: 1811-1815; built in this repo as `Heiss_etal_2004`) cites this paper; its older comparison column accounts for differing lumped constants — do not silently replace this paper's native Table 3 kinetic/autoradiographic values with the 2004 column (see `ANATOMICAL_MATCHING.md`). Any value-level comparison with the 2004 paper belongs with the cross-publication comparisons, not in this folder.
