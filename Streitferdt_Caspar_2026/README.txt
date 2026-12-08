GENERAL INFORMATION

Title of dataset: Photoprotective demands predict external eye pigmentation in terrestrial mammals

Corresponding to the research article with same Name, published in "Ecology and Evolution" (10.1002/ECE3.74783).
 
Contact for this dataset
Name: Kai R. Caspar
ORCID: 0000-0002-2112-1050
Institution: Heinrich Heine University, Düsseldorf
Email: kai.caspar@hhu.de

Date of data collection: April 2024 to September 2026 

Information about funding sources that supported the collection of the data: NA


DATA & FILE OVERVIEW


Code_peri-iridal_pigmentation.R
	R-Code to run analyses and create figures featuring in the article (10.1002/ECE3.74783).

dataset_mammal_peri-iridal_coloration.csv
	Grey-scale data on peri-iridal brightness extracted from digital photographs for all subjects considered in the study and accompanying information.

point_area.csv
	Grey-scale data on peri-iridal brightness for six species (n = 90) derived from plot profiles of rectangular regions of interest on th eone Hand and freely demarcated area selections on the other, to evaluate how closely results of these two methods match.

tanning.csv
	Grey-scale data on peri-iridal brightness extracted from digital photographs for lions and African elephants considered in the study. This is an excerpt from "dataset_mammal_peri-iridal_coloration.csv" to facilitate the analysis of intraspecific variation in these groups.

tree_data.nex
	File containing 1000 phylogenetic trees for the sampled species, downloaded from VertLife.org.


DATA FILE-SPECIFIC INFORMATION FOR: dataset_mammal_peri-iridal_coloration.csv


1. Number of variables: 14

2. Number of individuals/rows: 960

3. Variable List: 
	species: species classification for subject
	id: Unique ID given to the subject
	peri-iridal_brightness: grey-scale brightness value (continuous variable, unitless integer ranging between 0 and 255) corresponding to the exposed peri-iridal tissues of the respective individual in the given photograph. A value of 0 indicates pure black, one of 255 pure white. 
	eye_size: axial diameter of the eye in mm (continuous variable). This is a literature value assumed to correspond to the species, not a specific individual.
	reference_eye_size: literature reference for eye size data.
	min_latitude: minimum latitude occupied by the species in degrees (continuous variable).
	median_latitude: median (mid) latitude occupied by the species in degrees (continuous variable).
	reference_latitude: literature reference for data on latitude.
	nocturnality: Categorical variable with two levels indicating whether a species is primarily active at night (nocturnal = „yes“)or not (non-nocturnal = „no“). 
	reference_nocturnality: literature reference for species-specific activity patterns.						Locality: 	Locality at which the respective photograph was taken. 	
	Notes: Additional remarks on specific photographs				
	native_lat._range: Information whether the photograph was taken within the native range of a species (categorical variable with three levels).												photo_url: URL from which the respective photo was retrieved.

4. Missing data codes: 
	None

5. Abbreviations used: 
	None


DATA FILE-SPECIFIC INFORMATION FOR: point_area.csv


1. Number of variables: 4

2. Number of individuals/rows: 90

3. Variable List: 
	species: species classification for subject
	id: Unique within-species ID given to the subject
	point: grey-scale brightness value (continuous variable, unitless integer ranging between 0 and 255) corresponding to the exposed peri-iridal tissues of the respective individual in the given photograph. A value of 0 indicates pure black, one of 255 pure white. These values were collected using the plot_profile() function in ImageJ (see article for methodological details). 
	area: point: grey-scale brightness value (continuous variable, unitless integer ranging between 0 and 255) corresponding to the exposed peri-iridal tissues of the respective individual in the given photograph. A value of 0 indicates pure black, one of 255 pure white. These values represent the mean brightness value for a free area selection in ImageJ (see article for methodological details). 

4. Missing data codes: 
	None

5. Abbreviations used: 
	None


DATA FILE-SPECIFIC INFORMATION FOR: tanning.csv


1. Number of variables: 3

2. Number of individuals/rows: 60

3. Variable List: 
	species: species classification for subject
	range: Information whether the photograph was taken within the native range of a species or not (categorical variable with two levels).
	brightness: grey-scale brightness value (continuous variable, unitless integer ranging between 0 and 255) corresponding to the exposed peri-iridal tissues of the respective individual in the given photograph. 

4. Missing data codes: 
	None

5. Abbreviations used: 
	None

