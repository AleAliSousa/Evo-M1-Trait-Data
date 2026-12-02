"""Inventory all figure-ledger items, common matrices and additional figure CSVs.

Only writes metadata indexes and review queues. It never edits data or signoffs.
Documentation matches are evidence pointers, not scientific validation.
"""
import csv
import hashlib
import json
import re
import unicodedata
from collections import Counter
from pathlib import Path
from figure_live_registry import FigureRegistry

ROOT = Path(__file__).resolve().parent.parent
TODO = ROOT/'____TODO'
INDEX = ROOT/'_keys/figure_metadata.json'
EMPTY_METADATA_PATTERN = r'species|taxon|binomial|series|panel|symbol|marker_type|uncertainty_type|errorbar_type|error_bar_type|observation_level|^n_|^n$|label_confidence|value_origin|^source_(?:[xy]_|page|pdf)|^units?$|read_method|reading_method'


def nfc(s):
    return unicodedata.normalize('NFC', str(s))


def read(path, delimiter=','):
    with path.open(encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f, delimiter=delimiter))


def dump(path, rows, fields):
    with path.open('w', encoding='utf-8', newline='') as f:
        w = csv.DictWriter(f, fieldnames=fields, lineterminator='\n')
        w.writeheader()
        w.writerows(rows)


def documents(folder, item):
    exact = [p for p in folder.glob('*.md') if nfc(p.name) == item+'.README.md']
    if exact:
        return exact
    special = {'Barks_etal_2014_Fig4A': 'Barks_etal_2014_FigVolumes.README.md',
               'Barks_etal_2014_Fig5A': 'Barks_etal_2014_FigVolumes.README.md',
               'Kochiyama_etal_2018_Figure3legend': 'Kochiyama_etal_2018_Figure3.README.md',
               'Kowiański_etal_1999_Figure7_morphotypes': 'Kowiański_etal_1999_Figure7_morphotypes_snapshot.README.md'}
    if item in special and (folder/special[item]).is_file():
        return [folder/special[item]]
    return [p for p in folder.glob('*.md') if 'README' in p.name.upper() and not re.search(r'\s\d+\.md$', p.name)]


FIELD_PATTERNS = {
    'taxon_identity': r'species|taxon|binomial|scientific_name|common_name|genus',
    'panel_and_series': r'panel|series|plot_symbol|marker_type|group|condition|task|category|population|hemisphere|measure_code|(?:^|_)month|(?:^|_)site',
    'measurement_units': r'(?:^|_)(?:unit|units)(?:$|_)|figure_units|published_units|(?:mm[23]|cm[23]|umol|khz|_hz|_db|_deg|_percent|\.pct|\.mg|_cc|cohend|_ua|_rel|_us|_ms)(?:$|_|\.)',
    'statistical_uncertainty': r'sem|(?:^|_)sd(?:_|$)|1sd|cohen|ci_lower|ci_upper|errorbar|error_bar|whisker|confidence',
    'source_coordinates': r'(?:source_[xy]_(?:px|pt)|pixel|(?:^|_)px(?:_|$)|(?:^|_)[xy]_pt)',
    'calibration': r'calibr|axis_|units_per_px|mm_per_px|px_per_|[xy]_at_',
    'reading_precision': r'precision|resolution|uncertainty|halfwidth|legibility|reading_note|digitization_flag',
    'observation_level': r'observation_level|data_role|row_type|subject|individual',
    'sample_size': r'^n$|^n_(?:subjects|individuals|animals|cases|species|dendrites|groups)|^(?:subjects|individuals|animals|cases|species|groups)_n$',
    'axis_scale': r'(?:^|_)log(?:10|2)?(?:_|$)|abscissa_segment|age_in_axis_break|scale_side|axis.*log',
    'provenance': r'source|value_origin|value_basis|extraction|read_method|reading_method|reference|provenance',
}
DOC_PATTERNS = {
    'taxon_identity': r'\b(?:species|taxon|genus|Homo|gorilla|mouse|mice|rat|human|mammal)',
    'panel_and_series': r'\b(?:panel|series|legend|symbol|group|condition|hemisphere)',
    'measurement_units': r'(?:cm[³3]|mm[³3²2]|µ[mAL]|μ[mAL]|umol|µmol|kHz|dB SPL|percent|percentage|unit[s]?\b|dimensionless|[%°])',
    'statistical_uncertainty': r'\b(?:SEM|SD|SE|confidence interval|error.?bar|whisker)|uncapped|uncertainty.*unspecified',
    'source_coordinates': r'\b(?:pixel|raster|vector|PDF point)|\b\d+\s*[×x]\s*\d+\b',
    'calibration': r'calibrat|axis.*(?:tick|anchor)|(?:tick|anchor).*axis|ticks?.*(?:fit|anchor)|fit.*ticks?',
    'reading_precision': r'precision|resolution|rounding|digitiz.*uncertainty|digitis.*uncertainty|halfwidth|±|one decimal|decimal place|approximate to',
    'observation_level': r'one (?:row|record|point|bar) per|each (?:row|record)|rows (?:are|represent)|per (?:subject|individual|species|case|study|group|animal)|group mean|species mean|observation.level',
    'sample_size': r'\bn\s*[=<>]|sample size|number of (?:subjects|individuals|animals|cases)|\b(?:\d+|two|three|four|five|six|seven|eight|nine|ten)\s+(?:(?:adult|juvenile|young|male|female|least|mountain|western)\s+)?(?:subjects|individuals|animals|cases|patients|children|adults|retinas|mice|rats|weasels|gorillas|monkeys)\b',
    'axis_scale': r'logarithm|log10|log.?log|log.frequency|log concentration|linear.*(?:axis|scale)|(?:axis|axes|scale).*linear|axis break',
    'provenance': r'digitiz|digitis|transcrib|source|author.supplied|deposited',
}

