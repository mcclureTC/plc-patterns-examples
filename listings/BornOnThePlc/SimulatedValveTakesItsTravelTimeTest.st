(*
    ABOUT THIS BLOCK
    From the page "Simulation by interface swap", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/simulation-by-interface-swap/

    The simulations are blocks like any other, and they need tests too: a
    simulation that's wrong teaches the program wrong things. SimulatedValve
    takes a clock, so a test steps time with the fake clock:

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK SimulatedValveTakesItsTravelTimeTest EXTENDS TestBase
VAR
    _Clock : FakeClock;
    _Valve : SimulatedValve(Name := 'Test valve', Clock := _Clock, TravelTime := LTIME#400MS);
END_VAR
(*
    SimulatedValveTakesItsTravelTimeTest

    The simulated valve reports neither end while it travels, reaches open
    after its travel time, and doesn't move at all while stuck.
*)

METHOD PUBLIC Run
Check(_Valve.IsClosed AND NOT _Valve.IsOpen, 'it starts closed');

_Valve.Open();
_Valve.CyclicLogic();
Check(NOT _Valve.IsClosed AND NOT _Valve.IsOpen, 'it reports neither end while it travels');

_Clock.Advance(Duration := LTIME#399MS);
_Valve.CyclicLogic();
Check(NOT _Valve.IsOpen, 'it is not open before its travel time');

_Clock.Advance(Duration := LTIME#1MS);
_Valve.CyclicLogic();
Check(_Valve.IsOpen, 'it is open after its travel time');

_Valve.SetStuck(IsStuck := TRUE);
_Valve.Close();
_Clock.Advance(Duration := LTIME#1S);
_Valve.CyclicLogic();
Check(_Valve.IsOpen, 'a stuck valve ignores Close()');
