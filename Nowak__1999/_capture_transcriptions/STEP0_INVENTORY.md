# Step 0 inventory — Nowak 1999 complete-extraction programme

Compiled Dec 9, 2026 (inventory only; nothing captured, pushed, or registered).
Companion file: `capture_inventory.csv` (527 rows — every genus that can be
enumerated from local sources).

## Headline numbers

| | Genera |
|---|---|
| Book total (6th ed., both volumes) | **1,192** (owner's figure — see provenance caveat) |
| Captured in usable form on this machine | **84** |
| — built and live on main (frozen snapshot = account text) | 83 |
| — transcribed, not built as its own item | 1 (Rusa — folded into the Cervus item by the owner's Dec 7, 2026 decision; transcription held) |
| **Not captured in any form** | **1,108** |
| — on the worklist, not captured | 443 (vol. 1: 120 · vol. 2: 323) |
| — not on the worklist at all | 665 (cannot be enumerated locally — see caveat) |

**No page images of the book exist anywhere on this machine.** Every account
captured so far was read in the archive.org BookReader in a browser session
and transcribed on the spot; only the transcriptions and the frozen snapshot
CSVs persist. There is no bank of images to fall back on: capturing a missing
account means opening that account in the borrowed BookReader again.

## Where the captured material actually lives

- **Built items (83 genera):** `Nowak__1999/<Order>/` on main in the repo
  (local clone `~/workspace/evom1-rerun-2026-12-05/repo`), each genus's
  `Nowak_1999_<Genus>_snapshot.csv` is the frozen account text, transcribed
  from page images at build time. Local per-genus build trees under
  `~/workspace/evom1-nowak-build/<genus>/`.
- **Transcriptions (74 files):** `~/workspace/evom1-nowak-build/transcriptions/`
  (`<Genus>_pp<start>-<end>.md`, printed-page spans in the filenames). 73 of
  the 74 are built; the exception is Rusa (above). The 10 built genera not in
  `transcriptions/` (Cebus, Dendrolagus, Isoodon, Macropus, Petaurus,
  Phalanger, Tachyglossus, Thylogale, Tupaia, Zaglossus) were transcribed in
  their build trees / batch specs (`batch2/spec_*.py`, `harvest/`).
- **Harvest drafts (3 files):** `~/workspace/evom1-nowak-build/harvest/`
  (Dendrolagus.md, Petaurus.md, Tupaia.md) — early prose drafts. Per
  `harvest/SPANS.md` (Dec 6, 2026) the prose is **not reliable** (text-layer
  template contamination); only the verified spans in SPANS.md are. All three
  genera have since been built properly, so the drafts are superseded.
- **Bibliography (not genus accounts):** `references/` holds the vol. 2
  Literature Cited transcription, printed pp. 1747–1919, 8,447 entries.
- **Searched, nothing found:** no `.png/.jpg/.jpeg/.tif` page captures of the
  book in the build tree (zero image files there at all), none in
  `~/workspace/browser_downloads` (63 images, all unrelated — statements and
  PDFs), none in `~/workspace/goals/walkers-nowak-1999-trace/` (only
  GOAL.md), none in `~/workspace/evom1-nowak-trace/` (three compilation CSVs
  only: pantheria_references.csv, pantheria_wr05.csv, ernest_data.csv), and
  none in the repo clone (its images all belong to other papers' digitisation
  work). No archive.org scan files (`*_djvu*`, `*_scandata*`, JP2 archives)
  anywhere in the workspace.

## Coverage by volume and order (worklist genera)

Volume split (see evidence note below): vol. 1 ends at printed p. 836;
Carnivora straddles the boundary — terrestrial families in vol. 1, pinnipeds
(Phocidae, Otariidae, Odobenidae) opening vol. 2.

### Volume 1 (worklist total 189 — captured 69, missing 120)

| Order | Worklist | Built | Transcribed | Missing |
|---|---|---|---|---|
| Primates | 52 | 52 | 0 | 0 |
| Diprotodontia | 10 | 10 | 0 | 0 |
| Scandentia | 3 | 3 | 0 | 0 |
| Monotremata | 2 | 2 | 0 | 0 |
| Peramelemorphia | 1 | 1 | 0 | 0 |
| Dermoptera | 1 | 1 | 0 | 0 |
| Xenarthra | 10 | 0 | 0 | **10** |
| Insectivora | 22 | 0 | 0 | **22** |
| Carnivora (terrestrial) | 88 | 0 | 0 | **88** |

Plus, in vol. 1 but **not enumerable locally**: every genus of
Didelphimorphia, Paucituberculata, Microbiotheria, Dasyuromorphia and
Notoryctemorphia, all of Chiroptera (the book's bat accounts run printed
pp. 258–489 — by page span the largest single missing block in either
volume), and the non-worklist genera of Diprotodontia, Xenarthra,
Insectivora and Carnivora.

### Volume 2 (worklist total 338 — captured 15, missing 323)

| Order | Worklist | Built | Transcribed | Missing |
|---|---|---|---|---|
| Rodentia | 184 | 6 | 0 | **178** |
| Artiodactyla | 71 | 6 | 1 (Rusa) | **64** |
| Cetacea | 36 | 0 | 0 | **36** |
| Carnivora (pinnipeds) | 18 | 0 | 0 | **18** |
| Lagomorpha | 10 | 0 | 0 | **10** |
| Perissodactyla | 6 | 1 | 0 | **5** |
| Macroscelidea | 4 | 0 | 0 | **4** |
| Sirenia | 3 | 0 | 0 | **3** |
| Hyracoidea | 2 | 0 | 0 | **2** |
| Proboscidea | 2 | 0 | 0 | **2** |
| Tubulidentata | 1 | 0 | 0 | **1** |
| Pholidota | 1 | 1 | 0 | 0 |

Plus the non-worklist remainder of vol. 2 (most of the book's Rodentia —
the worklist's 184 are only the Ernest/PanTHERIA-cited subset — and the
un-cited genera of the other vol. 2 orders; also the extinct order
Bibymalagasia, which appears in the vol. 2 contents and has no worklist
presence).

## Missing vol. 1 worklist genera, in full (120)

**Xenarthra (10):** Bradypus, Cabassous, Chaetophractus, Choloepus, Dasypus,
Euphractus, Myrmecophaga, Priodontes, Tamandua, Zaedyus

**Insectivora (22):** Blarina, Cryptotis, Desmana, Diplomesodon, Echinops,
Echinosorex, Erinaceus, Galemys, Geogale, Hemicentetes, Hemiechinus,
Microgale, Neomys, Neurotrichus, Notiosorex, Potamogale, Scalopus, Setifer,
Solenodon, Suncus, Talpa, Tenrec

**Carnivora, terrestrial (88):** Acinonyx, Ailuropoda, Ailurus, Alopex,
Amblonyx, Aonyx, Arctictis, Arctogalidia, Arctonyx, Atelocynus, Atilax,
Bassariscus, Canis, Caracal, Catopuma, Cerdocyon, Chrotogale, Chrysocyon,
Civettictis, Crocuta, Cryptoprocta, Cuon, Cynictis, Cynogale, Eira, Enhydra,
Eupleres, Felis, Fossa, Galerella, Galictis, Galidia, Galidictis, Genetta,
Gulo, Helarctos, Hemigalus, Herpailurus, Herpestes, Hyaena, Ichneumia,
Ictonyx, Leopardus, Leptailurus, Lontra, Lutrogale, Lycaon, Lynx, Martes,
Mellivora, Melursus, Mungos, Mungotictis, Mustela, Nandinia, Nasua, Neofelis,
Nyctereutes, Oncifelis, Otocolobus, Otocyon, Paguma, Panthera, Paracynictis,
Paradoxurus, Parahyaena, Pardofelis, Poecilogale, Potos, Prionailurus,
Prionodon, Procyon, Profelis, Proteles, Pseudalopex, Pteronura, Puma,
Speothos, Spilogale, Suricata, Taxidea, Tremarctos, Uncia, Ursus, Viverra,
Viverricula, Vormela, Vulpes

## Missing vol. 2 worklist genera, summarised (323)

Rodentia 178 of 184 (only Callosciurus, Sundasciurus, Hypogeomys, Hystrix,
Pogonomys, Xenuromys built); Artiodactyla 64 of 71; Cetacea all 36;
pinniped Carnivora all 18; Lagomorpha all 10; Perissodactyla 5 of 6 (only
Dicerorhinus built); Macroscelidea 4; Sirenia 3; Hyracoidea 2; Proboscidea
2; Tubulidentata 1. Full names are in `capture_inventory.csv`
(status `worklist-not-captured`).

## Genus-list provenance and confidence

- The **527-genus worklist** is solid: derived Dec 6, 2026 from the citing
  compilations (PanTHERIA 31 genera / Ernest 512 / AnAge tail; union ≈ 520,
  realised as 527 rows in `worklist/genera_worklist.csv`, with
  `tier1_pantheria_species.csv` and `tier2_ernest_species.csv` alongside).
  Printed pages are known for only 81 of the 527 (the `account_pages`
  column); spans for most built genera are recoverable from the
  transcription filenames and `harvest/SPANS.md`.
- The **1,192 total** comes from `PLAN_nowak1999_datapoints.md`'s scope
  amendment (Michael, Dec 8, 2026: "the full 1,192 of the 6th edition").
  **No local derivation exists** — no file on this machine counts the book's
  genera independently, and the figure is not re-derived in either plan.
  Confidence: it is the owner's stated figure for the edition and is
  consistent with the edition's known scale (1,936 printed pages), but it
  is **unverified against the book itself**.
- **What is missing:** the book's **index**. The index lists every genus
  with its page numbers and is the only in-book source from which the full
  1,192-genus list (and every missing account's printed pages) can be
  enumerated. It is not held locally in any form — the only back-of-book
  material captured is the vol. 2 Literature Cited (pp. 1747–1919).
  Capturing the index pages of both volumes in the BookReader (vol. 1's
  index follows its text at printed p. 837; vol. 2's index sits at the end
  of that volume) would supply the definitive list, the per-order totals
  for the 665 non-worklist genera, and every missing account's page span —
  and is therefore the highest-value first capture of Step 0.
- Consequently the 665 non-worklist genera **cannot be listed, ordered, or
  split by volume from local sources**. Their existence and rough shape are
  known only by subtraction (1,192 − 527) and by the published table of
  contents (Chiroptera and the non-worklist marsupial orders in vol. 1;
  the Rodentia remainder in vol. 2).

## Volume boundary — evidence

- Local, direct: SPANS.md and the repo README label accounts at printed
  pp. 10–626 as vol. 1 (`walkersmammalsof0000nowa`, 923 leaves) and
  pp. 1030–1919 as vol. 2 (`walkersmammalsof0002nowa_d2q4`, 1,119 leaves).
  Nothing local places an account between pp. 627 and 1029.
- External corroboration (publisher/bookseller table of contents, checked
  Dec 9, 2026): vol. 1 contains Monotremata through Carnivora and its text
  ends at printed p. 836 (index from p. 837); vol. 2 opens with Pinnipedia
  and runs Cetacea → Macroscelidea to p. 1936. This matches the local
  brackets and the leaf counts, and puts Xenarthra and Insectivora in
  vol. 1 and Cetacea, Sirenia, Proboscidea, Hyracoidea, Tubulidentata and
  Macroscelidea in vol. 2 — assignments the worklist's own page evidence
  (where it exists) does not contradict.

## What capturing the missing accounts requires

1. **Route:** the archive.org BookReader for the two loan items —
   vol. 1 `walkersmammalsof0000nowa`, vol. 2 `walkersmammalsof0002nowa_d2q4`
   — opened in the browser, account by account (search-inside to locate,
   then read/transcribe from the page images; the scan's text layer is
   never a source on its own). This is live-browser work; it cannot be
   done from stored files because no page images are stored.
2. **Accounts and loan state, as far as local records show:** vol. 1 was
   borrowed Dec 6, 2026 as a **14-day loan on Alexandra Allison de Sousa's
   archive.org account (Google sign-in)**, expiring **~Dec 19–20, 2026**.
   Vol. 2 was borrowed the same day as a **1-hour renewable loan**. No
   local record shows either loan returned early or renewed since; the
   live state can only be confirmed inside the signed-in browser session.
3. **Steps only the owner (or Alexandra) can do:** anything that needs the
   vol. 1 loan's account session — the loan lives on Alexandra's
   archive.org account, so re-borrowing vol. 1 after it lapses, or signing
   in as her, is hers/the owner's step, not the agent's. (A loan-expiry
   check-in is already scheduled for Dec 18, 2026.) Vol. 2's 1-hour loan
   can be re-taken whenever a signed-in session is available, so vol. 2 is
   not deadline-bound the way vol. 1 is.
4. **Scale warning:** at the established harvest pace (~5–10 min per genus
   account), the 1,108 missing genera are roughly **90–185 hours** of
   BookReader time — not completable inside the remaining vol. 1 window.
   The realistic Step 0 order inside the window is: (a) both volumes'
   index pages (fixes the master list), then (b) vol. 1's 120 enumerable
   missing accounts plus as much of Chiroptera and the non-worklist
   marsupial orders as time allows, before the vol. 1 loan lapses;
   vol. 2 capture can proceed on re-taken 1-hour loans at any time.