# Additional filename candidates, classified from their existing local READMEs.
# These are printed/source-native values, not additional graph digitizations.
ADDITIONAL = {
    'Demirci_etal_2023_Fig.1': ('printed figure annotations; no coordinate digitization',
                              'Demirci 2023 Figure 1, printed SA/V labels; Table 1 supplies subject context; Fig1 and Table1 sheets in the existing snapshot workbook.'),
    'HerculanoHouzel_etal_2013_Figure2TopLeft': ('printed table and existing derivation; no graph digitization',
                                              'Herculano-Houzel 2013 Table 1 (p. 3), sheet Table1, cells A2:J20 in HerculanoHouzel_etal_2013_Table1-a_snapshot.xlsx. Figure 2 top left (p. 5) identifies the plotted area labels and symbols.'),
    'Mayer_etal_2019_Fig6': ('Results text; Figure 6 is context only',
                           'Mayer 2019 PDF page 8, Results: Characterization of hand and foot movements; Figure 6A is visual context, not the numeric source.'),
    'Smaers_etal_2018_Figure2-data1': ('author-supplied digital-native figure source data',
                                    'Smaers 2018 Figure 2 Source data 1, elife-35696-fig2-data1-v2.docx; source-native compilation retained.'),
}


def evidence_lines(paths, pattern):
    result = []
    for path in paths:
        text = path.read_text(encoding='utf-8-sig')
        # Common layout boilerplate is not item-specific scientific evidence.
        block = False
        for number, line in enumerate(text.splitlines(), 1):
            if line.startswith('## Common figure-matrix layout'):
                block = True
            elif line.startswith('## '):
                block = False
            is_prose = path.suffix == '.R' or not line.lstrip().startswith(('#', '```'))
            if not block and is_prose and re.search(pattern, line, re.I):
                result.append({'path': nfc(path.relative_to(ROOT)), 'line': number})
                break
    return result


