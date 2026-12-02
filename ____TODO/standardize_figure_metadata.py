"""Apply reviewed metadata-only repairs. Never extracts or recalculates measurements.

Run with --apply from any directory. Before captures are immutable and required.
The separate audit/verification script checks every original cell and source order.
"""
import argparse
import csv
import io
import json
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
TODO = ROOT / '____TODO'
CONFIG = ROOT / '_keys/figure_matrix_layout.json'
RENAMES = {
    'Heffner_etal_2003/Heffner_etal_2003_Figure5.csv': {'px_x': 'source_x_px', 'px_y': 'source_y_px'},
    'Kaskan_etal_2005/Kaskan_etal_2005_Figure3.csv': {'source_page_x_pt': 'source_x_pt', 'source_page_y_pt': 'source_y_pt'},
    'Kuzawa_etal_2014/Kuzawa_etal_2014_FigureS1bc.csv': {'px_x': 'source_x_px', 'px_y': 'source_y_px'},
    'Sheridan_etal_2012/Sheridan_etal_2012_Figure1.csv': {'error_bar_type': 'errorbar_type'},
    'Sheridan_etal_2012/Sheridan_etal_2012_Figure2.csv': {'error_bar_type': 'errorbar_type'},
}
ROLES = {
    'Burkart_etal_2014/Burkart_etal_2014_Figure1_snapshot.csv': {'r0016': 'caption'},
    'Jacobs_etal_1990/Jacobs_etal_1990_Figure1_snapshot.csv': {'r0009': 'caption'},
    'Wu_etal_2000/Wu_etal_2000_Figure21_snapshot.csv': {'r0021': 'note'},
    # Caption-only roster row: no plotted Figure 6 value exists for the beluga.
    'Koay_etal_1998_a/Koay_etal_1998_a_Figure6.csv': {'r0066': 'caption'},
}


def read(path):
    with path.open(encoding='utf-8-sig', newline='') as f:
        return list(csv.DictReader(f))


def write(path, rows, fields=None, delimiter=',', quoting=csv.QUOTE_ALL):
    path.parent.mkdir(exist_ok=True, parents=True)
    with path.open('w', encoding='utf-8', newline='') as f:
        w = csv.DictWriter(f, fieldnames=fields or list(rows[0]), delimiter=delimiter,
                           quoting=quoting, lineterminator='\n')
        w.writeheader()
        w.writerows(rows)


