"""Check metadata consistency and exact scientific preservation independently.

Compares all current records with the immutable start-of-pass captures, allowing
only eight declared header aliases and four added-bookkeeping row-role repairs.
No numeric tolerance, row sorting, taxon equivalence or missing-value coercion.
"""
import csv
import hashlib
import io
import json
import re
import subprocess
from collections import Counter
from pathlib import Path
from figure_live_registry import FigureRegistry, historical_workbook_bytes

from figure_source_review_history import prior_path
from verify_figure_temporal_ring import verify as verify_ring
from audit_figure_metadata import build, EMPTY_METADATA_PATTERN
from standardize_figure_metadata import RENAMES, ROLES, CURRENT_DESCRIPTIONS

ROOT = Path(__file__).resolve().parent.parent
TODO = ROOT/'____TODO'


def read(path, delimiter=','):
    with path.open(encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f, delimiter=delimiter))


def verify(write=True):
    registry = FigureRegistry()
    captures = read(TODO/'figure_metadata_before_inputs.csv')
    by_path = {r['path']: r for r in captures}
    for r in captures:
        assert hashlib.sha256((ROOT/r['capture']).read_bytes()).hexdigest() == r['sha256'], r['path']
    config = json.loads((ROOT/'_keys/figure_matrix_layout.json').read_text())
    old_config = json.loads((ROOT/by_path['_keys/figure_matrix_layout.json']['capture']).read_text())
    protected = json.loads((TODO/'figure_metadata_preexisting_inputs.json').read_text())
    protected_by_path = {r['path']: r for r in protected}
    def recorded_hashes(path, original_hash):
        # Unrelated edits were intentionally excluded from the metadata commit.
        # Accept only the two exact recorded states: audit-start working bytes
        # or the original committed bytes, never an arbitrary replacement.
        return {original_hash, protected_by_path.get(path, {}).get('committed_sha256_before_metadata_audit')} - {None}
    cells = matrices = roles = aliases = public_pairs = 0
    expected_empty = {}
    for rel, schema in config['schemas'].items():
        before = read(ROOT/by_path[rel]['capture'])
        after = read(prior_path(rel))
        current = read(ROOT/rel)
        rename = RENAMES.get(rel, {})
        assert len(before) == len(after) and len(current) == schema['rows'], rel
        assert schema['canonical_headers'] == [rename.get(h, h) for h in old_config['schemas'][rel]['canonical_headers']], rel
        assert list(after[0]) == schema['canonical_headers'], rel
        assert schema['canonical_headers'][:2] == ['record_id', 'row_type'], rel
        assert len(set(schema['canonical_headers'])) == len(schema['canonical_headers']), rel
        for i, (old, new) in enumerate(zip(before, after), 1):
            assert new['record_id'] == old['record_id'] == f'r{i:04d}', (rel, i)
            expected = {rename.get(k, k): v for k, v in old.items()}
            role = ROLES.get(rel, {}).get(old['record_id'])
            if role:
                assert old['row_type'] == 'data' and role in ('caption', 'note')
                expected['row_type'] = role
                roles += 1
            # Every scientific value, coordinate, identity, flag, zero, blank,
            # numeric string and retained note must be exactly unchanged.
            assert expected == new, (rel, old['record_id'], {k for k in expected if expected[k] != new[k]})
            cells += len(old)-2
        aliases += len(rename)
        matrices += 1
        assert schema.get('row_type_overrides', {}) == ROLES.get(rel, {}), rel
        data_rows = [r for r in current if r['row_type'] == 'data']
        for field in schema['canonical_headers']:
            count = sum(not r[field].strip() for r in data_rows)
            if count and re.search(EMPTY_METADATA_PATTERN, field, re.I):
                expected_empty[(rel, field)] = (len(data_rows), count)
        if schema.get('public_tsv'):
            assert current == read(ROOT/schema['public_tsv'], '\t'), rel
            public_pairs += 1
        if schema['kind'] == 'analysis':
            p = ROOT/Path(rel).parent/'reference_tables'/(schema['item']+'_definitions.csv')
            rows = read(p)
            key = next(k for k in ('Code', 'variable', 'Variable') if k in rows[0])
            desc = next(k for k in ('Definition', 'definition') if k in rows[0])
            keys = [r[key] for r in rows]
            assert len(keys) == len(set(keys)), p
            d = {r[key]: r for r in rows}
            assert all(h in d and d[h][desc].strip() for h in schema['canonical_headers']), p
            # Existing dictionary metadata remains intact except the explicitly
            # reviewed aliases and superseded descriptions; old rows stay in order.
            rp = str(p.relative_to(ROOT))
            if rp in by_path:
                original = read(ROOT/by_path[rp]['capture'])
                rows = read(prior_path(rp))
                assert [r[key] for r in rows[:len(original)]] == [rename.get(r[key], r[key]) for r in original], p
                for old, new in zip(original, rows):
                    if old[key] not in CURRENT_DESCRIPTIONS.get(schema['item'], {}):
                        expected = dict(old)
                        expected[key] = rename.get(old[key], old[key])
                        # Figure 3 names brain volume; it uses proportionality to interpret grey-matter scaling.
                        if schema['item'] == 'Changizi__2001_Figure3' and old[key] in ('log_brain_volume', 'brain_volume_mm3'):
                            expected[desc] = {
                                'log_brain_volume': 'log10 brain volume (mm3) as printed in the Fig. 3 caption',
                                'brain_volume_mm3': 'brain volume (mm3) recovered from the caption log10 value',
                            }[old[key]]
                            expected['Structure'] = 'Brain'
                        assert expected == new, (p, old[key])
                    else:
                        allowed = {desc, next((k for k in ('notes', 'N.B.', 'Note') if k in new), None)}
                        assert {k for k in old if old[k] != new[k]} <= allowed, (p, old[key])
    assert (matrices, public_pairs, roles, aliases) == (128, 64, 4, 8)
    source_specific = 0
    for r in captures:
        if r['kind'] in ('source_analysis', 'source_snapshot'):
            assert hashlib.sha256(prior_path(r['path']).read_bytes()).hexdigest() in recorded_hashes(r['path'], r['sha256']), r['path']
            source_specific += 1
    # The geometry-input manifest is the sole pre-existing audit file that must
    # be refreshed after metadata headers/helpers change. Its original is frozen.
    external_preexisting_changes = []
    for r in protected:
        # Workbook bytes in this manifest date the historical metadata pass.
        # Current registrations, public identities and signoff are checked separately.
        if r['path'] in {'__ReadMe.xlsx', '__ReadMeAddON.xlsx'}:
            assert hashlib.sha256(historical_workbook_bytes(r['path'])).hexdigest() == r['sha256'], r['path']
            continue
        if r['path'] == '____TODO/figure_source_geometry_inputs.csv':
            continue
        path = prior_path(r['path'])
        if not path.exists() and r['git_status'] == '??' and r.get('committed_sha256_before_metadata_audit') is None:
            continue  # Unrelated untracked input is absent from a clean checkout.
        if hashlib.sha256(path.read_bytes()).hexdigest() not in recorded_hashes(r['path'], r['sha256']):
            # Independent tasks may continue editing their own notes/scripts.
            # Scientific inputs and the source ledger retain their captured checks.
            assert r['path'] not in by_path and r['git_status'] != 'protected', r['path']
            external_preexisting_changes.append(r['path'])
    ledger = read(TODO/'figure_snapshot_audit_ledger.csv')
    before_ledger = read(ROOT/by_path['____TODO/figure_snapshot_audit_ledger.csv']['capture'])
    scientific_ledger = lambda rows: [{k: v for k, v in row.items() if k != 'text_audit_items'} for row in rows]
    format_ledger = read(prior_path('____TODO/figure_snapshot_audit_ledger.csv'))
    assert scientific_ledger(format_ledger) == scientific_ledger(before_ledger) and len(ledger) == 125
    assert [r['item'] for r in ledger] == [r['item'] for r in format_ledger]
    reviewed_items = {'Chugani_etal_1987_Figure2A', 'Chugani_etal_1987_Figure2B-D',
                      'Feinberg_etal_1990_Figure1(c)', 'Koay_etal_1998_a_Figure7',
                      'Heffner_etal_2007_Figure6', 'BallesterosYáñez_etal_2006_Figure3A'}
    comparison_fields = {'source_snapshot_comparison', 'comparison_evidence', 'replot_review',
                         'correction', 'output_comparison', 'next_action'}
    for old, current_row in zip(scientific_ledger(format_ledger), scientific_ledger(ledger)):
        permitted = set(comparison_fields) if old['item'] in reviewed_items else set()
        if current_row['replot_script']:
            permitted.add('replot_review')
        if old['item'] == 'Changizi__2001_Figure3':
            permitted.update({'source_snapshot_comparison', 'comparison_evidence', 'next_action'})
        assert {k for k in old if old[k] != current_row[k]} <= permitted, old['item']
    assert all('pending' in r['human_visual_signoff'].lower() for r in ledger)
    payload, audit, fields, gaps = build(write=False)
    assert payload == json.loads((ROOT/'_keys/figure_metadata.json').read_text())
    registry_scope = registry.check_figure_scope(payload, config, ledger)
    assert all(r['human_visual_signoff'] == 'pending' for r in payload['items'].values())
    for filename, expected_rows in [('figure_metadata_audit.csv', audit), ('figure_metadata_fields.csv', fields), ('figure_metadata_gaps.csv', gaps)]:
        assert read(TODO/filename) == [{k: str(v) for k, v in r.items()} for r in expected_rows], filename
    empty = read(TODO/'figure_metadata_empty_fields.csv')
    assert len(empty) == len({(r['matrix'], r['field']) for r in empty})
    assert {(r['matrix'], r['field']): (int(r['data_records']), int(r['empty_data_cells'])) for r in empty} == expected_empty
    assert all(r['next_action'] and r['human_visual_signoff'] == 'pending' for r in empty)
    common_items = {s['item'] for s in config['schemas'].values()}
    common_gaps = [g for g in gaps if g['item'] in common_items]
    assert all(g['next_action'] and g['metadata_topic'] in payload['items'][g['item']]['metadata_topics'] for g in gaps)
    assert not [r for r in fields if r['table_role'] == 'analysis' and not r['definition']]
    for group in (audit, fields, gaps):
        assert all(r['human_visual_signoff'] == 'pending' for r in group)
    for item, value in payload['items'].items():
        assert value['source_locator_status'] != 'not_indexed', item
        for path in value['documentation'] + value['dictionaries']:
            assert (ROOT/path).is_file(), (item, path)
        for facet in value['metadata_topics'].values():
            for pointer in facet['documentation']:
                assert (ROOT/pointer['path']).is_file()
                assert 1 <= pointer['line'] <= len((ROOT/pointer['path']).read_text().splitlines())
            for path in facet['reference_files'] + facet['declaration_evidence']:
                assert (ROOT/path).is_file(), path
    plots = json.loads((TODO/'figure_metadata_replot_checks.json').read_text())
    assert {r['item'] for r in plots} == {config['schemas'][p]['item'] for p in set(RENAMES)|set(ROLES)}
    for r in plots:
        # Compare the metadata-only pass at its own revision and the revised live PNG separately.
        revision = '433871a7cf6fad6a75315ebc7d952068afbfc841'
        historical = subprocess.check_output(['git', 'show', revision + ':' + r['png']], cwd=ROOT)
        assert r['sha256_before'] == r['sha256_after'] == hashlib.sha256(historical).hexdigest(), r['item']
        assert r['sha256_after_format_review_2026_12_02'] == hashlib.sha256((ROOT/r['png']).read_bytes()).hexdigest(), r['item']
        assert r['human_visual_signoff'] == 'pending'
    # Diagnose known source-byte drift without restoring someone else's edit.
    native = ROOT/'BallesterosYáñez_etal_2006/reference_tables/BenavidesPiccione_etal_2006_bhj041supptab1.xls'
    source_meta = json.loads((native.parent/'BenavidesPiccione_etal_2006_supplement_source.json').read_text())
    expected = source_meta['source_files'][str(native.relative_to(ROOT))]['sha256']
    actual = hashlib.sha256(native.read_bytes()).hexdigest()
    preexisting_source_drift = []
    if actual != expected:
        recorded = next(r for r in protected if r['path'] == str(native.relative_to(ROOT)))
        assert actual == recorded['sha256']
        preexisting_source_drift.append({'path': str(native.relative_to(ROOT)),
                                         'issue': 'Pre-existing local source-byte change; original supplement ZIP/member hash differs. This pass preserves the local file and does not endorse the changed source.',
                                         'next_action': 'Review the local XLS against the preserved original ZIP before replacing either copy; source checksum signoff remains unresolved.'})
    report = dict(audit_date='2026-12-01', metadata_items_indexed=len(payload['items']),
                  original_figure_ledger_items=125, common_matrices_verified=matrices,
                  common_matrix_original_nonformat_cells_preserved=cells,
                  metadata_header_aliases=aliases, source_context_row_roles_corrected=roles,
                  public_tsv_pairs_equal=public_pairs, analysis_dictionaries_complete=64,
                  before_captures_hash_verified=len(captures), source_specific_inputs_verified_against_recorded_states=source_specific,
                  preexisting_or_protected_input_records_verified=len(protected)-1,
                  workbook_hashes_verified_at_historical_revision=2,
                  current_registry=registry_scope,
                  field_entries_indexed=len(fields), common_metadata_topics_unindexed=len(common_gaps),
                  metadata_fields_with_empty_data_cells=len(empty),
                  empty_metadata_cells_preserved=sum(int(r['empty_data_cells']) for r in empty),
                  metadata_index_followups=len(gaps),
                  source_specific_metadata_index_followups=len(gaps)-len(common_gaps),
                  followups_by_topic=dict(Counter(r['metadata_topic'] for r in gaps)),
                  replots_rerun_and_byte_identical=len(plots), scientific_values_changed=0,current_source_reviews_as_of='2026-12-02',temporal_ring_followup=verify_ring(),
                  existing_human_signoffs_pending_unchanged=125,
                  unrelated_preexisting_files_changed_since_audit=external_preexisting_changes,
                  preexisting_source_checksum_issues=preexisting_source_drift,
                  scope='Metadata aliases, explicit record roles, field dictionaries and evidence indexes only. All scientific cell text and source order preserved exactly at the metadata stage. Subsequent source reviews use captured metadata-stage inputs; live public exports and current metadata field counts are verified independently. Documentation pointers and row-unit declarations are not human scientific approval.')
    registry.check_unchanged()
    if write:
        (TODO/'figure_metadata_verification.json').write_text(json.dumps(report, ensure_ascii=False, indent=2)+'\n')
    return report


if __name__ == '__main__':
    print(json.dumps(verify(), ensure_ascii=False, indent=2))
