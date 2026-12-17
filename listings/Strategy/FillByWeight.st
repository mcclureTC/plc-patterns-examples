(*
    ABOUT THIS BLOCK
    From the page "Strategy", section "Structured Text / 3. The strategies".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    Role in the pattern: ConcreteStrategy. One way of doing the job each, with
    its own sensor and its own rules.

    Each strategy is complete in itself. Everything about filling by weight is
    in FillByWeight, and nowhere else.

    Used here by: FillByWeightTest, StrategyMain.
*)
FUNCTION_BLOCK FillByWeight IMPLEMENTS I_FillStrategy
VAR
    _Scale        : I_WeightSensor;
    _Preact       : REAL;            // kg still falling when the valve closes
    _Target       : REAL;            // kg
    _Tare         : REAL;            // kg in the tank when the fill started
    _IsConfigured : BOOL;
END_VAR
(*
    FillByWeight

    The fill is complete when the weight added since Start reaches the target,
    in kg. Closes early by the preact, the product still in the air between
    the valve and the tank when the valve shuts.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Scale        : I_WeightSensor;
    Preact       : REAL;             // kg, measured on the machine
END_VAR
_Scale := Scale;
_Preact := MAX(0.0, Preact);
_IsConfigured := Scale <> 0;

METHOD PUBLIC Start
VAR_INPUT
    Target : REAL;
END_VAR
_Target := MAX(0.0, Target);
IF IsMeasurementValid THEN
    _Tare := _Scale.Weight;          // whatever is already in the tank doesn't count
END_IF

PROPERTY PUBLIC IsMeasurementValid : BOOL
GET: IsMeasurementValid := _IsConfigured AND_THEN _Scale.IsValid;

PROPERTY PUBLIC IsComplete : BOOL
GET: IsComplete := IsMeasurementValid AND_THEN (_Scale.Weight - _Tare >= _Target - _Preact);

PROPERTY PUBLIC Progress : REAL
GET:
IF IsMeasurementValid AND_THEN _Target > 0.0 THEN
    Progress := LIMIT(0.0, (_Scale.Weight - _Tare) / _Target * 100.0, 100.0);
ELSE
    Progress := 0.0;
END_IF

PROPERTY PUBLIC Unit : STRING(8)
GET: Unit := 'kg';

PROPERTY PUBLIC Name : STRING(32)
GET: Name := 'By weight';
