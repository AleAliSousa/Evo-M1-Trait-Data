# Evo-M1-Trait-Data

Public source, build, and merged-data repository for the Evo-M1 traits project. Refer to
`__ReadMe.xlsx` for the dataset registry.

Each paper folder keeps the evidence behind its dataset items. Follow
**source → frozen representation → analysis CSV/TSV**. The snapshot preserves
what was extracted from a table, figure or passage. The item reader writes
a local analysis CSV and its public TSV with the identifiers, units and
metadata needed to understand each observation.
[Paper-folder conventions](AGENTS.md#snapshot-and-analysis-representations)

The existing [table inventory](____TODO/table_snapshot_layout_handoff.md),
[figure audit](____TODO/figure_snapshot_audit_handoff.md) and
[text audit](____TODO/text_snapshot_audit_plan.md) record which older items
have been compared with their sources and what still needs review.
The [frozen-input inventory](_checks/open_build_or_source_decisions_2026-11-26.md#frozen-inputs-for-the-1297-registered-tabular-outputs-2026-12-02)
and [analysis export check](_checks/registry_file_balance_2026-11-26.md#analysis-csv-and-public-tsv-parity-2026-12-02)
cover the registered tabular items. Recheck both with
`python3 _tools/audit_registered_frozen_inputs.py --check-exports`.

Private comparison evidence and unpublished source material live in the separate
`Evo-M1-Trait-Data-restricted` repository. See [repository boundary](_REPO_BOUNDARY.md) for the
canonical placement rules (its section 7 is the 2026-08-19 migration record).

Publisher-origin files (article and supplement PDFs, saved web pages, publisher figure images and
machine exports of them) are not kept in this repository. They are held in the separate private
repository `Evo-M1-Trait-Data-sources` under the same `<paper folder>/<file>` paths;
`_SOURCE_DISPOSITION/private_source_register.csv` lists every such file with its size, SHA-256 and
tier. Source-native data files that an item reads as its frozen input stay in the paper folders.

Database building is planned in `PROJECT_SCOPE_AND_DATASET_ROADMAP.md`; apps for searching and
using the data are planned in `APP_PLAN.md`.

To update the public Shiny app after changing any data, double-click
`Update_ShinyApp.command` (macOS) or `Update_ShinyApp.bat` (Windows).
See `__ShinyApp/DEPLOY.md`.
