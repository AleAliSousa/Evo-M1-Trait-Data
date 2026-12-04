# Panel definitions in native embedded-image pixels (x0,y0,x1,y1)
PANELS={
 6:{'C':dict(bbox=(0,312,488,708),kind='movement',case='14-88',train='50 ms',ref='C'),
    'D':dict(bbox=(490,312,966,708),kind='movement',case='14-88',train='500 ms',ref='C'),
    'E':dict(bbox=(298,765,775,1140),kind='ratio',case='14-88',train='50:500',ref='C')},
 7:{'B':dict(bbox=(170,245,632,610),kind='movement',case='14-89',train='50 ms',ref='B'),
    'C':dict(bbox=(634,245,1109,610),kind='movement',case='14-89',train='500 ms',ref='B'),
    'D':dict(bbox=(170,700,632,1112),kind='ratio',case='14-89',train='50:500',ref='B'),
    'E':dict(bbox=(634,700,1109,1112),kind='ratio',case='14-89',train='500:800',ref='B')},
 11:{'A':dict(bbox=(140,40,565,412),kind='movement',case='14-39',train='500 ms',ref='A'),
     'B':dict(bbox=(585,40,948,412),kind='movement',case='14-124',train='500 ms',ref='B'),
     'C':dict(bbox=(140,452,565,818),kind='threshold',case='14-39',train='500 ms',ref='A'),
     'D':dict(bbox=(585,452,948,818),kind='threshold',case='14-124',train='500 ms',ref='B')},
 12:{'A':dict(bbox=(180,40,555,438),kind='movement',case='14-36',train='500 ms',ref='A'),
     'B':dict(bbox=(555,40,950,438),kind='movement',case='14-93',train='500 ms',ref='B'),
     'C':dict(bbox=(180,480,555,898),kind='threshold',case='14-36',train='500 ms',ref='A'),
     'D':dict(bbox=(555,480,950,898),kind='threshold',case='14-93',train='500 ms',ref='B')},
}
OFFS={6:{'C':(0,0),'D':(494,1),'E':(298,453)},
      7:{'B':(0,0),'C':(464,0),'D':(3,504),'E':(466,504)},
      11:{'A':(0,0),'C':(0,400),'B':(0,0),'D':(0,402)},
      12:{'A':(0,0),'C':(0,442),'B':(0,0),'D':(0,438)}}
