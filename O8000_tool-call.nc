%
O8000 (Tool Call)
(LM 2026)
(Better tool call macro)
(Calls tool, measures length if set to 10.0)
(Haas NGC)

(Arguments:)
(T: Tool number)
(A: Measurement type, 1=center, 2=edge)

T#20 M06

IF [#[2000 + #20] NE 10.0] GOTO98 (already set)
IF [#1 EQ 1] GOTO1 (simple)
IF [#1 EQ 2] GOTO2 (edge)
GOTO99 (type not given)

N1 (Measure length, simple)
(A0 Auto measure)
(B1 Drill style)
(C2 Length, non-rotating)
M0 
(VERIFY "ACTUAL DIA")
M0
(BLOW OFF PROBE)
G65 P9995 A0. B1. C2. T#20 E5. D0.1
#[3400+#20] = 8 + [[#[2000+#20] - 3.] / .25] (Coolant pos.)
M99

N2 (Measure length, edge)
(A0 Auto measure)
(B4 End mill style)
(C1 Length, rotating)
M0
(VERIFY "ACTUAL DIA", "APPROX LENGTH")
M0 
(BLOW OFF PROBE)
G65 P9995 A0. B4. C1. T#20 E#[51800 + #20] D#[3200 + #20]
#[3400+#20] = 8 + [[#[2000+#20] - 3.] / .25] (Coolant pos.)
M99

N98 (Length already set)
M99

N99
#3000 = 1 (INCORRECT PARAMETERS)
M99
%
