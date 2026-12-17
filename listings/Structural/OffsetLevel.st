(*
    ABOUT THIS BLOCK
    From the page "Decorator", section "Structured Text / Adding a behavior".
    https://mccluretc.github.io/DesignPatterns/patterns/decorator/

    Role in the pattern: ConcreteDecorator. Adds one behavior, and forwards
    everything else.

    A customer wants a calibration offset, set from the HMI after a tank is
    measured by hand. That's one more decorator, and nothing that exists
    changes:

    Nothing else in this project uses it.
*)
FUNCTION_BLOCK OffsetLevel IMPLEMENTS I_LevelSensor
VAR
    _Inner        : I_LevelSensor;
    _Offset       : REAL;
    _IsConfigured : BOOL;
END_VAR
(*
    OffsetLevel

    Decorator for I_LevelSensor. Adds a calibration offset, in percent,
    to the level of the sensor it wraps. Holds no state between scans.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Inner        : I_LevelSensor;
END_VAR
_Inner := Inner;
_IsConfigured := Inner <> 0;

PROPERTY PUBLIC Offset : REAL           // set from the HMI
GET: Offset := _Offset;
SET: _Offset := LIMIT(-10.0, Offset, 10.0);

PROPERTY PUBLIC Level : REAL
GET:
IF _IsConfigured THEN
    Level := LIMIT(0.0, _Inner.Level + _Offset, 100.0);
ELSE
    Level := 0.0;
END_IF

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsConfigured AND_THEN _Inner.IsValid;
