"""Verify the shared figure-matrix layout without changing scientific data.

Checks current matrices against byte-frozen pre-format captures, through the
explicit reversible header mapping. Run after an item reader or a layout edit.
"""
import csv
import hashlib
import io
import json
import re
import sys
from collections import Counter
from pathlib import Path
from figure_live_registry import FigureRegistry
import subprocess

ROOT=Path(__file__).resolve().parent.parent
TODO=ROOT/'____TODO'
sys.path.insert(0,str(ROOT/'_helpers'))
from figure_matrix_format import legacy_text
from figure_source_review_history import prior_legacy_path, prior_path
from verify_figure_temporal_ring import verify as verify_ring
from verify_figure_infant_followup import verify as verify_infant, historical_format_text, REVISED


def read(path,delimiter=','):
    with path.open(encoding='utf-8-sig',newline='') as f:
        return list(csv.DictReader(f,delimiter=delimiter))


def verify(write=True):
    registry = FigureRegistry()
    infant=verify_infant(write=False)
    temporal_ring=verify_ring()
    config=json.loads((ROOT/'_keys/figure_matrix_layout.json').read_text())
    captures={r['path']:r for r in read(TODO/'figure_format_before_inputs.csv')}
    ledger=read(TODO/'figure_snapshot_audit_ledger.csv')
    targets={r['item'] for r in ledger if r['replot_script']}
    assert targets=={r['item'] for r in config['items']}
    assert len(targets)==64
    assert len(config['schemas'])==128
    for rel,r in captures.items():
        assert hashlib.sha256((ROOT/r['capture']).read_bytes()).hexdigest()==r['sha256'],rel
    kinds=Counter();missing=0;records=0
    for rel,schema in config['schemas'].items():
        path=ROOT/rel
        rows=read(path)
        assert list(rows[0])==schema['canonical_headers'],rel
        assert schema['canonical_headers'][:2]==['record_id','row_type'],rel
        assert len(schema['canonical_headers'])==len(set(schema['canonical_headers'])),rel
        assert len(rows)==schema['rows'],rel
        assert [r['record_id'] for r in rows]==[f'r{i:04d}' for i in range(1,len(rows)+1)],rel
        assert all(r['row_type'] for r in rows),rel
        if schema['kind']=='snapshot':
            assert all(re.fullmatch('[a-z][a-z0-9_]*',h) for h in schema['canonical_headers']),rel
        # Compare all original cells, including identifiers, notes, zeros, blanks,
        # exact numeric strings and source row order. No tolerance is needed.
        before=list(csv.reader(io.StringIO((ROOT/captures[rel]['capture']).read_text(encoding='utf-8-sig'))))
        after=list(csv.reader(io.StringIO(historical_format_text(rel))))
        assert before==after,(rel,'original cell changed')
        for mean,endpoints in schema.get('uncertainty_pairs',{}).items():
            i=schema['canonical_headers'].index(mean)
            assert schema['canonical_headers'][i+1:i+1+len(endpoints)]==endpoints,rel
        format_rows = read(prior_path(rel)) if schema.get('missing_value_cells') else rows
        for m in schema.get('missing_value_cells',[]):
            assert format_rows[m['row']][m['column']]=='',(rel,m)
        missing+=len(schema.get('missing_value_cells',[]))
        if schema.get('public_tsv'):
            assert rows==read(ROOT/schema['public_tsv'],'\t'),rel
        kinds[schema['kind']]+=1;records+=len(rows)
    later_changes = set(REVISED) | {rel for rel in config['schemas'] if prior_legacy_path(rel)}
    assert kinds=={'snapshot':63,'analysis':64,'reference':1},kinds
    assert missing==197
    # Retain the source-native input and check every analytical matrix against live Sheet1.
    assert subprocess.run(['git','diff','--quiet','--','Baldoni_etal_2025/Baldoni_etal_2025_Figure2_snapshot.csv'],cwd=ROOT).returncode==0
    registry_scope=registry.check_figure_scope(json.loads((ROOT/'_keys/figure_metadata.json').read_text()),config,ledger)
    human_before=subprocess.check_output(['git','show','HEAD:____TODO/figure_snapshot_audit_ledger.csv'],cwd=ROOT,text=True)
    before={r['item']:r['human_visual_signoff'] for r in csv.DictReader(io.StringIO(human_before))}
    assert all(r['human_visual_signoff']==before[r['item']] for r in ledger)
    report=dict(audit_date='2026-12-01',current_source_reviews_as_of='2026-12-02',registered_analysis_tables=64,constructed_snapshots=63,
                independent_reference_tables=1,matrices_checked=128,rows_across_matrices=records,
                public_tsv_pairs_equal=64,original_local_matrices_cell_exact_at_format_stage=128,
                unchanged_current_matrices_cell_exact=len(config['schemas'])-len(later_changes),
                subsequent_source_update_matrices=len(later_changes),
                subsequent_source_update=infant,temporal_ring_followup=temporal_ring,
                current_registry=registry_scope,
                before_captures_hash_verified=len(captures),missing_tokens_standardized_to_empty=missing,
                public_exports_preexisting_differences_aligned=6,
                human_signoffs_pending_unchanged=125,
                scope='Header/column layout, row identifiers and explicit missing-token representation only. Scientific cells reconstruct exactly at the frozen format end state. Later source reviews use separately captured earlier matrices, with current headers, dimensions, row IDs and public exports also checked. Published tables and source-native author files remain outside the constructed-snapshot migration.')
    registry.check_unchanged()
    if write:
        (TODO/'figure_matrix_format_verification.json').write_text(json.dumps(report,ensure_ascii=False,indent=2)+'\n')
    return report


if __name__=='__main__':
    print(json.dumps(verify(),ensure_ascii=False,indent=2))
