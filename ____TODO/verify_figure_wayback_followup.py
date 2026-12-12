"""Check local Wayback source copies and comparisons without changing figure data."""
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
from pathlib import Path
import csv,json,hashlib,base64,math
ROOT=Path(__file__).resolve().parent.parent
TODO=ROOT/'____TODO'
def read(p):
    with p.open(encoding='utf-8-sig',newline='') as f:return list(csv.DictReader(f))
def verify(write=True):
    sources=json.loads((TODO/'figure_wayback_sources_2026-12-01.json').read_text())['sources']
    assert len(sources)==5
    cdx=0
    for r in sources:
        data=(ROOT/r['saved_path']).read_bytes()
        assert hashlib.sha256(data).hexdigest()==r['sha256']
        assert len(data)==r['bytes']
        if r['saved_path'].endswith('.pdf'):assert data.startswith(b'%PDF-')
        else:assert data.startswith(bytes.fromhex('d0cf11e0a1b11ae1'))
        digest=base64.b32encode(hashlib.sha1(data).digest()).decode()
        assert digest==r['computed_cdx_sha1']
        match=digest==r['archive_record']['digest']
        assert match==r['matches_manifest_cdx_digest']
        if not match:assert r.get('integrity_limit')
        cdx+=match
    assert cdx==4
    metadata=json.loads((TODO/'figure_wayback_sources_2026-12-01.json').read_text())
    websites=metadata['website_sources'];assert len(websites)==3
    from bs4 import BeautifulSoup
    ranges=read(evom1_source_file('____TODO/reference_sources', 'heffner_wayback_2005/HeffnerLab_2005_website_hearing_ranges.csv'))
    assert len(ranges)==15
    for source in websites:
        data=(ROOT/source['saved_path']).read_bytes()
        assert hashlib.sha256(data).hexdigest()==source['sha256']
        assert base64.b32encode(hashlib.sha1(data).digest()).decode()==source['expected_cdx_digest']==source['computed_cdx_digest']
        soup=BeautifulSoup(data,'html.parser')
        table=[t for t in soup.find_all('table') if 'Lowest' in t.get_text() and 'Highest' in t.get_text()]
        assert len(table)==1
        actual=[[c.get_text(' ',strip=True) for c in tr.find_all(['td','th'],recursive=False)] for tr in table[0].find_all('tr')[1:]]
        reported=[[r['sound_level_db_spl'],r['low_frequency_limit_khz'],r['high_frequency_limit_khz']] for r in ranges if r['source_file']==source['saved_path']]
        assert actual==reported
    assert all(r['human_visual_signoff']=='pending' for r in ranges)
    assert sum(r['low_frequency_limit_khz']=='—' for r in ranges)==1
    # This check dates the December 1 review. Later mark readings are compared
    # with the live related-source table independently below.
    earlier=TODO/'reference_captures/koay_overlap_2026-12-02/before/Koay_etal_1998_a'
    data=read(earlier/'Koay_etal_1998_a_Figure7.csv')
    original={r['figure_id']:r for r in data}
    ref=read(earlier/'reference_tables/Koay_etal_1998_a_Figure7_wayback_reference.csv')
    assert [r['figure_id'] for r in ref]==['24','32']
    for i,r in enumerate(ref,1):
        assert r['record_id']==f'r{i:04d}' and r['row_type']=='related_source_check'
        old=original[r['figure_id']]
        assert r['figure_high_limit_khz']==old['high_freq_hearing_limit_60dB_kHz']
        assert r['figure_low_limit_khz']==old['low_freq_hearing_limit_60dB_kHz']
        assert float(r['archived_website_low_limit_khz'])==float(r['reported_low_limit_khz'])
        assert float(r['archived_website_high_limit_khz'])==float(r['reported_high_limit_khz'])
        assert r['human_visual_signoff']=='pending' and r['original_figure_centre_status']=='label-occluded; low confidence retained'
        assert math.isclose(float(r['low_difference_khz']),float(r['figure_low_limit_khz'])-float(r['reported_low_limit_khz']),abs_tol=1e-12)
    assert ref[1]['reported_low_limit_basis']=='extrapolated; source-marked'
    folder=ROOT/'Koay_etal_1998_a'
    current={r['figure_id']:r for r in read(folder/'Koay_etal_1998_a_Figure7.csv')}
    comparison=read(folder/'reference_tables/Koay_etal_1998_a_Figure7_wayback_reference.csv')
    assert [r['figure_id'] for r in comparison]==['24','32']
    for r,previous in zip(comparison,ref):
        case=current[r['figure_id']]
        for axis in ('high','low'):
            assert r['figure_'+axis+'_limit_khz']==case[axis+'_freq_hearing_limit_60dB_kHz']
            assert r['reported_'+axis+'_limit_khz']==previous['reported_'+axis+'_limit_khz']
        assert 'provisional' in r['original_figure_centre_status']
        assert math.isclose(float(r['low_difference_khz']),float(r['figure_low_limit_khz'])-float(r['reported_low_limit_khz']),abs_tol=1e-12)
    reviews=read(TODO/'figure_wayback_source_review_2026-12-01.csv')
    assert {r['item'] for r in reviews}=={'Koay_etal_1998_a_Figure7','Heffner_etal_2007_Figure6'}
    assert all(r['assistant_comparison']=='partial' and r['human_visual_signoff']=='pending' and r['unresolved'] for r in reviews)
    links=read(TODO/'figure_wayback_additional_table_links.csv')
    assert len(links)==3 and all(r['local_table_present']=='no' and (ROOT/r['newly_retrieved_table']).is_file() for r in links)
    report=dict(review_date='2026-12-01',source_copies_hash_verified=5,source_copies_matching_manifest_cdx_digest=cdx,
                conference_local_copy_capture_digest_unverified=1,reference_comparisons=2,new_source_only_paper_folders=1,
                newly_retrieved_author_tables=3,author_tables_matching_cdx_digests=3,literal_spl_range_rows=15,
                new_unregistered_reference_replots=1,original_figure_measurements_changed=0,
                whole_cases_resolved=0,external_species_table_links_recorded=3,human_visual_signoff='pending')
    if write:(TODO/'figure_wayback_followup_verification.json').write_text(json.dumps(report,indent=2)+'\n')
    return report
if __name__=='__main__':print(json.dumps(verify(),indent=2))
