"""Verify recovered-source provenance and related-data checks; no figure data writes."""
import csv,hashlib,json,math,warnings,zipfile
from figure_source_review_history import prior_path
from figure_live_registry import historical_workbook_bytes
from pathlib import Path
ROOT=Path(__file__).resolve().parent.parent
TODO=ROOT/'____TODO'
REF=ROOT/'BallesterosYáñez_etal_2006/reference_tables'
ITEM='BallesterosYáñez_etal_2006_Figure3A'
def read(path):
    with path.open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def verify(write=True):
    unchanged=read(TODO/'figure_supplement_followup_unchanged_inputs.csv')
    assert len(unchanged)==20
    for r in unchanged:
        rel=r['path']
        source=(historical_workbook_bytes(rel) if rel in {'__ReadMe.xlsx','__ReadMeAddON.xlsx'}
                else prior_path(rel).read_bytes())
        assert hashlib.sha256(source).hexdigest()==r['sha256'],rel
    meta=json.loads((REF/'BenavidesPiccione_etal_2006_supplement_source.json').read_text())
    archive=REF/'BenavidesPiccione_etal_2006_Supplementary_Data.zip'
    member='bhj041supptab1.xls'
    workbook=REF/('BenavidesPiccione_etal_2006_'+member)
    with zipfile.ZipFile(archive) as z:
        assert sorted(z.namelist())==sorted(meta['zip_contents'])
        assert z.testzip() is None
        frozen_xls=z.read(member)
        for name in z.namelist():
            if name!=member:
                assert z.read(name)==(REF/('BenavidesPiccione_etal_2006_'+name)).read_bytes(),name
    for rel,r in meta['source_files'].items():
        path=ROOT/rel
        source=frozen_xls if path==workbook else path.read_bytes()
        assert len(source)==r['bytes'],rel
        assert hashlib.sha256(source).hexdigest()==r['sha256'],rel
    # A working copy may differ from the publisher member only in the already
    # documented local state. Keep every other unexpected byte change actionable.
    workbook_rel=str(workbook.relative_to(ROOT))
    expected=meta['source_files'][workbook_rel]['sha256']
    loose_hash=hashlib.sha256(workbook.read_bytes()).hexdigest()
    if loose_hash!=expected:
        prior=json.loads((TODO/'figure_metadata_preexisting_inputs.json').read_text())
        recorded=next(r for r in prior if r['path']==workbook_rel)
        assert recorded['committed_sha256_before_metadata_audit']==expected,workbook_rel
        assert loose_hash==recorded['sha256'],(workbook_rel,'unrecognized loose workbook')
        warnings.warn(f'{workbook_rel} differs from the publisher XLS. The diagnostic reads the verified ZIP member.')
    assert (REF/'BenavidesPiccione_etal_2006_bhj041supptab1.pdf').read_bytes().startswith(b'%PDF-')
    neurons=json.loads((REF/'BenavidesPiccione_etal_2006_NeuroMorpho_90_metadata.json').read_text())['_embedded']['neuronResources']
    assert len(neurons)==90 and {int(r['neuron_name']) for r in neurons}==set(range(1,91))
    assert all(r['reference_doi']==['10.1093/cercor/bhj041'] for r in neurons)
    assert all('secondary somatosensory' in r['brain_region'] for r in neurons if int(r['neuron_name'])>60)
    def check_companion(resolve):
        means=read(resolve(REF/(ITEM+'_supplement_mean_checks.csv')))
        assert len(means)==18
        assert {(r['series_as_printed'],int(r['distance_from_soma_um'])) for r in means}=={(a,d) for a in ['M2','S2','V2L/TeA'] for d in [25,50,75,100,125,150]}
        original=read(resolve(ROOT/'BallesterosYáñez_etal_2006'/(ITEM+'.csv')))
        source={(r['area_as_published'],int(r['distance_from_soma_um'])):r for r in original if r['analysis_dimension']=='3-D'}
        for i,r in enumerate(means,1):
            assert r['record_id']==f'r{i:04d}' and r['row_type']=='related_source_check'
            assert r['human_visual_signoff']=='pending' and int(r['source_cell_count'])==30
            assert float(r['figure_mean_approx'])==float(source[(r['series_as_printed'],int(r['distance_from_soma_um']))]['sholl_intersections_mean_approx'])
            assert abs(float(r['companion_mean'])-float(r['author_summary_mean']))<1e-10
            assert math.isclose(float(r['companion_cell_sem'])*math.sqrt(30),float(r['companion_cell_sd']),rel_tol=1e-12)
            assert math.isclose(float(r['figure_minus_companion_mean']),float(r['figure_mean_approx'])-float(r['companion_mean']),abs_tol=1e-12)
        caps=read(resolve(REF/(ITEM+'_supplement_cap_checks.csv')))
        assert len(caps)==7 and all(r['human_visual_signoff']=='pending' and r['original_uncertainty_type_as_published']=='unspecified' for r in caps)
        related={(r['series_as_printed'],int(r['distance_from_soma_um'])):r for r in means}
        for r in caps:
            d=related[(r['series_as_printed'],int(r['distance_from_soma_um']))]
            predicted=float(d['companion_mean'])+(1 if r['direction']=='upper' else -1)*float(d['companion_cell_sem'])
            assert math.isclose(predicted,float(r['companion_mean_plus_minus_cell_sem']),abs_tol=1e-12)
            assert math.isclose(float(r['figure_endpoint_as_extracted'])-predicted,float(r['endpoint_minus_prediction']),abs_tol=1e-12)
        # These residuals are reported, not promoted into a guessed uncertainty label.
        assert all(r['uncertainty_type_as_published']=='unspecified' for r in original)
        return means, caps
    means, caps = check_companion(prior_path)
    current_means, current_caps = check_companion(Path)
    cases=read(TODO/'figure_supplement_and_thesis_leads_2026-12-01.csv')
    assert len(cases)==6 and len({r['item'] for r in cases})==6
    ledger=read(TODO/'figure_snapshot_audit_ledger.csv')
    assert {r['item'] for r in cases}=={r['item'] for r in ledger if r['source_snapshot_comparison'].startswith('partial')}
    assert all(r['assistant_comparison']=='partial' and r['human_visual_signoff']=='pending' and r['unresolved'] and r['next_action'] for r in cases)
    retrievals=json.loads((TODO/'figure_supplement_source_retrievals_2026-12-01.json').read_text())
    for r in retrievals:
        if r.get('saved_response'):
            assert hashlib.sha256((ROOT/r['saved_response']).read_bytes()).hexdigest()==r['sha256']
    browser=json.loads((TODO/'reference_sources/figure_supplement_followup_2026-12-01/thesis_browser_review.json').read_text())
    assert not browser['full_thesis_retrieved'] and not browser['request_sent']
    plot=ROOT/'BallesterosYáñez_etal_2006'/(ITEM+'_supplement_check_replot.png')
    assert plot.stat().st_size>1000 and plot.read_bytes().startswith(b'\x89PNG')
    report=dict(review_date='2026-12-01',current_source_reviews_as_of='2026-12-02',
                current_companion_mean_checks=len(current_means),current_companion_cap_checks=len(current_caps),
                current_max_absolute_mean_difference=max(abs(float(r['figure_minus_companion_mean'])) for r in current_means),
                cases_revisited=6,whole_cases_resolved=0,
                historical_scientific_and_registry_hashes_verified=20,source_cells=90,source_sholl_counts=540,
                frozen_workbook=f'{archive.name}!{member}',frozen_workbook_sha256=expected,
                loose_workbook_matches_frozen_source=(loose_hash==expected),
                source_summary_means_reproduced=18,existing_3d_mean_comparisons=18,
                max_absolute_mean_difference=max(abs(float(r['figure_minus_companion_mean'])) for r in means),
                existing_3d_cap_comparisons=7,
                max_absolute_cap_difference=max(abs(float(r['endpoint_minus_prediction'])) for r in caps),
                max_absolute_cap_residual_native_pixels=max(abs(float(r['residual_in_native_pixels'])) for r in caps),
                caps_beyond_nominal_one_pixel=sum(abs(float(r['residual_in_native_pixels']))>1 for r in caps),
                original_figure_uncertainty='unspecified; no endpoints or statistic assigned',
                new_unregistered_comparison_replots=1,source_retrieval_attempts=len(retrievals),
                thesis_full_text_retrieved=False,human_visual_signoff='pending')
    if write:(TODO/'figure_supplement_followup_verification.json').write_text(json.dumps(report,indent=2)+'\n')
    return report
if __name__=='__main__':print(json.dumps(verify(),indent=2))
