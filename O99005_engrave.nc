%
O99005 (Engrave)
(LM 2025)
(General purpose engraving program)
(Adjust parameters in program below)

#800 = 54 (Work zone)
#801 = 8 (Tool number)
#802 = 8000 (RPM)
#803 = 6 (Feed XY)
#804 = 3 (Feed Z)
#805 = 1 (Text lower left corner X)
#806 = -1 (Text lower left corner Y)
#807 = .125 (Text height)
#808 = -.004 (Text depth)
#809 = 0 (Text angle)
#810 = 0.05 (Retract/feed plane)
#811 = 0 (0=Text, 1=Serial, 32-136=ASCII)
#812 = 3 (1=Rough, 2=Medium, 3=Smooth)

G00 G17 G40 G49 G50 G69 G80 G90

T#801 M06
G00 G90 G#800 X#805 Y#806
S#802 M03
G43 Z#810 H#801 M08

(ENTER ENGRAVING TEXT BELOW)
G47 D#812 E#804 F#803 I#809 J#807 P#811 R#810 Z#808 (ENGRAVED TEXT HERE)

G00 Z0.05
M09
M05
G00 G90 G53 Z0 
G00 G90 G53 X-15. Y0

M30
%
