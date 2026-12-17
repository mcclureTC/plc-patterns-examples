(*
    NOT COMPILED. This file is text, kept for comparison.
    Another version of Test_NoSwitchValveOpensAfterTravelTime, from the page
    "Refactoring: one valve, three kinds", section "Step 1: Pin down what it
    does today". The project compiles a different version of the same name,
    and a PLC project can hold only one.

    And the drain valve, which is open after its travel time and never faults:
*)

{ attribute 'Name'     := 'A valve without a switch is open after its travel time, and never faults' }
{ attribute 'Category' := 'Valves' }
FUNCTION_BLOCK Test_NoSwitchValveOpensAfterTravelTime EXTENDS FB_TestCaseBase
VAR
    _Output   : BOOL;
    _NoSwitch : BOOL;
    _Clock    : FakeClock;
    _Valve    : SolenoidValve(Output := _Output, OpenSwitch := _NoSwitch, ClosedSwitch := _NoSwitch,
                              HasOpenSwitch := FALSE, HasClosedSwitch := FALSE, Clock := _Clock);
END_VAR

// Arrange: commanded open
_Valve.Open();
_Valve.CyclicLogic();

// Act and assert
_Clock.Advance(Duration := LTIME#999MS);
_Valve.CyclicLogic();
AssertFalse(bCondition := _Valve.IsOpen, sMessage := 'not open before the travel time');

_Clock.Advance(Duration := LTIME#1MS);
_Valve.CyclicLogic();
AssertTrue(bCondition := _Valve.IsOpen, sMessage := 'open once the travel time has passed');

_Clock.Advance(Duration := LTIME#10S);
_Valve.CyclicLogic();
AssertFalse(bCondition := _Valve.HasFault, sMessage := 'no fault: there is nothing to disagree with');
Succeed();

METHOD PUBLIC CleanUp : BOOL
CleanUp := TRUE;
