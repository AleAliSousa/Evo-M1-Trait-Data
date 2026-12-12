# West__1990

West, M. J. (1990). Stereological studies of the hippocampus: A comparison of the hippocampal subdivisions of diverse species including hedgehogs, laboratory rodents, wild mice and men. In J. Storm-Mathisen, J. Zimmer, & O. P. Ottersen (Eds.), *Progress in Brain Research* (Vol. 83, pp. 13–36). Elsevier. https://doi.org/10.1016/S0079-6123(08)61238-8

Primary-data candidate **H04** of `_Evo-M1 primary-data candidates (updated 2026-12-04).xlsx`. The chapter PDF (held in the private source repository: `West__1990/West-1990-Stereological studie.pdf`, Elsevier publisher PDF, 24 pp. = printed pp. 13–36, complete) was verified against the citation from its title page before building; it is the 1990 chapter, not West & Slomianka 1998.

## Items built (owner decision, 2026-12-08)

- **West__1990_TableII** — Table II (printed p. 25): group mean volumes of the hippocampal subdivisions (bilateral, mm³) for 9 species/groups. 65 analysis rows.
- **West__1990_TableIV** — Table IV (printed p. 28): neuron numbers, volumes and neuron territory (unilateral) for humans and Wistar rats, with the printed Humans/Wistar ratios. 45 analysis rows.

**Table III (printed p. 27) was NOT built**, by the owner's decision of 2026-12-08: it holds progression indices (derived ratios against an isoponderous hedgehog baseline), not primary measurements. A verbatim transcription of Table III is retained in the build workspace (`evom1-candidates-build/west1990/transcription_tableIII.md`) in case it is ever wanted. Table V (printed p. 28) was likewise not built; note its caption misprints the source of its inputs as "Table III" where Table IV is meant. A frozen snapshot CSV of Table III, transcribed from the rendered page image, is retained in this folder (`West__1990_TableIII_snapshot.csv`), created 2026-12-09; it is a transcription only, not a built item, and Table III remains not built.

## Table III snapshot (transcription only, not a built item)

`West__1990_TableIII_snapshot.csv` — frozen snapshot of Table III (printed p. 27), transcribed 2026-12-09 from the rendered page image (300 dpi) and verified cell by cell against that image; all 63 data cells match the existing verbatim transcription, no discrepancies. Transcription only: no reader, no analysis CSV, no registry rows. Table III remains NOT built, by the owner's decision of 2026-12-08. Human visual check of the snapshot: **Pending human RA**.

## Provenance in one paragraph

This chapter is largely a comparative re-presentation of estimates first published elsewhere; the chapter's own Table I (printed p. 18) names the source of each species' material. Hedgehog, tree shrew and marmoset volumes come from West & Schwerdtfeger (1985) — for those species the Table II values are the body-size-standardized ones (Table II footnote asterisk); *Apodemus* volumes from Slomianka & West (1989); Wistar volumes and neuron numbers from Slomianka et al. (1989); Fisher 344 volumes from Coleman et al. (1987); human volumes and neuron numbers from West & Gundersen (1990). Only the harvest mouse (*Micromys minutus*) and DBA/2J mouse volumes are first published here. Every analysis row carries its provenance and a primary/secondary flag so each observation is counted once, at its primary source. Details are in the two item READMEs.

## Status

Built 2026-12-08 (Buddy): manual snapshots transcribed from the rendered page images of the publisher PDF (300 dpi; no OCR/text layer used as numerical authority), R readers run on the VM, all in-reader table checks pass except one documented cross-table warning (Wistar FD volume, Table IV vs Table II, 1.0%, kept as printed in both). Registration is pending: the two registry rows are supplied in `West__1990_registry_rows.csv`; the public TSVs are withheld by the readers until the items are registered and Item encoded is recalculated. Human visual check of snapshots: **Pending human RA**.
