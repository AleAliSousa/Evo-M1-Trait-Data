# Brodmann 1913 (Verhandlungen) — Tabelle 1 (total cortical surface & brain weight, mammals)

Brodmann K (1913). *Neue Forschungsergebnisse der Großhirnrindenanatomie mit besonderer Berücksichtigung anthropologischer Fragen.* Verhandlungen der Gesellschaft Deutscher Naturforscher und Ärzte, 85(1), 200–240. The held `Brodmann_1913_Verhandlungen.pdf` title page and Tabelle 1 on p.206 identify this publication. The earlier registry citation named Brodmann's distinct *Neue Ergebnisse über die vergleichende histologische Lokalisation…* paper; that citation was wrong for this local source and was corrected on 2026-11-26. No DOI is assigned; the public file now uses the source-specific alternate ID `Verhandlungen:85:200-240`.

Registry (`__ReadMe.xlsx`): Item name **`Brodmann__1913_Tabelle1`**, encoded `Verhandlungen%3A85%3A200-240_Tabelle1`.

## Why this was built (relation to Smaers 2017)
Smaers et al. 2017 used Brodmann only for a **4-region cortical *surface-area* subset across 10
primates** (`Smaers_etal_2017/comparison/Brodmann_surface_1909.csv`: primary visual, prefrontal,
other association, frontal motor). Brodmann's original Tabelle 1 is much broader — it is the source's
**total cortical surface, sulcal cortex, and brain weight for ~38 taxa spanning every mammal order**
(humans through monotremes). None of those totals, the sulcal-cortex column, the brain weights, or
the non-primate species are in Smaers's subset, so this is genuinely additive data.

## What the data are
One row per taxon (**38 rows**): `CorticalSurface_1hemisphere.mm2` (Rindenfläche of one hemisphere),
`SulcalCortex.mm2` + `SulcalCortex_pct` (Furchenrinde), and `BrainWeight.g` (+ parenthetical
`HemisphereWeight.g`). Surface spans 76 mm² (shrew) to 301,843 mm² (elephant). Sulcal cortex is blank
for the small-brained species where Brodmann reported none (rodents, most insectivores, etc.).

## ⚠️ Reading method & fidelity (scanned 1913 Fraktur)
The `pdftotext` OCR of this 1913 German paper is unreliable (mis-aligned columns, `=`/`:`/`-`
confusion, split rows). Tabelle 1 was therefore **transcribed from a 200-dpi render of the page**
(p.206), read cell-by-cell — the house approach for scanned sources (cf. Weaver 2001). Two notes:
- The human rows carry historical terms verbatim (`Naturmenschen`, `Idioten`); preserved as printed,
  not endorsed.
- Human brain weights (1590/1327) align to the max/min surface rows respectively; the average-surface
  and Naturmenschen/Idioten rows have no weight given.

## Taxonomy (printed names preserved)
`Species_Brodmann1913` and `Genus_printed` keep Brodmann's German + (often obsolete) Latin names
(`Hapale`, `Anthropopithecus`, `Cynocephalus`, `Putorius`, `Centetes`, `Phalangista`, `Proechidna`…).
`Species` gives a best-effort modern binomial, left at **genus + sp.** where the species isn't
determinable (e.g. *Cercopithecus* sp., *Phoca* sp., *Elephas* sp.). A `_keys` harmonisation pass
(token `Brodmann1913`) should be added before any merge.

## Source → Snapshot → Data readable  (scanned PDF → snapshot required)
`Brodmann_1913_Verhandlungen.pdf` p.206 → **`Brodmann__1913_Tabelle1_snapshot.xlsx`** (faithful, German
names, qmm values) → `Brodmann__1913_Tabelle1.R` (to be run in R) → **`Brodmann__1913_Tabelle1.csv`** (use
this) + the public TSV `__Public/comparative-data/Verhandlungen%3A85%3A200-240_Tabelle1.tsv`. Columns:
`reference_tables/…_definitions.csv`.

## Remaining Brodmann tables (not yet built)
This paper has five more tables worth mining for additional species/regions:
- **Tabelle 2** (p.~24) — individual European + brain-weight values.
- **Tabelle 4 & 5** (pp.29–36) — visual cortex (Sehfläche) surface, absolute & relative.
- **Tabelle 6** (p.42) — olfactory cortex (Riechfläche) surface.
**Tabelle 3** (printed p. 219) was built on 2026-12-10 — see `Brodmann__1913_Tabelle3.README.md` (registered in `__ReadMeAddON.xlsx`). Building the remaining tables would capture the extra species/regions beyond Smaers's primate subset.

Pipeline: Source → Snapshot ✅ → Data readable ✅ → definitions ✅ → README ✅ → catalog row (added) · comparison vs Smaers subset ⬜.

## Snapshot layout audit (2026-11-27)

Compared the local scanned source PDF Tabelle 1 with the snapshot. Restored its
six-column grid: the order label appears once per block, the extracted genus
column is removed, and brain/hemisphere weights stay in one printed cell.
The R reader fills order, derives genus from the printed name, and splits
weights. The previously checked numeric transcription was preserved. Ran
`Rscript Brodmann__1913/Brodmann__1913_Tabelle1.R`; the 38-row CSV retained
SHA-256 `bfb8edae13a6f8f02f723cbf65fef69d14915fdcdb4e5a8097dce856d2de73a2`.
