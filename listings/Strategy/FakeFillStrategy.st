(*
    ABOUT THIS BLOCK
    From the page "Strategy", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    The sequence and the strategies are tested separately. A fake strategy
    lets you test the sequence without a sensor in sight:

    Used here by: FillSequenceStrategyTest.
*)
FUNCTION_BLOCK FakeFillStrategy IMPLEMENTS I_FillStrategy
VAR
    _WasStartCalled : BOOL;
    _LastTarget     : REAL;
    _IsComplete     : BOOL;
    _IsValid        : BOOL := TRUE;
END_VAR
(*
    FakeFillStrategy

    Test double for I_FillStrategy. Records Start(); the test decides when
    the fill is complete and whether the measurement is valid.
*)

METHOD PUBLIC Start
VAR_INPUT
    Target : REAL;
END_VAR
_WasStartCalled := TRUE;
_LastTarget := Target;
_IsComplete := FALSE;

METHOD PUBLIC SimulateComplete
VAR_INPUT
    Value : BOOL;
END_VAR
_IsComplete := Value;

PROPERTY PUBLIC IsComplete : BOOL
GET: IsComplete := _IsComplete;

PROPERTY PUBLIC IsMeasurementValid : BOOL
GET: IsMeasurementValid := _IsValid;

PROPERTY PUBLIC Progress : REAL
GET: Progress := 0.0;

PROPERTY PUBLIC Unit : STRING(8)
GET: Unit := '';

PROPERTY PUBLIC Name : STRING(32)
GET: Name := 'Fake';

PROPERTY PUBLIC WasStartCalled : BOOL
GET: WasStartCalled := _WasStartCalled;

PROPERTY PUBLIC LastTarget : REAL
GET: LastTarget := _LastTarget;
