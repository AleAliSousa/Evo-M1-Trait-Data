"""Validate pilot rule links and report where source variables enter current merges.

This is a QA gate only. Draft comparison decisions never select or pool values.
"""
import csv
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
PILOT = ROOT / '_keys' / 'ontology_pilot'


def read(path):
    with (ROOT / path).open(newline='', encoding='utf-8-sig') as f:
        return list(csv.DictReader(f))


def main():
    rows = read('_keys/ontology_pilot/paper_variable_crosswalk.csv')
    defs = {r['label']: r for r in read('_keys/variable_definitions.csv')}
    boundaries = {(r['concept'], r['domain'], r['term']) for r in read('_keys/anatomy_crosswalk.csv')}
    methods = {r['item_name']: r for r in read('_keys/cell_count_methods/source_methods.csv') if not r['filter']}
    relationships = {r['pair_id']: r for r in read('_keys/source_relationships.csv')}
    # behaviour (since step 24), sleep & torpor (since step 19), cell counts and brain-structure volumes (since
    # step 29): data points of the one route (__compiled/datapoints.csv.gz); behaviour is counted per measure, the
    # label without its unit; cell counts and volumes per item and label, one per species (as the merges' long rows)
    import gzip, re
    with gzip.open(ROOT / '__compiled' / 'datapoints.csv.gz', 'rt', newline='', encoding='utf-8') as f:
        pts = [r for r in csv.DictReader(f) if r['status'] == 'served']
    served = {(r['dataset'], r['trait'], r['species']) for r in pts}
    per_item = lambda ds: Counter((i, t) for i, t, _ in {(r['item'], r['trait'], r['species']) for r in pts if r['dataset'] == ds})
    if_counts = per_item('Cell counts')
    volume_counts = per_item('Brain-structure volumes')
    behavior_counts = Counter(re.sub(r' \([^()]*\)$', '', t) for d, t, _ in served if d == 'Behaviour')
    sleep_counts = Counter(t for d, t, _ in served if d == 'Sleep & torpor')
    ids = [r['mapping_id'] for r in rows]
    assert len(ids) == len(set(ids)), 'duplicate mapping_id'
    report = []
    errors = []
    for r in rows:
        mid = r['mapping_id']
        if r['poolable_group_ref']:
            d = defs.get(r['standardized_variable'])
            if not d or d['poolable_group'] != r['poolable_group_ref']:
                errors.append(f'{mid}: poolable_group link does not match variable_definitions')
        if r['boundary_rule_ref']:
            parts = tuple(r['boundary_rule_ref'].split('|'))
            if len(parts) != 3 or parts not in boundaries:
                errors.append(f'{mid}: boundary_rule_ref not found in anatomy_crosswalk')
        if r['method_rule_ref'] and r['method_rule_ref'] not in methods:
            errors.append(f'{mid}: method_rule_ref not found in source_methods')
        for link in filter(None, r['source_relationship_refs'].split(';')):
            if link not in relationships:
                errors.append(f'{mid}: source_relationship_ref {link} not found')
            elif r['paper'] not in (relationships[link]['paper_a'], relationships[link]['paper_b']):
                errors.append(f'{mid}: source_relationship_ref {link} does not involve {r["paper"]}')
        source = r['source_item']
        variable = r['merge_variable']
        if_n = if_counts[source, variable]
        # Volumes use full registry item names; the key's reference may be abbreviated.
        vol_n = sum(n for (item, term), n in volume_counts.items()
                    if term == variable and (item == source or item.startswith(r['paper'] + '_')))
        behavior_n = behavior_counts[variable] if r['behavior'] and variable else 0
        sleep_n = sleep_counts[variable] if r['behavior'] and variable else 0
        report.append({
            'mapping_id': mid, 'comparison_decision': r['comparison_decision'],
            'poolable_group_ref': r['poolable_group_ref'],
            'boundary_rule_ref': r['boundary_rule_ref'],
            'method_rule_ref': r['method_rule_ref'],
            'source_relationship_refs': r['source_relationship_refs'],
            'if_long_rows': if_n, 'volumes_contribution_rows': vol_n,
            'behavior_variable_rows': behavior_n, 'sleep_variable_rows': sleep_n,
            'integration_status': 'observed_in_current_merge' if if_n or vol_n or behavior_n or sleep_n else 'not_matched_to_current_merges',
        })
    if errors:
        raise SystemExit('\n'.join(errors))
    out = PILOT / 'merge_alignment.csv'
    with out.open('w', newline='', encoding='utf-8') as f:
        w = csv.DictWriter(f, fieldnames=report[0].keys())
        w.writeheader()
        w.writerows(report)
    print(f'ontology pilot: validated {len(rows)} mappings; {sum(x["integration_status"] == "observed_in_current_merge" for x in report)} observed in current merge outputs; report {out}')


if __name__ == '__main__':
    main()
