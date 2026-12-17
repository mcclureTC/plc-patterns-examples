(*
    ABOUT THIS BLOCK
    From the page "S: Single Responsibility", section "Applying it".
    https://mccluretc.github.io/SOLID/single-responsibility/

    Split along the lines of who asks for changes. Each piece gets a name that
    describes its job without the word "and". Each follows the best practices:
    I/O arrives as references through FB_init, commands are methods, results
    are properties, and cyclic work happens in CyclicLogic().

    Used here by: FillStationMain.
*)
FUNCTION_BLOCK AnalogLevelSensor
VAR
    _RawValue     : REFERENCE TO INT;
    _RawFullScale : INT;
    _FilterGain   : REAL;
    _Level        : REAL;
    _IsConfigured : BOOL;
END_VAR
(*
    AnalogLevelSensor (electrical)

    Turns the analog card's raw value into a filtered level in percent.
    Nothing else.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    RawValue     : REFERENCE TO INT;
    RawFullScale : INT;      // raw value at 100 %; depends on the card
    FilterGain   : REAL;     // 0..1, smaller is smoother
END_VAR
_RawValue REF= RawValue;
_RawFullScale := RawFullScale;
_FilterGain := LIMIT(0.0, FilterGain, 1.0);
_IsConfigured := __ISVALIDREF(RawValue) AND RawFullScale > 0;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF
_Level := _Level + _FilterGain * (INT_TO_REAL(_RawValue) / INT_TO_REAL(_RawFullScale) * 100.0 - _Level);

PROPERTY PUBLIC Level : REAL
GET: Level := _Level;
