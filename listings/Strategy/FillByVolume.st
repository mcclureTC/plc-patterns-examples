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
FUNCTION_BLOCK FillByVolume IMPLEMENTS I_FillStrategy
VAR
    _FlowMeter    : I_FlowMeter;
    _Target       : REAL;            // L
    _StartTotal   : LREAL;           // L on the totalizer when the fill started
    _IsConfigured : BOOL;
END_VAR
(*
    FillByVolume

    The fill is complete when the flow meter has counted the target volume,
    in liters, since Start.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    FlowMeter    : I_FlowMeter;
END_VAR
_FlowMeter := FlowMeter;
_IsConfigured := FlowMeter <> 0;

METHOD PUBLIC Start
VAR_INPUT
    Target : REAL;
END_VAR
_Target := MAX(0.0, Target);
IF IsMeasurementValid THEN
    _StartTotal := _FlowMeter.TotalVolume;
END_IF

PROPERTY PUBLIC IsMeasurementValid : BOOL
GET: IsMeasurementValid := _IsConfigured AND_THEN _FlowMeter.IsValid;

PROPERTY PUBLIC IsComplete : BOOL
GET: IsComplete := IsMeasurementValid AND_THEN (LREAL_TO_REAL(_FlowMeter.TotalVolume - _StartTotal) >= _Target);

PROPERTY PUBLIC Progress : REAL
GET:
IF IsMeasurementValid AND_THEN _Target > 0.0 THEN
    Progress := LIMIT(0.0, LREAL_TO_REAL(_FlowMeter.TotalVolume - _StartTotal) / _Target * 100.0, 100.0);
ELSE
    Progress := 0.0;
END_IF

PROPERTY PUBLIC Unit : STRING(8)
GET: Unit := 'L';

PROPERTY PUBLIC Name : STRING(32)
GET: Name := 'By volume';
