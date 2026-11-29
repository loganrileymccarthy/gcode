%
O01000 (Header Template)
(LM 2026)

IF [ #10800 EQ 1 ] GOTO1 (INITIALIZE)
IF [ #10800 EQ 2 ] GOTO2 (PROBE)
IF [ #10800 EQ 3 ] GOTO3 (CUT)

N1 (INIT)

M109 P10850 (ENTER WORK ZONE:)
M109 P10801 (#1 DRILL)
M109 P10802 (#2 DRILL)
M109 P10803 (#3 DRILL)
M109 P10804 (END MILL 1)

M109 P10860 (ENTER VISE NUMBER:)
M109 P10861 (APPROXIMATE X)
M109 P10862 (APPROXIMATE Y)

M30
END1

N0





(2026-08-11 - updated pattern logic LM)
(set pattern parameters in variables menu, see key below)
(enable block skip to run grid of parts)
(disable block skip to stop after current part)

(PARAMETERS)
(#101 = Parts to run per row)
(#102 = Rows to run)
(#107 = X spacing increment, 0.3)
(#108 = Y spacing increment, -0.5)

(INIT)
#105 = 0.0      (Y current offset start)
#106 = 0.0      (Row counter start)

    (OUTER LOOP - ROWS)
    WHILE [ #106 LT #102 ] DO1
    G52 Y#105       (Apply temporary Y offset)

    #104 = 0.0      (RESET X temporary offset for new row)
    #100 = 0.0      (RESET part counter for new row)

        (INNER LOOP - PARTS IN ROW)
        WHILE [ #100 LT #101 ] DO2
        G52 X#104   (Apply temporary X offset)

        M97 P1      (Run part program)

        #104 = #104 + #107  (Increment X offset)
        #100 = #100 + 1.0   (Increment part counter)

        /M00        (Stop after 1 part)
        END2
        (--- END OF ROW ---)

    G52 X0          (Cancel X offset before moving Y)
    #105 = #105 + #108 (Shift Y offset for next row)
    #106 = #106 + 1.0  (Increment row counter)

    /M00           (Stop after row)
    END1
    (--- END OF ALL PARTS ---)

G52 Y0  (Cancel Y offset)
#5302 = #5302 + #105    (adjust G58 Y)
M30     (End program)

(PART PROGRAM)
N1
M99 

%