# Definitions document existing column semantics; no measurement/taxon is assigned.
COMMON = {
    'record_id': ('Local row identifier in retained item order; not a specimen identity or cross-item join key.', 'text'),
    'row_type': ('Record role: data, caption, note, or another explicitly retained source-context role.', 'text'),
    'Species': ('Species label used in the existing analysis table; consult the item species-basis documentation before taxonomic use.', 'text'),
    'species': ('Existing project species label; source labels and assignment caveats remain separate.', 'text'),
    'species_as_published': ('Species label retained from the source, before project taxon mapping.', 'text'),
    'source_order': ('Retained source/capture order; not a subject identifier.', 'index'),
    'point_order': ('Point order within the source series as specified by the item reader.', 'index'),
    'point_id': ('Local extracted-point identifier; not an author-supplied subject identity.', 'text'),
    'plot_symbol': ('Source plot symbol or its recorded extraction description.', 'text'),
    'series_as_printed': ('Source series label, retaining distinctions between individual, mean, and reference/noise series.', 'text'),
    'source': ('Source citation or provenance label written by the item reader.', 'text'),
    'note': ('Existing item-specific caveats and provenance notes; blanks do not imply a completed review.', 'text'),
    'unit': ('Unit/basis text for this row; retain the literal source-specific distinction.', 'text'),
    'value_origin': ('Recorded origin of the value, including figure digitization versus printed/source data.', 'text'),
    'data_role': ('Existing primary/secondary or other provenance role; not a quality score or human signoff.', 'text'),
    'measure': ('Measurement selector for the row; interpret the value with this selector and its units.', 'text'),
    'Region_code': ('Source parcellation-region code retained by the reader.', 'text'),
    'Structure': ('Existing reader mapping from the source region code to project structure.', 'text'),
    'Subregion': ('Existing reader mapping from the source region code to the retained anatomical subregion.', 'text'),
    'source_x_px': ('Horizontal source marker-center coordinate in the item-specific raster frame.', 'pixels'),
    'source_y_px': ('Vertical source marker-center coordinate in the item-specific raster frame; see capture origin/calibration.', 'pixels'),
    'source_x_pt': ('Horizontal source marker-center coordinate in the original PDF page frame.', 'PDF points'),
    'source_y_pt': ('Vertical source marker-center coordinate in the original PDF page frame; see item origin convention.', 'PDF points'),
    'errorbar_type': ('Caption-defined statistical meaning of the extracted error bars; preserve the recorded type literally.', 'text'),
    'n_subjects': ('Subject count already reported by the item; not the number of extracted bars or points.', 'count'),
    'behavior_as_published': ('Behavior category label retained from the source.', 'text'),
    'extraction': ('Recorded figure-reading method and limits for this row.', 'text'),
    'significant_p_lt_0.05': ('Whether the source marks this contrast as significant at p < 0.05; not a reconstructed p value.', 'boolean'),
}
SPECIFIC = {
    'subjects': ('Source cohort label (all subjects or adults); specimen counts are documented separately.', 'text'),
    'digitized_from': ('Source figure/panel from which the approximate values were captured.', 'text'),
    'series_code': ('Source audiogram letter: d = Monodelphis domestica; e = Marmosa elegans.', 'text'),
    'frequency_kHz': ('Stimulus frequency represented in the analysis in kHz; source frequency order is retained.', 'kHz'),
    'detection_threshold_dB_SPL': ('Approximate plotted detection threshold for the source series.', 'dB SPL'),
    'individual': ('Source individual/mean label; noise rows have no individual assignment.', 'text'),
    'frequency_khz': ('Frequency used by the existing analysis; consult frequency_basis and the separately digitized frequency.', 'kHz'),
    'frequency_basis': ('Whether frequency comes from a printed test-frequency label or a digitized coordinate.', 'text'),
    'frequency_khz_digitised': ('Frequency independently obtained from the plotted abscissa, retained separately from printed test frequencies.', 'kHz'),
    'value_db_spl': ('Approximate source ordinate, interpreted by measure as hearing threshold or background-noise level.', 'dB SPL'),
    'label_as_printed': ('Printed point label or recorded silhouette identifier; not an independently confirmed specimen identity.', 'text'),
    'population': ('Existing source population qualifier such as wild or domestic; blank where unspecified.', 'text'),
    'value_khz': ('Approximate hearing-frequency endpoint at 60 dB SPL; measure distinguishes high from low limit.', 'kHz'),
    'figure_source_ref_key': ('Figure-level cited source key; does not independently identify an original experiment for every point.', 'text'),
    'candidate_original_source': ('Candidate earlier reference already traced for the label; candidate status is retained.', 'text'),
    'repo_trace': ('Existing comparison trace to other repository values; not evidence of an independent replicate.', 'text'),
    'Taxon_binomial': ('Existing taxon assignment for the plotted group; use species_basis and taxon_type to distinguish hypotheses.', 'text'),
    'species_basis': ('Recorded basis of the existing taxon assignment; no new species assignment is made here.', 'text'),
    'taxon_type': ('Existing extant/fossil-group taxon classification.', 'text'),
    'Group_printed': ('Source group abbreviation as printed.', 'text'),
    'Group': ('Existing expanded group label used by the reader.', 'text'),
    'Hemisphere': ('Hemisphere represented by this source bar.', 'text'),
    'Volume_cc': ('Approximate figure-derived group volume for the region and hemisphere.', 'cm3'),
    'Upper_1SD_cc': ('Extracted upper endpoint at mean + 1 SD, not an SD length.', 'cm3'),
    'sugar': ('Sugar identity of the source panel; read together with plot_symbol for the animal trace.', 'text'),
    'concentration_mM': ('Approximate sugar concentration read from the logarithmic source abscissa.', 'mM'),
    'measurement_note': ('Existing interpretation of plotted animal traces and source-caption wording; no SD endpoint is invented.', 'text'),
    'preference_percent': ('Approximate plotted preference ordinate; retained on the source percent scale.', '%'),
    'source_pdf_page': ('PDF page number, distinct from printed journal pagination.', 'page number'),
    'adjusted_frequency_difference_score': ('Approximate mirror-on minus mirror-off adjusted frequency score per subject.', 'adjusted frequency score per subject'),
    'relative_duration_difference_score': ('Approximate mirror-on minus mirror-off relative-duration difference; a missing bar remains missing.', 'percentage points'),
    'stephan_species_candidate': ('Historical anatomical species candidate; not an identified behavioral subject.', 'text'),
    'species_candidates_in_supplement': ('Possible contributing source species for a genus/task; no species-level replication is asserted.', 'text'),
    'taxonomic_resolution': ('Existing level at which the source observation may be interpreted.', 'text'),
    'task_legend': ('Task legend class associated with the source marker symbol.', 'text'),
    'hippocampus_mm3_reverse_log': ('10 raised to the digitized log10 hippocampal abscissa; not substituted with a Stephan measurement.', 'mm3'),
    'genus_hypothesis': ('Provisional genus association retained from the identity audit.', 'text'),
    'task': ('Existing interpreted task label for the plotted observation.', 'text'),
    'stephan_hippocampus_mm3': ('Comparison anatomical volume from Stephan; retained separately from the digitized/reverse-log value.', 'mm3'),
    'stephan_log10_difference': ('Existing difference between digitized log10 position and the candidate anatomical log10 volume; see reader for direction.', 'log10(mm3)'),
    'task_supported_by_supplement': ('Whether the proposed task/taxon association is supported by the supplemental roster.', 'boolean'),
    'ability_scale': ('Description of the source Ability scale; no percentage-correct inversion is asserted.', 'text'),
    'centre_uncertainty_px': ('Nominal source marker-centering reading uncertainty, separate from statistical uncertainty.', 'pixels'),
    'digitization_note': ('Point-specific extraction limits and caveats.', 'text'),
    'log10_hippocampus_digitized': ('Digitized abscissa on the source log10 hippocampal-volume scale.', 'log10(mm3)'),
    'ability_digitized': ('Digitized ordinate on the authors\' Ability scale; transformation is not inverted.', 'source Ability scale'),
    'log10_uncertainty': ('Digitization reading uncertainty on the log10 abscissa; not a statistical confidence interval.', 'log10(mm3)'),
    'ability_uncertainty': ('Digitization reading uncertainty on the Ability ordinate; not a statistical confidence interval.', 'source Ability scale'),
    'identity_basis': ('Evidence used by the existing provisional identity association.', 'text'),
    'identity_note': ('Existing identity ambiguity and assignment caveats.', 'text'),
    'genus_candidates': ('Candidate genera compatible with the source observation; unresolved alternatives are retained.', 'text'),
    'volume_match_within_digitization': ('Whether the candidate anatomical volume falls within the recorded digitization tolerance.', 'boolean'),
    'identity_status': ('Existing identity-resolution status; hypotheses remain hypotheses.', 'text'),
    'hippocampus_value_origin': ('Provenance of the hippocampal quantity, distinguishing digitized from comparison anatomy.', 'text'),
}

