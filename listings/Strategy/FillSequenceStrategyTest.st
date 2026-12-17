(*
    ABOUT THIS BLOCK
    From the page "Strategy", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/strategy/

    The sequence test uses FakeValve from the Dependency Inversion page:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK FillSequenceStrategyTest EXTENDS TestBase
VAR
    _Valve       : FakeValve;
    _Strategy    : FakeFillStrategy;
    _Other       : FakeFillStrategy;
    _TankFill    : FillSequence(FillValve := _Valve);
END_VAR
(*
    FillSequenceStrategyTest

    Checks that FillSequence starts the selected strategy, refuses a new one
    mid-fill, and lets the strategy decide when the tank is full.
*)

METHOD PUBLIC Run
Check(_TankFill.SelectStrategy(Strategy := _Strategy, Target := 50.0), 'select while idle');
_TankFill.Start();
_TankFill.CyclicLogic();                       // cycle 1: Idle -> Opening
Check(_Strategy.WasStartCalled AND _Strategy.LastTarget = 50.0, 'strategy started with the target');

Check(NOT _TankFill.SelectStrategy(Strategy := _Other, Target := 10.0), 'no switching mid-fill');

_TankFill.CyclicLogic();                       // cycle 2: Opening calls Open()
_Valve.SimulatePosition(IsAtOpen := TRUE);
_TankFill.CyclicLogic();                       // cycle 3: -> Filling
Check(_TankFill.CurrentStep = E_FillStep.Filling, 'filling once the valve is open');

_Strategy.SimulateComplete(Value := TRUE);
_TankFill.CyclicLogic();                       // cycle 4: -> Closing
Check(_TankFill.CurrentStep = E_FillStep.Closing, 'the strategy decides when it is full');
