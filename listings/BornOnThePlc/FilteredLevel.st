(*
    ABOUT THIS BLOCK
    From the page "Decorator", section "Structured Text / 2. A filter".
    https://mccluretc.github.io/DesignPatterns/patterns/decorator/
    This project's pages use it without listing it, so it is copied here from
    that page.

    Role in the pattern: ConcreteDecorator. Adds one behavior, and forwards
    everything else.

    - It passes validity through. The filter changes how the level is
      reported, not whether it can be trusted. IsValid is the wrapped
      sensor's, combined with its own state.
    - It seeds from the first good reading. A filter that starts from 0.0
      reports an empty tank for the first second after power-up, or after
      every dropout. Starting from the first valid reading avoids a ramp that
      isn't in the tank.

    Used here by: CompositionRootMain, GVL_Devices.
*)
FUNCTION_BLOCK FilteredLevel IMPLEMENTS I_LevelSensor
VAR
    _Inner        : I_LevelSensor;
    _FilterGain   : REAL;
    _Level        : REAL;
    _IsSeeded     : BOOL;
    _IsConfigured : BOOL;
END_VAR
(*
    FilteredLevel

    Decorator for I_LevelSensor. Smooths the level of the sensor it wraps
    with a first-order filter. Validity passes through unchanged. Call
    CyclicLogic() once per scan, after the sensor it wraps.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Inner        : I_LevelSensor;
    FilterGain   : REAL;          // 0..1, smaller is smoother
END_VAR
_Inner := Inner;
_FilterGain := LIMIT(0.0, FilterGain, 1.0);
_IsConfigured := Inner <> 0;

METHOD PUBLIC CyclicLogic
IF NOT _IsConfigured THEN
    RETURN;
END_IF

IF NOT _Inner.IsValid THEN
    _IsSeeded := FALSE;           // don't filter garbage; start again from the next good reading
    RETURN;
END_IF

IF _IsSeeded THEN
    _Level := _Level + _FilterGain * (_Inner.Level - _Level);
ELSE
    _Level := _Inner.Level;       // first good reading: no ramp up from zero
    _IsSeeded := TRUE;
END_IF

PROPERTY PUBLIC Level : REAL
GET: Level := _Level;

PROPERTY PUBLIC IsValid : BOOL
GET: IsValid := _IsConfigured AND_THEN (_Inner.IsValid AND _IsSeeded);
