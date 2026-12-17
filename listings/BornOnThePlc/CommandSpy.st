(*
    ABOUT THIS BLOCK
    From the page "Command", section "Testing it".
    https://mccluretc.github.io/DesignPatterns/patterns/command/
    This project's pages use it without listing it, so it is copied here from
    that page.

    The two layers test separately. The runner is tested with commands that do
    nothing but take a set number of scans, and the commands are tested with
    fake devices and a fake clock.

    Used here by: RequestPortAnswersEachRequestOnceTest.
*)
FUNCTION_BLOCK CommandSpy IMPLEMENTS I_Command
VAR
    _Name       : STRING;
    _Scans      : UINT;
    _ScansLeft  : UINT;
    _State      : E_OperationState;
    _StartCalls : UDINT;
    _AbortCalls : UDINT;
END_VAR
(*
    CommandSpy

    A command that finishes Done a set number of scans after Start(), and
    counts Start() and Abort() calls.
*)

METHOD FB_init : BOOL
VAR_INPUT
    bInitRetains : BOOL;
    bInCopyCode  : BOOL;
    Name         : STRING;
    Scans        : UINT;
END_VAR
_Name := Name;
_Scans := Scans;

METHOD PUBLIC Start
_StartCalls := _StartCalls + 1;
IF _State <> E_OperationState.Busy THEN
    _ScansLeft := _Scans;
    _State := E_OperationState.Busy;
END_IF

METHOD PUBLIC CyclicLogic
IF _State = E_OperationState.Busy THEN
    IF _ScansLeft > 0 THEN
        _ScansLeft := _ScansLeft - 1;
    END_IF
    IF _ScansLeft = 0 THEN
        _State := E_OperationState.Done;
    END_IF
END_IF

METHOD PUBLIC Abort
_AbortCalls := _AbortCalls + 1;
IF _State = E_OperationState.Busy THEN
    _State := E_OperationState.Error;
END_IF

PROPERTY PUBLIC Name : STRING
GET: Name := _Name;

PROPERTY PUBLIC State : E_OperationState
GET: State := _State;

PROPERTY PUBLIC FaultText : STRING
GET: FaultText := '';

PROPERTY PUBLIC StartCalls : UDINT
GET: StartCalls := _StartCalls;

PROPERTY PUBLIC AbortCalls : UDINT
GET: AbortCalls := _AbortCalls;