# Superseded extraction descriptions, checked against the current source-review
# ledger and current row counts. Before dictionaries remain in frozen captures.
CURRENT_DESCRIPTIONS = {
    'Heffner_etal_2003_Figure5': {
        'value_origin': ('All values are digitised_from_figure; the paper prints no comparative numeric table.',
                         'Current capture: 70 glyphs (59 open circles, 8 filled circles, 3 triangles). The eight later recovered circles retain separate source-reading evidence. Unlabelled glyphs remain anonymous; source/Results discrepancies are not forced to agree.'),
    },
    'Kaskan_etal_2005_Figure3': {
        'species_or_label': ('Source arrow label or existing same-group across-panel association; other glyphs retain unidentified placeholders.',
                             'See current source-object and arrow review in the item README. Placeholder numbers are local within a panel and are not cross-panel species/specimen keys. Unnamed glyph identities remain unresolved.'),
        'log_total_neocortex': ('Source-calibrated plotted log10 total-neocortex abscissa.',
                               'Current capture uses reviewed vector glyph centers and original PDF tick coordinates. Retain the existing source scale; no inverse transformation or unit conversion is performed by the metadata audit.'),
        'log_y_value': ('Source-calibrated plotted log10 V1 ordinate (panel a) or total visual-cortex ordinate (panel b).',
                       'Current capture uses reviewed vector glyph centers and original PDF tick coordinates; figure values remain distinct from an author numerical table.'),
        'Method:observation_level': ('One row per reviewed source glyph in a panel: 56 rows total, 27 in a and 29 in b; not one row per species.',
                                    'Source glyph counts: a = 17 squares, 8 circles, 2 crosses; b = 19 squares, 8 circles, 2 crosses. The caption/visible-nocturnal-count discrepancy remains documented; unseen points are not invented.'),
        'Method:extraction': ('Current capture: original PDF page 5 vector glyph centers calibrated against preserved axis-tick records.',
                              'See source_marker_audit.csv, native tick calibration and the 2026-11-30 source follow-up in the item README. The earlier 46-row raster capture is historical and is preserved in audit captures.'),
    },
    'Koay_etal_1998_a_Figure6': {
        'Method:digitisation': ('Bath-team figure digitization with subsequent native-source recovery of point 13; current capture has 68 numeric Figure 6 points.',
                                'The analysis additionally retains one caption-only beluga roster row (Figure 7 only), now row_type=caption with absent Figure 6 values. Existing native-pixel calibration/review evidence is in the item README.'),
    },
    'Heffner_etal_2020_Figure3': {
        'Method:label_assignment': ('Current source-glyph and label-assignment review; see the label-assignment table and source overlays.',
                                    'Historical nearest-label and Koay comparisons are diagnostics, not proof of species identity. Unresolved label-to-glyph assignments retain their existing confidence/status fields.'),
    },
}


