# DeCasien, Williams & Higham 2017 — reference key for the Brain Data compilation codes

DeCasien, A. R., Williams, S. A., & Higham, J. P. (2017). Primate brain size is predicted by diet
but not sociality. *Nature Ecology & Evolution*, 1, 0112. doi:10.1038/s41559-017-0112

This secondary reference key resolves the two `Reference` codes used in
`DeCasien_etal_2017_BrainData.csv`. Each row identifies a compilation
cited for the measurements. The lookup contains bibliographic metadata.

## Source evidence

The [frozen snapshot](DeCasien_etal_2017_referencesbraindata_snapshot.csv) records
a worksheet example for each code, the corresponding Methods excerpt, and the
number and wording of the bibliography entry. In the workbook
`41559_2017_BFs415590170112_MOESM250_ESM.xls`, sheet `Brain Data`, column N
is `Reference` and column O is `Source`. The Methods on p. 4 and References
on p. 6 of `DeCasien-2017-Primate brain size i.pdf` give the article's
compilation-level attribution.

| Workbook code | Worksheet evidence | Article reference |
| ---: | --- | --- |
| 47 | 691 records. For example, N3:O3 reads `47`, `Sherwood`. The authors give individual source labels in this group. | Methods p. 4 attributes the original-source brain weights to the compilation in ref. 48. Ref. 48 on p. 6 is Boddy et al. |
| 48 | All 147 records name `Isler et al 2008` in column O, including N2:O2. | Methods p. 4 attributes the endocranial volumes to ref. 49. Ref. 49 on p. 6 is Isler et al. |

The link between workbook code 47 and Boddy is inferred from those two
compilations and the explicit identification of code 48. The worksheet retains
the individual attributions, such as `Sherwood` and `Spitzka 1903`, for users
tracing specific observations.

## Analysis files

Run `Rscript --vanilla DeCasien_etal_2017/DeCasien_etal_2017_referencesbraindata.R`
from the repository root. The reader loads the frozen snapshot and writes
the [local CSV](DeCasien_etal_2017_referencesbraindata.csv) and the registered
public TSV, `10.1038%2Fs41559-017-0112_referencesbraindata.tsv`.
Join `ref_number` to the sibling data item's `Reference`. The field `article_ref_number`
locates the entry in the printed bibliography. The snapshot retains printed
page-range en dashes and the Boddy year suffix `2012a`. The existing analysis
format uses hyphens and four-digit years. The
[field definitions](reference_tables/DeCasien_etal_2017_referencesbraindata_definitions.csv)
describe these fields.

## Build record

The 2026-09-25 documentation described a reader with the two citations entered
in its code. On 2026-12-02 the two original sources were checked and the evidence
transcribed into the snapshot. Rebuilding reproduced both existing exports
byte for byte.
