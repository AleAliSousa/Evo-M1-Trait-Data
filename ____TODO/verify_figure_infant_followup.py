"""Check the 242 -> 244 native Chugani infant-glyph correction separately from formatting.

Frozen before captures are evidence only. Current readers still use current snapshots.
"""
import csv,hashlib,io,json,sys
from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
TODO=ROOT/'____TODO'
sys.path.insert(0,str(ROOT/'_helpers'))
from figure_matrix_format import legacy_text
from figure_source_review_history import prior_legacy_path
ITEM='Chugani_etal_1987_Figure2B-D'
REL='Chugani_etal_1987/'+ITEM
CAP=TODO/'reference_captures/figure_infant_before'
REVISED={REL+'.csv',REL+'_snapshot.csv'}
def read(p):
    with p.open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def historical_format_text(rel):
    """End state of the earlier format-only pass, before this scientific update."""
    if rel in REVISED:
        return (CAP/(Path(rel).name+'.legacy')).read_text()
    captured = prior_legacy_path(rel)
    return captured.read_text() if captured else legacy_text(ROOT/rel)
def verify(write=True):
    captures={r['path']:r for r in read(TODO/'figure_infant_before_inputs.csv')}
    assert len(captures)==6
    for rel,c in captures.items():
        assert hashlib.sha256((ROOT/c['capture']).read_bytes()).hexdigest()==c['sha256'],rel
    before=read(ROOT/captures[REL+'_snapshot.csv']['capture']);after=read(ROOT/(REL+'_snapshot.csv'))
    key=lambda r:(r['panel'],float(r['source_x_px']),float(r['source_y_px']))
    a={key(r):r for r in before};b={key(r):r for r in after}
    assert len(a)==242 and len(b)==244 and set(a)<=set(b)
    changed=[]
    for k,r in a.items():
        fields={f for f in r if r[f]!=b[k][f]}
        if fields:
            assert k[0]=='B' and r['series_as_printed']=='Anterior cingulate cortex'
            assert fields=={'subject_slot','age_as_printed_table1','subject_assignment_basis'}
            assert b[k]['subject_slot']==f"P{int(r['subject_slot'][1:])-1:02d}"
            changed.append(k)
        assert r['age_years_from_abscissa']==b[k]['age_years_from_abscissa']
        assert r['lcmrglc_umol_min_100g']==b[k]['lcmrglc_umol_min_100g']
    assert set(changed)=={('B',640.,1814.),('B',644.,1855.),('B',649.,1878.),('B',658.,1849.),('B',666.,1738.)}
    assert set(b)-set(a)=={('B',633.,1906.),('B',677.,1829.)}
    for k in set(b)-set(a):
        r=b[k];x,y=k[1:]
        assert r['plot_symbol']=='open_circle' and r['series_as_printed']=='Anterior cingulate cortex'
        assert not r['ncc_score']
        assert float(r['age_years_from_abscissa'])==round((x-632)/67.131,3)
        assert float(r['lcmrglc_umol_min_100g'])==round((2065-y)*72/799,2)
    # Current analysis order is defined by the reader; compare original observations by source pixel.
    old=read(ROOT/captures[REL+'.csv']['capture']);new=read(ROOT/(REL+'.csv'))
    oa=dict(zip(sorted(a),old));ob=dict(zip(sorted(b),new));diff=[]
    allowed={'record_id','point_id','subject_slot','age_as_printed','age_years','subject_assignment_basis'}
    for k,r in oa.items():
        fields={f for f in r if r[f]!=ob[k][f]}
        assert fields<=allowed,(k,fields)
        assert not fields-{'record_id'} or k in changed,(k,fields)
        for f in fields:
            diff.append(dict(panel=k[0],source_x_px=k[1],source_y_px=k[2],field=f,before=r[f],after=ob[k][f],human_visual_signoff='pending'))
    assert len(new)==244 and set(ob)==set(b)
    linked_fields={'panel':'panel','structure_as_printed':'series_as_printed',
                   'plot_symbol':'plot_symbol','subject_slot':'subject_slot',
                   'age_as_printed':'age_as_printed_table1',
                   'subject_assignment_basis':'subject_assignment_basis',
                   'source_patient_identity_status':'source_patient_identity_status'}
    for k,snapshot in b.items():
        output=ob[k]
        for field,source_field in linked_fields.items():
            assert output[field]==snapshot[source_field],(k,field)
        assert float(output['age_years_from_abscissa'])==float(snapshot['age_years_from_abscissa'])
        assert float(output['lCMRGlc.umol_min_100g'])==float(snapshot['lcmrglc_umol_min_100g'])
    # Both legacy end-state captures must represent the byte-hashed canonical before inputs.
    before_config=json.loads((ROOT/captures['_keys/figure_matrix_layout.json']['capture']).read_text())
    for rel in REVISED:
        schema=before_config['schemas'][rel];cr=read(ROOT/captures[rel]['capture'])
        out=io.StringIO(newline='');w=csv.writer(out,lineterminator='\n',quoting=csv.QUOTE_ALL)
        w.writerow(schema['legacy_headers'])
        for row in cr:w.writerow([row[schema['mapping'][h]] for h in schema['legacy_headers']])
        assert historical_format_text(rel)==schema['legacy_prefix']+out.getvalue(),rel
    coverage=read(ROOT/'Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2_source_slot_coverage.csv')
    assert len(coverage)==390 and sum(r['source_glyph_status']=='unresolved source glyph' for r in coverage)==45
    old_coverage=read(ROOT/captures['Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2_source_slot_coverage.csv']['capture'])
    for oldrow,row in zip(old_coverage,coverage):
        if oldrow!=row:
            assert row['item']==ITEM and row['panel']=='B' and row['series_as_printed']=='Anterior cingulate cortex'
            assert row['synthetic_slot'] in [f'P{i:02d}' for i in range(1,8)]
    for row in coverage:
        if row['item']==ITEM:
            match=[r for r in after if r['panel']==row['panel'] and r['series_as_printed']==row['series_as_printed'] and r['subject_slot']==row['synthetic_slot']]
            assert len(match)<=1
            if match:
                assert row['source_pixel_x']==match[0]['source_x_px']
                assert row['source_pixel_y']==match[0]['source_y_px']
    sources=json.loads((TODO/'figure_infant_source_retrievals_2026-12-01.json').read_text())
    for source in sources:
        if source.get('saved_file'):
            assert hashlib.sha256((ROOT/source['saved_file']).read_bytes()).hexdigest()==source['sha256']
    cases=read(TODO/'figure_infant_thesis_and_source_leads_2026-12-01.csv')
    assert len(cases)==6 and len({r['item'] for r in cases})==6
    assert all(r['assistant_comparison']=='partial' and r['human_visual_signoff']=='pending' and r['unresolved'] and r['next_action'] for r in cases)
    review=read(ROOT/'Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2BC_infant_review.csv')
    assert len(review)==5 and all(r['human_visual_signoff']=='pending' for r in review)
    report=dict(audit_date='2026-12-01',before_rows=242,after_rows=244,old_measurements_preserved=242,new_source_glyphs=2,provisional_slot_rows_updated=5,cohort_cells_unrepresented=45,human_visual_signoff='pending')
    if write:
        (TODO/'figure_infant_followup_verification.json').write_text(json.dumps(report,indent=2)+'\n')
        p=ROOT/'Chugani_etal_1987/reference_tables'/f'{ITEM}_infant_output_diff.csv'
        with p.open('w',newline='') as f:
            w=csv.DictWriter(f,fieldnames=list(diff[0]));w.writeheader();w.writerows(diff)
    return report
if __name__=='__main__':print(json.dumps(verify(),indent=2))
