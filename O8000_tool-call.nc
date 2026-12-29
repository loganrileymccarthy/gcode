%
O8000 (Tool Call)
(LM 2026)
(Better tool call macro)
(Calls tool, measures length if set to 10.0)
(Haas NGC)

(Arguments:)
(T: Tool number)
(A: Measurement type)
(A1 = length, simple)
(A2 = length, edge)
(A3 = length and dia)

T#20 M06

IF [#[2000 + #20] NE 10.0] GOTO98 (already set)
IF [#1 EQ 1] GOTO1 (length, simple)
IF [#1 EQ 2] GOTO2 (length, edge)
IF [#1 EQ 3] GOTO3 (length and dia)
GOTO99 (type not given)

N1 (Measure length, simple)
(A0 Auto measure)
(B1 Drill style)
(C2 Length, non-rotating)
M0
(BLOW OFF PROBE)
G65 P9995 A0. B1. C2. T#20 E5. D0.1
#[3400+#20] = 1 + [[[#[2000+#20] - 3.25] + ABS[#[2000+#20] - 3.25]] / .5] (Coolant pos.)
M99

N2 (Measure length, edge)
(A0 Auto measure)
(B4 End mill style)
(C1 Length, rotating)
M0 
(BLOW OFF PROBE)
G65 P9995 A0. B3. C1. T#20 E#[51800 + #20] D#[52000 + #20]
#[3400+#20] = 1 + [[[#[2000+#20] - 3.25] + ABS[#[2000+#20] - 3.25]] / .5] (Coolant pos.)
M99

N3 (Measure length and dia)
(A0 Auto measure)
(B4 End mill style)
(C3 Length and dia, rotating)
M0 
(BLOW OFF PROBE)
G65 P9995 A0. B3. C3. T#20 E#[51800 + #20] D#[52000 + #20] K#[52200 + #20]
#[3400+#20] = 1 + [[[#[2000+#20] - 3.25] + ABS[#[2000+#20] - 3.25]] / .5] (Coolant pos.)
M99

N98 (Length already set)
M99

N99
#3000 = 1 (INCORRECT PARAMETERS)
M99
%
