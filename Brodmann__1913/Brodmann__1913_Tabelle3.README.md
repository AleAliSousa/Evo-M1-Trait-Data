# Brodmann 1913 (Verhandlungen) — Tabelle 3 (frontal lobe surface & share of total cortex, mammals)

Brodmann K (1913). *Neue Forschungsergebnisse der Großhirnrindenanatomie mit besonderer Berücksichtigung anthropologischer Fragen.* Verhandlungen der Gesellschaft Deutscher Naturforscher und Ärzte, 85(1), 200–240. The held `Brodmann_1913_Verhandlungen.pdf` carries Tabelle 3 on printed p. 219 (PDF p. 25): *Flächeninhalt des Stirnlappens (Regio praefrontalis und Regio praecentralis) und sein Verhältnis (%) zur Gesamtrindenfläche bei verschiedenen Säugetieren.* No DOI is assigned; the public file uses the source-specific alternate ID `Verhandlungen:85:200-240`.

Registry (`__ReadMeAddON.xlsx`): Item name **`Brodmann__1913_Tabelle3`**, encoded `Verhandlungen%3A85%3A200-240_Tabelle3`.

## What the data are

One row per taxon (**23 rows**): total cortical surface of one hemisphere (`TotalCorticalSurface.mm2`), and for the two frontal regions and their sum (Lobus frontalis) the absolute surface in qmm (= mm²) and the printed percentage of total cortex — `PrefrontalSurface.mm2`/`Prefrontal_pct`, `PrecentralSurface.mm2`/`Precentral_pct`, `FrontalLobeSurface.mm2`/`FrontalLobe_pct`. The totals match Tabelle 1's one-hemisphere values for shared specimens (Europäer I: 135,470 qmm in both), so the surface basis is one hemisphere throughout.

Printed caveats, preserved:
- The three Mittelwert human rows (Europäer I–V, 6 Primitive, 3 Idioten) print **dashes** for the two split regions; only the Lobus frontalis total is given.
- Footnote 1: Henneberg's measurement for Europäer III covered **only the vordere Zentralwindung**, not the whole Regio praecentralis — its `PrecentralSurface.mm2` (6,117) is therefore not comparable to the other rows' praecentralis values.
- Footnote 2: the individual Europäer values are in Tabelle 2, columns V and VI (Tabelle 2 is not yet built).
- Historical terms in the printed names (`Primitive`, `Idioten`) are preserved as printed, not endorsed.
- Brodmann groups the flying fox (`Fliegender Hund`) under Prosimiae as printed; `Order_printed` keeps that grouping.

Internal check: wherever both regions are given, praefrontalis + praecentralis equals the printed Lobus frontalis absolute (all 20 split rows verified, and enforced by a `stopifnot` in the reader).

## Reading method & fidelity (scanned 1913 Fraktur)

As with Tabelle 1, the OCR text layer is unreliable, so the snapshot was **transcribed from a rendered image of p. 219**, read cell by cell. Printed percentages use decimal commas; the snapshot preserves them (`30254 = 27,9`) and the reader converts to decimal points.

## Taxonomy (printed names preserved)

`Species_Brodmann1913` keeps Brodmann's German names; `Species` gives a best-effort modern binomial, left at **genus + sp.** where the species isn't determinable (e.g. *Papio* sp., *Macaca* sp., *Pteropus* sp.). Mantelpavian is read as *Papio hamadryas*.

## Source → Snapshot → Data readable (scanned PDF → snapshot required)

`Brodmann_1913_Verhandlungen.pdf` p. 219 → **`Brodmann__1913_Tabelle3_snapshot.xlsx`** (sheet `Tabelle3`, faithful German names and qmm values) → `Brodmann__1913_Tabelle3.R` → **`Brodmann__1913_Tabelle3.csv`** + the public TSV `__Public/comparative-data/Verhandlungen%3A85%3A200-240_Tabelle3.tsv`. Columns: `reference_tables/Brodmann__1913_Tabelle_definitions.csv` (shared with Tabelle 1).

Pipeline: Source → Snapshot ✅ → Data readable ✅ → definitions ✅ → README ✅ → catalog row (AddON) ✅.
