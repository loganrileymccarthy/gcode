%
O8001 (Spindle Warmup) 
(Run prior to machine use)
(M99 for use as a subprogram)
(Enable block delete to run a standalone cycle)

G0 G17 G20 G40 G49 G80 G90
G0 G53 Z0

T28 M06

G0 G53 X-40.
G0 G53 Y0

S500 M03 
G04 P120. 

S1500 M03 
G04 P120. 

S3000 M03 
G04 P120. 

S6000 M03 
G04 P120. 

S8000 M03 
G04 P120. 

/M99
M30 

%