def build(write=True):
    config = json.loads((ROOT/'_keys/figure_matrix_layout.json').read_text())
    annotations = json.loads((ROOT/'_keys/figure_metadata_annotations.json').read_text())
    ledger = {r['item']: r for r in read(TODO/'figure_snapshot_audit_ledger.csv')}
    registry = FigureRegistry()
    by_item = {}
    for path, schema in config['schemas'].items():
        by_item.setdefault(schema['item'], []).append((path, schema))
    # Discover filenames in addition to the established scientific audit ledger.
    extras = {}
    supporting = []
    for p in sorted(ROOT.glob('*/*.csv')):
        rel = nfc(p.relative_to(ROOT))
        if p.parent.name.startswith(('_', '.')) or not re.search(r'(?:Figure|Fig\.?\d)', p.name):
            continue
        item = nfc(p.stem.removesuffix('_snapshot'))
        if item in ledger or item in by_item:
            continue
        base = next((i for i in sorted(set(ledger)|set(by_item), key=len, reverse=True) if item.startswith(i+'_')), None)
        if base or re.search(r'_crosscheck$|_calibration$|_identity_audit$|_pdf_transcription$', item):
            supporting.append({'path': rel, 'item': base or '', 'role': 'supporting audit/calibration; source layout preserved'})
            continue
        extras.setdefault(item, []).append(rel)
    all_items = sorted(set(ledger)|set(by_item)|set(extras))
    fields_out, audit, gaps, empty_fields, items = [], [], [], [], {}
    for item in all_items:
        review = ledger.get(item)
        schemas = by_item.get(item, [])
        supplied_paths = ([review['snapshot']] if review else []) + [p for p, s in schemas] + extras.get(item, [])
        folder = (ROOT/supplied_paths[0]).parent
        item_docs = documents(folder, item)
        record = registry.rows.get(item, {})
        tables = []
        table_fields = []
        dictionaries = []
        source_scope = review['classification'] if review else ('independent figure reference' if schemas else ADDITIONAL.get(item, ('additional figure filename; classification pending', ''))[0])
        context_only = bool(review and not schemas and review['replot_script'] == '')
        geometry_not_required = context_only or item in ADDITIONAL or bool(review and 'author-supplied' in source_scope) or 'printed forest plot' in source_scope
        dictionary = folder/'reference_tables'/(item+'_definitions.csv')
        defs = read(dictionary) if dictionary.exists() else []
        key = next((k for k in ('Code', 'variable', 'Variable') if defs and k in defs[0]), None)
        desc = next((k for k in ('Definition', 'definition') if defs and k in defs[0]), None)
        unit_key = next((k for k in ('Units', 'units') if defs and k in defs[0]), None)
        ds = {r[key]: r for r in defs} if key else {}
        if defs:
            dictionaries.append(nfc(dictionary.relative_to(ROOT)))
        paths = dict.fromkeys(supplied_paths)
        local_analysis = folder/(item+'.csv')
        if local_analysis.exists():
            paths[nfc(local_analysis.relative_to(ROOT))] = None
        for rel in paths:
            schema = next((s for p, s in schemas if p == rel), None)
            if not schema:
                table = {'path': rel, 'layout_policy': 'source_specific_preserved',
                         'field_metadata': 'Source-specific layout and dictionary/README retained; no generic row or point schema imposed.'}
                # Tidy source-specific analysis CSVs can be inventoried without
                # rewriting their layout. Title/preamble and ragged captures
                # retain documentation-only metadata until explicitly mapped.
                native = read(ROOT/rel) if Path(rel).suffix == '.csv' else []
                header = list(native[0]) if native else []
                tidy = bool(header and all(isinstance(h, str) and h and len(h) < 100 for h in header)
                            and all(None not in r and all(v is not None for v in r.values()) for r in native))
                if tidy and ('_snapshot' not in Path(rel).stem or len(set(header)&set(ds)) >= max(1, len(header)//2)):
                    table_fields += header
                    table['row_count'] = len(native)
                    table['role'] = 'source_specific_snapshot' if '_snapshot' in Path(rel).stem else 'source_specific_analysis'
                    for position, field in enumerate(header, 1):
                        d = ds.get(field, {})
                        meaning = d.get(desc, '') if desc else ''
                        fields_out.append(dict(item=item, matrix=rel, table_role=table['role'], column=position,
                                               field=field, original_field=field, definition=meaning,
                                               units=d.get(unit_key, '') if unit_key else '',
                                               definition_status='defined_in_item_dictionary' if meaning else 'source_field_name_only',
                                               dictionary=nfc(dictionary.relative_to(ROOT)) if defs else '',
                                               nonempty_cells=sum(bool(r[field].strip()) for r in native), human_visual_signoff='pending'))
                tables.append(table)
                continue
            rows = read(ROOT/rel)
            table_fields += schema['canonical_headers']
            inverse = {v: k for k, v in schema['mapping'].items()}
            for position, field in enumerate(schema['canonical_headers'], 1):
                d = ds.get(field, {})
                meaning = d.get(desc, '') if desc else ''
                status = 'defined_in_item_dictionary' if meaning else 'source_field_name_only'
                fields_out.append(dict(item=item, matrix=rel, table_role=schema['kind'], column=position,
                                       field=field, original_field=inverse.get(field, ''),
                                       definition=meaning, units=d.get(unit_key, '') if unit_key else '',
                                       definition_status=status, dictionary=nfc(dictionary.relative_to(ROOT)) if defs else '',
                                       nonempty_cells=sum(bool(r[field].strip()) for r in rows),
                                       human_visual_signoff='pending'))
                data_rows = [r for r in rows if r['row_type'] == 'data']
                blanks = sum(not r[field].strip() for r in data_rows)
                if blanks and re.search(EMPTY_METADATA_PATTERN, field, re.I):
                    empty_fields.append(dict(item=item, matrix=rel, field=field, data_records=len(data_rows),
                                             empty_data_cells=blanks, definition=meaning,
                                             status='empty cells retained; may be intentionally unspecified, unassigned or inapplicable',
                                             next_action='Use the item dictionary/README and source review to distinguish intentional absence from missing metadata. Do not substitute row counts for sample size, infer identities, or guess uncertainty.',
                                             human_visual_signoff='pending'))
            tables.append({'path': rel, 'layout_policy': 'common_constructed_matrix', 'role': schema['kind'],
                           'row_count': len(rows), 'row_roles': dict(Counter(r['row_type'] for r in rows)),
                           'dictionary': nfc(dictionary.relative_to(ROOT)) if defs else '',
                           'public_tsv': schema.get('public_tsv', ''),
                           'identity': 'record_id is local retained-row order, not a specimen or cross-table join key'})
        facets = {}
        # Source/extraction metadata is explicitly separated from human approval.
        for facet, pattern in FIELD_PATTERNS.items():
            fields = sorted({f for f in table_fields if re.search(pattern, f, re.I) and not (facet == 'observation_level' and f in ('row_type', 'data_role'))})
            reader = folder/(item+'.R')
            replot = folder/(item+'_replot.R')
            evidence_docs = item_docs + ([reader] if reader.exists() and facet in ('calibration', 'source_coordinates', 'reading_precision', 'sample_size', 'axis_scale') else [])
            pointers = evidence_lines(evidence_docs, DOC_PATTERNS[facet])
            reference_pattern = {'calibration': r'axis|calibr|tick',
                                 'source_coordinates': r'pixel_reading|native_center|source_marker|native_reading'}.get(facet)
            refs = [nfc(p.relative_to(ROOT)) for p in (folder/'reference_tables').glob('*')
                    if reference_pattern and nfc(p.name).startswith(item+'_') and p.suffix in ('.csv', '.json') and re.search(reference_pattern, p.name, re.I)]
            dictionary_keys = []
            for field, d in ds.items():
                if field not in table_fields and not field.startswith('Method:'):
                    continue
                definition = d.get(desc, '') if desc else ''
                if (facet == 'measurement_units' and unit_key and d.get(unit_key, '') not in ('', 'text', 'boolean', 'index', 'page number')) or (field.startswith('Method:') and re.search(DOC_PATTERNS[facet], definition, re.I)):
                    dictionary_keys.append(field)
            # Printed/qualitative/author-native records need their own schema;
            # generic plot geometry/biological error bars are not mandatory there.
            override = annotations['topic_overrides'].get(item, {}).get(facet)
            grain = annotations['analysis_row_units'].get(item) if facet == 'observation_level' else None
            if override:
                status = override['status']
            elif grain:
                status = 'documented'
            elif fields:
                status = 'fields_recorded'
            elif pointers or dictionary_keys or refs:
                status = 'documentation_reference'
            elif geometry_not_required and facet in ('source_coordinates', 'calibration', 'statistical_uncertainty', 'reading_precision', 'axis_scale', 'sample_size'):
                status = 'source_specific_scope'
            else:
                status = 'not_indexed'
                gaps.append(dict(item=item, metadata_topic=facet,
                                 issue='No explicit common field or matching item-documentation pointer; absence in the source has not been inferred.',
                                 next_action=f'Review the item README/reader and source for {facet.replace("_", " ")}; record exact evidence or an explicit not-applicable/unspecified status. Do not infer a value.',
                                 human_visual_signoff='pending'))
            facets[facet] = {'status': status, 'fields': fields, 'documentation': pointers,
                             'dictionary_entries': dictionary_keys, 'reference_files': refs,
                             'declaration': override['value'] if override else grain or '',
                             'declaration_evidence': (([nfc(reader.relative_to(ROOT))] if grain and reader.exists() else [])
                                                      + ([nfc(replot.relative_to(ROOT))] if override and facet == 'axis_scale' and replot.exists() else [])
                                                      + [nfc(p.relative_to(ROOT)) for p in item_docs]) if (grain or override) else []}
        source_locator = review['source_locator'] if review else ''
        if item in ADDITIONAL:
            source_locator = ADDITIONAL[item][1]
        if not source_locator and item == 'Kuzawa_etal_2014_FigureS1bc':
            source_locator = 'Kuzawa et al. 2014 supplement Figure S1b/c; see independent reference README and original supplement retained in the paper folder.'
        if not source_locator and review and review['classification'].startswith('exclude:'):
            locator_status = 'source_specific_excluded_item'
        elif source_locator:
            locator_status = 'recorded'
        else:
            locator_status = 'not_indexed'
            gaps.append(dict(item=item, metadata_topic='source_locator', issue='No exact source locator in the established figure ledger.',
                             next_action='Use the registry and local source/README to record figure/table/page identity without guessing pagination.', human_visual_signoff='pending'))
        items[item] = {
            'item': item, 'scope': source_scope,
            'registry_source_format': record.get('Source format (table, figure, text; legibility notes)', ''),
            'source_citation': record.get('Citation (APA 7th-Annotated)', ''),
            'source_identifier': record.get('DOI (or Alt)', ''),
            'source_locator': source_locator, 'source_locator_status': locator_status,
            'source_candidates': review['source_candidates'] if review else '',
            'documentation': [nfc(p.relative_to(ROOT)) for p in item_docs],
            'dictionaries': sorted(set(dictionaries)), 'tables': tables, 'metadata_topics': facets,
            'analysis_row_unit': annotations['analysis_row_units'].get(item, ''),
            'source_comparison': review['source_snapshot_comparison'] if review else 'not promoted by metadata audit',
            'source_comparison_evidence': review['comparison_evidence'] if review else '',
            'source_next_action': review['next_action'] if review else 'Retain source-specific scientific review separately from this metadata inventory.',
            'replot_script': review['replot_script'] if review else (nfc(folder.relative_to(ROOT)/(item+'_replot.R')) if (folder/(item+'_replot.R')).exists() else ''),
            'human_visual_signoff': 'pending',
        }
        if not item_docs:
            gaps.append(dict(item=item, metadata_topic='item_documentation', issue='No item or paper README located.',
                             next_action='Locate the item documentation or create an evidence-backed README; keep scientific signoff pending.', human_visual_signoff='pending'))
        audit.append(dict(item=item, scope=source_scope, common_matrices=len(schemas),
                          source_specific_files=sum(t['layout_policy']=='source_specific_preserved' for t in tables),
                          source_locator_status=locator_status,
                          documentation=' | '.join(nfc(p.relative_to(ROOT)) for p in item_docs),
                          dictionary_count=len(set(dictionaries)),
                          metadata_topics_not_indexed=sum(v['status']=='not_indexed' for v in facets.values()),
                          human_visual_signoff='pending'))
    payload = {'schema_version': 1, 'audit_date': '2026-12-01',
               'scope': 'All established figure-ledger items, common constructed matrices, and additional top-level figure CSV candidates. Figure-adjacent tables, prose, qualitative and source-native records retain source-specific layouts.',
               'interpretation': 'A documentation reference indexes existing local documentation; it does not assert source verification, resolve conflicting historical prose, assign missing measurements, or grant human approval. not_indexed is a documentation/indexing gap, not a claim that the source lacks the information.',
               'missing_metadata_policy': 'Unknown biological sample sizes remain unknown; extracted row/point counts are never substituted for n. Missing/unspecified statistical bar types are never assigned SEM/SD/CI from appearance. Reading uncertainty stays distinct from biological uncertainty. Pixel and PDF-point frames are source-specific. Source row order, numeric strings, units and taxon/identity caveats are preserved.',
               'sample_size_pointer_scope': 'Sample-size documentation pointers can describe biological sampling at different levels or analytical counts such as a correlation n. A pointer or field name does not establish the biological sample size of every row; consult its exact source context.',
               'items': items, 'supporting_files': supporting}
    registry.check_unchanged()
    if write:
        INDEX.write_text(json.dumps(payload, ensure_ascii=False, indent=2)+'\n')
        dump(TODO/'figure_metadata_audit.csv', audit, list(audit[0]))
        dump(TODO/'figure_metadata_fields.csv', fields_out, list(fields_out[0]))
        dump(TODO/'figure_metadata_gaps.csv', gaps, ['item', 'metadata_topic', 'issue', 'next_action', 'human_visual_signoff'])
        dump(TODO/'figure_metadata_empty_fields.csv', empty_fields, ['item', 'matrix', 'field', 'data_records', 'empty_data_cells', 'definition', 'status', 'next_action', 'human_visual_signoff'])
    return payload, audit, fields_out, gaps


if __name__ == '__main__':
    payload, audit, fields, gaps = build()
    print(json.dumps({'items': len(audit), 'indexed_field_entries': len(fields), 'metadata_topics_not_indexed': len(gaps),
                      'additional_items': [r['item'] for r in audit if r['scope'].startswith('additional')],
                      'analysis_fields_without_definitions': sum(r['table_role']=='analysis' and not r['definition'] for r in fields)}, indent=2))
