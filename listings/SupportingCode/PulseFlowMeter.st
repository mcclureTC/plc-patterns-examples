(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Devices / LoadCellScale and
    PulseFlowMeter".
    https://mccluretc.github.io/GettingStarted/supporting-code/

    The weight and flow sensors in the Strategy page's wiring.

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK PulseFlowMeter IMPLEMENTS I_FlowMeter
VAR
    _PulseInput     : REFERENCE TO BOOL;
    _LitersPerPulse : LREAL;
    _Pulses         : ULINT;
    _PulseEdge      : R_TRIG;
    _IsConfigured   : BOOL;
END_VAR
(*
    PulseFlowMeter

    Counts a flow meter's pulses on a digital input. TotalVolume only ever
    increases. Counting in the PLC task misses pulses that come faster than
    the task runs; for a fast meter, use a counter terminal and read its
    count instead.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains   : BOOL;
    bInCopyCode    : BOOL;
    PulseInput     : REFERENCE TO BOOL;
    LitersPerPulse : LREAL;
END_VAR
_PulseInput REF= PulseInput;
_LitersPerPulse := LitersPerPulse;
_IsConfigured := __ISVALIDREF(PulseInput) AND LitersPerPulse > 0.0;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
_PulseEdge(CLK := _PulseInput);
IF _PulseEdge.Q THEN
    _Pulses := _Pulses + 1;
END_IF

PROPERTY PUBLIC TotalVolume : LREAL
GET: TotalVolume := ULINT_TO_LREAL(_Pulses) * _LitersPerPulse;

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsConfigured;
