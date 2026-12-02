"""Names NCBI does not have: the next authorities, offline afterwards (owner's question after step 20).

The house ladder (_keys/README_navigation_taxonomy.md: "Not in NCBI is not a terminal status") applied
to species names. For every name that _keys/ncbi_name_reports.csv marks not_found:
  1. Mammal Diversity Database (MDD, the release on the MDD project's GitHub): the name is a valid MDD
     species, or a name in MDD's synonym table. A recombination or misspelling is followed (MDD_variant_of)
     to the nominal name it belongs to; the name is homotypic with the valid species when that nominal
     name is the valid species' own, otherwise it is a junior (heterotypic) synonym.
  2. Paleobiology Database (PBDB) for names MDD does not have: accepted, or its stated relation
     ("recombined as", "objective synonym of", "replaced by", "misspelling of" = same type;
     "subjective synonym of" = a lump), with the accepted name. Authoritative for fossils.
  3. GBIF backbone (species match, animals, strict) for names neither MDD nor PBDB has: GBIF's status,
     the match type (EXACT, FUZZY, HIGHERRANK, NONE) and, for a synonym, the accepted name and authorship.
  4. ITIS for names GBIF leaves without an answer or with a synonym it gives no evidence for: valid or
     not, the stated reason (original name/combination, misspelling = same type; junior synonym = a lump)
     and the accepted name.
Writes _keys/name_fallback_reports.csv, one row per name and authority asked. The table builder reads only
that file and applies the ladder in this order.

Usage:  python3 _keys/fetch_name_fallbacks.py [repo] [out.csv] [cache.jsonl]
        (needs raw.githubusercontent.com, paleobiodb.org, api.gbif.org, www.itis.gov)
"""
import csv, io, json, re, sys, time, zipfile, datetime, threading, urllib.request, urllib.parse, urllib.error
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

MDD_URL = "https://raw.githubusercontent.com/mammaldiversity/mammaldiversity.github.io/master/assets/data/MDD.zip"
GBIF = "https://api.gbif.org/v1/"
FIELDS = ["query", "authority", "status", "match_type", "matched_name", "matched_authority", "accepted_name",
          "accepted_authority", "authority_id", "class", "checked_on", "note"]


CACHE = {}
CACHE_FILE = None   # set by main(): a JSON-lines file of answers already fetched, so an interrupted run resumes


def get(url, binary=False):
    """GET with retries for transient errors; a 404 (the service does not know the name) returns {}."""
    if not binary and url in CACHE:
        return CACHE[url]
    d = _get(url, binary)
    if not binary:
        with LOCK:
            CACHE[url] = d
            if CACHE_FILE:
                with open(CACHE_FILE, "a", encoding="utf-8") as f:
                    f.write(json.dumps({"url": url, "d": d}) + "\n")
    return d


LOCK = threading.Lock()


def prefetch(urls, workers=6):
    """Fetch the answers not yet cached, a few at a time (the loops below then read the cache)."""
    todo = sorted({u for u in urls if u not in CACHE})
    def one(u):
        try:
            get(u)
        except Exception:
            pass
    with ThreadPoolExecutor(max_workers=workers) as ex:
        list(ex.map(one, todo))


def _get(url, binary=False):
    for attempt in range(5):
        try:
            with urllib.request.urlopen(urllib.request.Request(url, headers={"Accept": "application/json"}), timeout=120) as r:
                return r.read() if binary else json.load(r)
        except urllib.error.HTTPError as e:
            if e.code in (400, 404):
                return {}
            if attempt == 4:
                raise
            time.sleep(2 * (attempt + 1))
        except Exception:
            if attempt == 4:
                raise
            time.sleep(2 * (attempt + 1))


def mdd_tables():
    z = zipfile.ZipFile(io.BytesIO(get(MDD_URL, binary=True)))
    paths = [p for p in z.namelist() if p.startswith("MDD/") and p.endswith(".csv")]
    rd = lambda p: list(csv.DictReader(io.TextIOWrapper(z.open(p), encoding="utf-8", errors="replace")))
    sp = rd(next(p for p in paths if re.search(r"/MDD_v[0-9.]+_\d+species\.csv$", p)))
    syn = rd(next(p for p in paths if "/Species_Syn_Current" in p))
    version = re.search(r"MDD_v([0-9.]+)_", next(p for p in paths if "/MDD_v" in p)).group(1)
    return sp, syn, version


