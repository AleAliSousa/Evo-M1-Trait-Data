# Legend swatch RGB (median of swatch core, native embedded image) and observed tile-colour variants.
# Variants are tile colours seen in the maps; each is mapped explicitly to one legend category.
LEGEND_6B=[('Hindlimb',(236,32,41),(283,217,17,17)),('Torso',(240,90,57),(283,238,17,17)),('Neck',(244,154,192),(284,259,16,16)),('Shoulder',(247,239,34),(283,279,17,17)),
 ('Elbow',(141,199,63),(406,238,16,16)),('Wrist',(0,166,82),(406,258,16,17)),('Digits',(5,104,57),(406,280,16,16)),('Jaw',(0,173,239),(506,239,17,17)),
 ('Tongue',(14,118,189),(506,259,17,17)),('Vibrissa',(147,39,143),(507,280,15,16)),('Ear',(157,129,79),(619,236,16,16)),('Eye squint',(245,149,37),(618,256,17,17))]
LEGEND_7_INSET=[('Hindlimb',(236,33,39),(2,280,21,21)),('Torso',(241,90,45),(2,310,21,21)),('Shoulder',(247,239,34),(2,340,21,21)),('Elbow',(19,167,81),(2,370,20,20)),
 ('Wrist',(143,186,68),(2,400,20,20)),('Digits',(5,104,57),(2,431,20,19)),('Jaw',(0,173,239),(2,461,21,20)),('Tongue',(14,118,189),(3,491,20,20)),
 ('Eye squint',(245,149,37),(2,521,21,20)),('Ear',(157,130,79),(3,551,21,20))]
LEGEND_11_INSET=[('Hindlimb',(236,32,40),(1,65,14,14)),('Trunk',(238,65,55),(2,86,13,13)),('Shoulder',(247,239,36),(1,106,14,13)),('Elbow',(142,199,67),(2,126,13,13)),
 ('Wrist',(0,166,82),(1,146,14,14)),('Digits',(5,105,56),(2,167,13,13)),('Jaw',(39,172,226),(1,186,14,14)),('Tongue',(9,113,126),(2,207,13,13)),
 ('Eye squint',(245,149,38),(1,227,14,13)),('Ear',(156,130,80),(1,247,15,14)),('Vibrissae',(127,81,161),(1,267,14,13))]
LEGEND_12_INSET=[('Hindlimb',(236,33,39),(16,73,16,17)),('Shoulder',(254,242,0),(16,97,16,17)),('Elbow',(141,199,61),(16,122,16,15)),('Wrist',(0,166,82),(16,145,16,17)),
 ('Digits',(5,104,57),(16,170,16,15)),('Jaw',(0,173,239),(16,194,16,16)),('Tongue',(14,118,189),(16,218,16,16)),('Neck',(244,154,192),(16,241,16,17)),
 ('Eye squint',(245,149,37),(16,266,16,16)),('Ear',(157,129,79),(16,290,16,16))]
RATIO_6=[('no movement with ST-ICMS (burgundy)',(104,0,0),(172,832,21,21)),('6.0',(197,22,29),(172,898,21,21)),('5.0',(237,27,36),(172,928,21,21)),('4.0',(240,89,34),(172,957,21,21)),
 ('3.0',(244,130,33),(172,986,21,21)),('2.0',(249,166,26),(172,1016,21,21)),('1.5',(253,184,19),(172,1045,21,21)),('1',(254,242,0),(172,1074,21,21)),('0.5',(141,199,63),(172,1103,21,21))]
RATIO_7=[('no movement with ST-ICMS (burgundy)',(104,0,0),(57,749,23,23)),('6.0',(197,22,29),(56,823,23,23)),('5.0',(237,27,36),(56,856,23,23)),('4.0',(241,89,34),(56,889,23,23)),
 ('3.0',(244,130,33),(56,923,23,23)),('2.0',(249,166,26),(56,956,23,23)),('1.5',(253,184,19),(56,989,23,23)),('1',(254,242,0),(56,1022,23,23)),('0.5',(141,199,63),(56,1055,23,23)),
 ('not measured (white)',(255,255,255),(55,1109,23,23))]
GREY_TILE=('grey tile (no movement)',(231,231,231))
WHITE_TILE=('not measured (white)',(255,255,255))
# observed tile variants -> legend category (all figures use the Fig 6B master legend for names)
VARIANTS=[((252,180,68),'Eye squint','tile orange lighter than swatch (offset ~44 RGB units in all figures); only orange in the maps'),
 ((252,244,4),'Shoulder','tile yellow'),((244,236,52),'Shoulder','tile yellow variant'),
 ((140,196,60),'Elbow','tile light green'),((148,196,68),'Elbow','tile light green variant'),
 ((4,172,84),'Wrist','tile medium green'),((4,164,84),'Wrist','tile medium green variant'),
 ((4,108,60),'Digits','tile dark green'),((4,172,236),'Jaw','tile light blue'),((12,116,188),'Tongue','tile blue'),
 ((236,28,36),'Hindlimb','tile red'),((164,124,84),'Ear','tile brown'),((148,36,140),'Vibrissa','tile purple'),
 ((244,92,44),'Torso','tile red-orange (Fig 11 inset calls it Trunk)'),
 ((100,44,148),'Vibrissa','UNCLEAR: dark blue-purple not in Fig 6B legend; coexists with the legend purple in Figs 6 and 11; nearest legend colour Vibrissa (d~48)')]
UNCLEAR_VARIANTS={(100,44,148)}
RAMP=['0.5','1','1.5','2.0','3.0','4.0','5.0','6.0']
