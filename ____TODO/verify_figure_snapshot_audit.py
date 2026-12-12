"""Check figure-audit coverage, signoff separation and corrected output parity.

Run from any directory: python3 ____TODO/verify_figure_snapshot_audit.py
This reads files only and writes the verification JSON. It does not build data,
digitise figures, run a merge, or promote an assistant review to human signoff.
Requires openpyxl for the authoritative registry workbook.
"""
# step 42: publisher sources are read through ONE helper (_helpers/sources_root.py); see _REPO_BOUNDARY.md
import sys as _sys42
from pathlib import Path as _Path42
for _d42 in _Path42(__file__).resolve().parents:
    if (_d42 / "_helpers" / "sources_root.py").is_file():
        _sys42.path.insert(0, str(_d42 / "_helpers"))
        break
try:
    from sources_root import evom1_source_file
except ImportError:   # a lone folder without the repository: the file must sit beside this script
    def evom1_source_file(paper, name, *more, must_exist=True):
        p = _Path42(__file__).resolve().parent.joinpath(name, *more)
        if p.exists() or not must_exist:
            return p
        raise SystemExit("PRIVATE SOURCE NOT MOUNTED: %s/%s" % (paper, name))
import csv
import hashlib
import io
import json
from pathlib import Path
import subprocess
from collections import Counter

import sys
sys.path.insert(0,str(Path(__file__).resolve().parent.parent/"_helpers"))
from figure_matrix_format import legacy_text, schema_for
from figure_source_review_history import CAPTURES, prior_legacy_path, prior_path, verify_recorded_edits
from verify_figure_temporal_ring import verify as verify_ring
from verify_figure_matrix_format import verify as verify_matrix_format
from verify_figure_infant_followup import historical_format_text, verify as verify_infant, CAP as INFANT_CAP

from verify_figure_wayback_followup import verify as verify_wayback
from verify_figure_supplement_followup import verify as verify_supplement

from figure_live_registry import FigureRegistry

ROOT=Path(__file__).resolve().parent.parent
TODO=ROOT/'____TODO'


def csv_rows(path,delimiter=','):
    if schema_for(path) is not None:
        return list(csv.DictReader(io.StringIO(legacy_text(path))))
    with path.open(newline='',encoding='utf-8-sig') as f:
        return list(csv.DictReader(f,delimiter=delimiter))


