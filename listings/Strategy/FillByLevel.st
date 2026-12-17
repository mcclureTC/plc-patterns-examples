(*
    ABOUT THIS BLOCK
    From the page "Strategy", section "Structured Text / 3. The strategies".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    Role in the pattern: ConcreteStrategy. One way of doing the job each, with
    its own sensor and its own rules.

    Each strategy is complete in itself. Everything about filling by weight is
    in FillByWeight, and nowhere else.

    Used here by: StrategyMain.
*)
FUNCTION_BLOCK FillByLevel IMPLEMENTS I_FillStrategy
VAR
    _LevelSensor  : I_LevelSensor;
    _Target       : REAL;            // %
    _IsConfigured : BOOL;
END_VAR
(*
    FillByLevel

    The fill is complete when the tank level reaches the target, in percent.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    LevelSensor  : I_LevelSensor;
END_VAR
_LevelSensor := LevelSensor;
_IsConfigured := LevelSensor <> 0;

METHOD PUBLIC Start
VAR_INPUT
    Target : REAL;
END_VAR
_Target := LIMIT(0.0, Target, 100.0);

PROPERTY PUBLIC IsMeasurementValid : BOOL
GET: IsMeasurementValid := _IsConfigured AND_THEN _LevelSensor.IsValid;

PROPERTY PUBLIC IsComplete : BOOL
GET: IsComplete := IsMeasurementValid AND_THEN _LevelSensor.Level >= _Target;

PROPERTY PUBLIC Progress : REAL
GET:
IF IsMeasurementValid AND_THEN _Target > 0.0 THEN
    Progress := LIMIT(0.0, _LevelSensor.Level / _Target * 100.0, 100.0);
ELSE
    Progress := 0.0;
END_IF

PROPERTY PUBLIC Unit : STRING(8)
GET: Unit := '%';

PROPERTY PUBLIC Name : STRING(32)
GET: Name := 'By level';
