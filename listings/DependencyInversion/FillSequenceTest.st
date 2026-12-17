(*
    ABOUT THIS BLOCK
    From the page "D: Dependency Inversion", section "Testing it".
    https://mccluretc.github.io/SOLID/dependency-inversion/

    Name and FaultText are there because I_FillValve now extends I_Diagnosable
    (see Interface Segregation).

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK FillSequenceTest EXTENDS TestBase
VAR
    _Level       : SimulatedLevelSensor;
    _Valve       : FakeValve;
    _TankFill    : FillSequence(LevelSensor := _Level, FillValve := _Valve);
END_VAR
(*
    FillSequenceTest

    Runs FillSequence through one complete fill against a simulated sensor
    and a fake valve. Call Run() once, then read FailedCount.
*)

METHOD PUBLIC Run
_Level.SetLevel(Value := 10.0);

_TankFill.Start();
_TankFill.CyclicLogic();                          // cycle 1: Idle -> Opening
_TankFill.CyclicLogic();                          // cycle 2: Opening calls Open()
Check(_Valve.WasOpenCalled, 'valve asked to open');

_Valve.SimulatePosition(IsAtOpen := TRUE);        // valve arrives
_TankFill.CyclicLogic();                          // cycle 3: -> Filling
Check(_TankFill.CurrentStep = E_FillStep.Filling, 'filling once open');

_Level.SetLevel(Value := 85.0);                   // tank reaches target
_TankFill.CyclicLogic();                          // cycle 4: -> Closing
_TankFill.CyclicLogic();                          // cycle 5: Closing calls Close()
Check(_Valve.WasCloseCalled, 'valve asked to close');

_Valve.SimulatePosition(IsAtOpen := FALSE);       // valve closes
_TankFill.CyclicLogic();                          // cycle 6: -> Done
Check(_TankFill.IsDone, 'fill completes');
