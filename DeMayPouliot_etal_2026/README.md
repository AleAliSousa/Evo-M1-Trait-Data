# DeMay-Pouliot et al. 2026 (Brain Behav Evol, online 30 Jul 2026): paper folder notes

DeMay-Pouliot, L., Rothman, R. S., Mathew, V., McNamara, M., Berrios, A., Parks, A. N., Vanier, D. R., Amunts, K., & Smaers, J. B. (2026). Parallel evolutionary expansion of prefrontal projecting cerebellar lobules in primates. *Brain, Behavior and Evolution*. Advance online publication. https://doi.org/10.1159/bbe/abqag001 — supplement: https://doi.org/10.6084/m9.figshare.33143711 (CC BY 4.0)

## What is here
| File | What it is |
|---|---|
| `Supplementary material-SI_Table_2.xlsx` | journal supplement, frozen input of `DeMayPouliot_etal_2026_SupplementaryTable2` |
| `Supplementary material-SI_Table_1.docx` | Supplementary Table 1, "List of species used in present study" (group, species, N); read by the internal check |
| `Supplementary material-SI_Figure_01.pdf` | within- vs between-species variation per grade for HVI, Crus I and Crus II; its printed n per grade are used by the internal check |
| `Supplementary material-SI_Figure_02.pdf` | relative HVI, Crus I and Crus II size vs behavioural measures (species points; not built) |
| `DeMayPouliot_etal_2026_SupplementaryTable2.*` | cerebellar lobule volumes per specimen: R reader, CSV (103 rows), README |
| `internal_checks/` | `DeMayPouliot_etal_2026_SupplementaryTable2_internal_check.R` and its `.csv`: Supplementary Table 1, Supplementary Figure 1 and the Abstract vs Table 2 (79/80) |
| `reference_tables/` | definitions; proposed species-key rows for `_keys/Stephan/species_key.csv` |
| `DeMayPouliot_etal_2026_registry_rows.csv` | the manual registry fields set on 4 Dec 2026 (row added to `__ReadMe.xlsx`) |

Built 4 Dec 2026 by the AI assistant (Copilot); R run by the owner the same day (outputs byte-identical to the Python mirror). Registry row: "Supplementary Table 2".

Not built: Supplementary Table 1 as its own item (species list and N only; offered); Supplementary Figures 1-2 (model outputs and behavioural scores; the behavioural data and the analysis inputs are in the authors' Zenodo deposit, record 20277416, restricted until publication when last seen); the article itself (not in the folder).

## Open checks (owner)
- [x] R run on the Mac, 4 Dec 2026: reader 105/108 and internal check 77/78, as built; CSV, public TSV and check CSV byte-identical to the Python mirror; `_tools/file_list.R` matched the public TSV (column L).
- [ ] Re-run the reader and `internal_checks/DeMayPouliot_etal_2026_SupplementaryTable2_internal_check.R` (checks moved 5 Dec: the two Abstract checks; expected reader 103/106, internal check 79/80; R run 2026-12-05 (outputs byte-identical) the edit).
- [ ] **Article PDF:** add it to the folder and confirm from the Methods: units (mm³ inferred), side (whole structures inferred), how the volumes were estimated, and the lobule limits (what "Anterior" and "CII-HVIIb" include).
- [ ] **Specimen code 1532** is printed for *Aotus trivirgatus* (row 9) and *Saguinus oedipus* (row 78); in the Zilles collection catalogue 1532 is a *Saguinus oedipus*. Which code belongs to the *Aotus*?
- [ ] **Copied cells?** *Microcebus murinus* M87: HVI = CII-HVIIb = 13.41782657; *Cebus apella* 1347 and 196062: the same Vermal VI-IX, 1207.413.
- [ ] **Species identity:** specimens 1180 and 1194 (`Pithecia_pithecia`) are *Pithecia monachus* in the Stephan catalogue (Zilles et al. 2011 Table S1) and in Smaers et al. 2011b.
- [ ] **Same brains, different volumes** (restricted cross-check): whole cerebellum 2.2× MacLeod et al. 2003 for *Cebus apella* 5; 1.6× for *Pan paniscus* 197 (= 1/97); 1.3× for *P. paniscus* yn86 (= YN86-137); 1.6× Smaers et al. 2011b for *Nasalis larvatus* 1365. Nine of 20 (MacLeod) and 9 of 14 (Smaers) agree within 10%.
- [ ] **Re-reported values:** the whole cerebellum of *Galago senegalensis* 1186 (672), *Galagoides demidoff* 3826 (413) and *Perodicticus potto* P9 (1699) is the Stephan et al. 1981 Table II species value: count it once (registry Data role = both).
- [ ] **Species key:** adopt `reference_tables/DeMayPouliot_etal_2026_species_key_proposed.csv` into `_keys/Stephan/species_key.csv` (51 rows; choices follow the existing Stephan-key rows; *Tarsius syrichta* kept verbatim, while some older rows lump it to *Tarsius* sp.).
- [ ] **Anatomy key:** the six lobule structure names (`Cerebellum_anterior_lobe`, `Cerebellar_vermis_VI_IX`, `Cerebellum_lobule_HVI`, `Cerebellum_CrusI`, `Cerebellum_CrusII_HVIIb`, `Cerebellum_lobules_HVIII_IX`) are not in `_keys/anatomy_reference.csv`; needed before a volumes merge.
- [ ] **Citation:** volume and pages when the article gets an issue (registry column A says "Advance online publication").
