(*
    ABOUT THIS BLOCK
    From the page "Bridge", section "Structured Text / 2. The devices: what a
    signal means".
    https://mccluretc.github.io/DesignPatterns/patterns/bridge/

    Role in the pattern: RefinedAbstraction. What the device is: it knows the
    tank's geometry, or the sensor's range.

    Both are short, because each knows exactly one thing: what this signal
    means for this device. A tank with sloped sides would replace the straight
    line in TankLevelSensor with a lookup table; no source would change.

    Used here by: BridgeMain.
*)
FUNCTION_BLOCK LinePressureSensor IMPLEMENTS I_PressureSensor
VAR
    _Input        : I_AnalogInput;
    _RangeBar     : REAL;
    _IsConfigured : BOOL;
END_VAR
(*
    LinePressureSensor

    A pressure in bar, from any analog signal whose range covers 0 to
    RangeBar.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Input        : I_AnalogInput;
    RangeBar     : REAL;       // the sensor's pressure at the top of its signal range
END_VAR
_Input := Input;
_RangeBar := RangeBar;
_IsConfigured := Input <> 0 AND RangeBar > 0.0;

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsConfigured AND_THEN _Input.IsValid;

PROPERTY PUBLIC Pressure : REAL
GET:
IF IsValid THEN
    Pressure := _Input.Fraction * _RangeBar;
ELSE
    Pressure := 0.0;
END_IF
