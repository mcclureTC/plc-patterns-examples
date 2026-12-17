(*
    ABOUT THIS BLOCK
    From the page "Template Method", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/template-method/

    The template is tested once, through a spy: a derived block that the test
    controls and that records which steps ran. A move timeout of T#0S makes a
    timeout happen on the first cycle without waiting, because a TON with a
    zero preset follows its input immediately.

    No program in this project runs this test. To run it, declare it in a test
    program and call it there.
*)
FUNCTION_BLOCK ActuatorBaseTest EXTENDS TestBase
VAR
    _Normal      : SpyActuator(MoveTimeout := T#10S);
    _Instant     : SpyActuator(MoveTimeout := T#0S);   // times out on its first cycle away from the target
END_VAR
(*
    ActuatorBaseTest

    Checks the template in ActuatorBase: it drives toward the target, reports
    arrival, faults and goes safe on a timeout, and ignores moves while faulted.
*)

METHOD PUBLIC Run
// The template drives toward the target and reports arrival
_Normal.Extend();
_Normal.CyclicLogic();
Check(_Normal.LastDriveTarget = E_ActuatorTarget.Extended, 'drives toward the target');
Check(NOT _Normal.IsExtended, 'not extended before arrival');
_Normal.SimulateArrival(Value := TRUE);
_Normal.CyclicLogic();
Check(_Normal.IsExtended, 'extended once in position');

// A move that doesn't arrive faults and goes safe
_Instant.Extend();
_Instant.CyclicLogic();
Check(_Instant.HasFault, 'timeout raises a fault');
Check(_Instant.DriveSafeCount = 1, 'safe outputs on the fault');

// While faulted, a new move is ignored until Reset()
_Instant.Retract();
_Instant.CyclicLogic();
Check(_Instant.LastDriveTarget = E_ActuatorTarget.Extended, 'no new move while faulted');
