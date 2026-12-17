(*
    ABOUT THIS BLOCK
    From the page "Supporting code", section "Devices / LoadCellScale and
    PulseFlowMeter".
    https://mccluretc.github.io/GettingStarted/supporting-code/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The weight and flow sensors in the Strategy page's wiring.

    Used here by: StrategyMain.
*)
FUNCTION_BLOCK LoadCellScale IMPLEMENTS I_WeightSensor
VAR
    _RawWeight    : REFERENCE TO DINT;
    _Error        : REFERENCE TO BOOL;
    _IsConfigured : BOOL;
END_VAR
(*
    LoadCellScale

    A load cell on a weighing terminal set up to report grams. Invalid
    while the terminal reports an error.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    RawWeight    : REFERENCE TO DINT;    // grams, as configured in the terminal
    Error        : REFERENCE TO BOOL;    // the terminal's error bit
END_VAR
_RawWeight REF= RawWeight;
_Error REF= Error;
_IsConfigured := __ISVALIDREF(RawWeight) AND __ISVALIDREF(Error);

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsConfigured AND_THEN NOT _Error;

PROPERTY PUBLIC Weight : REAL
GET:
IF IsValid THEN
    Weight := DINT_TO_REAL(_RawWeight) / 1000.0;
ELSE
    Weight := 0.0;
END_IF
