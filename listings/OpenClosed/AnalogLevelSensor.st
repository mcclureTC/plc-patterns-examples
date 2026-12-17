(*
    ABOUT THIS BLOCK
    From the page "O: Open/Closed", section "Applying it".
    https://mccluretc.github.io/SOLID/open-closed/

    Then give each sensor type its own function block that implements it. Each
    one asks FB_init for exactly the I/O it needs, and nothing else.
    (Filtering is left out here to keep the focus on the interface.)

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK AnalogLevelSensor IMPLEMENTS I_LevelSensor
VAR
    _RawValue     : REFERENCE TO INT;
    _RawFullScale : INT;
    _IsConfigured : BOOL;
END_VAR
(* AnalogLevelSensor: a 4–20 mA level sensor on an analog input card. *)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    RawValue     : REFERENCE TO INT;
    RawFullScale : INT;      // raw value at 100 %; depends on the card
END_VAR
_RawValue REF= RawValue;
_RawFullScale := RawFullScale;
_IsConfigured := __ISVALIDREF(RawValue) AND RawFullScale > 0;

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsConfigured AND_THEN (_RawValue >= 0 AND _RawValue <= _RawFullScale);

PROPERTY PUBLIC Level : REAL
GET:
IF IsValid THEN
    Level := LIMIT(0.0, INT_TO_REAL(_RawValue) / INT_TO_REAL(_RawFullScale) * 100.0, 100.0);
ELSE
    Level := 0.0;
END_IF