def main():
    repo = Path(sys.argv[1] if len(sys.argv) > 1 else Path(__file__).resolve().parent.parent)
    out = Path(sys.argv[2]) if len(sys.argv) > 2 else repo / "_keys" / "name_fallback_reports.csv"
    global CACHE_FILE
    CACHE_FILE = Path(sys.argv[3]) if len(sys.argv) > 3 else None
    if CACHE_FILE and CACHE_FILE.exists():
        for line in open(CACHE_FILE, encoding="utf-8"):
            try:
                x = json.loads(line); CACHE[x["url"]] = x["d"]
            except Exception:
                pass
    with open(repo / "_keys" / "ncbi_name_reports.csv", encoding="utf-8") as f:
        names = sorted({r["query"] for r in csv.DictReader(f) if r["name_class"] == "not_found"})
    today = datetime.date.today().isoformat()
    sp, syn, ver = mdd_tables()
    valid = {s["sciName"].replace("_", " "): s for s in sp}
    ids = {r["MDD_syn_ID"]: r for r in syn}

    def nominal(r):
        for _ in range(6):
            m = re.search(r"\[(\d+)\]\s*$", r.get("MDD_variant_of") or "")
            if not m or m.group(1) not in ids or m.group(1) == r["MDD_syn_ID"]:
                return r
            r = ids[m.group(1)]
        return r

    by = {}
    for r in syn:
        for c in ("MDD_original_combination", "MDD_normalized_original_combination"):
            n = (r.get(c) or "").strip().lower()
            if n and n != "na" and r not in by.setdefault(n, []):
                by[n].append(r)
    auth = lambda s: (("(" if s.get("authorityParentheses") == "1" else "") + f'{s.get("authoritySpeciesAuthor", "")}, {s.get("authoritySpeciesYear", "")}' +
                      (")" if s.get("authorityParentheses") == "1" else ""))
    rows, left = [], []
    for q in names:
        base = dict(query=q, authority=f"MDD v{ver}", checked_on=today)
        if q in valid:
            s = valid[q]
            rows.append(dict(base, status="valid", match_type="exact", matched_name=q, matched_authority=auth(s),
                             accepted_name=q, accepted_authority=auth(s), authority_id=s["id"], **{"class": "Mammalia"}))
            continue
        hits = by.get(q.lower(), [])
        if not hits:
            left.append(q)
            continue
        tg = sorted({h["MDD_species"].replace("_", " ") for h in hits})
        if len(tg) > 1:
            rows.append(dict(base, status="ambiguous", match_type="exact", matched_name=q, accepted_name="; ".join(tg), **{"class": "Mammalia"}))
            continue
        t = tg[0]; s = valid.get(t, {})
        hom = [h for h in hits if nominal(h)["MDD_validity"] == "species" and nominal(h)["MDD_species"] == h["MDD_species"]]
        h = (hom or hits)[0]; n0 = nominal(h)
        rows.append(dict(base, status="homotypic_synonym" if hom else "heterotypic_synonym", match_type="exact", matched_name=q,
                         matched_authority=f'{h["MDD_author"]}, {h["MDD_year"]}', accepted_name=t, accepted_authority=auth(s),
                         authority_id=h["MDD_syn_ID"], note=f'{h["MDD_nomenclature_status"]}; nominal name: {n0["MDD_original_combination"]} {n0["MDD_author"]}, {n0["MDD_year"]} ({n0["MDD_validity"]})',
                         **{"class": "Mammalia"}))
    print(f"MDD v{ver}: {len(names) - len(left)} of {len(names)} names; PBDB for {len(left)}", file=sys.stderr)
    PBDB_SAME = {"recombined as", "objective synonym of", "replaced by", "misspelling of", "corrected to", "obsolete variant of"}
    pbdb_url = lambda q: "https://paleobiodb.org/data1.2/taxa/single.json?" + urllib.parse.urlencode({"name": q, "show": "attr,class"})
    prefetch([pbdb_url(q) for q in left])
    left2 = []
    for i, q in enumerate(left):
        base = dict(query=q, authority="PBDB", checked_on=today)
        try:
            d = get(pbdb_url(q))
        except Exception:
            d = {}
        rec = (d.get("records") or [None])[0]
        if not rec or rec.get("nam", "").lower() != q.lower() or rec.get("rnk") != 3:
            left2.append(q); continue
        tdf = rec.get("tdf") or ""
        parts = [t.strip() for t in tdf.split(",") if t.strip()]
        st = ("valid" if not tdf else "homotypic_synonym" if all(t in PBDB_SAME for t in parts) else
              "heterotypic_synonym" if "subjective synonym of" in parts else tdf.replace(" ", "_"))
        acn = rec.get("acn") or (q if not tdf else "")
        rows.append(dict(base, status=st, match_type="exact", matched_name=rec.get("nam", ""), matched_authority=rec.get("att", ""),
                         accepted_name=acn, authority_id=rec.get("oid", ""), note=tdf, **{"class": rec.get("cll", "")}))
        if (i + 1) % 200 == 0:
            print(f"  PBDB {i + 1}/{len(left)}", file=sys.stderr)
    print(f"PBDB: {len(left) - len(left2)} names; GBIF for {len(left2)}", file=sys.stderr)
    status_map = {"ACCEPTED": "valid", "HOMOTYPIC_SYNONYM": "homotypic_synonym", "HETEROTYPIC_SYNONYM": "heterotypic_synonym",
                  "SYNONYM": "synonym", "PROPARTE_SYNONYM": "pro_parte_synonym", "DOUBTFUL": "doubtful", "MISAPPLIED": "misapplied"}
    gbif_url = lambda q: GBIF + "species/match?" + urllib.parse.urlencode({"name": q, "kingdom": "Animalia", "strict": "true"})
    prefetch([gbif_url(q) for q in left2])
    prefetch([GBIF + f'species/{CACHE[gbif_url(q)]["acceptedUsageKey"]}' for q in left2 if (CACHE.get(gbif_url(q)) or {}).get("acceptedUsageKey")])
    left3 = []
    for i, q in enumerate(left2):
        base = dict(query=q, authority="GBIF backbone", checked_on=today)
        d = get(gbif_url(q))
        mt = (d.get("matchType") or "NONE").lower()
        if mt == "none":
            rows.append(dict(base, status="not_found", match_type=mt)); left3.append(q); continue
        st = status_map.get(d.get("status") or "", (d.get("status") or "").lower())
        r = dict(base, status=st if mt == "exact" else ("fuzzy: " + st if mt == "fuzzy" else "higher rank only"),
                 match_type=mt, matched_name=d.get("canonicalName", ""), matched_authority=(d.get("scientificName", "")[len(d.get("canonicalName", "")):]).strip(),
                 authority_id=str(d.get("usageKey", "")), **{"class": d.get("class", "")})
        if d.get("acceptedUsageKey"):
            acc = get(GBIF + f'species/{d["acceptedUsageKey"]}')
            r.update(accepted_name=acc.get("canonicalName", ""), accepted_authority=acc.get("authorship", ""))
        elif st == "valid":
            r.update(accepted_name=d.get("canonicalName", ""), accepted_authority=r["matched_authority"])
        rows.append(r)
        if mt != "exact" or st not in ("valid",):
            left3.append(q)
        if (i + 1) % 200 == 0:
            print(f"  GBIF {i + 1}/{len(left2)}", file=sys.stderr)
    print(f"GBIF: {len(left2)} names asked; ITIS for {len(left3)}", file=sys.stderr)
    ITIS = "https://www.itis.gov/ITISWebService/jsonservice/"
    ITIS_SAME = ("original name/combination", "subsequent name/combination", "misspelling", "orthographic variant")
    itis_url = lambda q: ITIS + "searchByScientificName?" + urllib.parse.urlencode({"srchKey": q})
    prefetch([itis_url(q) for q in left3], workers=4)
    tsns = []
    for q in left3:
        d = CACHE.get(itis_url(q)) or {}
        h = [x for x in (d.get("scientificNames") or []) if x and (x.get("combinedName") or "").lower() == q.lower()]
        if len(h) == 1:
            tsns.append(h[0]["tsn"])
    prefetch([ITIS + f"{m}?tsn={t}" for t in tsns for m in ("getTaxonomicUsageFromTSN", "getAcceptedNamesFromTSN", "getUnacceptabilityReasonFromTSN")], workers=4)
    for i, q in enumerate(left3):
        base = dict(query=q, authority="ITIS", checked_on=today)
        try:
            d = get(itis_url(q))
            hit = [x for x in (d.get("scientificNames") or []) if x and (x.get("combinedName") or "").lower() == q.lower()]
        except Exception:
            hit = []
        if len(hit) != 1:
            rows.append(dict(base, status="not_found" if not hit else "ambiguous", match_type="exact" if hit else "none")); continue
        tsn = hit[0]["tsn"]
        use = (get(ITIS + f"getTaxonomicUsageFromTSN?tsn={tsn}") or {}).get("taxonUsageRating", "")
        r = dict(base, match_type="exact", matched_name=hit[0].get("combinedName", ""), matched_authority=hit[0].get("author", "") or "", authority_id=str(tsn))
        if use in ("valid", "accepted"):
            rows.append(dict(r, status="valid", accepted_name=r["matched_name"], accepted_authority=r["matched_authority"])); continue
        acc = [x for x in ((get(ITIS + f"getAcceptedNamesFromTSN?tsn={tsn}") or {}).get("acceptedNames") or []) if x]
        why = ((get(ITIS + f"getUnacceptabilityReasonFromTSN?tsn={tsn}") or {}).get("unacceptReason") or "").strip()
        wl = why.lower()
        st = ("homotypic_synonym" if any(k in wl for k in ITIS_SAME) else "heterotypic_synonym" if "junior synonym" in wl else
              (wl.replace(" ", "_") or "not_accepted"))
        rows.append(dict(r, status=st, accepted_name=acc[0].get("acceptedName", "") if len(acc) == 1 else "", accepted_authority=acc[0].get("author", "") if len(acc) == 1 else "", note=why))
    with open(out, "w", encoding="utf-8", newline="") as f:
        w = csv.DictWriter(f, fieldnames=FIELDS, lineterminator="\n"); w.writeheader()
        order = {"MDD": 0, "PBDB": 1, "GBIF backbone": 2, "ITIS": 3}
        for r in sorted(rows, key=lambda r: (r["query"], order.get(r["authority"].split(" v")[0], 9))):
            w.writerow({k: r.get(k, "") for k in FIELDS})
    print(f"{out}: {len(rows)} rows for {len(names)} names")


if __name__ == "__main__":
    main()
