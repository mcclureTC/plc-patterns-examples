(*
    ABOUT THIS BLOCK
    From the page "Template Method", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/template-method/

    The template is tested once, through a spy: a derived block that the test
    controls and that records which steps ran. A move timeout of T#0S makes a
    timeout happen on the first cycle without waiting, because a TON with a
    zero preset follows its input immediately.

    Used here by: ActuatorBaseTest.
*)
FUNCTION_BLOCK SpyActuator EXTENDS ActuatorBase
VAR
    _IsAtPosition    : BOOL;
    _LastDriveTarget : E_ActuatorTarget;
    _DriveSafeCount  : INT;
END_VAR
(*
    SpyActuator

    Test double that completes ActuatorBase. The test decides when it has
    arrived; the spy records what the template asked it to do.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    MoveTimeout  : TIME;
END_VAR
Configure(Name := 'Spy', MoveTimeout := MoveTimeout);

METHOD PROTECTED IsWired : BOOL
IsWired := TRUE;

METHOD PROTECTED DriveOutputs
VAR_INPUT
    Target : E_ActuatorTarget;
END_VAR
_LastDriveTarget := Target;

METHOD PROTECTED IsAtPosition : BOOL
VAR_INPUT
    Position : E_ActuatorTarget;
END_VAR
IsAtPosition := _IsAtPosition AND Position <> E_ActuatorTarget.None;

METHOD PROTECTED DriveSafe
_DriveSafeCount := _DriveSafeCount + 1;

METHOD PUBLIC SimulateArrival
VAR_INPUT
    Value : BOOL;
END_VAR
_IsAtPosition := Value;

PROPERTY PUBLIC LastDriveTarget : E_ActuatorTarget
GET: LastDriveTarget := _LastDriveTarget;

PROPERTY PUBLIC DriveSafeCount : INT
GET: DriveSafeCount := _DriveSafeCount;