def definition(item, field):
    if field == 'source_page':
        return ('Printed journal page number (not PDF page); see the item README for both locators.', 'page number')
    if item.startswith('Barks_etal_2014'):
        if field.endswith('_plus1SD_upper_cm3'):
            return (f'Approximate upper endpoint (mean + 1 SD) for {field[:-18]}; endpoint position, not an SD length. Region/hemisphere follow the source header.', 'cm3')
        if field.endswith('_cm3'):
            return ('Approximate source bar mean for '+field[:-4]+'. L/R retain source hemisphere; GM/WM retain tissue identity. See README for source label wording and rounding.', 'cm3')
        if field.endswith('_mm3'):
            return ('Existing derived structure aggregate '+field[:-4]+', from the source bars and documented sums/conversion; no statistical interval is propagated.', 'mm3')
    if field in ('NT_rel', 'EH_rel', 'MH_rel'):
        return (f'Relative volume for {field[:2]}; source group/taxon, normalization and reconstruction are documented in the item README and taxa table.', 'ratio')
    if field in ('NT_upper_1SD_rel', 'EH_upper_1SD_rel', 'MH_upper_1SD_rel'):
        return (f'Upper endpoint at {field[:2]} mean + 1 SD on the relative-volume scale; not an SD length.', 'ratio')
    return COMMON.get(field, SPECIFIC.get(field))


