(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of Test_SwitchValveFaultsWithoutFeedback, from the page
    "Refactoring: one valve, three kinds", section "Step 1: Pin down what it
    does today". The project compiles a different version of the same name,
    and a PLC project can hold only one.

    One test for each thing each kind of valve does:

    - Tank (open switch): Open once the switch confirms
    - Tank: Faults when the switch stays off after Open()
    - Tank: Faults when the switch stays on after Close()
    - Drain (no switch): Open once the travel time has passed, not before
    - Drain: Never faults
    - Rinse (two switches): Open only when the open switch is on and the
      closed switch is off
    - Rinse: Faults when both switches are on

    Two of them in full. The tank valve's fault, on both sides of the delay,
    without waiting two seconds (see Testing time):
*)

{ attribute 'Name'     := 'A valve with an open switch faults when the switch stays off' }
{ attribute 'Category' := 'Valves' }
FUNCTION_BLOCK Test_SwitchValveFaultsWithoutFeedback EXTENDS FB_TestCaseBase
VAR
    _Output       : BOOL;
    _OpenSwitch   : BOOL;
    _ClosedSwitch : BOOL;    // not on this valve, but the declaration needs one
    _Clock        : FakeClock;
    _Valve        : SolenoidValve(Output := _Output, OpenSwitch := _OpenSwitch, ClosedSwitch := _ClosedSwitch,
                                  HasOpenSwitch := TRUE, HasClosedSwitch := FALSE, Clock := _Clock);
END_VAR

// Arrange: commanded open, and the switch never closes
_Valve.Open();
_Valve.CyclicLogic();

// Act and assert: no fault 1 ms before the delay, a fault at the delay
_Clock.Advance(Duration := LTIME#1S999MS);
_Valve.CyclicLogic();
AssertFalse(bCondition := _Valve.HasFault, sMessage := 'no fault before the delay');

_Clock.Advance(Duration := LTIME#1MS);
_Valve.CyclicLogic();
AssertTrue(bCondition := _Valve.HasFault, sMessage := 'a fault once the delay has passed');
AssertFalse(bCondition := _Valve.IsOpen, sMessage := 'not reported open without the switch');
Succeed();

METHOD PUBLIC CleanUp : BOOL
CleanUp := TRUE;