def main():
    registry = FigureRegistry()
    # Earlier unchanged-input assertions refer to earlier passes. Preserve their
    # exact captured bytes when a later, explicitly audited correction supersedes them.
    format_captures={r['path']:r for r in csv_rows(TODO/'figure_format_before_inputs.csv')}
    def before_format_hash(path):
        r=format_captures.get(path)
        if r is None:
            return hashlib.sha256(prior_path(path).read_bytes()).hexdigest()
        capture=ROOT/r['capture']
        assert hashlib.sha256(capture.read_bytes()).hexdigest()==r['sha256'],path
        # Require every old cell, header and row position to survive the layout adapter.
        old=list(csv.reader(io.StringIO(capture.read_text(encoding='utf-8-sig'))))
        restored=list(csv.reader(io.StringIO(historical_format_text(path))))
        assert old==restored,(path,'formatting altered legacy cells')
        return r['sha256']
    captures={r['path']:r for r in csv_rows(TODO/'figure_PET2014_before_inputs.csv')}
    unmatched_captures={r['path']:r for r in csv_rows(TODO/'figure_unmatched_before_inputs.csv')}
    assert len(unmatched_captures)==12
    for path,r in unmatched_captures.items():
        assert hashlib.sha256((ROOT/r['capture']).read_bytes()).hexdigest()==r['sha256'],path
    bc_captures={r['path']:r for r in csv_rows(TODO/'figure_BC_thesis_before_inputs.csv')}
    assert len(bc_captures)==13
    for path,r in bc_captures.items():
        assert hashlib.sha256((ROOT/r['capture']).read_bytes()).hexdigest()==r['sha256'],path
    revised_paths={'Chugani_etal_1987/Chugani_etal_1987_Figure2B-D'+suffix
                   for suffix in ['.csv','_snapshot.csv']}
    def check_historical_hash(path, expected):
        actual=before_format_hash(path)
        if actual==expected:
            return
        assert path in revised_paths,path
        c=captures[path]
        assert c['sha256']==expected,path
        assert hashlib.sha256((ROOT/c['capture']).read_bytes()).hexdigest()==expected,path

    ledger=csv_rows(TODO/'figure_snapshot_audit_ledger.csv')
    assert len(ledger)==len({r['item'] for r in ledger})==125
    baseline=subprocess.check_output(['git','show','HEAD:____TODO/figure_snapshot_audit_ledger.csv'],cwd=ROOT,text=True)
    human_before={r['item']:r['human_visual_signoff'] for r in csv.DictReader(io.StringIO(baseline))}
    for r in ledger:
        assert (ROOT/r['snapshot']).is_file(),r['item']
        assert r['classification'] and 'provisional' not in r['classification'],r['item']
        assert r['human_visual_signoff']==human_before[r['item']],r['item']
        assert 'pending' in r['human_visual_signoff'].lower(),r['item']
        assert r['source_snapshot_comparison'] and r['next_action'],r['item']
        if not r['source_snapshot_comparison'].startswith('excluded'):
            assert r['source_locator'] and r['comparison_evidence'],r['item']
        assert bool(r['replot_script'])==bool(r['replot_png']),r['item']
        if r['replot_script']:
            assert (ROOT/r['replot_script']).is_file(),r['item']
            assert (ROOT/r['replot_png']).stat().st_size>1000,r['item']
            assert 'pending verification' not in r['replot_review'],r['item']
    replots=sum(bool(r['replot_script']) for r in ledger)
    assert replots==64
    status=Counter('partial' if r['source_snapshot_comparison'].startswith('partial') else
                   'excluded' if r['source_snapshot_comparison'].startswith('excluded') else
                   'complete at extracted precision' for r in ledger)
    assert status=={'complete at extracted precision':106,'partial':6,'excluded':13},status
    review=csv_rows(TODO/'figure_source_review_2026-11-30.csv')
    assert len(review)==53 and len({r['item'] for r in review})==53
    partial={r['item'] for r in ledger if r['source_snapshot_comparison'].startswith('partial')}
    assert partial=={r['item'] for r in review if r['unresolved']}
    nonreplot=csv_rows(TODO/'figure_nonreplot_second_pass.csv')
    assert {r['item'] for r in nonreplot}=={r['item'] for r in ledger if not r['replot_script']}
    for filename in ['figure_uncertainty_audit_ledger.csv','figure_internal_check_opportunity_ledger.csv']:
        assert {r['item'] for r in csv_rows(TODO/filename)}=={r['item'] for r in ledger if r['replot_script']}

    # Parse the real registry, rather than guessing encoded DOI filenames.
    codes={item: row['Item encoded'] for item, row in registry.rows.items()}
    built={}
    for item,n in [('Heffner_etal_2020_Figure3',77),('Shultz_Dunbar_2010_Figure1',63),
                   ('Norlén_etal_2019_Figure1',91),('Wu_etal_2000_Figure21',20),
                   ('Buchanan_Johnson_2011_ResultsText',26),('Kaskan_etal_2005_Figure3',56),
                   ('Chugani_etal_1987_Figure2A',102),('Chugani_etal_1987_Figure2B-D',244),
                   ('Heffner_etal_2007_Figure6',6),('BallesterosYáñez_etal_2006_Figure3A',36),
                   ('Heffner_etal_2007_Figure4',2),('Heffner_etal_2003_Figure5',70),
                   ('Carlo_Stevens_2013_Figure2',24),('Koay_etal_1998_a_Figure6',69),
                   ('Koay_etal_1998_a_Figure7',58),('Feinberg_etal_1990_Figure1(c)',28)]:
        folder=item.rsplit('_',1)[0]
        local=ROOT/folder/(item+'.csv')
        public=ROOT/'__Public/comparative-data'/(codes[item]+'.tsv')
        a,b=csv_rows(local),csv_rows(public,'\t')
        assert len(a)==len(b)==n,item
        assert a==b,(item,'CSV/TSV semantic difference')
        diff=ROOT/folder/'reference_tables'/(item+'_remaining11_output_diff.csv')
        if not diff.is_file():
            diff=ROOT/folder/'reference_tables'/(item+'_source_audit_output_diff.csv')
        if not diff.is_file():
            diff=ROOT/folder/'reference_tables'/(item+'_followup_output_diff.csv')
        assert diff.is_file(),item
        built[item]={'rows':n,'csv_tsv_equal':True,'output_diff_records':len(csv_rows(diff)),
                     'csv_sha256':hashlib.sha256(local.read_bytes()).hexdigest(),
                     'tsv_sha256':hashlib.sha256(public.read_bytes()).hexdigest()}
    s=csv_rows(ROOT/'Heffner_etal_2020/Heffner_etal_2020_Figure3_snapshot.csv')
    assert Counter(r['source_marker_shape'] for r in s)=={'circle':55,'square':11,'triangle':6,'diamond':3,'star':2}
    assert len({r['marker_id'] for r in s})==77
    assignment=csv_rows(ROOT/'Heffner_etal_2020/reference_tables/Heffner_etal_2020_Figure3_label_assignment.csv')
    assert {r['marker_id'] for r in assignment if r['marker_id']}<={r['marker_id'] for r in s}
    labels={r['label_as_printed']:r['marker_id'] for r in assignment}
    assert all(labels[k]==v for k,v in {'Alpaca':'m069','Pig':'m068','Reindeer':'m070'}.items())
    assert 'PigReindeer' not in labels
    ballesteros=csv_rows(prior_legacy_path('BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A.csv'))
    caps=[r for r in ballesteros if r['source_uncertainty_upper_endpoint_approx'] and r['source_uncertainty_lower_endpoint_approx']]
    assert len(caps)==2
    assert [(float(r['source_uncertainty_lower_endpoint_approx']),float(r['source_uncertainty_upper_endpoint_approx'])) for r in caps]==[(25.8,27.6),(22.4,24.2)]
    assert sum(bool(r['source_uncertainty_upper_endpoint_approx'])+bool(r['source_uncertainty_lower_endpoint_approx']) for r in ballesteros)==13
    assert sum(bool(r['source_uncertainty_upper_endpoint_approx'] or r['source_uncertainty_lower_endpoint_approx']) for r in ballesteros)==11
    current_b=csv_rows(ROOT/'BallesterosYáñez_etal_2006/BallesterosYáñez_etal_2006_Figure3A.csv')
    ends = ['source_uncertainty_lower_endpoint_approx','source_uncertainty_upper_endpoint_approx']
    nends = [sum(bool(r[k]) for k in ends) for r in current_b]
    assert len(current_b)==36 and Counter(nends)=={0:24,1:10,2:2} and sum(nends)==14
    assert all(r['uncertainty_type_as_published']=='unspecified' for r in current_b)
    reported_stroke_edits=verify_recorded_edits(CAPTURES/'ballesteros_strokes_2026-12-02/changed_cells.csv')
    assert reported_stroke_edits==40
    buchanan=csv_rows(ROOT/'Buchanan_Johnson_2011/Buchanan_Johnson_2011_ResultsText_snapshot.csv')
    assert next(r for r in buchanan if r['scientific_name_as_figure']=='Ailurus fulgens')['superior_triangular_claustral_expansion_observed']==''
    kaskan=csv_rows(ROOT/'Kaskan_etal_2005/Kaskan_etal_2005_Figure3_snapshot.csv')
    assert Counter((r['panel'],r['marker_shape']) for r in kaskan)=={
        ('a','filled square'):17,('a','open circle'):8,('a','+'):2,
        ('b','filled square'):19,('b','open circle'):8,('b','+'):2}
    assert len({r['source_marker_id'] for r in kaskan})==56
    followup=csv_rows(TODO/'figure_source_followup_2026-11-30.csv')
    assert len(followup)==14 and sum(not r['unresolved'] for r in followup)==8
    assert {r['item'] for r in followup if r['unresolved']}==partial
    latest=csv_rows(TODO/'figure_remaining11_review_2026-11-30.csv')
    assert len(latest)==11 and sum(not r['unresolved'] for r in latest)==5
    assert {r['item'] for r in latest if r['unresolved']}==partial
    assert all(r['human_visual_signoff']=='pending' for r in latest)
    six=csv_rows(TODO/'figure_remaining6_review_2026-11-30.csv')
    assert len(six)==6 and {r['item'] for r in six}==partial
    assert all(r['assistant_comparison']=='partial' and r['unresolved'] and
               r['source_search_findings'] and r['next_action'] and
               r['human_visual_signoff']=='pending' for r in six)
    source_attempts=csv_rows(TODO/'figure_remaining6_source_attempts_2026-11-30.csv')
    assert len(source_attempts)==18 and all(r['source'] and r['response'] and r['assessment'] for r in source_attempts)
    unchanged=csv_rows(TODO/'figure_remaining6_unchanged_inputs.csv')
    assert len(unchanged)==4
    for r in unchanged:
        check_historical_hash(r['path'],r['sha256_before_sixgap_pass'])
    child_abscissae=0
    for item in ['Chugani_etal_1987_Figure2A','Chugani_etal_1987_Figure2B-D']:
        data={r['point_id']:r for r in csv_rows(ROOT/'Chugani_etal_1987'/(item+'.csv'))}
        audit=csv_rows(ROOT/'Chugani_etal_1987/reference_tables'/(item+'_sixgap_replot_abscissa_audit.csv'))
        assert len(audit)==len(data) and {r['point_id'] for r in audit}==set(data)
        for r in audit:
            d=data[r['point_id']]
            if d['subject_slot']=='Adult':
                assert float(r['replot_x'])==17.3
            else:
                assert float(r['replot_x'])==float(d['age_years_from_abscissa'])
                child_abscissae+=1
    assert child_abscissae==333
    directions=csv_rows(prior_path('BallesterosYáñez_etal_2006/reference_tables/BallesterosYáñez_etal_2006_Figure3A_sixgap_endpoint_coverage.csv'))
    assert len(directions)==72 and sum(bool(r['source_tip_y_px']) for r in directions)==13
    assert all(r['human_visual_signoff']=='pending' for r in directions)
    aro_followup=csv_rows(TODO/'figure_ARO_and_source_leads_2026-11-30.csv')
    assert len(aro_followup)==6 and {r['item'] for r in aro_followup}==partial
    assert all(r['assistant_comparison']=='partial' and r['unresolved'] and
               r['next_action'] and r['human_visual_signoff']=='pending' for r in aro_followup)
    aro_retrievals=csv_rows(TODO/'figure_ARO_and_source_retrievals_2026-11-30.csv')
    assert len(aro_retrievals)==37 and all(r['source'] and r['response'] for r in aro_retrievals)
    aro_inputs=csv_rows(TODO/'figure_ARO_followup_unchanged_inputs.csv')
    assert len(aro_inputs)==12
    for r in aro_inputs:
        check_historical_hash(r['path'],r['sha256'])
    # Four source-supported assignment changes; every measured age and uptake
    # stays identical, including the one whose series/template classification changed.
    item='Chugani_etal_1987_Figure2B-D'
    before=csv_rows(ROOT/captures['Chugani_etal_1987/'+item+'.csv']['capture'])
    # Validate the earlier four-row pass against its preserved end state,
    # then independently validate the newer six-glyph recovery below.
    after=csv_rows(ROOT/unmatched_captures['Chugani_etal_1987/'+item+'.csv']['capture'])
    allowed={'point_id','subject_slot','age_as_printed','age_years',
             'structure_as_printed','plot_symbol','ncc_score'}
    differences=[]
    for a,b in zip(before,after):
        changed={k for k in a if a[k]!=b[k]}
        assert changed<=allowed,(a['point_id'],changed)
        if changed:
            differences.append((a,b,changed))
    assert len(before)==len(after)==226 and len(differences)==4
    assert sum(len(x[2]) for x in differences)==16
    snapshot_path='Chugani_etal_1987/'+item+'_snapshot.csv'
    def snapshot_rows(path):
        return list(csv.DictReader(io.StringIO('\n'.join(
            line for line in legacy_text(path).splitlines() if not line.startswith('#')))))
    old_snapshot=snapshot_rows(ROOT/captures[snapshot_path]['capture'])
    new_snapshot=snapshot_rows(ROOT/unmatched_captures[snapshot_path]['capture'])
    snapshot_allowed={'series_as_printed','plot_symbol','subject_slot','age_as_printed_Table1','ncc'}
    snapshot_changes=0
    for a,b in zip(old_snapshot,new_snapshot):
        changed={k for k in a if a[k]!=b[k]}
        assert changed<=snapshot_allowed,(a['panel'],a['px_x'],changed)
        snapshot_changes+=len(changed)
    assert len(old_snapshot)==len(new_snapshot)==226 and snapshot_changes==9
    square=next(b for a,b,c in differences if a['point_id']=='D_P23_Brnstm')
    assert square['point_id']=='D_P23_Crbllr' and square['plot_symbol']=='square'
    assert square['structure_as_printed']=='Cerebellar cortex'
    assert float(square['age_years_from_abscissa'])==8.617
    assert float(square['lCMRGlc.umol_min_100g'])==34.92
    assert square['ncc_score']==''
    current_snapshot=snapshot_rows(ROOT/bc_captures[snapshot_path]['capture'])
    pixel_key=lambda r:(r['panel'],float(r['px_x']),float(r['px_y']))
    previous_by_pixel={pixel_key(r):r for r in new_snapshot}
    current_by_pixel={pixel_key(r):r for r in current_snapshot}
    assert len(current_by_pixel)==len(current_snapshot)==232
    assert set(previous_by_pixel)<=set(current_by_pixel)
    updated_existing=[]
    for key,a in previous_by_pixel.items():
        b=current_by_pixel[key]
        changed={k for k in a if a[k]!=b[k]}
        assert changed<=snapshot_allowed,(key,changed)
        if changed: updated_existing.append((a,b,changed))
        assert a['age_years_from_abscissa']==b['age_years_from_abscissa']
        assert a['lCMRGlc_umol_min_100g']==b['lCMRGlc_umol_min_100g']
    assert len(updated_existing)==10 and sum(len(t[2]) for t in updated_existing)==21
    added=[r for key,r in current_by_pixel.items() if key not in previous_by_pixel]
    assert len(added)==6 and all(r['panel']=='D' and r['ncc']=='' for r in added)
    native_review=csv_rows(ROOT/'Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2D_unmatched_review.csv')
    assert len(native_review)==7 and all(r['human_visual_signoff']=='pending' for r in native_review)
    recovered={('D',float(r['source_x']),float(r['source_y'])):r for r in native_review
               if r['decision']=='recovered native 1987 glyph'}
    assert set(recovered)=={pixel_key(r) for r in added}
    for r in added:
        x,y=float(r['px_x']),float(r['px_y'])
        assert float(r['age_years_from_abscissa'])==round((x-633)/67.123,3)
        assert float(r['lCMRGlc_umol_min_100g'])==round((1154-y)*72/798,2)
    flagged=current_by_pixel[('D',642.0,925.0)]
    assert flagged['series_as_printed']=='Cerebellar cortex' and flagged['plot_symbol']=='square'
    assert flagged['ncc']==''
    current_data=csv_rows(ROOT/'Chugani_etal_1987'/(item+'.csv'))
    d_children=[r for r in current_data if r['panel']=='D' and r['subject_slot']!='Adult']
    assert Counter(r['structure_as_printed'] for r in d_children)=={'Cerebellar cortex':28,'Brainstem':19}
    unmatched_diff=csv_rows(ROOT/'Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2B-D_unmatched_output_diff.csv')
    assert Counter(r['change'] for r in unmatched_diff)=={'updated field':40,'added native glyph':6}
    unmatched_review=csv_rows(TODO/'figure_unmatched_and_source_leads_2026-12-01.csv')
    assert len(unmatched_review)==6 and {r['item'] for r in unmatched_review}==partial
    assert all(r['human_visual_signoff']=='pending' and r['unresolved'] for r in unmatched_review)
    # Validate the new B/C pass independently from the historical D recovery.
    bc_snapshot=snapshot_rows(INFANT_CAP/(item+'_snapshot.csv.legacy'))
    bc_by_pixel={pixel_key(r):r for r in bc_snapshot}
    assert len(bc_snapshot)==len(bc_by_pixel)==242
    assert Counter(r['panel'] for r in bc_snapshot)=={'B':110,'C':83,'D':49}
    assert set(current_by_pixel)<=set(bc_by_pixel)
    bc_updates=[]
    for key,a in current_by_pixel.items():
        b=bc_by_pixel[key]
        changed={k for k in a if a[k]!=b[k]}
        assert changed<=snapshot_allowed,(key,changed)
        assert a['age_years_from_abscissa']==b['age_years_from_abscissa']
        assert a['lCMRGlc_umol_min_100g']==b['lCMRGlc_umol_min_100g']
        if changed:
            assert key[0] in {'B','C'},key
            bc_updates.append((a,b,changed))
    assert len(bc_updates)==28 and sum(len(x[2]) for x in bc_updates)==66
    bc_added=[r for key,r in bc_by_pixel.items() if key not in current_by_pixel]
    assert len(bc_added)==10 and all(r['panel'] in {'B','C'} and not r['ncc'] for r in bc_added)
    for r in bc_added:
        x,y=float(r['px_x']),float(r['px_y'])
        x0,y0,ppy,span=(632,2065,67.131,799) if r['panel']=='B' else (637,2987,66.863,796)
        assert float(r['age_years_from_abscissa'])==round((x-x0)/ppy,3)
        assert float(r['lCMRGlc_umol_min_100g'])==round((y0-y)*72/span,2)
    bc_native=csv_rows(ROOT/'Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2BC_native_review.csv')
    assert len(bc_native)==38 and all(r['human_visual_signoff']=='pending' for r in bc_native)
    assert Counter(r['action'] for r in bc_native)=={'reclassify existing glyph':4,'provisional slot correction':24,'recovered native glyph':10}
    assert {(r['panel'],float(r['source_x']),float(r['source_y'])) for r in bc_native if r['action']=='recovered native glyph'}=={pixel_key(r) for r in bc_added}
    for a,b,fields in bc_updates:
        if a['series_as_printed']!=b['series_as_printed']:
            assert not b['ncc']
    bc_diff=csv_rows(ROOT/'Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2B-D_BC_thesis_output_diff.csv')
    assert Counter(r['action'] for r in bc_diff)=={'updated field':121,'added native glyph':10}
    assert len({r['old_point_id'] for r in bc_diff if r['action']=='updated field'})==28
    # Check output diff against snapshot pixel keys, rather than unstable synthetic IDs.
    old_output=csv_rows(ROOT/bc_captures['Chugani_etal_1987/'+item+'.csv']['capture'])
    before_output=dict(zip(sorted(current_by_pixel),old_output))
    bc_output=csv_rows(INFANT_CAP/(item+'.csv.legacy'))
    after_output=dict(zip(sorted(bc_by_pixel),bc_output))
    exact_diff={(key,k,a[k],after_output[key][k]) for key,a in before_output.items() for k in a if a[k]!=after_output[key][k]}
    reported_diff={((r['panel'],float(r['source_x']),float(r['source_y'])),r['field'],r['before'],r['after']) for r in bc_diff if r['action']=='updated field'}
    assert exact_diff==reported_diff
    for key,d in after_output.items():
        snap=bc_by_pixel[key]
        assert d['structure_as_printed']==snap['series_as_printed']
        assert float(d['age_years_from_abscissa'])==float(snap['age_years_from_abscissa'])
        assert float(d['lCMRGlc.umol_min_100g'])==float(snap['lCMRGlc_umol_min_100g'])
    bc_review=csv_rows(TODO/'figure_BC_thesis_and_source_leads_2026-12-01.csv')
    assert len(bc_review)==6 and {r['item'] for r in bc_review}==partial
    assert all(r['human_visual_signoff']=='pending' and r['unresolved'] and r['next_action'] for r in bc_review)
    thesis=json.loads((ROOT/'BallesterosYáñez_etal_2006/reference_tables/BallesterosYáñez_etal_2006_thesis_holdings_2026-12-01.json').read_text())
    assert thesis['oclc']=='1025299143' and len(thesis['holdings_observed'])==2
    assert not thesis['online_full_text_retrieved'] and not thesis['request_sent']
    assert thesis['human_visual_signoff']=='pending'
    pet=csv_rows(TODO/'figure_PET2014_and_source_leads_2026-11-30.csv')
    assert len(pet)==6 and {r['item'] for r in pet}==partial
    assert all(r['human_visual_signoff']=='pending' and r['unresolved'] for r in pet)
    si=ROOT/'Kuzawa_etal_2014'
    metadata=json.loads((si/'Kuzawa_etal_2014_source.json').read_text())
    assert hashlib.sha256(evom1_source_file('Kuzawa_etal_2014', 'pnas.1323099111.sapp.pdf').read_bytes()).hexdigest()==metadata['sha256']
    for filename,digest in metadata['native_image_sha256'].items():
        assert hashlib.sha256((si/filename).read_bytes()).hexdigest()==digest
    points=csv_rows(si/'Kuzawa_etal_2014_FigureS1bc.csv')
    assert Counter(r['panel'] for r in points)=={'b':28,'c':19}
    assert all(r['human_visual_signoff']=='pending' for r in points)
    assert len(csv_rows(si/'Kuzawa_etal_2014_FigureS1bc_adult_lines.csv'))==6
    assert (si/'Kuzawa_etal_2014_FigureS1bc_replot.png').stat().st_size>1000
    proximity=csv_rows(ROOT/'Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2D_PET2014_proximity.csv')
    assert Counter(r['proximity_status'] for r in proximity)=={'one nearby glyph':47}
    assert {r['candidate_1987_point_ids'] for r in proximity}=={r['point_id'] for r in d_children}
    assert len({r['candidate_1987_point_ids'] for r in proximity})==47
    archive=json.loads((ROOT/'Heffner_etal_2007/reference_tables/Heffner_etal_2007_Figure6_ARO_archive_limit_evidence.json').read_text())
    assert len(archive)==2 and all(r['year']==1992 and not r['abstract_body_present'] for r in archive)
    trail=csv_rows(prior_path(ROOT/'Heffner_etal_2007/reference_tables/Heffner_etal_2007_Figure6_ARO_source_trail.csv'))
    assert len(trail)==6 and all(r['historical_90_2_verified']=='no' and r['human_visual_signoff']=='pending' for r in trail)
    retinal=csv_rows(ROOT/'Heffner_etal_2007/Heffner_etal_2007_Figure4.csv')
    assert [float(r['area_ge75pct_maxdensity_mm2']) for r in retinal]==[.439,.289]
    assert [int(r['n_fbv75_components']) for r in retinal]==[2,1]
    coverage=csv_rows(ROOT/'Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2_source_slot_coverage.csv')
    assert len(coverage)==390 and sum(r['source_glyph_status']=='unresolved source glyph' for r in coverage)==45
    live_trail = csv_rows(ROOT/'Heffner_etal_2007/reference_tables/Heffner_etal_2007_Figure6_ARO_source_trail.csv')
    assert len(live_trail)==10 and all(r['human_visual_signoff']=='pending' for r in live_trail)
    heffner_rel = 'Heffner_etal_2007/Heffner_etal_2007_Figure6.csv'
    original_heffner = csv_rows(prior_path(heffner_rel))
    current_heffner = csv_rows(ROOT/heffner_rel)
    assert len(original_heffner)==len(current_heffner)==6
    for earlier, current in zip(original_heffner, current_heffner):
        changed = {k for k in earlier if earlier[k]!=current[k]}
        assert changed==({'source'} if current['binomial']=='Marmota monax' else set())
    groundhog = next(r for r in current_heffner if r['binomial']=='Marmota monax')
    assert float(groundhog['field_of_best_vision_width_deg'])==90.2
    table1={r['patient_id']:r['age_as_printed'] for r in csv_rows(ROOT/'Chugani_etal_1987/Chugani_etal_1987_Table1.csv')}
    assert len(table1)==29 and table1['P22']=='8.5 years' and table1['P29']=='15.1 years'
    for r in coverage:
        if r['synthetic_slot']=='Adult':
            assert r['source_glyph_status']=='published adult group'
        else:
            assert r['Table1_age']==table1[r['synthetic_slot']],r
    age_fixes=csv_rows(ROOT/'Chugani_etal_1987/reference_tables/Chugani_etal_1987_Figure2_coverage_age_label_corrections.csv')
    assert len(age_fixes)==104 and all(r['before']!=r['after'] and r['human_visual_signoff']=='pending' for r in age_fixes)
    for path,r in bc_captures.items():
        if path not in revised_paths and not path.endswith('Figure2_source_slot_coverage.csv'):
            assert before_format_hash(path)==r['sha256'],path
    carlo=csv_rows(ROOT/'Carlo_Stevens_2013/Carlo_Stevens_2013_Figure2.csv')
    c6=next(r for r in carlo if r['point_id']=='6');c7=next(r for r in carlo if r['point_id']=='7')
    assert float(c6['neurons_per_mm2'])==92100 and float(c6['glia_per_mm2'])==42900
    assert float(c7['cells_per_mm2'])==136800
    k6=csv_rows(ROOT/'Koay_etal_1998_a/Koay_etal_1998_a_Figure6.csv')
    assert sum(bool(r['functional_interaural_distance_us']) for r in k6)==68
    assert not next(r for r in k6 if r['figure_id']=='61')['functional_interaural_distance_us']
    for item in ['Chugani_etal_1987_Figure2A','Chugani_etal_1987_Figure2B-D']:
        changes=csv_rows(ROOT/'Chugani_etal_1987/reference_tables'/(item+'_remaining11_output_diff.csv'))
        assert all(r['column'] in {'subject_assignment_basis','source_patient_identity_status','observation_level'} for r in changes)
    feinberg=csv_rows(ROOT/'Feinberg_etal_1990/reference_tables/Feinberg_etal_1990_Figure1(c)_native_ring_audit.csv')
    assert any(r['action']=='remove' and r['native_x_px']=='320' and r['native_y_px']=='1993' for r in feinberg)
    for item in ['Chugani_etal_1987_Figure2A','Chugani_etal_1987_Figure2B-D']:
        before=csv_rows(ROOT/'Chugani_etal_1987/reference_tables'/(item+'_followup_output_diff.csv'))
        assert all(r['column'] in {'adult_mean_Table2_umol_min_100g','adult_sem_Table2_umol_min_100g','adult_uncertainty_source'} for r in before)
    shultz=csv_rows(ROOT/'Shultz_Dunbar_2010/Shultz_Dunbar_2010_Figure1_snapshot.csv')
    assert next(r for r in shultz if r['point_id']=='P011')['y_pixel']=='1223.5'
    norlen=csv_rows(ROOT/'Norlén_etal_2019/Norlén_etal_2019_Figure1_snapshot.csv')
    assert len(norlen)==91
    assert not any(r['panel']=='Maltose' and r['series_symbol']=='circle' and r['source_pixel_x']=='1129' and r['source_pixel_y']=='792' for r in norlen)
    wu=csv_rows(ROOT/'Wu_etal_2000/Wu_etal_2000_Figure21.csv')
    assert [float(r['sem_uA_approx']) for r in wu if r['area_as_published']=='M1']==[2,1,3]
    assert [float(r['upper_sem_endpoint_uA_approx']) for r in wu if r['area_as_published']=='SMA']==[36,46,40]
    tips=csv_rows(ROOT/'Winkler_Bryant_2021/reference_tables/Winkler_Bryant_2021_Figure1_tip_audit.csv')
    assert len(tips)==67 and all(r['comparison']=='agree' for r in tips)
    assert sum(r['source_figure_tip']!='absent' for r in tips)==66
    assert sum(r['source_diamond']=='Y' for r in tips)==7
    geometry=csv_rows(TODO/'figure_source_geometry_checks.csv')
    assert not any(r['result'].startswith('inspect') for r in geometry),[r for r in geometry if r['result'].startswith('inspect')]
    assert not any(r['result']=='known source omission' for r in geometry)
    resolved=[r for r in geometry if r['result']=='resolved source omission']
    assert len(resolved)==1 and resolved[0]['item']=='Heffner_etal_2007_Figure4'
    assert resolved[0]['item'] not in partial and float(resolved[0]['distance'])==0
    inputs=csv_rows(TODO/'figure_source_geometry_inputs.csv')
    for r in inputs:
        assert hashlib.sha256((ROOT/r['path']).read_bytes()).hexdigest()==r['sha256'],r['path']
    matrix_format=verify_matrix_format()
    report={'audit_date':'2026-12-02','ledger_rows':len(ledger),'status_counts':dict(status),
            'replot_pairs':replots,'nonreplot_rows':len(nonreplot),'human_signoffs_pending_unchanged':125,
            'source_review_rows':len(review),'geometry_diagnostics':len(geometry),
            'geometry_diagnostic_results':dict(Counter(r['result'] for r in geometry)),
            'hashed_geometry_inputs':len(inputs),'corrected_outputs':built,'matrix_format':matrix_format,
            'ballesteros_current_visible_tips':sum(nends),'ballesteros_corrected_source_and_output_cells':reported_stroke_edits,
            'heffner_groundhog_width_deg':90.2,'heffner_current_provenance_records':len(live_trail),
            'remaining11_cases_reviewed':11,'remaining11_cases_resolved':5,
            'remaining6_cases_revisited':len(six),'remaining6_newly_resolved':0,
            'remaining6_source_attempts':len(source_attempts),'chugani_child_replot_abscissae':child_abscissae,
            'ARO_followup_cases':len(aro_followup),'ARO_followup_retrievals':len(aro_retrievals),
            'ARO_followup_historical_input_hashes_verified':len(aro_inputs),
            'PET2014_prior_inputs_still_unchanged':10,'PET2014_superseded_inputs_with_captures':2,
            'PET2014_cases_reviewed':len(pet),'PET2014_reference_visible_points':len(points),
            'PET2014_corrected_assignment_rows':len(differences),'PET2014_corrected_output_cells':16,
            'PET2014_unregistered_reference_replot_pairs':1,
            'unmatched_followup_cases_reviewed':len(unmatched_review),
            'unmatched_followup_new_native_glyphs':len(added),
            'unmatched_followup_existing_assignment_rows_updated':len(updated_existing),
            'unmatched_followup_existing_measurements_preserved':226,
            'unmatched_followup_distinct_later_point_matches':47,
            'BC_thesis_cases_reviewed':len(bc_review),
            'BC_new_native_glyphs':len(bc_added),'BC_existing_assignment_rows_updated':len(bc_updates),
            'BC_existing_measurements_preserved':232,'BC_updated_output_cells':len(exact_diff),
            'BC_coverage_age_labels_corrected':len(age_fixes),'BC_total_cohort_cells_unrepresented_at_BC_stage':47,
            'infant_followup':verify_infant(write=False),'temporal_ring_followup':verify_ring(),
            'supplement_followup':verify_supplement(),
            'wayback_followup':verify_wayback(),
            'Ballesteros_thesis_OCLC':thesis['oclc'],'Ballesteros_thesis_holdings':len(thesis['holdings_observed']),
            'scope': ('The December 2026 source review recovered one unassigned Chugani temporal ring and preserved 101 earlier A records. '
                      'B–D retains 244 glyphs. The four panels have 45 unassigned synthetic slots, one additional measured glyph without a slot and a 44-row difference from the cohort ceiling. '
                      'Feinberg has 28 separable centres; the same-cohort count difference falls in the combined infant/toddler interval. '
                      'Ballesteros retains 36 rows with 12 revised stroke readings and 14 visible cap tips; 58 directions and the uncertainty statistic remain unresolved. '
                      'The contemporary 3D companion still reproduces all 18 author means. Koay labels 24 and 32 have separately resolved disc centres and provisional label assignments. '
                      'Groundhog width 90.2 degrees is traced to the Bath compilation; its primary numerical measurement remains unverified. '
                      'Earlier supplement, Wayback and formatting stages are checked against captured inputs. All six cases remain partial and all 125 human signoffs are pending.')}
    registry.check_unchanged()
    (TODO/'figure_snapshot_audit_verification.json').write_text(json.dumps(report,indent=2,ensure_ascii=False)+'\n')
    print(json.dumps({k:v for k,v in report.items() if k!='corrected_outputs'},indent=2,ensure_ascii=False))


if __name__=='__main__':
    main()