def apply():
    captures = {r['path']: r for r in read(TODO/'figure_metadata_before_inputs.csv')}
    config = json.loads(CONFIG.read_text())
    changes = []
    for rel in dict.fromkeys([*RENAMES, *ROLES]):
        schema = config['schemas'][rel]
        aliases = RENAMES.get(rel, {})
        rows = read(ROOT/rel)
        before_rows = read(ROOT/captures[rel]['capture'])
        for old, new in aliases.items():
            assert old in schema['canonical_headers'] or new in schema['canonical_headers']
            if old in schema['canonical_headers']:
                assert new not in schema['canonical_headers']
            changes.append(dict(item=schema['item'], matrix=rel, record_id='', field=old,
                                before=old, after=new, change='metadata header alias', human_visual_signoff='pending'))
        schema['canonical_headers'] = [aliases.get(h, h) for h in schema['canonical_headers']]
        schema['mapping'] = {k: aliases.get(v, v) for k, v in schema['mapping'].items()}
        for cell in schema.get('missing_value_cells', []):
            cell['column'] = aliases.get(cell['column'], cell['column'])
        if rel in ROLES:
            schema['row_type_overrides'] = ROLES[rel]
        updated = []
        for i, row in enumerate(rows):
            row = {aliases.get(k, k): v for k, v in row.items()}
            role = ROLES.get(rel, {}).get(row['record_id'])
            if role:
                changes.append(dict(item=schema['item'], matrix=rel, record_id=row['record_id'],
                                    field='row_type', before=before_rows[i]['row_type'], after=role,
                                    change='source-context role', human_visual_signoff='pending'))
                row['row_type'] = role
            updated.append(row)
        write(ROOT/rel, updated, schema['canonical_headers'])
        if schema.get('public_tsv'):
            write(ROOT/schema['public_tsv'], updated, schema['canonical_headers'], '\t')
    CONFIG.write_text(json.dumps(config, ensure_ascii=False, indent=2)+'\n')
    column_map = read(TODO/'figure_matrix_format_column_map.csv')
    for r in column_map:
        r['field'] = RENAMES.get(r['matrix'], {}).get(r['field'], r['field'])
    write(TODO/'figure_matrix_format_column_map.csv', column_map, quoting=csv.QUOTE_MINIMAL)
    write(TODO/'figure_metadata_changes.csv', changes)

    dictionary_changes = []
    description_changes = []
    for rel, schema in config['schemas'].items():
        if schema['kind'] != 'analysis':
            continue
        item = schema['item']
        path = ROOT/Path(rel).parent/'reference_tables'/(item+'_definitions.csv')
        existed = path.exists()
        rows = read(path) if existed else []
        fields = list(rows[0]) if rows else ['Code', 'Definition', 'Units', 'Reference', 'Note']
        key = next(k for k in ('Code', 'variable', 'Variable') if k in fields)
        desc = next(k for k in ('Definition', 'definition') if k in fields)
        units = next((k for k in ('Units', 'units') if k in fields), None)
        aliases = RENAMES.get(rel, {})
        altered = not existed
        for r in rows:
            if r[key] in aliases:
                old = r[key]
                r[key] = aliases[old]
                dictionary_changes.append(dict(item=item, field=r[key], action='rename metadata alias', evidence=str(Path(rel).parent/(item+'.README.md'))))
                altered = True
            if r[key] in CURRENT_DESCRIPTIONS.get(item, {}):
                current_desc, current_note = CURRENT_DESCRIPTIONS[item][r[key]]
                note_key = next((k for k in ('notes', 'N.B.', 'Note') if k in r), None)
                for field, value in [(desc, current_desc), (note_key, current_note)]:
                    if field and r[field] != value:
                        description_changes.append(dict(item=item, field=r[key], metadata_column=field,
                                                        before=r[field], after=value,
                                                        evidence='____TODO/figure_snapshot_audit_ledger.csv; '+str(Path(rel).parent/(item+'.README.md')),
                                                        human_visual_signoff='pending'))
                        r[field] = value
                        altered = True
        present = {r[key] for r in rows}
        for field in schema['canonical_headers']:
            if field in present:
                continue
            meaning = definition(item, field)
            assert meaning is not None, (item, field, 'Needs an evidence-supported definition')
            row = dict.fromkeys(fields, '')
            row[key], row[desc] = field, meaning[0]
            if units:
                row[units] = meaning[1]
            for reference in ('Reference', 'Item name'):
                if reference in row:
                    row[reference] = item
            for note in ('Note', 'notes', 'N.B.'):
                if note in row:
                    row[note] = 'Metadata audit 2026-12-01; describes existing reader/README semantics. Scientific values and human signoff unchanged.'
            rows.append(row)
            present.add(field)
            altered = True
            dictionary_changes.append(dict(item=item, field=field, action='complete field definition' if existed else 'new item dictionary', evidence=str(Path(rel).parent/(item+'.R'))))
        if altered:
            write(path, rows, fields)
    # Build logs against the immutable before state, including on later reruns.
    dictionary_changes, description_changes = [], []
    for rel, schema in config['schemas'].items():
        if schema['kind'] != 'analysis':
            continue
        item = schema['item']
        path = Path(rel).parent/'reference_tables'/(item+'_definitions.csv')
        current = read(ROOT/path)
        old = read(ROOT/captures[str(path)]['capture']) if str(path) in captures else []
        key = next(k for k in ('Code', 'variable', 'Variable') if k in current[0])
        old_keys = {r[key] for r in old}
        inverse = {v: k for k, v in RENAMES.get(rel, {}).items()}
        for field in schema['canonical_headers']:
            action = ('rename metadata alias' if field in inverse and inverse[field] in old_keys
                      else ('complete field definition' if old else 'new item dictionary') if field not in old_keys else '')
            if action:
                dictionary_changes.append(dict(item=item, field=field, action=action, evidence=str(Path(rel).parent/(item+'.R'))))
        original_rows = {r[key]: r for r in old}
        for r in current:
            if r[key] not in CURRENT_DESCRIPTIONS.get(item, {}) or r[key] not in original_rows:
                continue
            for field in r:
                if r[field] != original_rows[r[key]][field]:
                    description_changes.append(dict(item=item, field=r[key], metadata_column=field,
                                                    before=original_rows[r[key]][field], after=r[field],
                                                    evidence='____TODO/figure_snapshot_audit_ledger.csv; '+str(Path(rel).parent/(item+'.README.md')),
                                                    human_visual_signoff='pending'))
    write(TODO/'figure_metadata_dictionary_changes.csv', dictionary_changes)
    write(TODO/'figure_metadata_description_changes.csv', description_changes)
    print(f'Applied {len(changes)} metadata repairs; {len(dictionary_changes)} dictionary additions/aliases.')


if __name__ == '__main__':
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apply', action='store_true', required=True)
    parser.parse_args()
    apply()
