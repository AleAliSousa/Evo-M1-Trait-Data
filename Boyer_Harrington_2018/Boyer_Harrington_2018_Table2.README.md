# Boyer & Harrington 2018, Table 2 (transcription)

Boyer DM, Harrington AR (2018) Scaling of bony canals for encephalic vessels in euarchontans: implications for the
role of the vertebral artery and brain metabolism. J Hum Evol 114:85-101 (doi 10.1016/j.jhevol.2017.09.003).
Table 2 (p. 89): the 7 taxa with whole-brain glucose utilization (BGU), total arterial canal area (ACA), endocranial
volume (ECV) and neuron count, which the authors use to predict BGU from ACA and ECV.

`Boyer_Harrington_2018_Table2.csv` holds the 7 rows as printed. Columns: `species` (as printed, genus only except
*Homo sapiens*), `BGU_umol_min` ("Glucose util. (umol/min)"; the micro sign is printed in a symbol font and a text
layer reads it as "m", hence the earlier note that the paper prints mmol/min: it does not), `BGU_source` ("Source
(Karbowski, 2007)"), `ACA_mm2` ("ACA (mm2)", footnote a: new in this study), `ECV_cc` ("ECV (cc)"), `ECV_source`
(H-H = Herculano-Houzel), `Neuron_count` (Herculano-Houzel et al. 2015).

Checked against the printed table (PDF page 5, printed page 89) on 4 December 2026; equal to the copy the fossil
brain glucose merge kept in `__merging_fossil_brain_glucose/inputs/` (which wrote 60.40, 87.30 and 152.50 for the
printed 60.4, 87.3 and 152.5). Not yet registered in `__ReadMe.xlsx` (the owner's file); until then it is read by
path.

Use: `_checks/check_fossil_bgu_constants.R` refits the least-squares model ln BGU = b0 + b1 ln ACA + b2 ln ECV on
these 7 rows (with Duan smearing) and checks the coefficients written into `__compiled/item_columns.csv` for the
`Fossil_BGU ... - Boyer_ACA_scaled` labels (listed in `__compiled/derived_constants.csv`). That fit is the project's:
Boyer & Harrington print the model with neuron count (their Table 9) and predict BGU with a Bayesian phylogenetic
method (their Table 10); they print no estimate for fossil hominins.
