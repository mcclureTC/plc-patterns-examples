(*
    ABOUT THIS BLOCK
    From the page "Decorator", section "Structured Text / 3. A dropout hold".
    https://mccluretc.github.io/DesignPatterns/patterns/decorator/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: ConcreteDecorator. Adds one behavior, and forwards
    everything else.

    The hold measures time, so it takes the injected clock from the Testing
    section. That makes its exact hold time testable without waiting.

    Used here by: CompositionRootMain, GVL_Devices.
*)
FUNCTION_BLOCK DropoutHold IMPLEMENTS I_LevelSensor
VAR
    _Inner         : I_LevelSensor;
    _Clock         : I_Clock;
    _HoldTime      : LTIME;
    _LastGoodLevel : REAL;
    _LostAt        : LTIME;
    _IsHolding     : BOOL;
    _IsValid       : BOOL;
    _IsConfigured  : BOOL;
END_VAR
(*
    DropoutHold

    Decorator for I_LevelSensor. When the wrapped sensor goes invalid,
    keeps reporting its last good level, as valid, for at most HoldTime.
    If the sensor is still invalid after that, reports invalid. Call
    CyclicLogic() once per scan, after the sensor it wraps.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Inner        : I_LevelSensor;
    Clock        : I_Clock;
    HoldTime     : LTIME;         // longest dropout to ride through
END_VAR
_Inner := Inner;
_Clock := Clock;
_HoldTime := HoldTime;
_IsConfigured := Inner <> 0 AND Clock <> 0;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    _IsValid := FALSE;
    RETURN;
END_IF

IF _Inner.IsValid THEN
    _LastGoodLevel := _Inner.Level;
    _IsHolding := FALSE;
    _IsValid := TRUE;
ELSIF _IsValid AND NOT _IsHolding THEN
    _LostAt := _Clock.Now;        // the dropout starts on this scan
    _IsHolding := TRUE;
END_IF

IF _IsHolding THEN
    _IsValid := (_Clock.Now - _LostAt) < _HoldTime;
END_IF

PROPERTY PUBLIC Level : REAL
GET: Level := _LastGoodLevel;

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsValid;

PROPERTY PUBLIC IsHolding : BOOL      // not part of I_LevelSensor: for diagnostics and the HMI
GET: IsHolding := _IsHolding AND _IsValid;
