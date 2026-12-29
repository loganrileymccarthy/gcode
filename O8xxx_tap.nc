%
O8001 (General Tap)
(LM 2026)
(General rigid tapping macro)
(Haas NGC - G20 Inch Mode)

(Required Arguments:)
(A: Tap size ID - integer, see lookup table below)
(Z: Final tap depth, e.g. Z-0.5)
(B: Peck enable, 0=no peck - default, 1=peck)
(Q: Peck depth, positive incremental - required if B1)
(S: Surface speed in SFM)

(Optional Arguments:)
(R: R-plane clearance, default 0.1)
(X: Hole X coordinate - taps at current X if omitted)
(Y: Hole Y coordinate - taps at current Y if omitted)

(Example Call:)
(G65 P8001 A6. Z-0.5 B1. Q0.15 S40.)
(G65 P8001 A6. X1.0 Y1.0 Z-0.5 R0.1 B0. S40.)

(--- CONFIGURATION ---)
#33 = 2500. (Max RPM clamp for rigid tapping)

(--- SAVE CALLER MODAL STATE ---)
#27 = #4010 (G98 / G99)
#28 = #4003 (G90 / G91)
#29 = #4005 (G94 / G95)

(--- VALIDATE MODE & ARGUMENTS ---)
IF [#4006 NE 20] GOTO97 (Require G20 inch mode)
IF [#1 EQ #0] GOTO91 (Missing tap ID A)
IF [#26 EQ #0] GOTO92 (Missing depth Z)
IF [#19 EQ #0] GOTO93 (Missing SFM S)
IF [#19 LE 0.] GOTO93 (Invalid SFM S)

(Default optional arguments)
IF [#2 EQ #0] GOTO10
GOTO11
N10 #2 = 0. (Default B0: no peck)
N11
IF [#18 EQ #0] GOTO12
GOTO13
N12 #18 = 0.1 (Default R0.1)
N13

(Validate B and Q)
IF [#2 EQ 0.] GOTO15
IF [#2 EQ 1.] GOTO14
GOTO94
N14
IF [#17 EQ #0] GOTO95
IF [#17 LE 0.] GOTO95
N15

(Validate Z is below R-plane)
IF [#26 GE #18] GOTO96

(--- TAP SIZE LOOKUP TABLE ---)
(#30 = Major diameter in inches)
(#31 = Pitch in inches/rev)

(Imperial UNC / UNF)
IF [#1 EQ 1] GOTO1001 (#4-40 UNC)
IF [#1 EQ 2] GOTO1002 (#6-32 UNC)
IF [#1 EQ 3] GOTO1003 (#8-32 UNC)
IF [#1 EQ 4] GOTO1004 (#10-24 UNC)
IF [#1 EQ 5] GOTO1005 (#10-32 UNF)
IF [#1 EQ 6] GOTO1006 (1/4-20 UNC)
IF [#1 EQ 7] GOTO1007 (1/4-28 UNF)
IF [#1 EQ 8] GOTO1008 (5/16-18 UNC)
IF [#1 EQ 9] GOTO1009 (5/16-24 UNF)
IF [#1 EQ 10] GOTO1010 (3/8-16 UNC)
IF [#1 EQ 11] GOTO1011 (3/8-24 UNF)
IF [#1 EQ 12] GOTO1012 (1/2-13 UNC)
IF [#1 EQ 13] GOTO1013 (1/2-20 UNF)

(Metric - converted to inches for G20)
IF [#1 EQ 14] GOTO1014 (M3 x 0.5)
IF [#1 EQ 15] GOTO1015 (M4 x 0.7)
IF [#1 EQ 16] GOTO1016 (M5 x 0.8)
IF [#1 EQ 17] GOTO1017 (M6 x 1.0)
IF [#1 EQ 18] GOTO1018 (M8 x 1.25)
IF [#1 EQ 19] GOTO1019 (M10 x 1.5)
IF [#1 EQ 20] GOTO1020 (M12 x 1.75)

GOTO91 (Unknown tap ID)

N1001 #30 = 0.1120
#31 = 1.0 / 40.0
GOTO50

N1002 #30 = 0.1380
#31 = 1.0 / 32.0
GOTO50

N1003 #30 = 0.1640
#31 = 1.0 / 32.0
GOTO50

N1004 #30 = 0.1900
#31 = 1.0 / 24.0
GOTO50

N1005 #30 = 0.1900
#31 = 1.0 / 32.0
GOTO50

N1006 #30 = 0.2500
#31 = 1.0 / 20.0
GOTO50

N1007 #30 = 0.2500
#31 = 1.0 / 28.0
GOTO50

N1008 #30 = 0.3125
#31 = 1.0 / 18.0
GOTO50

N1009 #30 = 0.3125
#31 = 1.0 / 24.0
GOTO50

N1010 #30 = 0.3750
#31 = 1.0 / 16.0
GOTO50

N1011 #30 = 0.3750
#31 = 1.0 / 24.0
GOTO50

N1012 #30 = 0.5000
#31 = 1.0 / 13.0
GOTO50

N1013 #30 = 0.5000
#31 = 1.0 / 20.0
GOTO50

N1014 #30 = 3.0 / 25.4
#31 = 0.5 / 25.4
GOTO50

N1015 #30 = 4.0 / 25.4
#31 = 0.7 / 25.4
GOTO50

N1016 #30 = 5.0 / 25.4
#31 = 0.8 / 25.4
GOTO50

N1017 #30 = 6.0 / 25.4
#31 = 1.0 / 25.4
GOTO50

N1018 #30 = 8.0 / 25.4
#31 = 1.25 / 25.4
GOTO50

N1019 #30 = 10.0 / 25.4
#31 = 1.5 / 25.4
GOTO50

N1020 #30 = 12.0 / 25.4
#31 = 1.75 / 25.4
GOTO50

(--- COMPUTE RPM FROM SFM ---)
N50
#32 = ROUND[[#19 * 12.0] / [3.1415927 * #30]]
IF [#32 GE 1.] GOTO51
#32 = 1.
N51
IF [#32 LE #33] GOTO52
#32 = #33
N52

(--- OPTIONAL XY POSITIONING ---)
G90
IF [#24 EQ #0] GOTO61
IF [#25 EQ #0] GOTO62
G00 X#24 Y#25
GOTO63
N61 IF [#25 EQ #0] GOTO63
G00 Y#25
GOTO63
N62 G00 X#24
N63

(--- EXECUTE RIGID TAPPING ---)
(Uses G95 feed-per-rev so F is exact thread pitch)
G95
S#32

IF [#2 EQ 1.] GOTO70

(Single-pass rigid tap)
G84 G98 Z#26 R#18 F#31
GOTO80

N70 (Peck rigid tap - requires Haas NGC software 100.23.000.1200+)
(If on older software without native Q, enable Setting 133 REPT RIGID TAP)
(and replace G84 Q#17 with a WHILE loop stepping Z from #18 down to #26)
G84 G98 Z#26 R#18 Q#17 F#31

N80
G80

(--- RESTORE CALLER MODAL STATE ---)
G#29
G#28
G#27
M99

(--- ALARMS ---)
N91 #3000 = 1 (INVALID OR MISSING TAP ID A)
N92 #3000 = 2 (MISSING DEPTH Z)
N93 #3000 = 3 (INVALID OR MISSING SFM S)
N94 #3000 = 4 (INVALID PECK FLAG B - USE 0 OR 1)
N95 #3000 = 5 (INVALID OR MISSING PECK DEPTH Q)
N96 #3000 = 6 (Z DEPTH MUST BE BELOW R PLANE)
N97 #3000 = 7 (G20 INCH MODE REQUIRED)
%
